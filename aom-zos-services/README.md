# `aom-zos-services/` — z/OS Host Automation & Mainframe Services

This directory contains the host-side **z/OS** components of the **Automated Operation Methods (`AOM`)** suite, built around **IBM/Candle AF/Operator**, **High Level Assembler (`HLASM`)**, **TSO/E REXX**, **CICS `EXCI`**, and **JCL** [0.1.10].

---

## Architecture Overview

```text
+-----------------------------------------------------------------------+
|  z/OS Mainframe (`aom-zos-services/`)                                 |
|   |-- system-automation/  Core AF/Operator rules, REXX, HLASM & JCL   |
|   |-- ao-subsystem/       z/OS Subsystem Interface (SSI) routines     |
|   |-- ao-batch/           Batch automation & CICS EXCI command bridge |
|   |-- ao-smf/             SMF dump exits (SMFU1-U3) & EDSS selector   |
|   |-- ao-autodst/         Automated Daylight Saving Time (DST) shift  |
|   |-- ao-purger/          Automated spool, dataset & log housekeeping |
|   +-- ao-rsm-doc/         Resource State Manager (RSM) documentation  |
+-----------------------------------+-----------------------------------+
                                    |
                                    |  TCP/IP Sockets / COM1 Serial
                                    v
+-----------------------------------------------------------------------+
|  Workstation & Gateway Services (`../aom-remote-services/`)           |
|   +-- Control Center (AOMrsCC), HMC API, SNMP Traps & SMS/SMTP        |
+-----------------------------------------------------------------------+
```

---

## Subdirectory Structure

| Directory | Domain | Description |
| :--- | :--- | :--- |
| **[`system-automation/`](./system-automation/)** | Core Automation Suite | Complete `AOM.LIB.*` PDS hierarchy (`asm/`, `exec/`, `cexec/`, `iexec/`, `cntl/`, `data/`, `list/`) and the *Users Guide for System Automation with AF-OPERATOR* [0.1.10]. |
| **[`ao-subsystem/`](./ao-subsystem/)** | z/OS Subsystem Interface (`SSI`) | Assembler subsystem initialization and SSI broadcast/command exits (`AOMSSINI`, `AOMSS04`, `AOMSS08`) integrating `AOM` into the z/OS subsystem vector table [0.1.10]. |
| **[`ao-batch/`](./ao-batch/)** | Batch & CICS `EXCI` Bridge | Batch automation utilities and External CICS Interface (`EXCI`) programs (`AOMEXCI`, `AOMCEDA`, `AOMCEMTA`) for executing `CEDA`/`CEMT` transactions from batch/REXX [0.1.10]. |
| **[`ao-smf/`](./ao-smf/)** | SMF Dump & Dataset Selection | `IFASMFDP` exits (`SMFU1`, `SMFU2`, `SMFU3`) enriching SMF Type 2 headers with exact data ranges and `EDSS` / `XDATE` REXX utilities for automated GDG selection [0.1.10]. |
| **[`ao-autodst/`](./ao-autodst/)** | Daylight Saving Time Automation | Automated Daylight Saving Time (`CET ↔ CEST`) transition orchestrator. Computes transition dates, warns operators ahead of time, performs a 3-stage shutdown of time-sensitive subsystems prior to Sysplex Timer offset changes (`IEA271I`), resynchronizes active monitors and CICS regions, and delays autumn restarts until after the repeated `02:00–02:59` hour. [0.1.10]. |
| **[`ao-purger/`](./ao-purger/)** | Spool & Dataset Housekeeping | Scheduled cleanup and purge routines (`AOM$PURG` / `PURGE*`) managing JES spool output, logs, and temporary operational datasets [0.1.10]. |
| **[`ao-rsm-doc/`](./ao-rsm-doc/)** | Resource State Manager Docs | Architecture notes, state tables, and check-exit documentation (`AOM$CH*`) for the AF/Operator Resource State Manager (`RSM`) [0.1.10]. |

---

## Related Components

* **[`../aom-remote-services/`](../aom-remote-services/)** — Workstation/gateway companion suite (`AOMrsCC` GUI Control Center, IBM HMC integration, SNMP trap bridge, and SMS/SMTP alerting).

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
