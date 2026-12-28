# `aom-remote-services/scripts/aom/` — Core Object REXX Remote Services Engine

This directory contains the core **Object REXX** runtime engine, class libraries (`.cls`), DLL bridges, and event-driven automation scripts for **AOM Remote Services (`AF/Remote`)** running on Windows / OS/2 operator workstations and automation gateways [0.1.10].

---

## Architecture Overview

```text
+-----------------------------------------------------------------------+
|  z/OS Mainframe (AF/Operator — AOM)                                   |
|   |-- AOM$AFR / AOM$RS (TCP/IP)  |  AOM$BEEP / AOM$SMS (COM1 / Serial)|
+----------------------------------+------------------------------------+
                                   |
                                   v
+-----------------------------------------------------------------------+
|  AOM Remote Services Core (`scripts/aom/`)                            |
|   |-- Core Classes: AOMRS.cls, SERVERS.cls, CLIENTS.cls, SOCKETS.cls, |
|   |                 SECURITY.cls, PARSE.cls, kernel32.cls             |
|   |-- Daemons & Queues: AOMrs.rex, AOMrsDispatcher.rex, AOMrsQueue*,  |
|   |                     AOMrsPipeMgr.rex, AOMrsP2P*, AOMrsEventLog*   |
|   +-- Hardware & Gateways: HWMCA.cls (HMC API), GSM.cls / TAP.cls,    |
|                            RXCOMM.dll, PAGEqPUT.rex, CCqPUT.rex       |
+-----------------------------------------------------------------------+
```

---

## Component Categories

### 1. Object REXX Class Libraries (`.cls`) & Native DLLs

| File | Role | Description |
| :--- | :--- | :--- |
| **`AOMRS.cls`**<br>**`AOMRSlocal.cls`**<br>**`AOMRSp2p.cls`** | Core Service Classes | Object-oriented foundation classes for local, server, and peer-to-peer (`P2P`) AOM Remote Services instances [0.1.10]. |
| **`SERVERS.cls`**<br>**`CLIENTS.cls`**<br>**`SOCKETS.cls`** | Network Transport | Multi-threaded TCP/IP socket server, client session, and low-level socket wrapper classes [0.1.10]. |
| **`SECURITY.cls`** | Authentication & Access | Session security and access validation classes for remote command execution [0.1.10]. |
| **`PARSE.cls`** ([`PARSE.md`](./PARSE.md)) | Message & Command Parser | Structured parser class for incoming z/OS automation payloads and command frames [0.1.10]. |
| **`HWMCA.cls`**<br>**`HWMCA for Version 2.9.1.cls`** | IBM HMC API Wrapper | Object REXX wrapper around the **IBM Hardware Management Console (`HWMCA`)** C API for CPC/LPAR control and hardware event monitoring [0.1.10]. |
| **`GSM.cls`** ([`gsm.md`](./gsm.md))<br>**`TAP.cls`**<br>**`TAP (for RxComm V1.0).cls`** | Mobile & Paging Protocols | Serial modem drivers for **GSM AT-command** SMS messaging (`GSM.cls`) and **Telocator Alphanumeric Protocol (`TAP`)** paging (`TAP.cls`) [0.1.10]. |
| **`kernel32.cls`**<br>**`RXCOMM.dll`**<br>**`REGDLL.rex`** / **`DROPDLL.rex`** | Win32 & Serial I/O Bridge | Win32 `kernel32` API bindings, serial communications library (`RXCOMM.dll`), and DLL registration/cleanup utilities [0.1.10]. |

### 2. Core Daemons, Dispatchers, Queues & Logging (`AOMrs*.rex`)

* **Service Lifecycle & Setup:** `AOMrs.rex` (main service entry point), `AOMrsSetup.rex` (environment/DLL setup), `SetExtension.rex` (file associations) [0.1.10].
* **Request Routing & Peer-to-Peer:** `AOMrsDispatcher.rex` (command/event router), `AOMrsCMD.rex` (remote command processor), `AOMrsPipeMgr.rex` (named-pipe IPC manager), `AOMrsP2P.rex` / `AOMrsP2Pc.rex` / `AOMrsP2Pold.rex` / `KAOROp2p.rex` (peer-to-peer workstation links) [0.1.10].
* **Queue Management:** `AOMrsQueue.rex`, `AOMrsQueueMgr.rex`, `AOMrsQueueMgrNew.rex`, `AOMrsQueueOld.rex` (persistent outbound/inbound message queue managers) [0.1.10].
* **Monitoring, Audio & Diagnostics:** `AOMrsEventLog.rex` (Windows Event Log writer), `AOMrsLogger.rex` (file/session logger), `AOMrsOM.rex` (OMEGAMON/operations monitor bridge), `AOMrsSpeaker.rex` (audible operator alerts), `TRACE.rex`, `TRAP.rex`, `TRAPPER.REX` [0.1.10].

### 3. Event Handlers, Queue Producers & Hardware Utilities

* **Automation Event Handlers (`AUTO*.rex` & Traps):** `AUTOHMC.rex` (HMC hardware events), `AUTOIPL.rex` (automated LPAR IPL sequences), `AUTOMAIL.rex` (email notifications), `AUTOSMS.rex` (SMS alert dispatch), `AUTOUSER.rex`, `AUTOXCF.rex` (Sysplex XCF events), `IEA213A.rex` (z/OS console `IEA213A` volume/tape intervention handler) [0.1.10].
* **Host-Invoked Queue & Variable Bridges:**
  * **`PAGEqPUT.rex`** — Enqueues paging/SMS requests invoked from z/OS (`AOM$BEEP` / `AOM$SMS` / `AOM$SNPP`) [0.1.10].
  * **`CCqPUT.rex`** — Enqueues status/message updates destined for the **Control Center (`AOMrsCC`)** [0.1.10].
  * **`RSHRVPUT.rex`** — Updates shared variables back on the z/OS AF/Operator host (`SHARVPUT`) [0.1.10].
* **Paging & On-Call Administration:** `SMS.rex` (direct SMS sender), `SETONCALL.rex` & `SETONCALLanalog.rex` (on-call duty roster & modem switching) [0.1.10].
* **HMC & Utility Scripts:** `HWMCARC.rex` & `HWMCARC.TXT` (HMC API return-code decoder), `XLBIN.rex` (binary/EBCDIC-ASCII translation helper), `LOOPO.rex`, `Hello.rex` (connectivity smoke test) [0.1.10].

---

## Reference Documentation in This Directory

* **[`AOM Remote Services, Messages.TXT`](./AOM%20Remote%20Services,%20Messages.TXT)** — Catalog of AOM Remote Services message IDs and return codes [0.1.10].
* **[`PARSE.md`](./PARSE.md)** — Documentation for the `PARSE.cls` message parsing library [0.1.10].
* **[`gsm.md`](./gsm.md)** — Documentation for the `GSM.cls` SMS modem class [0.1.10].
* **[`HWMCARC.TXT`](./HWMCARC.TXT)** — IBM HMC API (`HWMCA`) return code reference [0.1.10].

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
