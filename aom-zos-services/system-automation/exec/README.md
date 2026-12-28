# `exec/` (`AOM.LIB.EXEC`) — TSO/E REXX Automation Library

This directory contains the complete uncompiled **z/OS TSO/E REXX** source library (**`AOM.LIB.EXEC`**) for **Automated Operation Methods (`AOM`)** [cite: 18, 0.1.35, 0.1.37]. Before production deployment, these members are compiled via `%§REXXC` (`cntl/REXXC.jcl`) into `cexec/` (`AOM.LIB.CEXEC`) [cite: 18, 26, 0.1.35].

*(Note: GitHub displays the first 100 entries in the web directory view; the full PDS comprises ~320 REXX execs and copybooks [cite: 18, 0.1.35, 0.1.37].)*

---

## Functional Categories

### 1. Reusable REXX Include Copybooks (`/*%INCLUDE ... */`)

Shared boilerplate routines embedded at compile/pre-process time across `AOM` execs [cite: 23, 24, 26, 0.1.37]:

* **Initialization & Argument Parsing:** `AO$EXC`, `AO$ARG`, `AO$PARSE`, `AO$TRPID` [cite: 23, 24, 26, 0.1.37]
* **Tracing, Help & Output:** `AO$TRACE`, `AO$HELP`, `AO$INFO`, `$INFO` [cite: 23, 24, 26, 0.1.37]
* **Exception & Error Handling:** `AO$ERROR`, `AO$EXCE`, `AO$EXCH`, `AO$EXCN`, `AO$EXCS` [cite: 23, 24, 26, 0.1.37]
* **Communications & MCF:** `AO$SOCK`, `AO$BTCH`, `AO$EVENT`, `AO$MCFB`, `AO$MCFE` [cite: 26, 0.1.37]

### 2. Core `AOM$` Services & Client/Server Daemons

| Module(s) | Function | Description |
| :--- | :--- | :--- |
| **`AOM$AOM`** | Subsystem Lifecycle | Master initialization & housekeeping exec: verifies `NET`, `APPC`, and `TCPIP`, launches TCP/IP listeners, refreshes phonebook data, and registers system traps (`FLUSH`, `AOP0652` log offload, `AOP0120` help) [cite: 30, 0.1.37]. |
| **`AOM$AOB`**<br>**`AOM$AOBO`**<br>**`AOM$AOBT`** | Batch Automation (`AO/Batch`) | Dual-mode client/server DSL interpreter (TCP Port `2087`) supporting conditional execution, `EXCI` (`CEMT`/`CEDA`/`U7SVC`), `RSM`, `CMD`, `TSO`, `WTO`/`WTOR`/`DOM`, `MAIL`, `SMS`, and RACF `FACILITY` checks [cite: 26, 27, 28, 0.1.37]. |
| **`AOM$AOI`**<br>**`AOI$ENV`**<br>**`AOI$EXEC`**<br>**`AOI$NSRV`** | ISPF Interactive Server (`AOI`) | TCP/IP server (Port `2088`) and helper modules backing the interactive ISPF/PDF administration panels (`SHARVLST`/`PUT`/`UPD`/`DEL`) [cite: 18, 29, 0.1.37]. |
| **`AOM$HTTP`**<br>**`AOM$HTTC`** | Embedded HTTP/1.0 Server | Standalone REXX web server (Port `2090`) with RFC-2617 Digest Authentication serving `/u/AOM/HTTP` and browser-based `RSVS` / `POVI` / `SHOW` administration [cite: 24, 0.1.37]. |
| **`AOM$TCP`**<br>**`AOM$LINK`**<br>**`AOM$RS`**<br>**`AOM$RSCC`** | Network & Remote Services | Core TCP/IP listener, APPC/VTAM link controller, and AF/Operator Remote Services (`RS`) dispatchers [cite: 18, 30, 0.1.37]. |
| **`AOM$AFR`** ([`AOM$AFR.md`](./AOM$AFR.md))<br>**`AOM$BEEP`**<br>**`AOM$SMS`**<br>**`AOM$SMTP`**<br>**`AOM$SNPP`**<br>**`AOM$PBK`** / **`AOM$PBKO`** | Alerting, Paging & Phonebook | TCP/IP socket bridge to AF/Remote PC (`AOM$AFR`), SMS/CallMe paging (`AOM$BEEP`, `AOM$SMS`, `AOM$SNPP`), SMTP email gateway (`AOM$SMTP`), and user/group escalation directory (`AOM$PBK`) [cite: 23, 26, 31, 0.1.37]. |
| **`AOM$AA`** / **`AOMAA`**<br>**`AOM$MCF`**<br>**`AOM$XCF`** | Alert Adapter & Cross-System | Alert Adapter (`AA`) gateway for enterprise event consoles, Message Control Facility (`MCF`), and Sysplex `XCF` coordination [cite: 18, 30, 0.1.37]. |
| **`AOM$EXCI`**<br>**`AOM$CICS`**<br>**`AOMPOVI`** | CICS & POVI Integration | Direct CICS `EXCI` invocation wrappers, CICS lifecycle helpers, and Program/Operator Virtual Interface (`POVI`) handlers [cite: 18, 24, 0.1.37]. |
| **`AOM$CMD`** / **`AOM$TSO`**<br>**`AOM$EXEC`** / **`AOM$TOD`**<br>**`AOM$RSM`** / **`AOM$RNSM`**<br>**`AOM$PURG`** / **`AOM$SD`** | Command, Timer & Spool Control | MVS/TSO command wrappers, dynamic exec runners, time-of-day (`TOD`) schedulers, RSM control, JES spool purge, and SDUMP management [cite: 18, 0.1.37]. |
| **`AOM$ENV`** / **`AOM$IPL`**<br>**`AOM$IPS`** / **`AOM$RSV`**<br>**`AOM$RSVT`** / **`AOM$SYS`**<br>**`AOM$SYSV`** / **`AOM$SYSX`**<br>**`AOM$VARS`** / **`AOM$CUCB`** | System State & Variable Pools | Environment initialization, IPL tracking, `RSVS` shared variable pool tools, system symbol resolvers, and UCB/device inspection [cite: 18, 0.1.37]. |
| **`AOM$XOC`** / **`AOM$XOM`** | OMEGAMON Bridges | Integration interfaces for OMEGAMON for CICS (`XOC`) and OMEGAMON for MVS (`XOM`) [cite: 18, 0.1.37]. |

### 3. RSM Resource Check Exits (`AOM$CH*`)

State verification routines invoked by the AF/Operator **Resource Status Manager (`RSM`)** returning `'START'` or `'STOP'` [cite: 32, 33, 34, 0.1.37]:

* **`AOM$CHIN`** — IPL / generic shared-variable (`AOM.Resource.*`) status check [cite: 32, 0.1.37]
* **`AOM$CHJI`** — JES3 initiators and active batch jobs (`RxASCB`) [cite: 33, 0.1.37]
* **`AOM$CHMP`** — SCTC channel-to-channel devices (`MP1` / `MP2` via `D U`) [cite: 34, 0.1.37]
* **`AOM$CHR3`** — SAP R/3 application server instance check [cite: 18, 0.1.37]
* **`AOM$CHTG`** — Trap group state verification [cite: 18, 0.1.37]
* **`AOM$CHVT`** — VTAM (`NET`) network status verification [cite: 18, 0.1.37]
* **`AOM$CHXS`** — Cross-system / XCF service state check [cite: 18, 0.1.37]

### 4. Subsystem & Product Automation Handlers (`AUTO*`, `MCF$*`, `POVI*`, `RX*`, `Z*`)

* **Product Automation (`AUTO*` & Standalone Handlers):** Dedicated lifecycle and message-trap handlers for `ALPS`, `ANFWFSS`, `AOPD`, `APPC`, `ASCH`, `AUTOASM`, `AUTOCA1`, `AUTOCICS`, `AUTOCMD`, `AUTOCONS`, `AUTODB2`, `AUTODST`, `AUTOECS`, `AUTOESCD`, `AUTOHSM`, `AUTOIPL`, `AUTOJOBS`, `AUTOMAIL`, `AUTONET`, `AUTOOPER`, `AUTOSMF`, `AUTOSTOP`, `AUTOSTRT`, `AUTOTCP`, `AUTOTSM`, `AUTOUSS`, `AUTOWLM`, `AUTOWTOR`, `BMC*`, `BPX*`, `CA1`/`CA7`/`CA11`, `CICS`, `DB2`, `DFHSM`, `EJES`, `EMC*`, `HZS`, `JES3`, `MIM`, `NET`, `NFS`, `OMEGAMON` (`OM*`), `RACF`, `RMF`, `ROSCOE`, `RRS`, `SAP*`, `TCPIP`, `TIVSM`, `TMSINIT`, `UC4`, `VLF`, `VTAMCMD`, `XCF` [cite: 18, 0.1.37].
* **Message Control Facility (`MCF$*`):** Subsystem-specific message routing and filtering rules (`MCF$AOM`, `MCF$APPC`, `MCF$BMC`, `MCF$CA7`, `MCF$CICS`, `MCF$DB2`, `MCF$HSM`, `MCF$IEA`/`IEC`/`IEF`/`IGD`, `MCF$JES3`, `MCF$NET`, `MCF$OMEG`, `MCF$OMVS`, `MCF$RACF`, `MCF$SAP`, `MCF$TAPE`, `MCF$TSO`, etc.) [cite: 18].
* **POVI Terminal Automation (`POVI*`):** Virtual terminal screen-scraping and session automation (`POVICOL`, `POVIEND`, `POVIKEY`, `POVILINE`, `POVIPLAY`, `POVIROW`, `POVIRSVS`, `POVISEL`, `POVISTAT`, `POVITRAC`, `POVITYPE`, `POVIVGET`, `POVIVPUT`, `POVIWAIT`, `POVIWORD`) [cite: 18, 24].
* **System Control Block & Low-Level Helpers (`RX*`, `A2E`/`E2A`, `$$*`, `Z*`):**
  * Control block & system interfaces: `RXAOVARS`, `RXASCB`, `RXCA7CCI`, `RXCA7I`, `RXCODE`, `RXDIR`, `RXEXEC`, `RXGETPID`, `RXIPA`, `RXJES3CP`/`GM`/`LM`, `RXSWAREQ`, `RXSYSSYM`, `RXTIOT`, `RXTOD` [cite: 18, 26].
  * Encoding, configuration & string/utility helpers: `A2E`, `E2A`, `XX2C`, `$$HOSTS*`, `$$LINKS*`, `$$340*`, `ZBETWEEN`, `ZCANCEL`, `ZCICS`, `ZINFO`, `ZMODIFY`, `ZQUOTE`, `ZREPLY`, `ZRESPBUF`, `ZRSMRS`, `ZSECONDS`, `ZSMTP`, `ZSTACK`, `ZSTOP` [cite: 18, 24, 26, 0.1.37].

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
