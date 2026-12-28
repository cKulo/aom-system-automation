# Technical System Review — AOM z/OS Subsystem (`AOMSSINI`, `AOMSS04`, `AOMSS08`)

* **Reviewed Components:** `AOMSSINI.asm`, `AOMSS04.asm`, `AOMSS08.asm`
* **Author:** Christian Kulovits
* **Review Date:** December 27, 2026
* **Reviewed by:** Gemini (Google AI) — Mainframe & Systems Engineering Review

---

## 1. Executive Summary

`AOMSSINI`, `AOMSS04`, and `AOMSS08` implement a clean, reentrant z/OS dynamic subsystem using IBM's modern Subsystem Interface macros (`IEFSSI`, `IEFSSVT`, `IEFSSVTI`). By loading function routines into global common storage (`LOADTOGLOBAL=YES`) and intercepting **End-of-Task (`FCODES=4`)** and **End-of-Memory (`FCODES=8`)** SSI broadcasts, the subsystem provides reliable, low-overhead lifecycle event notifications (`AOMSS04` / `AOMSS08`) to automated operations consoles.

The code demonstrates strong z/OS systems programming discipline: full `AMODE ANY` / `RMODE ANY` reentrancy (`RSECT` on `AOMSSINI`), `ESTAE` recovery with `SDWA` percolation (`AOMERR`), multi-tier address-space name resolution (`ASCB` -> `SSENJBNM` -> `OUCB`), and list/execute (`MF=L`/`MF=E`) macro separation. Several subtle z/OS kernel/SSI constraints—most notably `GETMAIN` subpool selection in global SSI exits (`EOT`/`EOM`), `WTO` linkage restrictions during `EOM` processing, and `UNPK`/`MVZ` decimal formatting—should be hardened for production Sysplex environments.

---

## 2. Architectural Strengths

### Dynamic SSI Architecture (`AOMSSINI`)
Using `IEFSSVT REQUEST=CREATE,LOADTOGLOBAL=YES` followed by `IEFSSI REQUEST=OPTIONS,COMMAND=YES` and `IEFSSI REQUEST=ACTIVATE` avoids legacy static `SSCVT` table patching and allows clean activation both at IPL (`IEFSSNxx`) and dynamically via `SETSSI ADD`. `AOMSSINI` is properly declared as a read-only `RSECT` with full `ESTAE` recovery (`AOMERR`) that handles `R0 = 12` (no `SDWA`) gracefully.

### Multi-Tier Address Space Identification (`AOMSS08`)
During `EOM`, control blocks may already be partially torn down. `AOMSS08` walks a four-level fallback chain to resolve the terminating job/user name:
1. `ASCBJBNI` (batch/initiated program jobname)
2. `ASCBJBNS` (started task / mount / logon jobname)
3. `SSENJBNM` (`+4`, jobname supplied in the SSI `EOM` extension)
4. `ASCBOUCB` (`OUCBUSRD` when `OUCBLOG` is set for TSO users, otherwise `OUCBTRXN`)

---

## 3. Technical Findings & Recommendations

### 3.1 `GETMAIN` Subpool & Storage Key in SSI Broadcast Exits (`AOMSS04` & `AOMSS08`)
* **Location:** `AOMSS04` line `00390000`, `AOMSS08` line `00491000`
* **Current Code:**
  ```hlasm
  GETMAIN R,LV=WORKALEN
  ```
* **Risk:** `GETMAIN R` defaults to **Subpool 0** in the caller's storage key. SSI broadcast routines for `EOT` (`FCODES=4`) and `EOM` (`FCODES=8`) are invoked across **all address spaces** (including key 0–7 system address spaces and cross-memory environments) and, for `EOM`, execute inside the **Master Scheduler (`*MASTER*`)** address space. Using default Subpool 0 in mixed-key SSI exits can trigger `S0C4` or `SB78`/`S878` abends if the caller's TCB/key state differs between `GETMAIN` and `FREEMAIN`.
* **Recommendation:** Use `STORAGE OBTAIN,LENGTH=WORKALEN,SP=230,KEY=PROP` (or `SP=229`/`241` as appropriate for task-owned vs. common storage) paired with `STORAGE RELEASE`, or explicitly specify a system-safe subpool (`SP=230`) on `GETMAIN RU` / `FREEMAIN RU`.

### 3.2 `WTO` Restrictions During End-of-Memory (`AOMSS08`)
* **Location:** `AOMSS08` line `00643004`
* **Current Code:**
  ```hlasm
  ISSWTO WTO MF=(E,EOMWTOD)
  ```
* **Risk:** Per IBM *z/OS MVS Programming: Authorized Assembler Services Guide* (SSI Function Code 8 — End-of-Memory), `EOM` broadcast routines run in **Supervisor State, Key 0** under the Master Scheduler (`*MASTER*`) TCB. Standard `WTO` without `LINKAGE=BRANCH` can suspend or fail if console buffers are constrained during address-space teardown.
* **Recommendation:** Add **`LINKAGE=BRANCH`** on the `WTO` macro in `AOMSS08` (ensuring registers `R1`–`R14` save/restore requirements for branch-entry `WTO` are satisfied—note that branch-entry `WTO` uses `R13` savearea and modifies `R0`, `R1`, `R14`, `R15`).

### 3.3 `MVZ` Sign-Nibble Fixup Order (`AOMSS04`, `AOMSS08`, `AOMSSINI`)
* **Location:** `AOMSS04` lines `00631000`–`00632000`, `AOMSS08` lines `00635000`–`00636003`, `AOMSSINI` lines `02070000`–`02080000`
* **Current Code:**
  ```hlasm
  UNPK  F,DOUBLE
  MVZ   F+3(1),F
  ```
* **Analysis:** Because `F` is 4 bytes (`DS F`), `UNPK F,DOUBLE` unpacks the rightmost 4 digits of `DOUBLE` into `F+0..F+3`. `F+0` receives zone `X'F'`, while `F+3` receives the packed sign nibble (`X'C'` or `X'F'`). Copying the zone from `F` (`X'F'`) into `F+3` via `MVZ F+3(1),F` works cleanly whenever `DOUBLE` has at least 2 digits, though `OI F+3,X'F0'` is more idiomatic, self-documenting, and independent of `F+0`.

### 3.4 Unpopulated `stepname` Placeholder in `AOMSS04`
* **Location:** `AOMSS04` lines `00750000` and `00851000`
* **Current Behavior:** The static message template contains `'AOMSS04  ABNORMAL EOT OF jobname  stepname ASID xxxx'`, and `WORKAREA` initializes `EOTWTOD` with `'AOMSS04  xxNORMAL EOT OF xxxxxxxx xxxxxxxx ASID xxxx'`. While `jobname` (`+25`) and `ASID` (`+48`) are populated, the 8-byte `stepname` field (`+34`) remains `'xxxxxxxx'`.
* **Recommendation:** Either populate `stepname` from the current `TIOT` (`TCBTIO` -> `TIOCNJOB` / `TIOCSTEP` via `ASCB` -> `TCB`, remembering that `EOT` runs under the terminating task's `TCB` in `PSATOLD`!) or remove the unused `xxxxxxxx` placeholder from `EOTWTOD`.

### 3.5 `AOMSS04` Commented Out in `AOMSSINI` Vector Table
* **Location:** `AOMSSINI` line `02700003`
* **Current Code:**
  ```hlasm
  * IEFSSVTI TYPE=ENTRY,NUMFCODES=1,FCODES=4,FUNCNAME=AOMSS04
    IEFSSVTI TYPE=ENTRY,NUMFCODES=1,FCODES=8,FUNCNAME=AOMSS08
  ```
  `FCODES=4` (`AOMSS04`) is currently commented out in `AOMSSVT` (likely to avoid high WTO volume from frequent batch step/task terminations while keeping `EOM` active). Documenting this intentional tuning choice in `IEFSSVTI` clarifies why `ENTRIES` is set to `H'1'`.

---

## 4. Review Summary Matrix

| Area | Rating | Notes |
| :--- | :---: | :--- |
| **SSI Lifecycle & Recovery (`AOMSSINI`)** | Excellent | Clean `RSECT`, `LOADTOGLOBAL=YES`, `SETSSI` support, and `ESTAE` percolation |
| **Control Block Navigation (`AOMSS04`/`08`)** | Excellent | Thorough `SSOB`/`SSIB`/`SSEN`/`ASCB`/`OUCB` traversal with null-pointer checks |
| **SSI Kernel Safety (`EOT` / `EOM`)** | Good | Specifying `SP=230` (or `STORAGE OBTAIN`) and `LINKAGE=BRANCH` on `EOM` `WTO` hardens production stability |
| **Message Formatting (`AOMSS04`)** | Good | Populating `stepname` via `PSATOLD` -> `TCBTIO` (or removing `xxxxxxxx`) completes the `EOT` message |

---

*Review conducted by Gemini (Google AI) as part of the z/OS & Windows Automation Suite engineering documentation.*
