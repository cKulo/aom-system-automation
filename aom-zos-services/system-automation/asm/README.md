# z/OS Automated Operations & CICS/Batch Bridge Suite (`AOM`)

A collection of **z/OS High Level Assembler (HLASM)** modules implementing a custom **z/OS Subsystem Interface (`SSI`)** monitor, console operator/WTOR utilities, and a **CICS External CICS Interface (`EXCI`)** bridge for executing `CEDA`, `CEMT`, system queries, and CA-7 (`U7SVC`) commands from batch.

---

## Architecture Overview

```text
+-----------------------------------------------------------------------+
|  z/OS Subsystem Interface (SSI) — Subsystem 'AOM'                     |
|   |-- AOMSSINI: Initializes SSI, ESTAE, SSVT (global), & activates SSI|
|   |-- AOMSS04:  SSI Function Code 4 (EOT) -> WTO job/step/ASID status |
|   +-- AOMSS08:  SSI Function Code 8 (EOM) -> WTO job/user/ASID status |
+-----------------------------------------------------------------------+

+-----------------------------------------------------------------------+
|  Console & Operator Communication Utilities                           |
|   |-- AOMWTO:   Multi-line WTO emitter + TSO/E (IKJTSOEV/IKJPARS) STC |
|   |             accepting MODIFY commands (ABEND, ECHO, STOP)         |
|   +-- AFWTO:    Interactive WTOR prompt utility (RD = redisplay, GO)  |
+-----------------------------------------------------------------------+

+-----------------------------------------------------------------------+
|  CICS Batch Command Bridge (EXCI / DPL)                               |
|   |-- AOMEXCI:  Unified router for CEDA, CEMT, APPL info, & U7SVC     |
|   |-- AOMCEDA:  Standalone CEDA batch executor via DFHEDAP + CSMT log  |
|   +-- AOMCEMTA: Standalone CEMT batch executor via DFHEMTA + CSMT log  |
+-----------------------------------------------------------------------+
```

---

## Module Summary

### 1. z/OS Subsystem Interface (`SSI`) Components

| Module | Attributes | Description |
| :--- | :--- | :--- |
| **`AOMSSINI.asm`** | `RSECT`, `AMODE ANY`, `RMODE ANY` | Subsystem initialization routine (`IEFSSNxx`, `SETSSI ADD`, `IEFSSI REQUEST=ADD`). Establishes `ESTAE` recovery (`AOMERR`), creates the Subsystem Vector Table (`IEFSSVT REQUEST=CREATE`, `LOADTOGLOBAL=YES`), enables `SETSSI` command support (`IEFSSI REQUEST=OPTIONS`), and activates the subsystem (`IEFSSI REQUEST=ACTIVATE`). |
| **`AOMSS04.asm`** | `CSECT`, `AMODE ANY`, `RMODE ANY` | SSI broadcast handler for **End-of-Task (`EOT`, Function Code 4)**. Evaluates `SSETFLAG` (`SSETYPE`) and extracts the job/STC name (`ASCBJBNI` / `ASCBJBNS`) and ASID to emit a `ROUTCDE=(2)` `WTO` (`AOMSS04 [AB]NORMAL EOT OF ...`). |
| **`AOMSS08.asm`** | `CSECT`, `AMODE ANY`, `RMODE ANY` | SSI broadcast handler for **End-of-Memory (`EOM`, Function Code 8)**. Evaluates `SSENFLAG` (`SSENTYPE`), resolves the address space identifier across `ASCBJBNI`, `ASCBJBNS`, `SSENJBNM`, and `OUCB` (`OUCBUSRD` / `OUCBTRXN`), and emits a `ROUTCDE=(2)` `WTO` (`AOMSS08 [AB]NORMAL EOM OF ...`). |

### 2. Operator & Console Utilities

| Module | Attributes | Description |
| :--- | :--- | :--- |
| **`AOMWTO.asm`** | `CSECT`, `AMODE 31`, `RMODE 24` | Started Task (`STC`) / batch utility that reads `SYSIN` to emit connected multi-line `WTO` messages (`TEXT=((LINEXL,D))` / `((,E))`), initializes a background TSO/E environment (`IKJTSOEV`), and listens via `EXTRACT COMM` / `QEDIT` for operator `MODIFY` (`F`) and `STOP` (`P`) commands parsed with `IKJSCAN` and `IKJPARS` (`ABEND CODE(...) REASON(...)`, `ECHO`, `STOP RC(...)`). |
| **`AFWTO.asm`** | `CSECT`, `AMODE 24`, `RMODE 24` | Operator verification utility that reads a message from `EXEC PARM=` or `SYSIN` and issues a `WTOR` (`ROUTCDE=(1,5,11)`). Supports `RD` to redisplay the message and `GO` to confirm and advance to the next `SYSIN` record. |

### 3. CICS `EXCI` / Batch Command Bridge

| Module | Attributes | Description |
| :--- | :--- | :--- |
| **`AOMEXCI.asm`** | `CICS`, `AMODE 31`, `RMODE ANY` | Unified CICS server program invoked via `COMMAREA` (e.g., over `EXCI`). Validates RACF transaction security (`EXEC CICS QUERY SECURITY`), logs incoming requests and caller job metadata (`COMMJOBN`/`COMMPSTN`/`COMMJSTN`) to transient data queue `CSMT`, and dispatches **`CEDA`** (`DFHEDAP`), **`CEMT`** (`DFHEMTA`), **`APPL`** (returns MVS/SMF/CICS system info via `CVT`, `SMCA`, `ASSIGN`, `INQUIRE SYSTEM`), and **`U7SVC`** (CA-7 batch interface). |
| **`AOMCEDA.asm`** | `CICS`, `AMODE 31`, `RMODE ANY` | Dedicated CICS server program that executes batch `CEDA` commands by linking to `DFHEDAP` and writing both Translate (`TR`) and Execute (`EX`) stage diagnostics (`X'15'`-delimited messages) to `CSMT`. |
| **`AOMCEMTA.asm`** | `CICS`, `AMODE 31`, `RMODE ANY` | Dedicated CICS server program that executes batch `CEMT` commands by linking to `DFHEMTA` and writing Translate (`TR`) and Execute (`EX`) stage responses to `CSMT`. |

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
