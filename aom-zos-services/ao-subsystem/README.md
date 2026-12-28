# AOM z/OS Subsystem (`AOMSSINI`, `AOMSS04`, `AOMSS08`)

The **AOM Subsystem** is a native **z/OS High Level Assembler (HLASM)** Subsystem Interface (`SSI`) implementation that hooks into **z/OS End-of-Task (`EOT`)** and **End-of-Memory (`EOM`)** system broadcasts to emit structured operator console messages (`WTO`) for downstream automation trapping.

Built using modern dynamic SSI services (`IEFSSI` and `IEFSSVT` with `LOADTOGLOBAL=YES`), the subsystem can be defined statically via `PARMLIB(IEFSSNxx)` at IPL or added dynamically at runtime via the `SETSSI ADD` operator command without requiring an IPL.

---

## Module Overview

| Module | Attributes | SSI Function Code | Description |
| :--- | :--- | :---: | :--- |
| **`AOMSSINI`** | `RSECT`, `AMODE ANY`, `RMODE ANY`, `RENT` | *(Init Routine)* | Establishes `ESTAE` recovery (`AOMERR`), builds the global Subsystem Vector Table via `IEFSSVT REQUEST=CREATE,LOADTOGLOBAL=YES`, enables `SETSSI` command support (`IEFSSI REQUEST=OPTIONS`), and activates the subsystem (`IEFSSI REQUEST=ACTIVATE`). |
| **`AOMSS04`** | `CSECT`, `AMODE ANY`, `RMODE ANY`, `RENT` | **`4`** (`SSOBEOT`) | Listens to SSI **End-of-Task (`EOT`)** broadcasts (`IEFSSOB (ET)`), inspects `SSETFLAG` (`SSETYPE` abnormal vs. normal termination), resolves the job/STC name from `ASCBJBNI`/`ASCBJBNS`, formats the decimal ASID, and issues message `AOMSS04`. |
| **`AOMSS08`** | `CSECT`, `AMODE ANY`, `RMODE ANY`, `RENT` | **`8`** (`SSOBEOM`) | Listens to SSI **End-of-Memory (`EOM`)** broadcasts (`IEFSSOB (EN)`), resolves the terminating address space name across `ASCBJBNI`, `ASCBJBNS`, `SSENJBNM`, and `OUCB` (`OUCBUSRD` for TSO users vs. `OUCBTRXN` for initiated/transaction work), and issues message `AOMSS08`. |

---

## Emitted Console Messages (`ROUTCDE=(2)`)

* **`AOMSS04`**:
  ```text
  AOMSS04  ABNORMAL EOT OF <jobname> <stepname> ASID <nnnn>
  AOMSS04    NORMAL EOT OF <jobname> <stepname> ASID <nnnn>
  ```
* **`AOMSS08`**:
  ```text
  AOMSS08  ABNORMAL EOM OF <jobname> ASID <nnnn>
  AOMSS08    NORMAL EOM OF <jobname> ASID <nnnn>
  ```

---

## Installation & Dynamic Activation

### 1. Assembly & Link-Edit Requirements
* **Libraries:** All three modules must reside in an **APF-authorized** library in the system `LINKLST` (or `LPALST`) accessible during subsystem initialization.
* **Link-Edit Attributes:** `RENT`, `REUS`, `AC=1` (for `AOMSSINI`), `AMODE(31)`, `RMODE(ANY)`.
* **Macro Libraries:** `SYS1.MACLIB` and `SYS1.MODGEN`.

### 2. Static Definition (`SYS1.PARMLIB(IEFSSNxx)`)
```text
SUBSYS SUBNAME(AOM) INITRTN(AOMSSINI)
```

### 3. Dynamic Definition (Operator Command)
```text
SETSSI ADD,SUBNAME=AOM,INITRTN=AOMSSINI
```

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, SSI, System Automation)  
Vienna, Austria
