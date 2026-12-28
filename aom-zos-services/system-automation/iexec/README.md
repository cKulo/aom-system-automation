# `iexec/` (`AOM.LIB.IEXEC`) — Pre-Processed / Expanded REXX Exec Library

This directory contains the pre-processed, self-contained **z/OS TSO/E REXX** source library (**`AOM.LIB.IEXEC`**) generated from the modular source files in [`../exec/`](../exec/) (`AOM.LIB.EXEC`) [cite: 18, 0.1.35, 0.1.39].

---

## Role in the Build & Execution Pipeline

In the **IBM Compiler for REXX on z/OS** workflow (`%§REXXC` / [`../cntl/REXXC.jcl`](../cntl/REXXC.jcl)), every REXX exec goes through three representations [cite: 18, 0.1.35, 0.1.38, 0.1.39]:

```text
  exec/ (AOM.LIB.EXEC)        Modular REXX sources with /*%INCLUDE AO$* */ directives
           |
           v  (Pre-processor / INCLUDE expansion)
  iexec/ (AOM.LIB.IEXEC)      Expanded, self-contained REXX sources (IEXEC output)
           |
           v  (IBM REXX Compiler)
  cexec/ (AOM.LIB.CEXEC)      Compiled REXX object modules (CEXEC output)
```

* **Why `iexec/` Exists:**
  * **Expanded Source (`IEXEC` Compiler Option):** Contains the full REXX source code *after* all `/*%INCLUDE ... */` copybooks (`AO$EXC`, `AO$TRACE`, `AO$ARG`, `AO$HELP`, `AO$INFO`, `AO$SOCK`, `AO$ERROR`, etc.) have been resolved inline [cite: 18, 23, 26, 0.1.37, 0.1.39].
  * **Interpreted Fallback & Debugging:** Because all external `%INCLUDE` dependencies are already expanded, members in `AOM.LIB.IEXEC` can be executed directly by the standard TSO/E REXX interpreter (without the REXX runtime library) or inspected line-by-line against compiler line numbers in `list/` (`AOM.LIB.LIST`) [0.1.35, 0.1.39].

---

## Contents Overview

`iexec/` mirrors the executable member set of [`../cexec/`](../cexec/) (excluding include-only copybooks such as `AO$*` and `$$*` templates, which have been expanded into the calling modules) [cite: 18, 0.1.38, 0.1.39]:

* **Core `AOM$` Services & Daemons:** `AOM$AA`, `AOM$AFR`, `AOM$AOB`, `AOM$AOBO`, `AOM$AOBT`, `AOM$AOI`, `AOM$AOM`, `AOM$BEEP`, `AOM$CICS`, `AOM$CMD`, `AOM$CUCB`, `AOM$ENV`, `AOM$EXCI`, `AOM$EXEC`, `AOM$HTTC`, `AOM$HTTP`, `AOM$IPL`, `AOM$IPS`, `AOM$LINK`, `AOM$MCF`, `AOM$PBK`, `AOM$PBKO`, `AOM$PURG`, `AOM$RNSM`, `AOM$RS`, `AOM$RSCC`, `AOM$RSM`, `AOM$RSV`, `AOM$RSVT`, `AOM$SD`, `AOM$SMS`, `AOM$SMTP`, `AOM$SNPP`, `AOM$SYS`, `AOM$SYSV`, `AOM$SYSX`, `AOM$TCP`, `AOM$TOD`, `AOM$TSO`, `AOM$VARS`, `AOM$XCF`, `AOM$XOC`, `AOM$XOM` [0.1.39]
* **Interactive (`AOI`) & POVI Modules:** `AOI$ENV`, `AOI$EXEC`, `AOI$NSRV`, `AOMPOVI`, `POVI*` [cite: 18, 0.1.39]
* **RSM Resource Check Exits:** `AOM$CHIN`, `AOM$CHJI`, `AOM$CHMP`, `AOM$CHR3`, `AOM$CHTG`, `AOM$CHVT`, `AOM$CHXS` [0.1.39]
* **Subsystem & Product Automation (`AUTO*`, `MCF$*`, `RX*`, `Z*`):** Expanded REXX sources for CICS, DB2, JES3, VTAM/NET, TCP/IP, DFSMShsm, OMEGAMON, RACF, CA-7/CA-1/CA-11, BMC, SAP, USS/BPX, and WLM [cite: 18, 0.1.39].

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
