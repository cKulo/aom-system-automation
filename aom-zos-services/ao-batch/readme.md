# AO/Batch from System Automation for z/OS

**AO/Batch from System Automation** is a batch automation engine and scripting processor for **z/OS** written by **Christian Kulovits** (2002–2004).

It enables z/OS batch jobs (`IKJEFT1A` / `AOM$AOB`) to interact synchronously with **CICS regions** via the **External CICS Interface (`EXCI`)**, issue **MVS/TSO commands**, control **Resource State Manager (`RSM`)** resources, prompt operators via **`WTOR`** with timeout defaults, clean up console messages via **`DOM`**, and dispatch **SMTP email** and **SMS mobile alerts**—complete with structured `IF / THEN / ELSE / DO / END` conditional flow control and job-step return-code propagation.

## Architecture Overview

1. **Batch Execution Engine (`AOM$AOB`):** Runs under TSO/E in batch (`PGM=IKJEFT1A`), parses `SYSIN` control statements (columns 1–72 with `+` and `-` line continuation), evaluates conditional expressions (`LASTCC`, `MAXCC`, `REPLY`), and executes local commands (`APPLID`, `EXCI`, `CEMT`, `CEDA`, `CMD`, `TSO`, `EXEC`).
2. **CICS EXCI Server (`AOMEXCI`):** Reentrant `AMODE 31 / RMODE ANY` CICS assembler server invoked via EXCI DPL (`COMMAREA`). Verifies CICS transaction security (`EXEC CICS QUERY SECURITY`), logs full audit trails to transient data queue `CSMT`, and links directly to `DFHEMTA` (`CEMT`), `DFHEDAP` (`CEDA`), `EXEC CICS INQUIRE SYSTEM` (`APPL`), or `U7SVC`.
3. **TCP/IP Automation Bridge:** Routes `RSM`, `WTO`, `WTOR`, `DOM`, `MAIL`, and `SMS` requests over TCP/IP (`HOSTNAME` / `PORT`) to the target `AF/Operator` automation server, dynamically updating `HOSTNAME` whenever `APPLID` connects to a CICS region on another LPAR in the sysplex.

## Supported Commands

| Command | Description |
| :--- | :--- |
| **`APPLID`** | Connects to a target CICS region via EXCI (supporting short-form translation via `//SYSPARM`), sets `LASTCC=4` if CICS is inactive, and updates `HOSTNAME` to the hosting LPAR. |
| **`EXCI`** | Executes `CEMT` or `CEDA` commands against one or more CICS regions (or `*` across the entire sysplex) via `AOMEXCI`. |
| **`CEMT` / `CEDA`** | Legacy compatibility commands for CICS Master Terminal and Resource Definition requests. |
| **`RSM`** | Issues Resource State Manager commands (`START`, `STOP`, `STATUS`, `CHECK`, `ACTIVATE`, `INACTIVATE`, etc.) with `TIMEOUT` and operator `PROMPT` escalation. |
| **`WTO` / `WTOR`** | Writes single- or multi-line operator messages (`WTO`) and prompts for operator replies (`WTOR`) with `VALID(...)` validation and `TIMEOUT(secs default)` fallback. |
| **`DOM`** | Deletes previously issued operator messages immediately or after `DELAY(secs)`. |
| **`CMD` / `TSO`** | Issues MVS system console commands or TSO commands and captures output. |
| **`EXEC`** | Invokes external automation REXX execs and retrieves stack results. |
| **`MAIL` / `SMS`** | Sends SMTP emails (`FROM:`, `TO:`, `CC:`, `BCC:`, `SUBJECT:`) and mobile SMS alerts with automatic substitution of MVS system symbols and automation variables. |
| **`IF ... THEN ... ELSE`** | Structured conditional branching on `LASTCC`, `MAXCC`, or `REPLY` (`EQ`, `NE`, `GT`, `LT`, `GE`, `LE`, `NG`, `NL`) with `DO ... END` blocks, `SET MAXCC`, `RESETRC`, and `EXIT`. |

## RACF Security (`FACILITY` Class)

Before executing privileged operations, `AO/Batch` checks granular `FACILITY` class profiles via `RACHECK`:

* `AOBATCH.CMD.<command>`
* `AOBATCH.EXCI.<applid>.APPLID` / `.CEMT` / `.CEDA`
* `AOBATCH.EXEC.<execname>`
* `AOBATCH.RSM.<rc_command>.<resource>`
* `AOBATCH.MAIL`, `AOBATCH.SMS`, `AOBATCH.WTO`, `AOBATCH.WTOR`

## Sample JCL

```jcl
//AOBATCH  JOB ,'KULOVITS',CLASS=C,MSGCLASS=T
//GO       EXEC PGM=IKJEFT1A,PARM='AOM\$AOB NOLOGO'
//STEPLIB  DD DSN=CICS410.SDFHEXCI,DISP=SHR
//SYSEXEC  DD DSN=AOM.LIB.CEXEC,DISP=SHR
//SYSPARM  DD *
T2 CICST2
T4 CICST4
/*
//SYSTSPRT DD SYSOUT=*
//SYSIN    DD *,DLM=\[ APPLID T4 IF LASTCC = 4 THEN DO WTOR 'TCICS4 will be started now, + Enter YES or NO (YES after 60 secs)' + TIMEOUT(60 YES) VALID(YES NO) IF REPLY = YES THEN DO DOM WTO 'Starting now TCICS4 .......' RSM 'RCF START TCICS4' TIMEOUT(300) PROMPT(120 W) IF LASTCC = 0 THEN DO APPLID T4 IF LASTCC = 0 THEN DO DOM WTO 'TCICS4 is now started ........' EXCI 'CEMT SET FILE ALL OPE ENA' END END END ELSE SET MAXCC = 8 END ELSE WTO 'TCICS4 is already started, isn''t it?' DOM DELAY(60) \]
```

## Author

**Christian Kulovits** — Retired IBM Mainframe Systems Programmer (1979–2014), Vienna, Austria.
