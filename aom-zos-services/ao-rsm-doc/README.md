# RDL (`AO-RSM-DOC System Automation Resource Definition & Dependency Lister

**`RDL.rex`** (also known as **`AO-RSM-DOC`**) is a **z/OS REXX / ISPF** documentation and dependency-analysis utility written by **Christian Kulovits** (2000–2009) for **Candle AF/OPERATOR** Resource State Manager (RSM) environments.

It reads an entire System Automation ISPF configuration profile, recursively resolves multi-level **Predecessor / Successor** startup and shutdown dependency graphs, cross-references associated REXX automation execs, and generates a print-ready **132-column SYSPRINT report** complete with ASA carriage-control characters (`1`, `0`, `-`), an automatically generated **Table of Contents**, and optional full source-code appendices (`SOURCE` option).

---

## Recognition

* **Candle Automation Award (2003):** Selected by the **Candle Corporation Automation Advisory Committee** as the *"most useful contribution by a Candle customer"* on the **2003 Candle USERS Disk**, recognized for its cross-environment reusability, thorough documentation, and ability to automatically document an entire System Automation topology along with its underlying REXX source code.

---

## Key Features

* **ISPF Table Extraction (`LoadIspfTables`):** Reads all system, resource, action, message, schedule, and predecessor/successor definitions directly from the target AF/OPERATOR ISPF configuration tables for a given profile (e.g., `OSPLEX`, `BPLEX`).
* **Topological Dependency Graph Resolution:**
  * **Resource Successor List (`ListResourcePredecessor` / `ListSuccessor`):** Starts from root resources (`PR.0 = 0`) and recursively traverses downstream successors, verifying via `CheckPredecessor` that every prerequisite is satisfied before indenting dependent resources (`.` hierarchy).
  * **Resource Successor / Predecessor Matrix (`ListResourcePredSucc` / `ListSuccPred`):** Displays both forward successor chains and all upstream prerequisites per node for startup/shutdown impact analysis.
* **Detailed Resource & Action Cross-Referencing (`ListResourceDefinition`):** Formats complete resource definitions—including triggers, messages, schedules, check/notify exits, and linked REXX automation routines (`RS.EXECNAME`).
* **Categorized REXX Source Appendix (`SOURCE` Option):** Uses ISPF Library Management (`LMINIT` / `LMOPEN` on `DDNAME(AOMEXECS)`) to extract and append categorized automation members (`$$*` startup parameters, `AOM$*` control execs, `AUTO*` trap groups, `AO$*` includes, `MCF$*` message control lists, `RX*` kernel functions, `POVI*` 3270 scripts, and `XOC$*` / `XOM$*` OMEGAMON exception handlers).
* **Automatic Batch / ISPF Invocation:** Automatically invokes ISPF in batch (`PDF CMD(%RDL ...)`) if executed outside an active ISPF environment (`SYSISPF = 'NOT ACTIVE'`), producing a formatted 132-byte `SYSPRINT` report with a dynamically generated Table of Contents.

* **ISPF Relational Table Ingestion (`LoadIspfTables`):** Reads and cross-links seven ISPF configuration tables per profile:
  * `KAOKXSYT` — Managed systems, SMF IDs, subsystems, and RCF commands
  * `<profile>RS` — Managed resource definitions, check/notify exits, retry limits, and schedules
  * `<profile>PR` — Bidirectional predecessor and successor dependency relationships
  * `<profile>AC` & `<profile>AM` — Resource activities (`START`, `STOP`, etc.) and associated action messages
  * `<profile>RE` — Recovery message rules
  * `<profile>SC` — Calendar and time-based schedule entries
* **Topological Dependency Graph Traversal:** Builds bidirectional adjacency lists in memory and traverses resource hierarchies recursively (`ListResourcePredecessor` and `ListResourcePredSucc`), gated by `CheckPredecessor` so dependent resources appear only once all prerequisites are satisfied.
* **Duplex-Ready 132-Column ASA Print Engine:**
  * Emits standard 132-byte ASA carriage-control records (`'1'`, `'0'`, `'-'`, `'+'`, `' '`) with exact vertical line-budget tracking (`108` lines per page).
  * Automatically inserts blank even pages before major sections (`H.NEWREPORT = 1`) so every chapter begins on a right-hand (recto) page when printed duplex.
  * Resolves Table of Contents page numbers dynamically in a single pass (`TOC.$L` backfilling).
* **Smart Automation EXEC Listing & Deduplication (`SOURCE` Option):**
  * When invoked with `(SOURCE)`, reads members from `DDNAME(AOMEXECS)` via ISPF Library Management Services (`LMINIT`, `LMOPEN`, `LMMFIND`, `LMMLIST`, `LMGET`).
  * Prints referenced automation EXECs inline once and emits compact cross-references (`see Resource Definition <name>`) for subsequent occurrences, grouping remaining members by prefix (`$$*`, `AOM$*`, `AUTO*`, `AO$*`, `MCF$*`, `RX*`, `POVI*`, `XOC$*`, `XOM$*`, `*`).
* **Automatic ISPF Environment Bootstrapping:** If invoked outside ISPF (e.g., from native TSO `READY`), `RDL.rex` automatically relaunches itself under `PDF CMD(...)` while preserving the profile name and options.

---

## Syntax

```text
%RDL  profile  [ ( [ SOURCE | NOSOURCE ] ) ]
```

### Parameters

| Parameter | Description |
| :--- | :--- |
| **`profile`** | Name of the AF/OPERATOR System Automation configuration profile to document (e.g., `OSPLEX`). |
| **`SOURCE`** | Appends categorized REXX automation source members from `//AOMEXECS` to the report and indexes them in the Table of Contents. |
| **`NOSOURCE`** *(default)* | Generates only the system overview, dependency trees, and resource definitions without appending REXX source listings. |

---

## Sample Batch JCL (`RDL.jcl`)

```jcl
//RDLJOB   JOB (ACCT),'SYSTEM AUTOMATION DOC',CLASS=A,MSGCLASS=X,
//             REGION=8M
//DOC      EXEC PGM=IKJEFT01,DYNAMNBR=50
//SYSEXEC  DD DISP=SHR,DSN=AOM.LIB.EXEC
//AOMEXECS DD DISP=SHR,DSN=AOM.LIB.EXEC
//ISPPLIB  DD DISP=SHR,DSN=ISP.SISPPENU
//ISPMLIB  DD DISP=SHR,DSN=ISP.SISPMENU
//ISPSLIB  DD DISP=SHR,DSN=ISP.SISPSENU
//ISPTLIB  DD DISP=SHR,DSN=AOM.RSM.TABLES
//         DD DISP=SHR,DSN=ISP.SISPTENU
//ISPPROF  DD UNIT=VIO,SPACE=(TRK,(5,1,5)),
//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=3120)
//ISPLOG   DD SYSOUT=*,DCB=(RECFM=VA,LRECL=125,BLKSIZE=129)
//SYSPRINT DD SYSOUT=*,DCB=(RECFM=FBA,LRECL=133,BLKSIZE=27930)
//SYSTSPRT DD SYSOUT=*
//SYSTSIN  DD *
  %RDL OSPLEX (SOURCE)
/*
```

---

## Report Sections Generated

1. **Title Page** — Profile identification and generation metadata.
2. **Managed Systems** — System IDs, descriptions, SMF IDs, AF/OPERATOR subsystem names, and RCF command prefixes.
3. **Resource Successor List** — Indented startup/shutdown dependency hierarchy with wait times, check/notify exits, and target system IDs.
4. **Resource Successor / Predecessor List** — Bi-directional prerequisite view across all managed resources.
5. **Resource Definitions** — Full per-resource specification including triggers, messages, schedules, and referenced automation execs.
6. **Automation EXEC Source Listings** *(when `SOURCE` is specified)* — Grouped by functional prefix (`$$*`, `AOM$*`, `AUTO*`, `AO$*`, `MCF$*`, `RX*`, `POVI*`, `XOC$*`, `XOM$*`).
7. **Table of Contents** — Automatically generated index with exact page numbers across all sections and members.

## Author

**Christian Kulovits** — Retired IBM Mainframe Systems Programmer (1979–2014), Vienna, Austria.
