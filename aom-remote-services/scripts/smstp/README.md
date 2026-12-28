# `aom-remote-services/scripts/smstp/` — SMS, SNPP & SMTP Messaging Gateways

This directory contains the **Object REXX** messaging daemons and protocol clients responsible for routing z/OS **Automated Operation Methods (`AOM`)** alerts to mobile pagers, GSM SMS modems, **Simple Network Paging Protocol (`SNPP`)** receivers, and **Simple Mail Transfer Protocol (`SMTP`)** mail relays [0.1.10].

---

## Architecture Overview

```text
+-----------------------------------------------------------------------+
|  z/OS Mainframe (AF/Operator — AOM)                                   |
|   |-- AOM$BEEP / AOM$SMS / AOM$SNPP  (Paging & SMS Alerts)            |
|   +-- AOM$SMTP / AUTOMAIL            (Email Alerting)                 |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|  Messaging Gateways (`scripts/smstp/`)                                |
|   |-- SNPPd.rex     SNPP (RFC 1861) TCP/IP Listener Daemon            |
|   |-- SMSTPd.rex    SMSTP / SMS Transfer Protocol Daemon              |
|   |-- SMSSRV.rex    Outbound SMS Server / Modem Dispatcher            |
|   +-- SMTPc.REX / SMTPcNew.rex   Outbound SMTP Mail Client Workers    |
+-----------------------------------+-----------------------------------+
                                    |
            +-----------------------+-----------------------+
            |                                               |
            v                                               v
+-----------------------+                       +-----------------------+
| GSM Modem / TAP SMSC  |                       | Enterprise SMTP Relay |
| (`../aom/GSM.cls` /   |                       | (Email / Mobile Mail) |
|  `../aom/TAP.cls`)    |                       +-----------------------+
+-----------------------+
```

---

## Directory Contents

| File | Role | Description |
| :--- | :--- | :--- |
| **`SMSSRV.rex`** | Outbound SMS Server | Core SMS service worker dispatching queued alerts via serial GSM modems (`../aom/GSM.cls`) or dial-up TAP paging gateways (`../aom/TAP.cls`) [0.1.10]. |
| **`SMSTPd.rex`** | SMSTP Daemon | Network listener daemon implementing the SMS Transfer Protocol (`SMSTP`) to accept outbound SMS requests from remote hosts and enqueue them for delivery [0.1.10]. |
| **`SNPPd.rex`** | SNPP Server Daemon | TCP/IP listener implementing the **Simple Network Paging Protocol (`SNPP`, RFC 1861)** (`PAGE`, `MESS`, `SEND`) invoked by z/OS `AOM$SNPP` [0.1.10]. |
| **`SMTPc.REX`** | SMTP Client (Legacy) | Outbound **Simple Mail Transfer Protocol (`SMTP`)** client transmitting z/OS automation notifications and reports to a mail relay [0.1.10]. |
| **`SMTPcNew.rex`** | SMTP Client (Updated) | Enhanced outbound SMTP client worker configured via `registry/SMTPcNew RunOpts.reg` with improved queue and relay handling [0.1.10]. |

---

## Related Components

* **`../aom/GSM.cls`** & **`../aom/TAP.cls`** — Object REXX serial modem classes for GSM AT-command SMS and Telocator Alphanumeric Protocol (`TAP`) paging [0.1.10].
* **`../aom/PAGEqPUT.rex`**, **`../aom/SMS.rex`**, **`../aom/AUTOSMS.rex`**, **`../aom/AUTOMAIL.rex`** — Queue producers and event handlers in the core `aom/` runtime [0.1.10].
* **`../../registry/Paging Services.reg`**, **`../../registry/Address Book.reg`**, **`../../registry/SMTPcNew RunOpts.reg`** — Workstation registry configurations for paging providers, on-call contacts, and `SMTPcNew.rex` [0.1.10].
* **`../../../aom-zos-services/system-automation/exec/AOM$BEEP.rex`**, **`AOM$SMS.rex`**, **`AOM$SNPP.rex`**, **`AOM$SMTP.rex`** — z/OS host alerting routines [0.1.10].

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
