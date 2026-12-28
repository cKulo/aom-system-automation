# `aom-remote-services/scripts/` — Remote Automation & Gateway Scripts

This directory contains the workstation/gateway automation scripts used by **AOM Remote Services (`AF/Remote`)** to bridge z/OS **Automated Operation Methods (`AOM`)** events with external infrastructure, enterprise monitoring, and alerting channels [0.1.19].

---

## Architecture Overview

```text
+-----------------------------------------------------------------------+
|  z/OS Mainframe (AF/Operator — AOM)                                   |
|   |-- AOM$AFR / AOM$RS  --->  TCP/IP / COM1 Link                      |
|   +-- AOM$BEEP / AOM$SMS / AOM$SNPP                                   |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|  AF/Remote Workstation / Gateway (`aom-remote-services/scripts/`)     |
|   |-- aom/    Core AOM remote handler & helper scripts                |
|   |-- hmc/    IBM Hardware Management Console (HMC) automation        |
|   |-- smstp/  SMS / paging gateway scripts (A1SMS, CallMe, SNPP/TAP)  |
|   +-- snmp/   SNMP trap forwarding & enterprise monitoring bridges    |
+-----------------------------------------------------------------------+
```

---

## Subdirectory Structure

| Directory | Domain | Description |
| :--- | :--- | :--- |
| **`aom/`** | Core AOM Remote Scripts | Remote execution handlers, session helpers, and message collector routines invoked by z/OS `AOM` (`AOM$AFR`, `AOM$RS`) over `COM1` or TCP/IP sockets [cite: 31, 0.1.19]. |
| **`hmc/`** | Hardware Management Console | Automation scripts interfacing with the **IBM Hardware Management Console (`HMC`)** for LPAR/CPC hardware control, IPL orchestration, and system state queries [0.1.19]. |
| **`smstp/`** | SMS & Paging Gateway | Outbound paging and mobile alerting scripts (e.g., `PAGEqPUT` invoked by `AOM$BEEP` / `AOM$SMS` for `A1SMS`, `CallMe`, and modem/protocol gateways) [cite: 31, 0.1.19]. |
| **`snmp/`** | SNMP Trap & Event Bridge | Scripts formatting and dispatching **SNMP** traps/alerts from z/OS automation events to enterprise network and systems management consoles [0.1.19]. |

---

## Related Host Components

* **`system-automation/exec/AOM$AFR.rex`** — TCP/IP socket client forwarding z/OS automation messages to the AF/Remote Message Collector [cite: 23].
* **`system-automation/exec/AOM$BEEP.rex`** / **`AOM$SMS.rex`** / **`AOM$SNPP.rex`** — z/OS alerting execs dispatching `REXX PAGEqPUT` requests to AF/Remote (`COM1`) [cite: 18, 31].
* **`system-automation/exec/AOM$RS.rex`** — z/OS Remote Services coordinator [cite: 30].

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
