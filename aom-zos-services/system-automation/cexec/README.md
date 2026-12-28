# `cexec/` (`AOM.LIB.CEXEC`) — Compiled z/OS REXX Object Library

This directory contains the compiled **IBM Compiler for REXX on z/OS** object modules (**`AOM.LIB.CEXEC`**) built from the source execs in [`../exec/`](../exec/) [cite: 18, 26, 0.1.35, 0.1.38].

---

## Build & Runtime Architecture

* **Source-to-Object Pipeline:** Each standalone `.rex` member in `exec/` is pre-processed (resolving `/*%INCLUDE ... */` copybooks such as `AO$EXC`, `AO$TRACE`, `AO$ARG`, and `AO$ERROR`) and compiled via `%§REXXC` (`cntl/REXXC.jcl`) into a `.cexec` object module [cite: 18, 23, 26, 0.1.35, 0.1.38].
* **Why Compile REXX on z/OS:**
  * Eliminates runtime parsing overhead for high-frequency AF/Operator message traps, `RSM` resource check exits (`AOM$CH*`), and TCP/IP server daemons (`AOM$AOB`, `AOM$AOI`, `AOM$HTTP`) [cite: 24, 26, 29, 32, 33, 34].
  * Bundles all `%INCLUDE` copybooks directly into self-contained executable objects [cite: 23, 26].
* **Execution Environment:** Allocated to `//SYSEXEC` in the AF/Operator started task (`AOM`) and batch jobs (`AOMBTCH`), running under the IBM Library for REXX on z/OS (`REXX.SEAGLMD` / `REXX.SEAGLPA`) [cite: 18, 26].

---

## Contents Overview

Unlike `exec/`, **`cexec/` contains only standalone compiled executable members** (include-only copybooks such as `AO$*` and `$$*` templates are embedded at compile time and do not appear as separate `.cexec` objects) [cite: 18, 0.1.37, 0.1.38]:

* **Core `AOM$` Services & Daemons:** `AOM$AA`, `AOM$AFR`, `AOM$AOB`, `AOM$AOBO`, `AOM$AOBT`, `AOM$AOI`, `AOM$AOM`, `AOM$BEEP`, `AOM$CICS`, `AOM$CMD`, `AOM$CUCB`, `AOM$ENV`, `AOM$EXCI`, `AOM$EXEC`, `AOM$HTTC`, `AOM$HTTP`, `AOM$IPL`, `AOM$IPS`, `AOM$LINK`, `AOM$MCF`, `AOM$PBK`, `AOM$PBKO`, `AOM$PURG`, `AOM$RNSM`, `AOM$RS`, `AOM$RSCC`, `AOM$RSM`, `AOM$RSV`, `AOM$RSVT`, `AOM$SD`, `AOM$SMS`, `AOM$SMTP`, `AOM$SNPP`, `AOM$SYS`, `AOM$SYSV`, `AOM$SYSX`, `AOM$TCP`, `AOM$TOD`, `AOM$TSO`, `AOM$VARS`, `AOM$XCF`, `AOM$XOC`, `AOM$XOM` [0.1.38]
* **Interactive (`AOI`) & POVI Modules:** `AOI$ENV`, `AOI$EXEC`, `AOI$NSRV`, `AOMPOVI`, `POVI*` [cite: 18, 0.1.38]
* **RSM Resource Check Exits:** `AOM$CHIN`, `AOM$CHJI`, `AOM$CHMP`, `AOM$CHR3`, `AOM$CHTG`, `AOM$CHVT`, `AOM$CHXS` [0.1.38]
* **Subsystem & Product Automation (`AUTO*`, `MCF$*`, `RX*`, `Z*`):** Compiled handlers for CICS, DB2, JES3, VTAM/NET, TCP/IP, DFSMShsm, OMEGAMON, RACF, CA-7/CA-1/CA-11, BMC, SAP, USS/BPX, and WLM [cite: 18, 0.1.38].

---

## Recompiling (`cntl/REXXC.jcl`)

To rebuild members after editing source files in `exec/`:

```jcl
//IKJEFT01 EXEC PGM=IKJEFT01,DYNAMNBR=50,REGION=384K
//SYSEXEC  DD DSN=REXX.SEAGCMD,DISP=SHR
//         DD DSN=REXX.SFANCMD,DISP=SHR
//         DD DSN=AOM.LIB.EXEC,DISP=SHR
//SYSPRINT DD SYSOUT=*
//SYSTSPRT DD SYSOUT=*
//SYSTSIN  DD *
%§REXXC AOM$AOM
%§REXXC AOM$AOB
/*
```

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
