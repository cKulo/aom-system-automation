# aom-system-automation — Automated Operation Methods (AOM) Suite for z/OS

**aom-system-automation** is a comprehensive datacenter automation, hardware management console (HMC) orchestration, and mainframe systems-programming suite built around **Automated Operation Methods (AOM)** by **Christian Kulovits** (1993–2012).

Developed and proven in mission-critical **IBM MVS / OS/390 / z/OS Parallel Sysplex** production environments, this repository brings together low-level **High-Level Assembler (HLASM)** subsystem exits, **CICS EXCI** batch automation, **JES3** spool and **SMF** data management, zero-dependency **REXX** kernel control-block utilities, and a distributed **Object REXX / Win32 C** remote operations and out-of-band alerting platform.

---

## End-to-End Architecture

```text
+-----------------------------------------------------------------------------+

|                       IBM System z / Parallel Sysplex                       |
|                                                                             |
|  +---------------------------+        +----------------------------------+  |
|  |   z/OS Kernel & SSI       |        |   Batch, CICS, JES3 & SMF        |  |
|  |  - AOMSSINI / 04 / 08     |        |  - AO/Batch & AOMEXCI (CICS DPL) |  |
|  |    (EOT / EOM Broadcasts) |        |  - AUTODST (CET <-> CEST Timer)  |  |
|  |  - RXASCB / RXIPA /       |        |  - AO/Purger (JES3 Spool Rules)  |  |
|  |    RXJES3PFX / RXDIR      |        |  - EDSS (Recall-Free SMF GDGs)   |  |
|  +-------------+-------------+        +----------------+-----------------+  |
|                |                                       |                    |
|                +-------------------+-------------------+                    |
|                                    |                                        |
|                         AF/Operator & TCP/IP P2P                            |
+------------------------------------|----------------------------------------+
                                     |
          +--------------------------+--------------------------+

          | SNMPv2 / HWMCA API                                  | TCP/IP P2P
          v                                                     v
+---------+-----------------------------------------------------+-------------+

|                    AOM Remote Services (Object REXX & C)                    |
|                                                                             |
|   IBM HMC / SE   <--->  HWMCCONS.rex / AOMrsOM.rex (LPAR & Profile Control) |
|   Event Queues   <--->  AOMrsQueueMgr / AUTOXCF.REX (Sysplex XCF Fencing)   |
|   Supervisor     <--->  AOMrsDispatcher & AOMrsLogger (Daily Log Rotation)  |
|   Control Center <--->  AOMrsCC (ooDialog GUI) + SMSTP / SNPP / GSM.CLS     |
+-----------------------------------------------------------------------------+
                                     | RS-232 (RXCOMM.DLL)
                                     v
                        GSM Modem / Two-Way Action SMS
```

---

## Subprojects & Repository Structure

Each subdirectory contains its own dedicated documentation and source modules:

| Module / Directory | Language / Platform | Description |
| :--- | :--- | :--- |
| **[`aom-remote-services/`](./aom-remote-services/)** | Object REXX (`ooRexx` / `ooDialog`), Win32 C | Distributed operations platform connecting IBM HMCs (`HWMCA.CLS`, `HWMCCONS.REX`, `AOMrsOM.rex`) and z/OS LPARs (`AOMrsP2P`). Includes automated Sysplex XCF fencing (`AUTOXCF.REX`), process supervision (`AOMrsDispatcher`), daily log rotation (`AOMrsLogger`), a graphical Control Center (`AOMrsCC`), and an ETSI GSM 07.05/07.07 AT/PDU SMS gateway (`GSM.CLS`, `RXCOMM.c`). |
| **[`ao-batch/`](./ao-batch/)** | HLASM (CICS), REXX, JCL, RACF | Batch automation scripting engine (`AOM$AOB`) and reentrant CICS EXCI server (`AOMEXCI`) supporting conditional `IF/THEN/ELSE/DO` logic, `CEMT`/`CEDA` execution, `WTO`/`WTOR` operator prompts with timeouts, `RSM` resource control, and SMTP/SMS alerting protected by granular RACF `FACILITY` profiles. |
| **[`autodst/`](./autodst/)** | z/OS System REXX | Automated Daylight Saving Time (`CET ↔ CEST`) transition orchestrator. Computes transition dates, warns operators ahead of time, performs a 3-stage shutdown of time-sensitive subsystems prior to Sysplex Timer offset changes (`IEA271I`), resynchronizes active monitors and CICS regions, and delays autumn restarts until after the repeated `02:00–02:59` hour. |
| **[`ao-purger/`](./ao-purger/)** | z/OS System REXX | Rule-based JES3 spool maintenance utility (`PURGER`) that discovers `//PURGE*` control decks via TIOT inspection, queries held spool queues via extended MCS consoles (`CONSOLE`/`GETMSG`), and purges or reroutes jobs/STCs by name mask and age (`nnD,nnH`) with full `SIMULATE` support. |
| **[`ssi-exits/`](./ssi-exits/)** | z/OS HLASM (`RSECT` / `AMODE ANY`) | Reentrant z/OS Subsystem Interface (`SSI`) initialization routine (`AOMSSINI` using `IEFSSVT`/`IEFSSI` and `ESTAE` recovery) plus End-of-Task (`AOMSS04`, Function Code `4`) and End-of-Memory (`AOMSS08`, Function Code `8`) broadcast exits emitting structured console notifications. |
| **[`smf-edss/`](./smf-edss/)** | z/OS System REXX, JCL | *Enhanced Data Set Selection* (`EDSS`) for `IFASMFDP` dump processing. Matches target date ranges against cached SMF Type 2 header timestamps in a `CONTROL` dataset (`LISTDSI NORECALL`) to generate `//DUMPIN` JCL and submit via `INTRDR` without triggering unnecessary DFSMShsm tape recalls. |
| **[`rexx-sysutils/`](./rexx-sysutils/)** | z/OS System REXX, TSO CLIST, ISPF | Zero-dependency z/OS kernel control-block inspection utilities (`RXASCB`, `RXIPA`, `RXJES3PFX`), raw 256-byte PDS directory block reader (`RXDIR`), automated system-automation topology/code documenter (`AOMDOC`), ISPF Edit command-trapping macro (`TRAPPER`), and dynamic DD concatenation manager (`CONCAT`). |

---

## Core Design Principles

* **Zero External Bloat:** Direct traversal of MVS/z/OS control blocks (`PSA`, `CVT`, `ECVT`, `IPA`, `ASVT`, `ASCB`, `CSCB`, `ASSB`, `JSAB`, `OUCB`, `JESCT`, `SSCT`, `SSVT`) in pure REXX and reentrant HLASM.
* **High Availability & Data Integrity:** Automated hardware fencing (`ResetClear` on `IXC102A`/`IXC220W`), staged DST clock-shift protection, and out-of-band HMC/GSM control paths independent of primary mainframe network availability.
* **Defense-in-Depth Security:** Strict RACF `FACILITY` class authorization (`UACC(NONE)`), CICS `QUERY SECURITY` checks, and PIN-authenticated two-way SMS commands.

## Recognition

* **Candle Automation Award (2003):** Selected by the **Candle Corporation Automation Advisory Committee** as the *"most useful contribution by a Candle customer"* on the **2003 Candle USERS Disk** for **`AOMDOC` / `RDL`** (*Resource Definition Lister* — located in [`rexx-sysutils/`](./rexx-sysutils/)), recognized for its cross-environment reusability, comprehensive documentation, and ability to automatically document entire System Automation configurations together with their underlying REXX source modules.

## Repository Structure

```text

zos-system-automation/
├── README.md                  # Gesamtarchitektur, Systemdiagramm & Übersicht aller Module
├── aom-remote-services/       # Object REXX & Win32 C Suite (HMC, Control Center, GSM/SMS, P2P)
│   ├── README.md
│   ├── HWMCA.CLS
│   ├── HWMCCONS.REX
│   ├── AOMrsOM.rex
│   ├── AUTOXCF.REX
│   ├── GSM.CLS
│   └── RXCOMM.c
├── ao-batch/                  # Batch Automation & CICS EXCI Server (AOMEXCI, JCL, RACF)
│   ├── README.md
│   ├── AOMEXCI.asm
│   └── racf-setup.txt
├── autodst/                   # Automatisierte Sommer-/Winterzeitumstellung (CET <-> CEST)
│   ├── README.md
│   └── AUTODST.rex
├── ao-purger/                 # Regelbasiertes JES3 Spool-Management
│   ├── README.md
│   └── PURGER.rex
├── ssi-exits/                 # Reentrante HLASM Subsystem Interface Exits (EOT / EOM)
│   ├── README.md
│   ├── AOMSSINI.asm
│   ├── AOMSS04.asm
│   └── AOMSS08.asm
├── smf-edss/                  # Enhanced Data Set Selection für SMF-GDGs (ohne HSM-Recall)
│   ├── README.md
│   └── EDSS.rex
└── rexx-sysutils/             # Zero-Dependency z/OS Control-Block & ISPF Utilities
    ├── README.md
    ├── RXASCB.rex
    ├── RXIPA.rex
    ├── RXJES3PFX.rex
    ├── RXDIR.rex
    ├── AOMDOC.rex
    ├── TRAPPER.clist
    └── CONCAT.clist
```

## Suite Components

### 1. z/OS Host Components (`zos/`)
* **Subsystem Interface Exits (`zos/asm/`):** Reentrant `AMODE ANY / RMODE ANY` HLASM modules implementing dynamic z/OS subsystem initialization (`AOMSSINI` via `IEFSSVT`/`IEFSSI` with `ESTAE` recovery) and system-wide End-of-Task (`AOMSS04`, Function `4`) and End-of-Memory (`AOMSS08`, Function `8`) broadcast handlers.
* **AO/Batch & CICS EXCI Server (`zos/iexec/`, `zos/asm/`):** Batch automation scripting processor (`AOM$AOB`) with `IF/THEN/ELSE/DO` flow control, `WTOR` timeout prompts, `RSM` resource control, `POVI` 3270 screen automation, and reentrant CICS EXCI server (`AOMEXCI`) supporting `CEMT`, `CEDA`, `APPL`, and `U7SVC` with `CSMT` audit logging.
* **Automated DST Orchestration (`zos/exec/`):** `AUTODST` automates spring (`CET → CEST`) and autumn (`CEST → CET`) Sysplex Timer offset transitions (`IEA271I`), executing staged subsystem shutdowns prior to clock shifts and delaying autumn restarts until after the repeated `02:00–02:59` hour.
* **JES3 Spool & SMF Management (`zos/exec/`, `zos/cntl/`):**
  * `PURGER` (*AO/Purger*): Rule-based JES3 held-spool maintenance via TIOT discovery and extended MCS consoles (`CONSOLE`/`GETMSG`).
  * `EDSS` (*Enhanced Data Set Selection*): Selects exact `SMFDUMP` GDG generations using cached SMF Type 2 header timestamps (`LISTDSI NORECALL`) to eliminate unnecessary DFSMShsm tape recalls.
* **Kernel Control Block & ISPF Utilities (`zos/exec/`, `zos/clist/`):** Zero-dependency `STORAGE()` utilities (`RXASCB`, `RXIPA`, `RXJES3PFX`), raw 256-byte PDS directory reader (`RXDIR`), automated configuration/code documenter (`AOMDOC` / `RDL`), ISPF Edit command trapper (`TRAPPER`), and dynamic DD concatenation manager (`CONCAT`).

### 2. Distributed Operations & Alerting (`aom-remote-services/`)
* **HMC & LPAR Lifecycle Control:** Object REXX wrapper (`HWMCA.CLS`) around IBM's HWMCA SNMPv2/API toolkit (`HWMCCONS.REX`, `AOMrsOM.rex`) with a custom `IKJPARS`-compatible parser (`PARSE.CLS`) for `ACTIVATE`, `DEACTIVATE`, `LOAD`, `RESET`, `RESTART`, `CMD`, and `PROFILE` operations.
* **Automated Sysplex XCF Fencing (`AUTOXCF.REX`):** Correlates cross-LPAR `IXC102A` WTOR prompts with `IXC220W` wait-state events on failing sysplex members, triggers a hardware `ResetClear` via HMC, and replies `DOWN` to protect sysplex integrity.
* **Control Center & Two-Way Action SMS:** `ooDialog` GUI console (`AOMrsCC`), process supervisor (`AOMrsDispatcher`), daily log rotator (`AOMrsLogger`), SMTP/SNPP services, and an ETSI GSM 07.05/07.07 AT/PDU SMS gateway (`GSM.CLS` + Win32 `RXCOMM.c`) supporting PIN-authenticated remote commands.

---

## How to Upload Host Files to z/OS

Allocate target PDS libraries on z/OS with `DSORG=PO, RECFM=FB, LRECL=80, BLKSIZE=27920` (for compiled `.cexec` libraries, check your local `CEXEC` DCB—typically `RECFM=FB, LRECL=80` or `RECFM=VB, LRECL=1028`).

### Text Source Files (`asm/`, `exec/`, `iexec/`, `clist/`, `cntl/`) — **ASCII Mode**
```text
ftp <zos-host>
> ascii
> quote site lrecl=80 recfm=fb blksize=27920
> cd 'USERID.AOM.EXEC'
> prompt
> mput *
```
*(Or via z/OS UNIX: `for f in zos/exec/*; do cp -T "$f" "//'USERID.AOM.EXEC($(basename ${f%.*}))'"; done`)*

### Compiled REXX Binaries (`cexec/`) — **BINARY Mode Required**
```text
ftp <zos-host>
> binary
> quote site lrecl=80 recfm=fb blksize=27920
> cd 'USERID.AOM.CEXEC'
> prompt
> mput *.cexec
```
> **Important:** Compiled REXX execs (`.cexec`) contain EBCDIC object tokens and **must** be transferred in **BINARY** mode (`NO CRLF` / no ASCII-to-EBCDIC translation).

---

## Recognition

* **Candle Automation Award (2003):** Selected by the **Candle Corporation Automation Advisory Committee** as the *"most useful contribution by a Candle customer"* on the **2003 Candle USERS Disk** for **`AOMDOC` / `RDL`** (*Resource Definition Lister* — in [`zos/exec/`](./zos/exec/)), recognized for its cross-environment reusability, comprehensive documentation, and ability to automatically document entire System Automation topologies along with their underlying REXX source modules.

## Author

**Christian Kulovits** — Retired IBM Mainframe Systems Programmer (1979–2014), Vienna, Austria.
