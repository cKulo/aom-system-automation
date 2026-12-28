# AF/Operator & AOM Startup Architecture (`AOM.md`)

This document describes the initialization sequence, runtime configuration, and shared variable pool setup of **IBM Tivoli AF/Operator for MVS (v3.4.0)** and the **Automated Operation Methods (`AOM`)** automation framework on z/OS.

---

## End-to-End Startup Sequence

```text
+-----------------------------------------------------------------------+

|  1. z/OS Started Task: //AOMA PROC OGPARMS=\$340X                     |
|     - Executes PGM=KAOSTART (IBM.TIVOLI.AF.TKANMOD)                   |
|     - Concatenates REXX search order:                                 |
|       TKANEXEC -> AOM.LIB.CEXEC -> IEXEC -> EXEC -> TEST.EXEC         |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+

|  2. Engine Parameters: AOM.LIB.EXEC(\$340X)                           |
|     - Registers Subsystem ID: SUBSYS(AOM)                             |
|     - Configures EMCS Consoles: PREFIX(AOM&S.), LIMIT(60)             |
|     - Registers z/OS ARM Element: SAOM&S.                             |
|     - Triggers initial REXX command: CMD('EX AOM\$SYSX')               |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+

|  3. Master Initialization Orchestrator: AOM\$SYSX                      |
|     - Sets AOM.Startup.Phase = 0 (prevents duplicate execution)       |
|     - Sets "AF RXSEARCH(LOAD)" (compiled CEXEC priority)              |
|     - Step 3a: AOM\$IPL  'START'  -> Verify system IPL/restart mode    |
|     - Step 3b: AOM\$SYS  'START'  -> Populate SYS.* control block vars |
|     - Step 3c: AOM\$RSV  'START'  -> Populate AOM.* & register traps   |
|     - Step 3d: AOM\$SYSV 'START'  -> Build AOASCII / AOEBCDIC tables   |
|     - Step 3e: AOM\$AOM  'START'  -> Core AOM runtime initialization   |
|     - Step 3f: Schedule TOD trap -> EX AOM\$RSM 'START' (unless NORSM) |
|     - Step 3g: Execute AOM\$CMD   -> User startup EXECs (unless NOUSER)|
|     - Sets AOM.Startup.Phase = 99                                     |
+-----------------------------------------------------------------------+
```

---

## 1. Started Task Procedure (`AOMA.jcl`)

The AF/Operator address space is started via the `AOMA` cataloged procedure (`PGM=KAOSTART`, `REGION=8M`, `TIME=1440`):

| DDNAME | Dataset(s) | Purpose |
| :--- | :--- | :--- |
| **`STEPLIB`** | `IBM.TIVOLI.AF.TKANMOD` | AF/Operator load module library. |
| **`RKANPAR`** | `AOM.LIB.EXEC(&OGPARMS)` | Engine startup parameter member (default: `$$340X`). |
| **`RKOGCKP`** | `AOM.&SYSNAME..RKOGCKP` | System-specific checkpoint dataset for persistent shared variables. |
| **`RKANCMD`** | `TKANEXEC` → `AOM.LIB.CEXEC` → `AOM.LIB.IEXEC` → `AOM.LIB.EXEC` → `AOM.TEST.EXEC` → `TKANSAM` | REXX execution search concatenation (compiled `CEXEC` precedes interpreted `EXEC`). |
| **`RKOGLM01`/`02`** | `AOM.&SYSNAME..RKOGMS01`/`02` | DASD message log datasets (`DISKMLOG`). |
| **`RKOGLH01`/`02`** | `AOM.&SYSNAME..RKOGLH01`/`02` | Historical message log datasets. |
| **`SYSTCPD`** | `AOM.LIB.EXEC(TCPDATAC)` | TCP/IP configuration for AF/Operator socket services (`AOM$AFR`, `AOM$HTTP`). |
| **`TCPXLBIN`** | `AOM.AOM.TCPXLBIN` | TCP/IP ASCII/EBCDIC translation table. |

---

## 2. Engine Parameter Member (`$$340X`)

Loaded from `RKANPAR` during `KAOSTART` initialization:

* **Subsystem & Console Setup:**
  * `SUBSYS(AOM)` — Registers the `AOM` subsystem identifier.
  * `CONSOLE(TYPE(EMCS),LIMIT(60),PREFIX(AOM&S.),KEY(AOM&S.))` — Allocates up to 60 Extended MCS consoles prefixed with `AOM&S.`.
  * `ARM(LISTEN,ENABLED(ELEMENT(SAOM&S.),READY))` — Integrates with z/OS Automatic Restart Manager (`ARM`).
* **Execution Limits & Trap Defaults:**
  * `MAXTRP(4000)`, `MAXMAT(5000)`, `MAXRUN(500)` — Up to 4,000 enabled traps, 5,000 queued matches, and 500 concurrent active REXX threads.
  * `CPULIM(800)`, `MSGLIM(1000)`, `ABENDLIM(WTO(30),CMD(5))` — Per-match CPU/message safeguards and abend thresholds.
  * `TRAPDFLT(LOG,ENABLE,NORETAIN)`, `REXXARGS(AF)`, `REXXOUT(NOWTO)` — Standard trap and REXX runtime behavior.
* **Initial Command Trigger:**
  * `CMD('EX AOM$SYSX')` — Launches the master REXX initialization script immediately after engine startup.

---

## 3. Initialization & Pool Modules

### `AOM$SYSX` — Master Initialization Orchestrator
* **Idempotency Guard:** Checks `AOM.Startup.Phase` in the `SYSTEM` shared variable pool. If already present (`RC = 0`), aborts with `Exit(8)` to prevent accidental re-execution on an active system. Otherwise sets `AOM.Startup.Phase = 0` at start and `99` upon completion.
* **Search Order:** Executes `"AF RXSEARCH(LOAD)"` so compiled REXX modules in `AOM.LIB.CEXEC` are loaded ahead of source members.
* **Optional Flags:** Supports `NORSM` (skips scheduling the `AOM$RSM` Resource State Manager startup trap) and `NOUSER` (skips calling `AOM$CMD`).

### `AOM$SYS` — z/OS System & Control Block Discovery (`SYS.*`)
Populates `SYS.*` variables in the `SYSTEM` pool using both standard `MVSVAR()` calls and direct z/OS storage traversal (`STORAGE()`):
* **Standard `MVSVAR` Attributes:** `SYSDFP`, `SYSMVS`, `SYSNAME`, `SYSOPSYS`, `SYSSECLAB`, `SYSSMFID`, `SYSSMS`, `SYSCLONE`, `SYSPLEX`.
* **JES3 Version Resolution:** Follows `CVT` (`+296`) → `JESCT` (`+24`/`+28`) → `SSCT` → `SSVT` (`+644`) to read `JES3FMID` (e.g., `HJS7703` → `JES3 OS2.10.0`).
* **Static System Symbols (`ASASYMBP`):** Traverses `CVT` (`+140`) → `ECVT` (`+296`) → `ECVTSYMT` to dynamically export every z/OS static system symbol (`&SYSCLONE`, `&CPCN`, etc.) as `SYS.<symbol>`.

### `AOM$RSV` — AOM Configuration & Dynamic Variable Commands (`AOM.*`)
Initializes the `AOM.*` configuration tree in the `SYSTEM` pool and registers operator command traps:
* **Sysplex XCF Mappings (`AOM.XCF.*`):** Maps LPAR SIDs (`SY1`–`SY5`) to AF/Operator MSMF groups (`KOGSY1`–`KOGSY5`).
* **CICS & Automation Environments (`AOM.CICS.*`, `AOM.ENV.*`):** Defines job/APPLID metadata for CICS regions (`E5`, `E9`, `T1`–`T11`, `P1`–`P11`) as well as `AFGATE` (3270/POVI) and `OMCICS`/`OMMVS` session profiles (`TSO`, `CADS`, `CA7`, `OCBCI`, `OMARCOL`–`OMERCOL`).
* **Alerting Gateways:** Configures outbound `AOM.SNPP.*` (port `444`) and `AOM.SMTP.*` (port `25`) relay settings.
* **Operator Command Interface (Traps):** Registers `AOTRAP` command handlers allowing operators or EXECs to inspect and modify shared variables dynamically via the `AOM` subsystem prefix:
  * `AOM VPUT <var> <val>` / `AOM VPUTX <var> <val>` (`SYSTEM` vs. `SYSPLEX` pool)
  * `AOM VGET <var>` / `AOM VGETX <var>`
  * `AOM VDEL <var>` / `AOM VDELX <var>`
  * `AOM VLIST <prefix> [NODATA]` (parses `SHOW RSVS` messages `AOP0767`/`AOP0768`)
  * `AOM TRACE <exec> <opt>` (sets `AOM.Exec.<name>.TraceOpt`)

### `AOM$SYSV` — ASCII / EBCDIC Translation Tables
* Builds 256-byte `AOASCII` and `AOEBCDIC` character translation strings in the `SYSTEM` shared variable pool (`SHARVPUT`) for use by TCP/IP socket EXECs (`AOM$HTTP`, `AOM$AFR`, `AOM$SMTP`).

---

## Security & Sanitization Note

Before publishing `AOM$RSV` in a public repository, review and sanitize the following production values:
* `AOM.RACF.Userid` / `AOM.RACF.Password` (lines `00560099`–`00570099`)
* `AOM.Notify.User` (`B48835A`, line `00400022`)
* Internal relay hostnames (`https://aua.com`, `smtp-relay.gate01.skylines.global`, lines `04200098`–`04310099`)

---

## Author

**Christian Kulovits** — Retired IBM Mainframe Systems Programmer (1979–2014), Vienna, Austria.
