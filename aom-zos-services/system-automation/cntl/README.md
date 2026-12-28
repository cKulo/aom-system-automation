# z/OS Automated Operations Batch (`AOMBTCH`) & Utility JCL Suite (`jcl/`)

A collection of **z/OS JCL** jobs, automation control scripts (`AOMBTCH` / `AOM$AOBT`), REXX compilation pipelines, and diagnostic data transfer jobs used in an **AF/Operator (`AOM`)** mainframe automation environment.

---

## Repository Contents

### 1. `AOMBTCH` Automation & Control Jobs

| File | Description |
| :--- | :--- |
| **`AOB.jcl`** | Comprehensive test and reference library of `AOMBTCH` (`AOM$AOBT`) automation scripting syntax: conditional `IF LASTCC / MAXCC THEN DO ... END` branching, `WTOR` / `DOM` console handling, `CEMT` / `CEDA` / `U7SVC` commands via `EXCI`, `RSM` / `RCF` CICS region lifecycle control, `CMD` / `TSO` execution, `SAPR2` / `LSOFT` REXX invocations, `MAIL` (SMTP) notifications, and `SMS` alerts. |
| **`AOBCEMT.jcl`** | Targeted `AOMBTCH` job executing CICS `CEMT` commands (`CEMT I FILE(*)`, `CEMT S PROG(LPDHELP) NEW`) across target regions (`T1`, `T5`). |
| **`PPCICS1.jcl`** | Production CICS stop job invoking `AOMBTCH` (`TRACE=TRACE`) with `RSM 'RCF STOP PCICS1'`. |
| **`PPCICS3.jcl`** | Production CICS stop job invoking `AOMBTCH` (`DEBUG=DEBUG`) with `RSM 'RCF STOP PCICS3'`. |
| **`PTCICS4.jcl`** | Test CICS stop job invoking `AOMBTCH` (`DEBUG=DEBUG`) with `RSM 'RCF STOP TCICS4'`. |
| **`STCICS4.jcl`** | Test CICS startup & verification job running `RSM 'RCF START TCICS4'`, checking `APPLID T4`, and conditionally querying spool status (`EXEC LSOFT 'STATUS SPOOL T4'`) when `LASTCC = 0`. |

### 2. REXX Compilation, Diagnostics & Operations Utilities

| File | Description |
| :--- | :--- |
| **`REXXC.jcl`** | Batch TSO (`IKJEFT01`) build job invoking `%§REXXC` across ~320 automation REXX execs in `AOM.LIB.EXEC` (`AOM$*`, `AUTO*`, `MCF$*`, `POVI*`, `RX*`, `Z*`, etc.) to compile the entire automation library. |
| **`TERSE.jcl`** | Diagnostic dump preparation job using `TRSMAIN` (`PARM=PACK`) to terse an SVC dump (`OS.SY5.DMP00008`), `RKOGMSXX` trace dataset, and `SYSLOG` into `.TRS` datasets. |
| **`FTP.jcl`** | Diagnostic upload job transferring ASCII logs (`CON2`, `AOJ2`) and binary tersed SVC/console dumps (`*.TRS`) to `ftp.candle.com` (`incoming/upload5`) for vendor support (`SR1-19167612` / `SR1-14953206`). |
| **`OPLOGV.jcl`** | JCL symbolic parameter include (`// SET CURRENT=2009352`) setting the active Julian date for operations log processing. |

---

## Key `AOMBTCH` Scripting Capabilities Demonstrated

* **CICS & Scheduler Integration (`EXCI`):** Dispatches `CEMT`, `CEDA`, `APPL`, and CA-7 (`U7SVC`) commands across single or wildcarded CICS regions (`APPLID(p2 p3 p4 p10)` / `SET APPLID=*`).
* **Resource & System Control (`RSM` / `CMD` / `TSO`):** Starts, stops, and checks CICS regions via `RCF`, issues MVS/JES/DB2/DFHSM operator commands (`CMD`), and runs TSO commands (`gqscan`, `LU`, `LISTB`).
* **Flow Control & Error Handling:** Supports `SET MAXCC`, `RESETRC`, `LASTCC` evaluation, `WTOR` with timeout/default replies, and `DOM` message deletion.
* **Alerting (`MAIL` & `SMS`):** Sends multi-line SMTP emails with dynamic automation variables (`&AOMATNUM`, `&JOBNAME`, `&AOSYSID`) and dispatches SMS alerts to on-call teams (`ONCALL-MVS`).

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
