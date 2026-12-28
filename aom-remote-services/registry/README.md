# `aom-remote-services/registry/` — Windows Registry Configuration Templates

> **Important Security & Usage Notice:**  
> These `.reg` files are **historical reference templates** exported from production Windows NT/2000 automation workstations. Do **not** import them directly into a modern Windows registry without reviewing and adapting paths, hostnames, and service settings first.

---

## Security & Sanitization Checklist

Before publishing or reusing these registry exports, verify that no sensitive production values remain:

1. **Autologon Credentials ([`Enable automatic Logon.reg`](./Enable%20automatic%20Logon.reg), [`Enable automatic Logon, Winlogon.reg`](./Enable%20automatic%20Logon,%20Winlogon.reg)):** Windows `Winlogon` autologon entries typically contain `DefaultUserName`, `DefaultDomainName`, and plaintext **`DefaultPassword`**. Ensure passwords and internal domain names are replaced with placeholders (e.g., `<SERVICE_USER>`, `<DOMAIN>`, `<PASSWORD>`).
2. **Phone Numbers & Paging Contacts ([`Address Book.reg`](./Address%20Book.reg), [`Paging Services.reg`](./Paging%20Services.reg)):** Check for real on-call mobile numbers, SMSC dial-in numbers, or email addresses.
3. **Hostnames, IP Addresses & HMC Targets ([`SetCPCA.reg`](./SetCPCA.reg), [`SetHMC3.reg`](./SetHMC3.reg), [`aomrs.reg`](./aomrs.reg)):** Replace internal mainframe/HMC IP addresses, LU names, or user IDs with generic placeholders.
4. **File & Drive Paths ([`Settings.reg`](./Settings.reg), [`REGSettings.reg`](./REGSettings.reg), [`RunOpts.reg`](./RunOpts.reg)):** Adjust legacy drive letters and installation paths (e.g., `C:\AOM\...` or network shares) to match the target environment.
5. **UTF-8 Encoding:** Ensure all `.reg` files are saved in **UTF-8** so GitHub renders syntax highlighting and text diffs cleanly (convert back to UTF-16 LE only if importing into legacy Windows `regedit`).

---

## Directory Contents (24 Templates)

### 1. Core AOM Remote Services & Event Logging

| File | Purpose |
| :--- | :--- |
| [**`aomrs.reg`**](./aomrs.reg) | Base `AOM Remote Services` registry tree, service parameters, and default communication settings. |
| [**`Settings.reg`**](./Settings.reg) | Core workstation runtime settings, directory paths, and timeout/queue parameters. |
| [**`REGSettings.reg`**](./REGSettings.reg) | Extended registry configuration parameters for `AOMrs` modules and class libraries. |
| [**`AOM RS EventLog.reg`**](./AOM%20RS%20EventLog.reg) | Registers the `AOM Remote Services` event source and message DLL under `HKLM\SYSTEM\CurrentControlSet\Services\EventLog\Application`. |
| [**`Console.reg`**](./Console.reg) | Windows command prompt / console window layout, buffer size, and color settings for `AOMrs` background sessions. |
| [**`xlbin.reg`**](./xlbin.reg) | Binary/EBCDIC-ASCII translation table (`XLBIN`) configuration entries. |

### 2. Service Tasklists & Startup Profiles (`Tasklist*.reg` & `RunOpts*.reg`)

| File | Purpose |
| :--- | :--- |
| [**`Tasklist.reg`**](./Tasklist.reg) | Master `AOMrs` tasklist definition controlling which background workers are managed by [`AOMrs.rex`](../scripts/aom/AOMrs.rex). |
| [**`Tasklist - Start all.reg`**](./Tasklist%20-%20Start%20all.reg) | Tasklist preset enabling automatic startup of all production `AOMrs` daemons and listeners. |
| [**`Tasklist - Stop all.reg`**](./Tasklist%20-%20Stop%20all.reg) | Tasklist preset configured to cleanly stop/disable all managed `AOMrs` tasks. |
| [**`Tasklist - AOMrsCC.reg`**](./Tasklist%20-%20AOMrsCC.reg) | Tasklist entry for the **Control Center ([`AOMrsCC`](../control-center/AOMrsCC.rex))** workstation session handler. |
| [**`Tasklist - AOMrsSNMP.reg`**](./Tasklist%20-%20AOMrsSNMP.reg) | Tasklist entry for the **SNMP Trap / Monitoring bridge ([`AOMrsSNMP`](../scripts/snmp/AOMrsSNMP.rex))**. |
| [**`Tasklist - AOMrsSpeaker.reg`**](./Tasklist%20-%20AOMrsSpeaker.reg) | Tasklist entry for the audible operator alert service ([`AOMrsSpeaker.rex`](../scripts/aom/AOMrsSpeaker.rex)). |
| [**`Tasklist - TESTA1.reg`**](./Tasklist%20-%20TESTA1.reg) | Test/staging tasklist configuration (`TESTA1`). |
| [**`RunOpts.reg`**](./RunOpts.reg) | Runtime execution options and command-line flags for `AOMrs` child processes. |
| [**`SMTPcNew RunOpts.reg`**](./SMTPcNew%20RunOpts.reg) | Runtime options for the outbound SMTP client gateway ([`SMTPcNew`](../scripts/smstp/SMTPcNew.rex)). |
| [**`TRAPRXQ.reg`**](./TRAPRXQ.reg) | Configuration for the REXX trap/queue receiver (`TRAPRXQ`). |
| [**`testprompt.reg`**](./testprompt.reg) | Diagnostic/test prompt configuration for verifying `AOMrs` command execution. |

### 3. Hardware Management Console (`HMC`) & Automated IPL

| File | Purpose |
| :--- | :--- |
| [**`AUTOIPL.reg`**](./AUTOIPL.reg) | Configuration parameters for automated LPAR IPL sequences ([`scripts/aom/AUTOIPL.rex`](../scripts/aom/AUTOIPL.rex)). |
| [**`SetCPCA.reg`**](./SetCPCA.reg) | CPC (`CPCA`) target definition and hardware connection parameters for HMC automation. |
| [**`SetHMC3.reg`**](./SetHMC3.reg) | Primary/backup HMC (`HMC3`) endpoint and session configuration. |

### 4. Paging, Address Book & Workstation Autologon

| File | Purpose |
| :--- | :--- |
| [**`Paging Services.reg`**](./Paging%20Services.reg) | Modem, COM-port, GSM/TAP provider, and SMSC gateway settings used by [`PAGEqPUT`](../scripts/aom/PAGEqPUT.rex) / [`GSM.cls`](../scripts/aom/GSM.cls) / [`TAP.cls`](../scripts/aom/TAP.cls). |
| [**`Address Book.reg`**](./Address%20Book.reg) | On-call escalation contacts, pager IDs, and recipient group mappings. |
| [**`Enable automatic Logon.reg`**](./Enable%20automatic%20Logon.reg) | Windows `Winlogon` automatic logon template for unattended automation gateway workstations (**review for `DefaultPassword`**). |
| [**`Enable automatic Logon, Winlogon.reg`**](./Enable%20automatic%20Logon,%20Winlogon.reg) | Full `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon` autologon export (**review for `DefaultPassword` / `DefaultDomainName`**). |


---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
