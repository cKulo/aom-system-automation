# AUTODST — Automated z/OS Daylight Saving Time (DST / ST) Transition Manager (`AUTODST.exec`)

**`AUTODST.exec`** is an enterprise **z/OS System Automation (REXX)** orchestrator originally engineered in **1998** (refined through **2009**) to automate the spring (**CET → CEST**) and autumn (**CEST → CET**) Daylight Saving Time transitions across a multi-LPAR **z/OS Sysplex**.

Because subsystems such as **CICS**, **CA-7**, **OMEGAMON**, and **DB2** are sensitive to backward or forward clock jumps—especially the repeated `02:00–03:00` hour during the October fallback—`AUTODST` coordinates operator warnings, multi-stage graceful shutdowns, real-time trapping of IBM's `IEA271I` Sysplex Timer offset-change message, clock synchronization (`MODIFY ...,TIME RESET` / `CEMT PERFORM RESET`), and safe post-transition restarts.

---

## End-to-End Transition Timeline

### 1. Initialization (`START`)
* Calculates the exact **last Sunday of March** (`ST2DST`) and **last Sunday of October** (`DST2ST`) using `GetLastSundayOfMonth`, rolling automatically into the next calendar year if `START` runs after the October transition.
* Stores timezone definitions (`CET UTC+01:00` / `CEST UTC+02:00`), transition dates, and LPAR-specific managed resource lists (`AOSYSID` = `SY1`, `SY2`, `SY3`, `SY5`) in system-wide shared variables (`SHARVPUT`).
* Arms Time-of-Day (`TOD`) traps for operator advance notices (`INFO DST` / `INFO ST`), transition orchestration (`PREPARE DST` / `PREPARE ST`), and the hardware/Sysplex Timer `WTO` trap for **`IEA271I ETR TIME OFFSET CHANGES HAVE OCCURRED*`**.

### 2. Three-Stage Pre-Transition Shutdown (`PREPARE DST` / `PREPARE ST`)
On transition night, `AUTODST` executes a staged shutdown of time-sensitive resources (`RSM` managed resources and `STC` started tasks):

| Stage | Time (Local) | Automated Action |
| :---: | :---: | :--- |
| **Stage 1** | `01:00`–`01:40` (every 10m) | Queries live status (`RxASCB` / `RCF STATUS`) and issues non-disruptive operator warning messages (`DESC=(2,11,12)`). |
| **Stage 2** | `01:45` | Issues graceful stop commands (`RCF STOP <resource>`) for managed `RSM` resources. |
| **Stage 3** | `01:55` & `01:58` | Force-stops remaining `RSM` resources (`RCF STOP <resource> CANCEL`) and cancels active `STC`s (`ZCANCEL`) before the clock change occurs. |

### 3. Hardware Offset Detection (`IEA271I`) & Post-Transition Recovery
* **`IEA271I` Trap Handler:** Immediately upon z/OS issuing `IEA271I`, `AUTODST` broadcasts `MODIFY <stepname>,TIME RESET` across active OMEGAMON monitors (`CMS`, `OCCUA`, `OC5`, `OM*`, `ON*`, `OS`, `O2*`, `OVW`, `AOMPOVI`) and `CEMT PERFORM RESET` across all active CICS regions (`ECICS*`, `PCICS*`, `TCICS*`).
* **Spring Forward (`SET DST`):** Verifies status (`CHECK DST` at `03:01`), restarts all `DST`-flagged `RSM` resources (`RCF START`), and re-arms `START` for the October cycle.
* **Autumn Fallback (`SET ST` → `PASSED ST`):** Holds `ST`-only resources during the duplicate `02:00–03:00` hour (`Note: Listed Tasks may not be started before 03:00:00 ST`), waits until `03:01 ST` (`PASSED ST`) to safely start `ST` resources, deletes obsolete operator action messages (`DOM`), and re-arms `START` for the following spring.

---

## Operator Commands

```text
%AUTODST <activity> [options]
```

| Command | Description |
| :--- | :--- |
| `START` | Initialize CET/CEST variables, register LPAR resources, and arm all `TOD` and `WTO` traps |
| `STATUS` | Display active CVT timezone offset (`CVT + 304`), transition dates, and armed `AUTODST*` traps |
| `INFO DST` / `INFO ST` | Emit Sysplex Timer offset-change guidance message to the master console |
| `DOM` | Delete the last highlighted action message (`DESC=(2,11,12)`) issued by `AUTODST` |
| `STOP` | Delete all `AUTODST*` traps and clean up `SHARV` shared variables |

---

## Dependencies

* **z/OS System Automation / NetView / AF/OPER (`AOM`):** `TRAP`, `OPER`, `ZINFO`, `ZCANCEL`, `DOM`, `WAIT`, `REDIRECT`, `AFSHOW`, `GLBVGET`, `SYSVGET`, `SHARVGET`/`SHARVPUT`/`SHARVDEL`
* **External HLASM Function:** `RxASCB` (queries active address spaces, jobnames, stepnames, procsteps, and ASIDs directly from `ASCB` chains)
* **Standard AOM Includes:** `AO$EXC`, `AO$TRACE`, `AO$ARG`, `AO$HELP`, `AO$EVENT`, `AO$INFO`, `AO$ERROR`

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, REXX, Sysplex Automation)  
Vienna, Austria
