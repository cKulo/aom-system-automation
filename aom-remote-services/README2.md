# AOM Remote Services (`AOMrs`)

**Automated Operation Methods — Remote Services** is an enterprise alarm management, on-call duty scheduling, and remote z/OS / HMC automation platform built in **Object REXX (ooRexx)** with a native **C/Win32 serial & GSM modem driver (`RXCOMM.DLL`)**.

Originally designed and implemented in **2002–2004** for **IBM Object REXX for Windows (32-bit)**, the core engine and `ooDialog` Control Center GUI have been ported and verified to run on modern **64-bit Open Object REXX 5.2.0** under **Windows 11**.

---

## Architecture & Core Components

* **Control Center GUI (`AOMrsCC.REX`)**
  Multi-threaded `ooDialog` desktop management console providing a hierarchical navigation tree and detail list views for:
  * **Alarm Manager & Policies:** Regex-based alarm matching (`RXREGEXP.CLS`), severity filtering (1–6), duplicate suppression, acknowledgment timers, retry loops, and escalation chains.
  * **Contacts & On-Call Duty (`ACQ`):** Hierarchical user and group directory with duty-roster flags (`OnDuty`), automatic unassignment, and PIN-authenticated SMS command execution.
  * **SMS Engine & Queues (`Inbox`, `Outbox`, `Sent`, `Deleted`):** Full PDU-mode SMS processing (`+CMT`, `+CMTI`, `+CDS`, `+CDSI`, `+CBM`, `+CIEV`), delivery status tracking, hold/release controls, and keypad-to-number decoding (`Key2Num`).
  * **Hardware Management Consoles (HMC):** SNMP/API configuration management (`RxHwmca*`) and registry persistence (`HKLM\SOFTWARE\AOM Remote Services`).
  * **IPC & Thread Monitoring:** Named REXX queues (`RXQ_AOMRS_*`) for asynchronous command and alarm ingestion (`ALARM`, `SMS`, `ACQ`, `CONTACTS`, `STOP`) alongside WMI process/thread inspection.
* **Core Framework (`AOMRS.CLS`, `GSM.CLS`, `PARSE.CLS`)**
  Shared object classes for transaction IDs (`AOMrsTRX`), registry settings (`AOMrsRegistry`), inter-process queues (`AOMrsQueue`), and GSM AT-command / PDU framing.
* **Native Win32 Serial Library (`RXCOMM.c`, `win32init.c` → `RXCOMM.DLL`)**
  Custom C extension exposing 25 REXX-callable serial communication routines (`RxCommOpen`, `RxCommRead`, `RxCommWrite`, `RxCommWaitEvent`, `RxCommGetModemStatus`, etc.) with dynamic interpreter binding (`REXXAPI.DLL` / `REXX.DLL`).

---

## Remote SMS Command Interface

Authorized on-call engineers can interact with the Control Center remotely via PIN-authenticated SMS (`(pin) <COMMAND> ...`):

| Command | Status | Description |
| :--- | :---: | :--- |
| `ACK <AlarmID\|MsgID>` | Implemented | Acknowledge an active alarm and cancel escalation timers |
| `END <AlarmID> [SOLVED\|CLOSED\|BYPASSED]` | Implemented | Close or resolve an active alarm |
| `ACQ <GroupName>` | Implemented | Take over on-call duty (`OnDuty`) for a group |
| `CMD <System> <Command>` | Implemented | Forward an operator command to a target z/OS system via P2P REXX queue and return output via SMS |
| `EQC <OldNumber> <NewNumber>` | Implemented | Update registered mobile phone number from the new device |
| `PIN <NewPIN>` | Implemented | Change the user's SMS authentication PIN |
| `PING` | Implemented | Verify Control Center availability and receive timestamped reply |
| `ALARM` / `CHG` / `NAK` / `RESUME` / `SUSPEND` | Planned | Manual alarm creation, severity change, rejection, and timer pause/resume |

---

## Feature Status & Roadmap

### Completed
* Core Control Center GUI (`TreeView`, 16 detail `ListView`s, live `Log` console, `.CCC` binary-delimited configuration persistence)
* Full GSM modem lifecycle (`AT` command initialization, SIM PIN authentication, signal strength `RSSI` & modem status `DTR/DSR/CTS/RLSD/ERR/RING` indicators)
* Policy-driven alarm routing, duplicate detection, and retry/acknowledgment timers
* 64-bit port of `RXCOMM.DLL` (compiled with MSVC x64) and `ooDialog 4.2` menu/control compatibility

### Planned / Unfinished Stubs
* **GUI Views:** Automation Traps (`Command`, `Message`, `Timed`), `REXX Queues`, and `Variable Pools` list population; context menus (`OnTreeRightClick` / `OnListRightClick`); toolbar controls (`ViewToolBar`)
* **Sub-Dialog Actions:** `MobileDlg` profile buttons (`Connect`, `Disconnect`, `Display`, `Store`, `Load`, `Reset`), `UserDlg` `Personal` tab, `EditMessage` persistence, and `Help` documentation dialogs
* **Alarm Engine:** Multi-recipient `ACK ALL` vs. `ACK ANY` evaluation, `ACK Escalate` action handler, and scheduled `Time-to-Send` (`!TTS`) gating in `SendMessages`

---

## Running on Modern Windows (64-Bit ooRexx 5.2+)

1. **Install Open Object REXX (64-bit):** Tested with `ooRexx 5.2.0 r13156` (64-bit addressing mode).
2. **Build 64-bit `RXCOMM.DLL`:**
   From an *x64 Native Tools Command Prompt*:
   ```cmd
   cl /LD /O2 RXCOMM.c win32init.c /I "C:\Program Files\ooRexx\api" /link /DEF:RxComm.def user32.lib
   ```
   Copy `RXCOMM.dll` into `C:\AOM Remote Services\Scripts\`.
3. **Import Registry Settings (64-bit hive):**
   From an elevated (`Administrator`) Command Prompt:
   ```cmd
   reg import aomrs_init.reg /reg:64
   ```
4. **Launch Control Center:**
   ```cmd
   cd "C:\AOM Remote Services\OODialog\Control Center"
   rexx AOMrsCC.REX
   ```
