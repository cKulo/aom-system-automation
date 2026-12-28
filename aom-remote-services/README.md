
# AOM Remote Services — Distributed z/OS Operations & HMC Automation Suite

**AOM Remote Services (`AOMrs`)** is a distributed datacenter operations, hardware console automation, and out-of-band alerting platform for **IBM System z / z/OS** written in **Object REXX (`ooRexx` / `ooDialog`)** and **Win32 C** by **Christian Kulovits** (2002–2006).

Designed as an external high-availability companion to mainframe Automated Operations Management (AOM), `AOMrs` connects directly to IBM Hardware Management Consoles (HMCs) and z/OS LPARs over TCP/IP—enabling automated Sysplex XCF fencing, unattended IPL handling, hardware/LPAR lifecycle control, and two-way PIN-authenticated SMS/SMTP alerting even when mainframe network paths are degraded.

## System Architecture

```text
  +-------------------------------------------------------------------+

  |                     IBM System z / Parallel Sysplex               |
  |   +-------------------+                 +---------------------+   |
  |   |   IBM HMC / SE    |                 |   z/OS LPARs (SYx)  |   |
  |   | (CPCA, CPCB, ...) |                 |   (AF/Operator)     |   |
  |   +---------+---------+                 +----------+----------+   |
  +-------------|--------------------------------------|--------------+

                | SNMPv2 / HWMCA API                   | TCP/IP P2P
                v                                      v
  +-------------+--------------------------------------+--------------+

  |                 AOM Remote Services (Object REXX)                 |
  |                                                                   |
  |  HWMCCONS.rex  --->  REXX Queues  --->  AOMrsQueueMgr (TRAPs)     |
  |  AOMrsOM.rex   <---  (per LPAR)   <---  AUTOXCF / AUTOIPL / ...   |
  |                                                |                  |
  |  AOMrsDispatcher (Supervisor)                  v                  |
  |  AOMrsLogger     (Daily Log Rotation)   AOMrsCC (ooDialog GUI)    |
  |  AOMrsP2P / P2Pc (z/OS TCP/IP Bridge)   SMSTP / SNPP / GSM.CLS    |
  +------------------------------------------------+------------------+
                                                   | RS-232 (RXCOMM.DLL)
                                                   v
                                            GSM Modem / Paging
```

## Core Components

### Hardware Management Console & Operations
* **`HWMCA.CLS` & `HWMCCONS.rex` (HMC Event Manager):** Object REXX wrapper around IBM's HWMCA toolkit (`HWMCAORX.DLL` / `HWMCAWIN.DLL`) that receives real-time SNMPv2 hardware and operating-system console events from CPCs and routes them into dedicated per-LPAR REXX queues.
* **`AOMrsOM.rex` & `PARSE.CLS` (Operations Manager):** Features a custom TSO `IKJPARS`-compatible command parser (`OMParse`) supporting CLI and queue-daemon (`STARTMGR`) execution for `ACTIVATE`, `DEACTIVATE`, `LOAD`, `RESET`, `RESTART`, `START`, `STOP`, `CMD`, `QUERY`, and live `PROFILE READ/UPDATE` (`IOCDS`, `IPLADDR`, `IPLPARM`, `WEIGHT`, `CAPPED`).

### Event Processing & Mission-Critical Automation
* **`AOMrsDispatcher`:** Process supervisor driven by Windows Registry task definitions (`Settings\Tasklist`) that launches tasks in ordered priority classes (`/REALTIME`, `/HIGH`, `/MIN`) and automatically restarts failed components.
* **`AOMrsQueueMgr` & `TRAP`:** Evaluates queued console messages against dynamic `WTO` and `TOD` trap rules backed by a persistent `Shared Variable Pool`.
* **`AUTOXCF.REX` (Automated Sysplex XCF Fencing):** Correlates cross-LPAR `IXC102A` WTOR prompts with `IXC220W` wait-state events on failing sysplex members, issues a hardware `ResetClear` via the HMC, and replies `DOWN` to preserve sysplex data integrity without operator delay.
* **`AUTOIPL.REX` & `AUTOHMC.REX`:** Automates `IEA007I`, `IEA101A`, and `IEE389I` IPL console interactions and HMC ownership/status tracking.
* **`AOMrsLogger`:** Centralized queue-based logging daemon with automatic `YYYY\YYYY-MM\YYYY-MM-DD (YYYY.DDD)` directory hierarchy and midnight log rotation.

### Control Center GUI & Out-of-Band Messaging
* **`AOMrsCC` (`ooDialog` Control Center):** Graphical operations console with tree navigation, live serial port/RSSI telemetry, contact/on-duty roster management, and automated on-call phone-extension switching.
* **`GSM.CLS` & `RXCOMM.c`:** Win32 C serial port extension (`RXCOMM.DLL`) paired with a full ETSI GSM 07.05 / 07.07 AT & PDU engine (`GSM.CLS`) supporting unsolicited result code (`+CMTI`, `+CMT`, `+CDS`, `+CRING`) buffering.
* **Two-Way PIN-Authenticated Action SMS:** Allows on-call engineers to acknowledge alarms (`ACK`), issue z/OS commands (`CMD`), acquire on-call duty (`ACQ`), reroute devices (`EQC`), escalate/close incidents (`NAK`, `END`, `CHG`), and rotate PINs (`PIN`) via SMS.
* **`SMSTP` Subsystem:** Integrated SMTP client/server, SNPP server, and TAP paging services.

## Author

**Christian Kulovits** — Retired IBM Mainframe Systems Programmer (1979–2014), Vienna, Austria.
