# Automated Operation Methods (`AOM`) — z/OS System Automation Suite

A comprehensive **z/OS System Automation** framework built on **High Level Assembler (HLASM)**, **TSO/E REXX**, **CICS EXCI**, and **AF/Operator (`AOM`)** [0.1.35]. It provides subsystem-level event monitoring, a batch automation scripting engine (`AO/Batch`), an ISPF/PDF interactive administration interface (`AOI`), an embedded REXX HTTP/1.0 web console (`AOM$HTTP`), and remote alerting gateways (`AF/Remote`, SMS/Beeper, SMTP) [cite: 5, 6, 7, 8, 9, 10, 11, 12, 23, 24, 26, 29, 30, 31].

---

## Repository Structure (`system-automation/`)

| Directory / File | z/OS Dataset Equivalent | Description |
| :--- | :--- | :--- |
| *[`asm/`](./asm/)| `AOM.LIB.ASM` | High Level Assembler (`HLASM`) source modules for the custom z/OS Subsystem Interface (`SSI`), console/WTOR utilities, and CICS `EXCI` / `DPL` command bridge (`AOMSSINI`, `AOMSS04`, `AOMSS08`, `AOMWTO`, `AFWTO`, `AOMEXCI`, `AOMCEDA`, `AOMCEMTA`) [cite: 5, 6, 7, 8, 9, 10, 11, 12, 0.1.35]. |
| **[`exec/`](./exec/)** | `AOM.LIB.EXEC` | Uncompiled TSO/E REXX source execs (`AOM$*`, `AUTO*`, `MCF$*`, `POVI*`, `RX*`, `Z*`) implementing the `AO/Batch` interpreter, TCP/IP & HTTP servers, AF/Remote socket bridge, paging services, and RSM resource check exits [cite: 18, 23, 24, 26, 29, 30, 31, 32, 33, 34, 0.1.35]. |
| **[`cexec/`](./cexec/)** | `AOM.LIB.CEXEC` | Compiled REXX object library generated via the IBM REXX Compiler (`%§REXXC` / `REXXC.jcl`) for high-speed production execution [cite: 18, 26, 0.1.35]. |
| **[`iexec/`](./iexec/)** | `AOM.LIB.IEXEC` | Interactive ISPF/PDF REXX front-end execs driving the `AOI` (`AOM$AOI`) administrative panels [cite: 29, 0.1.35]. |
| **[`cntl/`](./cntl/)** | `AOM.LIB.CNTL` | Production and diagnostic z/OS JCL jobs (`AOB`, `AOBCEMT`, `PPCICS*`, `PTCICS4`, `STCICS4`, `REXXC`, `TERSE`, `FTP`, `OPLOGV`) [cite: 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 0.1.35]. |
| **[`data/`](./data/)** | `AOM.LIB.DATA` | `AO/Batch` (`AOMBTCH`) control card members, `SYSPARM` CICS short-ID mappings, and test scripts [cite: 21, 26, 0.1.35]. |
| **[`list/`](./list/)** | `AOM.LIB.LIST` | HLASM assembly/link-edit listings and REXX compiler diagnostics [0.1.35]. |
| **[`System Automation, Users Guide for System Automation with AF-OPERATOR.pdf`](./System%20Automation,%20Users%20Guide%20for%20System%20Automation%20with%20AF-OPERATOR.pdf)** | Documentation | Complete User's Guide and command reference for System Automation with AF/Operator [0.1.35]. |

---

## End-to-End Architecture

```text
+-----------------------------------------------------------------------+
|  Clients & Operators                                                  |
|   |-- Batch Jobs (EXEC AOMBTCH -> AOM$AOB)                            |
|   |-- ISPF/PDF Users (iexec -> AOM$AOI, TCP Port 2088)                |
|   +-- Web Browser (HTTP/1.0 + Digest Auth -> AOM$HTTP, TCP Port 2090) |
+-----------------------------------+-----------------------------------+
                                    |
                    +---------------+---------------+
                    | (TCP/IP Sockets)              | (CICS EXCI / RXDPL)
                    v                               v
+-----------------------------------+   +-------------------------------+
|  AF/Operator Host Server (AOM)    |   |  CICS Regions (AOMEXCI)       |
|   - AOM$AOM: Core bootstrap &     |   |   - CEMT (DFHEMTA)            |
|     trap/log management           |   |   - CEDA (DFHEDAP)            |
|   - Executes CMD, TSO, RSM/RCF,   |   |   - CA-7 (U7SVC)              |
|     WTO/WTOR/DOM, MAIL, SMS       |   |   - CSMT audit logging        |
+-----------------+-----------------+   +-------------------------------+
                  |
      +-----------+-----------+-----------------------+
      |                       |                       |
      v                       v                       v
+-----------+   +---------------------------+   +-----------------------+
| z/OS SSI  |   | RSM Resource Check Exits  |   | Remote & Alerting     |
| AOMSSINI  |   | AOM$CHIN (IPL/RSVS)       |   | AOM$AFR (AF/Remote PC)|
| AOMSS04   |   | AOM$CHJI (JES3 Init/Jobs) |   | AOM$BEEP (SMS/Pager)  |
| AOMSS08   |   | AOM$CHMP (SCTC Devices)   |   | AOM$SMTP (Email)      |
+-----------+   +---------------------------+   +-----------------------+
```

---

## Core Components

### 1. High Level Assembler Modules (`asm/`)

* **z/OS Subsystem Interface (`SSI`):**
  * **`AOMSSINI`** — Subsystem initialization routine (`IEFSSNxx` / `SETSSI ADD`). Establishes `ESTAE` recovery, builds the global Subsystem Vector Table (`IEFSSVT REQUEST=CREATE`), enables `SETSSI` commands, and activates the subsystem [cite: 5].
  * **[`AOMSS04`](./asm/AOMSS04.asm) & [`AOMSS08`](./asm/AOMSS08.asm)** — SSI broadcast exits for **End-of-Task (`EOT`, FC 4)** and **End-of-Memory (`EOM`, FC 8)**, emitting `WTO` status notifications with job/STC name and ASID [cite: 11, 12].
* **Console & Operator Utilities:**
  * **[`AOMWTO`](./asm/AOMWTO.asm)** — Multi-line `WTO` emitter and TSO/E-enabled Started Task (`IKJTSOEV`, `IKJSCAN`, `IKJPARS`) responding to operator `MODIFY` (`ABEND`, `ECHO`, `STOP`) and `STOP` commands [cite: 6].
  * **[`AFWTO`](./asm/AFWTO.asm)** — Interactive `WTOR` operator prompt utility supporting `RD` (redisplay) and `GO` (advance) [cite: 7].
* **CICS `EXCI` / `DPL` Command Bridge:**
  * **[`AOMEXCI`](./asm/AOMEXCI.asm) / [`AOMCEDA`](./asm/AOMCEDA.asm) / [`AOMCEMTA`](./asm/AOMCEMTA.asm)** — CICS server programs invoked over `EXCI` (`COMMAREA`). Enforce RACF transaction security (`QUERY SECURITY`), log caller job/step metadata to `CSMT`, and execute **`CEDA`** (`DFHEDAP`), **`CEMT`** (`DFHEMTA`), **`APPL`** system queries, and **`U7SVC`** (CA-7 scheduling commands) [cite: 8, 9, 10].

### 2. TSO/E REXX Automation Engine (`exec/` & `cexec/`)

* **`AOM$AOM`** — Master lifecycle manager that verifies `NET` (VTAM), `APPC`, and `TCPIP`, starts the TCP/IP listeners (`AOM$TCP`, `AOM$AOB`, `AOM$AOI`, `AOM$RS`), refreshes the phonebook (`AOM$PBK`), and sets system traps (`CMD('AOM FLUSH *')`, `AOP0652` log offload) [cite: 30].
* **`AOM$AOB` (`AOM$AOBO` / `AOM$AOBT`)** — **AO/Batch** client/server processor (TCP Port `2087`). Executes structured automation scripts (`IF/THEN/ELSE`, `DO/END`, `APPLID`, `EXCI`, `RSM`, `CMD`, `TSO`, `WTO`, `WTOR`, `DOM`, `MAIL`, `SMS`, `SET`, `RESETRC`, `SCAN` syntax check) with RACF `FACILITY` class authorization (`AOBATCH.*`) [cite: 26, 27, 28].
* **`AOM$AOI`** — **Automated Operation Interactive** server (TCP Port `2088`) handling ISPF/PDF requests (`SHARVLST`, `SHARVPUT`, `SHARVUPD`, `SHARVDEL`) via `COMADMIN` and `COMSDRCV` [cite: 29].
* **`AOM$HTTP`** — Embedded HTTP/1.0 web server (TCP Port `2090`) featuring RFC-2617 **Digest Authentication** (`MD5`), serving HTML/binary assets from z/OS UNIX (`/u/AOM/HTTP`) and providing browser-based management for `RSVS` shared variables, `POVI` environments, and `SHOW` commands [cite: 24].
* **`AOM$AFR` & `AOM$BEEP`** — TCP/IP socket client (`RXSOCKET` with `SO_ASCII=On` and `ENQUEUE`-serialized queueing) forwarding alerts to an **AF/Remote PC** (`AFR1`), plus APPC (`COM1`) paging integration for SMS/CallMe services [cite: 23, 31].
* **`AOM$CHIN` / `AOM$CHJI` / `AOM$CHMP`** — Resource Status Manager (`RSM`) state check exits monitoring IPL/shared variables, JES3 initiators/jobs (`RxASCB`), and SCTC channel devices (`D U`) [cite: 32, 33, 34].

### 3. Batch JCL & Build Pipeline (`cntl/`)

* **Automation Jobs:** `AOB.jcl` (full scripting reference), `AOBCEMT.jcl`, `PPCICS1.jcl`, `PPCICS3.jcl`, `PTCICS4.jcl`, `STCICS4.jcl` [cite: 15, 16, 17, 19, 21, 22].
* **Build & Diagnostics:** `REXXC.jcl` (batch compilation of ~320 REXX execs into `cexec/`), `TERSE.jcl` (`TRSMAIN` dump packing), `FTP.jcl` (diagnostic upload), and `OPLOGV.jcl` [cite: 13, 14, 18, 20].

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
