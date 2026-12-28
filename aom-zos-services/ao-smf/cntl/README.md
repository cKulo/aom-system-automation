# CNTL — z/OS JCL Procedures, Skeleton Templates & Scheduler Integration

This directory contains the **JCL procedures (`PROC`)**, **orchestrator batch jobs**, **skeleton JCL templates (`JCLIN`)**, and **generated production job samples** for the **SMF Dump & Automated Data Set Selection Suite (`SMFU1`, `SMFU2`, `SMFU3`, `EDSS`)**.

---

## End-to-End Job & Scheduler Flow

```text
+-----------------------------------------------------------------------+

| 1. SMF Dump Started Task (SMFDUMP.jcl)                                |
|    SYS1.MANx ---> IFASMFDP (USER2=SMFU2, USER3=SMFU3)                 |
|                   Writes enriched GDG generation SMF.<sid>.SMFDUMP(+1)|
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+

| 2. Daily Orchestrator Job (SASMFA1.jcl)                               |
|    - Step S1 (IKJEFT01): Executes %EDSS against CONTROL & JCLIN       |
|                          Generates daily consolidation JCL (SASMFA2)  |
|    - Step S2 (LIBRPROG): Checks generated JCL into CA-Librarian       |
|                          (UCC7.JCL.LIBRARY)                           |
|    - Step S3 (U7SVC):    Demands SASMFA2 in CA-7 workload scheduler   |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+

| 3. Generated Consolidation & TDS Load Job (SASMFA2.jcl)               |
|    - Step S1 (IFASMFDP): Concatenates exact DUMPIN GDG generations    |
|                          Strips old headers (SMFU1) & writes daily    |
|                          tape archive SMF.<sid>.SMFDUMP.D<yyyyddd>    |
|    - Step LOGSMF (TDS):  Loads daily SMF data into DB2 via %DRLELDML  |
+-----------------------------------------------------------------------+
```

---

## Directory Contents

### 1. Procedures & Orchestrator Jobs

| File | Type | Description |
| :--- | :---: | :--- |
| **`ASMSMFEX.jcl`** | Build / Link-Edit | Assembles (`ASMA90`) and link-edits (`IEWL`) `SMFU1`, `SMFU2`, and `SMFU3` as reentrant load modules (`RENT,REUS`) with their required addressing modes (`AMODE=ANY` for `SMFU2`; `AMODE=24` for `SMFU1` and `SMFU3`). |
| **`SMFDUMP.jcl`** | Started Task (`PROC`) | Invoked via `S SMFDUMP,MAN=SYS1.MANx,SID=<sid>`. Dumps active SMF MAN datasets to DASD (`SMF.&SID..SMFDUMP(+1)`) using `IFASMFDP` with `USER2(SMFU2)` and `USER3(SMFU3)`. Includes a conditional `IEFBR14` rollback step (`COND=(4,GE,STEP1)`) to delete the empty `+1` GDG generation if `IFASMFDP` fails. |
| **`SASMFA1.jcl`** | Production Orchestrator | Three-step automation job: **(1)** runs `%EDSS` (`IKJEFT01`) using `SASMFA2J` as skeleton `JCLIN` and writes output to `SMF.LIB.CNTL(SASMFA2)`; **(2)** updates `UCC7.JCL.LIBRARY` via **CA-Librarian** (`LIBRPROG` `-SEL SASMFA2,MDCO` / `-REP ALL`); **(3)** triggers execution in **CA-7** (`U7SVC` `DEMAND,JOB=SASMFA2`). |
| **`SASMFA.jcl`** | Direct `INTRDR` Variant | Single-step variant of `SASMFA1` that invokes `%EDSS` with `DATE(AUTO)` and submits the generated daily job directly into the JES internal reader (`//INTRDR DD SYSOUT=(A,INTRDR)`). |
| **`SASMF.jcl`** | Historical Backfill | Multi-day recovery job invoking `%EDSS` across 31 consecutive Julian dates (`2000176`–`2000207`) with an inline `JCLIN` template to rebuild historical daily SMF archives via `INTRDR`. |

---

### 2. Skeleton JCL Templates (`JCLIN`)

| File | Target Output | Description |
| :--- | :--- | :--- |
| **`SASMFA2J.jcl`** | Daily Tape Archive | Skeleton `JCLIN` template used by `SASMFA1`. Expands `%SID`, `%SSID`, `%DAILY`, `%TYPRUN`, `%NOTIFY`, `%SDATE`, `%EDATE`, and `//*DUMPIN` to consolidate intraday DASD generations (`SMFU1`, `SMFU2`, `SMFU3`) onto 3490 tape (`SMF.%SID..SMFDUMP.%DAILY.`) under WLM scheduling environment `SCHENV=BATCHPROD`. |
| **`SASMFA2P.jcl`** | Daily Archive + TDS | Extended skeleton template adding optional monthly accumulation (`//ACCUM`) and an in-stream `LDMLOG` procedure (`%DRLELDML SYSTEM=DSNA SYSPREFIX=DRLSYS LOGTYPE=SMF`) to ingest the consolidated daily SMF dump directly into **IBM Tivoli Decision Support (TDS)** DB2 tables. |

---

### 3. Generated Production Samples

| File | Date / System | Description |
| :--- | :---: | :--- |
| **`SASMFA2.jcl`** | `2003-10-20` (`IPO1`) | Real `EDSS`-generated job for Julian day `2003293`, showing resolved header variables and concatenated `DUMPIN` generations (`G7484V00`, `G7485V00`) with exact `SMF DATA RANGE` annotations. |
| **`SASMFA2M.jcl`** | `1998-04-22` (`IPO1`) | Historical 1998 production job (`1998112`) concatenating 9 intraday SMF dump generations (`G2600V00`–`G2608V00`) covering `00:00:00` through `24:00:00` with zero gaps. |

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, REXX, JCL, SMF & Workload Automation)  
Vienna, Austria
