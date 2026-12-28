# AO/Purger — Automated JES3 Spool Queue Maintenance (`AOM_PURG`)

**AO/Purger** is a z/OS TSO/E REXX automation utility written in **2006** as part of the **Automated Operation Methods (`AOM`)** suite to manage, requeue, archive, and purge jobs and started tasks (STCs) residing in the **IBM JES3 spool data set**.

Using an extended MCS console (`CONSOLE` / `GETMSG`), dynamic TIOT DD discovery (`RxTIOT`), and column-oriented control decks, AO/Purger automates age-based spool cleanup and output routing (e.g., to CA Dispatch) with full simulation mode support.

---

## Key Features

* **Dynamic Control Deck Discovery (`RxTIOT("PURGE*")`):** Automatically locates all allocated `//PURGE...` DD statements in the job step's Task Input/Output Table (TIOT) and processes each control deck sequentially.
* **Extended MCS Console Automation:** Activates a dedicated TSO console (`CONSOLE ACTIVATE NAME(PURGER)`), issues JES3 inquiry commands (`*I,U,...`), correlates solicited responses via Console ID (`mdbccnid`) and CART tokens, and parses `IAT8131` / `IAT8119` / `IAT8121` messages.
* **Flexible Rule & Default Inheritance Engine:**
  * Supports exact job names and wildcard prefixes (`TSO*`, `AFPOVI*`).
  * Converts JES3 age thresholds (`nnD,nnH`) into total hours (`dh2h`) for exact comparison against `AGE=(...)` reported by JES3.
  * Allows standalone default lines (blank job name) to supply inherited age thresholds and JES3 modify commands (`*F,J=...`) for subsequent job rules.
  * Substitutes `JobNum` dynamically into target operator commands.
* **Safe Dry-Run Mode (`SIMULATE`):** Validates control decks, executes JES3 inquiry commands, and logs every planned `*F` modify/cancel command (`>>> CONSOLE SYSCMD(...)`) without altering the spool.
* **MDB Diagnostics (`SHOWMDB`):** Optional dump of Message Descriptor Block (`MDB`) fields (`MDBgmid`, `MDBgsyid`, `MDBccnid`, `MDBccart`, etc.) for troubleshooting console message routing.

---

## Runtime Parameters

Pass parameters via `PARM='%PURGER [options]'` on `IKJEFT01`:

| Parameter | Default | Description |
| :--- | :---: | :--- |
| `LOGO` / `NOLOGO` | `LOGO` | Display or suppress copyright and version banner |
| `SIMULATE` / `NOSIMULATE` | `NOSIMULATE` | Dry-run mode: run inquiry commands only and log planned actions |
| `DEBUG` / `NODEBUG` | `NODEBUG` | Enable (`TRACE I`) or disable (`TRACE O`) REXX instruction tracing |
| `SHOWMDB` / `NOSHOWMDB` | `NOSHOWMDB` | Display `GETMSG` Message Descriptor Block (`MDB`) diagnostics |

*(Abbreviations are supported according to standard REXX `ABBREV` rules.)*

---

## Control Deck Syntax

Each `//PURGE...` DD statement defines a control deck with three sections in strict order. Lines starting with `*` in column 1 and blank lines are ignored:

```text
Col 1     Col 10  Col 18

|         |       |
                  '<JES3 Inquiry Command>'          (1. Inquiry Command)
          nnD,nnH '<Default JES3 Command>'          (2. Optional Defaults)
JOBNAME*  nnD,nnH '<JES3 Command with 'JobNum'>'    (   Job Rules)
                  '<Final JES3 Age Command>'        (3. Optional Catch-All Age Command)
```

1. **Inquiry Command (first active line):** Blank columns 1–17; column 18+ contains the quoted JES3 inquiry command (e.g., `'*I,U,Q=HOLD,N=2,CL=S,J=?,AGE=?'`).
2. **Job Rules (one or more lines):**
   * **Columns 1–8:** Exact job/STC name or prefix ending with `*` (leave blank to set default `age` and/or `cmd` for following lines).
   * **Columns 10–16:** Minimum age threshold in `nnD,nnH` format (e.g., `3D,0H`).
   * **Columns 18–71:** Quoted REXX expression yielding the JES3 command, referencing `JobNum` outside quotes (e.g., `'*F,J='JobNum',C'`).
3. **Age Command (last line, optional):** Blank columns 1–17; column 18+ contains a global catch-all JES3 age command executed after individual job rules complete.

---

## Sample JCL

```jcl
//AOPURGE  JOB ,'Kulovits',CLASS=A,MSGCLASS=X
//STC      EXEC PGM=IKJEFT01,DYNAMNBR=300,REGION=8M,
//         PARM='%PURGER SIMULATE'
//SYSPROC  DD DISP=SHR,DSN=AOM.LIB.CEXEC
//         DD DISP=SHR,DSN=AOM.LIB.IEXEC
//         DD DISP=SHR,DSN=AOM.LIB.EXEC
//PURGESTC DD *,DLM=\$\$
               '*I,U,Q=HOLD,N=2,CL=S,J=?,AGE=?'
* STCs to be deleted immediately when specified age is reached
         0D,0H '*F,J='JobNum',C'
BPXAS
COPYDUMP 1D,0H
D
* STCs to be archived to CA/Dispatch after 3-4 days
         3D,0H '*F,U,Q=HOLD,J='JobNum',NQ=WTR,NCL=X'
AFPOVI*  4D,0H
TSO*
* Purge all remaining STCs in HOLD queue older than 5 days
               '*F,U,Q=HOLD,CL=S,AGE=5D,CANCEL,N=ALL'
\$\$
//SYSTSIN  DD DUMMY
//SYSTSPRT DD SYSOUT=*
//
```

---

## Dependencies & Environment

* **Platform:** IBM z/OS with **JES3** (`IAT8131`, `IAT8119`, `IAT8121` console messages)
* **External Function:** `RxTIOT` (AOM HLASM REXX function package for querying allocated DD names in the TIOT)
* **Preprocessor Includes:** `AO$EXC` (standard AOM REXX prologue) and `AO$ERROR` (standard AOM error handler)
* **Security Requirements:** TSO/E `CONSOLE` authority and RACF `OPERCMDS` permissions for JES3 `*I` inquiry and `*F` modify/cancel commands

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, REXX, System Automation)  
Vienna, Austria
