# AOM Remote Services (`AOMrs`) — Distributed z/OS Operations & HMC Automation

**AOM Remote Services (`AOMrs`)** is a distributed automation, hardware console control, and out-of-band alerting platform for IBM mainframes, written in Object REXX and Win32 C by Christian Kulovits. Originally built between 2002 and 2006 for 32-bit Windows, the engine and `ooDialog` console now run on 64-bit Open Object REXX 5.2.0 under Windows 11.

---

## Repository Structure

* **[`control-center/`](./control-center/)** — Desktop operator console (`AOMrsCC.rex`), sample `.ccc` configuration profiles, icons, and startup templates.
* **[`registry/`](./registry/)** — Windows registry configuration templates for services, tasklists, autologon, HMC endpoints, and paging gateways.
* **[`scripts/`](./scripts/)** — Object REXX runtime, class libraries, and protocol gateways:
  * [`scripts/aom/`](./scripts/aom/) — Core classes (`AOMRS.cls`, `GSM.cls`, `HWMCA.cls`, `PARSE.cls`), `RXCOMM.dll` wrapper, daemons, and XCF/IPL handlers.
  * [`scripts/hmc/`](./scripts/hmc/) — IBM Hardware Management Console console listener and management request utilities (`HWMCCONS.rex`, `HWMCGET.REX`, `MRQ.REX`).
  * [`scripts/smstp/`](./scripts/smstp/) — Outbound SMS/TAP dispatcher and SNPP/SMTP messaging daemons (`SMSSRV.rex`, `SMSTPd.rex`, `SNPPd.rex`, `SMTPcNew.rex`).
  * [`scripts/snmp/`](./scripts/snmp/) — SNMP trap receiver (`AOMrsSNMP.rex`), ASN.1 MIB compiler (`c2mib.rex`), and HWMCA/IETF MIB specifications.

---

## System Architecture

```text
+-------------------------------------------------------------------+

|                     IBM System z / Parallel Sysplex               |
|   +-------------------+                 +---------------------+   |
|   |   IBM HMC / SE    |                 |   z/OS LPARs (SYx)  |   |
|   +---------+---------+                 +----------+----------+   |
+-------------|--------------------------------------|--------------+

              | SNMPv2 / HWMCA API                   | TCP/IP P2P
              v                                      v
+-------------+--------------------------------------+--------------+

|                 AOM Remote Services (Object REXX)                 |
|  HWMCCONS.rex  --->  REXX Queues  --->  AOMrsQueueMgr (TRAPs)     |
|  AOMrsOM.rex   <---  (per LPAR)   <---  AUTOXCF / AUTOIPL         |
|  AOMrsDispatcher / Logger / P2P         AOMrsCC + SMSTP / GSM.CLS |
+------------------------------------------------+------------------+
                                                 | RS-232 (RXCOMM.DLL)
                                                 v
                                          GSM Modem / Paging
```

---

## Core Components

### 1. HMC & Operations Automation
* **[`HWMCA.CLS`](./scripts/aom/HWMCA.cls) & [`HWMCCONS.rex`](./scripts/hmc/HWMCCONS.rex):** Wraps IBM's HWMCA toolkit to capture SNMPv2 hardware and OS console events and route them to per-LPAR queues.
* **[`AOMrsOM.rex`](./scripts/aom/AOMrsOM.rex) & [`PARSE.CLS`](./scripts/aom/PARSE.cls):** Provides a TSO-style parser for LPAR lifecycle actions (`ACTIVATE`, `LOAD`, `RESET`, `CMD`, `PROFILE`).
* **[`AUTOXCF.REX`](./scripts/aom/AUTOXCF.rex) & [`AUTOIPL.REX`](./scripts/aom/AUTOIPL.rex):** Automates Sysplex XCF fencing (`IXC102A`/`IXC220W` via `ResetClear`) and unattended IPL console replies (`IEA007I`, `IEA101A`, `IEE389I`).
* **[`AOMrsDispatcher`](./scripts/aom/AOMrsDispatcher.rex), [`AOMrsQueueMgr`](./scripts/aom/AOMrsQueueMgr.rex) & [`AOMrsLogger`](./scripts/aom/AOMrsLogger.rex):** Handles priority-based process supervision, dynamic `WTO`/`TOD` trap rules, and daily rotated logs.

### 2. Control Center GUI & Out-of-Band Messaging
* **[`AOMrsCC.REX`](./control-center/AOMrsCC.rex) (`ooDialog` Console):** Multi-threaded desktop GUI managing regex alarm policies, escalation timers, on-call duty rosters, HMC endpoints, and IPC queues (`RXQ_AOMRS_*`).
* **[`GSM.CLS`](./scripts/aom/GSM.cls) & `RXCOMM.DLL`:** Win32 C serial extension (25 REXX functions) paired with an ETSI GSM AT/PDU engine supporting unsolicited modem notifications (`+CMT`, `+CMTI`, `+CDS`) and outbound [`SMSTP`/`SNPP`/`SMTP`](./scripts/smstp/) services.

---

## Remote SMS Commands

On-call staff can control alarms and systems via PIN-authenticated SMS (`(pin) <COMMAND> ...`):

* **Implemented (7 Commands):** `ACK` (acknowledge alarm), `END` (close alarm), `ACQ` (assume group duty), `CMD` (forward z/OS command via P2P), `EQC` (update mobile number), `PIN` (rotate PIN), and `PING` (heartbeat check).
* **Planned (5 Commands):** `ALARM`, `CHG`, `NAK`, `RESUME`, and `SUSPEND`.

---

## Status & Modern Windows Setup (64-Bit ooRexx 5.2+)

* **Completed:** `TreeView` and 16 `ListView` panels, `.CCC` binary config persistence, full GSM/SIM/RSSI lifecycle, escalation timers, and 64-bit MSVC compilation of `RXCOMM.DLL`.
* **Planned GUI & Engine Work:** Trap/queue/variable list views, right-click context menus, sub-dialog profile actions, multi-recipient `ACK ALL`/`ANY` logic, and `!TTS` scheduling.

### Setup Steps on Windows 11 (x64)
1. Install **64-bit Open Object REXX 5.2.0** or newer.
2. Build **`RXCOMM.DLL`** in an *x64 Native Tools Command Prompt* using `cl /LD /O2` against the ooRexx API headers and `user32.lib`, then copy it to the [`scripts/`](./scripts/) folder.
3. Import the initial registry settings from [`registry/`](./registry/) into the 64-bit registry (`reg import aomrs.reg /reg:64`) from an elevated prompt.
4. Start the console via `rexx AOMrsCC.REX` inside the [`control-center/`](./control-center/) directory.

---

## Author

**Christian Kulovits** — Retired IBM Mainframe Systems Programmer (1979–2014), Vienna, Austria.
