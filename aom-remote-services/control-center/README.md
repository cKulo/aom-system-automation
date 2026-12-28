# `aom-remote-services/control-center/` — AOM Remote Services Control Center (`AOMrsCC`)

This directory contains the workstation client application for the **AOM Remote Services Control Center (`AOMrsCC`)** [0.1.19]. Written in **Object REXX** (`AOMrsCC.rex`), it provides a desktop graphical console for operators to monitor and interact with z/OS **Automated Operation Methods (`AOM`)** hosts (`AOM$RS` / `AOM$RSCC`) over TCP/IP [cite: 30, 0.1.19].

---

## Architecture Overview

```text
+-----------------------------------------------------------------------+
|  Operator Workstation (Windows / OS/2 — Object REXX)                  |
|   |-- AOMrsCC.rex       GUI Control Center client                     |
|   |-- sample.ccc        Control Center connection/profile config      |
|   +-- AOMrsCC basic.reg Windows Registry defaults & file associations |
+-----------------------------------+-----------------------------------+
                                    |
                                    |  TCP/IP Socket Connection
                                    v
+-----------------------------------------------------------------------+
|  z/OS Mainframe (AF/Operator — AOM)                                   |
|   |-- AOM$RS            AOM Remote Services listener                  |
|   +-- AOM$RSCC          Control Center session & command handler      |
+-----------------------------------------------------------------------+
```

---

## Directory Contents

| File | Type | Description |
| :--- | :--- | :--- |
| **[`AOMrsCC.rex`](./AOMrsCC.rex)** | Object REXX Script | Main desktop client application implementing the Control Center user interface, TCP/IP communication with z/OS `AOM$RSCC`, command dispatch, and real-time message/status display [0.1.19]. |
| **[`sample.ccc`](./sample.ccc)** | Configuration Profile | Sample Control Center Configuration (`.ccc`) file defining host connection parameters, session preferences, and layout defaults [0.1.19]. |
| **[`AOMrsCC basic.reg`](./AOMrsCC%20basic.reg)** | Windows Registry File | Registry import script configuring baseline `AOMrsCC` settings and `.ccc` profile associations on Windows workstations [0.1.19]. |
| **[`AOMrsCC.ico`](./AOMrsCC.ico)** | Application Icon | Desktop and window icon resource for the `AOMrsCC` application [0.1.19]. |
| **[`AOMrsCCs.bmp`](./AOMrsCCs.bmp)** | Bitmap Graphic | Splash screen / UI toolbar bitmap asset used by `AOMrsCC.rex` [0.1.19]. |

---

## Related Host Components

* **[`exec/AOM$RS.rex`](./../../aom-zos-services/system-automation/exec/AOM$RS.rex)** — z/OS host Remote Services listener started by `AOM$AOM` during TCP/IP initialization (`Call AOM$RS 'START'`) [cite: 30].
* **[`exec/AOM$RSCC.rex`](./../../aom-zos-services/system-automation/exec/AOM$RSCC.rex)** — z/OS host Control Center server routine servicing `AOMrsCC` client sessions [0.1.37].

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, CICS, REXX)  
Vienna, Austria
