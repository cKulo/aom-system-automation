# `aom-remote-services/scripts/snmp/` — SNMP Trap Listener, MIB Compiler & RFC Definitions

This directory contains the **Object REXX** SNMP trap receiver/bridge (**`AOMrsSNMP.rex`**), the MIB-to-REXX compiler utility (**`c2mib.rex`**), and the **IBM Hardware Management Console (`HWMCA`)** plus standard IETF **SNMPv1/SNMPv2 Management Information Base (`MIB`)** and RFC specifications [0.1.10].

---

## Architecture Overview

```text
+-----------------------------------------------------------------------+
|  IBM Hardware Management Console (HMC) / Network Infrastructure       |
|   +-- Outbound SNMP Traps (UDP 162) using HWMCA-MIB-2.9.2             |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|  SNMP Bridge (`scripts/snmp/`)                                        |
|   |-- c2mib.rex         Compiles ASN.1 MIB files into REXX OID maps   |
|   |-- HWMCA-MIB-2.9.2   IBM HMC hardware event & status MIB           |
|   +-- AOMrsSNMP.rex     SNMP trap listener, ASN.1/BER decoder & router|
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|  AOM Remote Services (`scripts/aom/AUTOHMC.rex`) ---> z/OS Mainframe  |
+-----------------------------------------------------------------------+
```

---

## Directory Contents

### 1. Executable Object REXX Scripts & Trace Sample

| File | Role | Description |
| :--- | :--- | :--- |
| **`AOMrsSNMP.rex`** | SNMP Trap Daemon & Decoder | Listens for incoming SNMP traps (such as IBM HMC hardware alerts), decodes ASN.1/BER variable bindings (`OID`s) against compiled MIB definitions, and forwards structured events to `AOMrs` / z/OS [0.1.10]. |
| **`c2mib.rex`** | ASN.1 MIB Compiler | Parses standard ASN.1 MIB text definitions (`OBJECT-TYPE`, `TRAP-TYPE`, `NOTIFICATION-TYPE`, `OBJECT IDENTIFIER`) and compiles them into REXX-consumable OID lookup structures [0.1.10]. |
| **`trace_1.TXT`** | Diagnostic Packet Trace | Captured SNMP trap / BER decoding trace output used for testing and troubleshooting `AOMrsSNMP.rex` [0.1.10]. |

### 2. IBM HMC & Standard SNMP MIB / RFC Definitions

* **IBM Hardware Management Console MIB:**
  * **`HWMCA-MIB-2.9.2.txt`** — IBM HMC Version 2.9.2 Management Information Base defining CPC/LPAR object identifiers, hardware status attributes, and alert traps [0.1.10].
* **SNMPv2 Core MIB Modules:**
  * **`SNMPv2-SMI.txt`** — Structure of Management Information (RFC 2578) [0.1.10]
  * **`SNMPv2-TC.txt`** — Textual Conventions (RFC 2579) [0.1.10]
  * **`SNMPv2-CONF.txt`** — Conformance Statements (RFC 2580) [0.1.10]
  * **`SNMPv2-MIB.txt`** — Management Information Base for SNMPv2 entities (RFC 3418) [0.1.10]
  * **`SNMPv2-TM.txt`** — Transport Mappings (RFC 3417) [0.1.10]
* **SNMPv1 / MIB-II RFC Specifications:**
  * **`rfc1155.txt`** — Structure and Identification of Management Information (SMI) [0.1.10]
  * **`rfc1157.txt`** & **`std-std15 SNMP.txt`** — Simple Network Management Protocol (`SNMPv1`, STD 15) [0.1.10]
  * **`rfc1212.txt`** — Concise MIB Definitions [0.1.10]
  * **`rfc1213.txt`** — Management Information Base for Network Management of TCP/IP-based Internets (`MIB-II`) [0.1.10]

---

## Related Components

* **`../../registry/Tasklist - AOMrsSNMP.reg`** — Windows registry tasklist configuration starting `AOMrsSNMP.rex` as a managed `AOMrs` background service [0.1.10].
* **`../aom/AUTOHMC.rex`** & **`../aom/HWMCA.cls`** — HMC automation event handler and API wrapper in the core `aom/` runtime [0.1.10].

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
