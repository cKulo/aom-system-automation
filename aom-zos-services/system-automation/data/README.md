# `data/` (`AOM.LIB.DATA`) — AO/Batch Control Members & Configuration Tables

This directory contains the PDS members of **`AOM.LIB.DATA`** used as `SYSIN` automation scripts and `SYSPARM` lookup tables by **`AO/Batch` (`AOMBTCH` / `AOM$AOB`)** [cite: 21, 26, 0.1.36].

---

## Naming Conventions

* **`<ID>$S.data` / `<ID>$P.data`:** Automated **Startup (`$S`)** and **Shutdown/Stop (`$P`)** control scripts for CICS regions and system tasks (e.g., `T1`, `T2`, `T4`, `T5`, `P5`, `OMHIST`) [0.1.36].
* **`.data` extension:** Exported z/OS PDS members from `AOM.LIB.DATA` passed via `//SYSIN DD DSN=AOM.LIB.DATA(<member>),DISP=SHR` or `//SYSPARM` [cite: 21, 26, 0.1.36].

---

## Member Inventory

### 1. Configuration & Lookup Tables (`SYSPARM`)

| Member | Purpose | Description |
| :--- | :--- | :--- |
| **`CICSIDS.data`** | `SYSPARM` Mapping Table | Maps short-form CICS identifiers (e.g., `T1`, `T2`, `T4`, `T5`, `P5`) to their full VTAM/CICS Application IDs (`CICST1`, `CICST2`, `CICST4`, `CICST5`, `CICSP5`) for `APPLID` and `EXCI` commands [cite: 26, 0.1.36]. |

### 2. CICS Region Lifecycle Scripts (`SYSIN`)

| Member | Target Region | Description |
| :--- | :--- | :--- |
| **`P5$S.data`** / **`P5$P.data`** | Production `CICSP5` | Standard startup (`$S`) and shutdown (`$P`) control sequences for production CICS region `CICSP5` [0.1.36]. |
| **`P5$S4BTC.data`** | Production `CICSP5` | Batch-window startup variant for `CICSP5` [0.1.36]. |
| **`P5$PTEST.data`** | Production `CICSP5` | Test/dry-run shutdown script for `CICSP5` [0.1.36]. |
| **`SPCICS9.data`** | Production `CICSP9` | Shutdown/stop control member for `CICSP9` [0.1.36]. |
| **`T1$S.data`** / **`T1$P.data`** | Test `CICST1` | Startup and shutdown automation scripts for test CICS region `CICST1` [0.1.36]. |
| **`T2$S.data`** / **`T2$P.data`** | Test `CICST2` | Startup and shutdown automation scripts for test CICS region `CICST2` [0.1.36]. |
| **`T4$S.data`** / **`T4$P.data`** | Test `CICST4` | Startup and shutdown automation scripts for test CICS region `CICST4` [cite: 21, 0.1.36]. |
| **`T5$S.data`** / **`T5$P.data`** | Test `CICST5` | Startup and shutdown automation scripts for test CICS region `CICST5` [0.1.36]. |

### 3. Subsystem, Monitoring & Housekeeping Scripts (`SYSIN`)

| Member | Target / Function | Description |
| :--- | :--- | :--- |
| **`OMHIST$S.data`** / **`OMHIST$P.data`** | OMEGAMON Historical Collector | Startup and shutdown control scripts for the OMEGAMON historical data collector task (`OMHIST`) [0.1.36]. |
| **`CADSRDJ.data`** | CA-Dispatch / CADS | Automation control member for CA-Dispatch (`CADS`) operations [0.1.36]. |
| **`PURGEJOB.data`**<br>**`PURGEN1.data`**<br>**`PURGESTC.data`** | JES Spool / Queue Housekeeping | `AO/Batch` scripts for purging completed batch jobs, network/node output (`N1`), and started tasks (`STC`) [0.1.36]. |
| **`HELLO.data`** | Verification / Sample | Minimal `AO/Batch` smoke-test script (`WTO` / connectivity check) [0.1.36]. |

---

## Usage in Batch JCL

```jcl
//AOM      EXEC AOMBTCH
//SYSPARM  DD DSN=AOM.LIB.DATA(CICSIDS),DISP=SHR
//SYSIN    DD DSN=AOM.LIB.DATA(T4$S),DISP=SHR
```

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
