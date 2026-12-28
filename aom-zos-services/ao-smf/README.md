# z/OS SMF Dump & Automated Data Set Selection Suite (`SMFU1`, `SMFU2`, `SMFU3`, `EDSS`)

This suite provides an end-to-end **z/OS System Management Facilities (`SMF`)** dump enrichment, consolidation, and automated dataset selection pipeline built in **High Level Assembler (HLASM)** and **TSO/E REXX**:

1. **`SMFU1` (`IFASMFDP` `USER1` Exit — HLASM):** Runs during multi-generation consolidation runs (`SASMFA2`), inspecting every record read from `DUMPIN` and suppressing (`RC=4`) all existing **SMF Record Type 2 (Dump Header)** and **Type 3 (Dump Trailer)** records from concatenated input datasets so `IFASMFDP` generates a single unified header/trailer pair.
2. **`SMFU2` (`IFASMFDP` `USER2` Exit — HLASM):** Intercepts SMF records during `IFASMFDP` dump processing, expands the standard 18-byte **SMF Record Type 2 (Dump Header)** to **42 bytes (`X'002A'`)** on DASD targets, and tracks the exact earliest (`TIME1`) and latest (`TIME98` / `TIME99`) SMF record timestamps written to the dump dataset.
3. **`SMFU3` (`IFASMFDP` `USER3` Exit — HLASM):** Runs at `IFASMFDP` close/end-of-dump, opens the DASD `DUMPOUT` dataset in update mode (`OPEN (DCB,UPDAT)`), and rewrites the expanded SMF Type 2 header in-place with the exact data start and end timestamps (`SMFXTME`/`SMFXDTE`, `SMFXETME`/`SMFXEDTE`).
4. **`EDSS` (Enhanced Data Set Selection — REXX):** Reads the enriched Type 2 headers once via `IDCAMS PRINT COUNT(2) HEX`, caches all GDG generation ranges in a `CONTROL` dataset (`SY2.CONTROL`), bypasses migrated tape generations without triggering DFSMShsm recalls (`LISTDSI NORECALL`), and generates ready-to-submit JCL (`//*DUMPIN` / `//*LOGSMF`) into `INTRDR`.

---

## End-to-End Architecture

```text
+-----------------------------------------------------------------------+
|  SYS1.MANx  --->  IFASMFDP (SMFDUMP PROC)                             |
|                     |-- USER2(SMFU2): Expands Type 2 header (18 -> 42B)|
|                     |                 Tracks earliest & latest SMF ts  |
|                     +-- USER3(SMFU3): Rewrites Type 2 header on DASD  |
|                                       with exact data start/end range  |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|  SMF.<sid>.SMFDUMP.GnnnnV00 (GDG on DASD / migrated via DFSMShsm)      |
+-----------------------------------+-----------------------------------+
                                    |
        +---------------------------+---------------------------+
        | (New generation: IDCAMS PRINT HEX)                    | (Migrated: SYSREASON=9)
        v                                                       v
+-----------------------------------------------------------------------+
|  EDSS (REXX)  <--->  SMF.<sid>.CONTROL (Persistent GDG Metadata Cache)|
|   - Resolves target date range or DATE(AUTO) incremental progression   |
|   - Sorts matching generations & verifies contiguous timestamps       |
|   - Substitutes %VAR placeholders & //*DUMPIN / //*LOGSMF in JCLIN     |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|  JES Internal Reader (INTRDR)  --->  Downstream Consolidation / TDS    |
|   - IFASMFDP with USER1(SMFU1) strips old Type 2/3 headers & trailers  |
|   - USER2(SMFU2) & USER3(SMFU3) build unified consolidated header     |
+-----------------------------------------------------------------------+
```

---

## `IFASMFDP` Exit Technical Details (`SMFU1`, `SMFU2`, `SMFU3`)

All three exits adhere to standard z/OS `IFASMFDP` exit linkage conventions (`R1` points to a 3-word parameter list; standard z/OS save area chaining via `SAVE (14,12)` / `RETURN (14,12),T,RC=(15)`):

| Exit | `IFASMFDP` Hook | Parameter List (`0(R1)`) | Register Usage & Key Logic | Return Codes |
| :--- | :--- | :--- | :--- | :--- |
| **`SMFU1`** | `USER1` (After `DUMPIN` read, before selection) | **Word 1 (`R2`):** Work area address<br>**Word 2 (`R3`):** Input SMF record (`SMF2 DSECT`)<br>**Word 3 (`R4`):** `DUMPOUT` DCB address | `R10`: Base register (`LR 10,15`)<br>`R3`: Mapped to `SMF2 DSECT` (`USING SMF2,3`)<br>Checks `SMF2RTY` (`+5`) for `X'02'` (Dump Header) and `X'03'` (Dump Trailer). | `RC=0`: Process record normally<br>`RC=4`: Suppress record (do not write to `DUMPOUT`) |
| **`SMFU2`** | `USER2` (After record selection, before `DUMPOUT` write) | **Word 1 (`R2`):** Work area address<br>**Word 2 (`R3`):** Selected SMF record<br>**Word 3 (`R4`):** `DUMPOUT` DCB address | Inspects `DUMPOUT` UCB device class (`DEVCLASS \= X'80'` for DASD), expands Type 2 header (`X'0012'` -> `X'002A'`), and tracks min/max record timestamps (`TIME1` / `TIME98` / `TIME99`). | `RC=0`: Write record to `DUMPOUT`<br>`RC=4`: Skip record |
| **`SMFU3`** | `USER3` (At `DUMPOUT` close / end-of-dump) | **Word 1 (`R2`):** Work area address<br>**Word 2 (`R3`):** SMF Type 3 trailer record<br>**Word 3 (`R4`):** `DUMPOUT` DCB address | On DASD targets, opens `DUMPOUT` in update mode (`OPEN (DCB,UPDAT)`), reads the first block via BSAM `READ`, populates `+18`..`+41` of the 42-byte Type 2 header, and rewrites in-place (`WRITE ... UPDAT`). | `RC=0`: Normal completion |

---

## Enriched SMF Record Type 2 Layout (`X'002A'` = 42 Bytes)

When `DUMPOUT` resides on DASD (`DEVCLASS \= X'80'`), `SMFU2` and `SMFU3` append a 24-byte local timestamp extension to the standard 18-byte SMF Type 2 dump header:

| Offset | Length | Field | Description |
| :---: | :---: | :--- | :--- |
| `+0` (`0`) | 2 | `SMF2LEN` | Record length (`X'002A'` = 42 bytes; standard is `X'0012'` = 18 bytes) |
| `+2` (`2`) | 2 | `SMF2SEG` | Segment descriptor |
| `+4` (`4`) | 1 | `SMF2FLG` | System indicator flags |
| `+5` (`5`) | 1 | `SMF2RTY` | Record type (`X'02'` = Dump Header) |
| `+6` (`6`) | 8 | `SMF2TME` / `SMF2DTE` | Dump start time (`0.01s` binary) and date (`0CYYDDDF` packed) |
| `+14` (`E`) | 4 | `SMF2SID` | System ID (SMF SID) |
| `+18` (`12`) | 8 | `SMF3TME` / `SMF3DTE` | Dump end time & date (from SMF Type 3 trailer) |
| `+26` (`1A`) | 8 | `SMFXTME` / `SMFXDTE` | **Earliest SMF record** time & date contained in dump |
| `+34` (`22`) | 8 | `SMFXETME` / `SMFXEDTE` | **Latest SMF record** time & date contained in dump |

---

## Repository Contents

* **`SMFU1.asm`** — `IFASMFDP` `USER1` exit (HLASM). Invoked once per input record passed via the 3-word parameter list (`LM 2,4,0(1)`, using word 2 in `R3` to address the SMF record header `SMF2 DSECT`). Inspects `SMF2RTY` (`+5`) and returns `RC=4` (`DONT WRITE TO OUTPUT DATASET`) whenever `X'02'` (Dump Header) or `X'03'` (Dump Trailer) is encountered, passing all other records through with `RC=0`. Used during multi-generation consolidation runs (see `SASMFA2J.jcl` / `SASMFA2P.jcl`) so `IFASMFDP` + `SMFU2`/`SMFU3` emit a single unified dump header covering the entire consolidated output range.
* **`SMFU2.asm`** — `IFASMFDP` `USER2` exit (expands Type 2 header & captures `TIME1` / `TIME98` / `TIME99`)
* **`SMFU3.asm`** — `IFASMFDP` `USER3` exit (updates Type 2 header on DASD via BSAM `READ`/`WRITE` `UPDAT`)
* **`EDSS.rex`** — REXX GDG selector, DFSMShsm-aware metadata cache manager, and JCL generator
* **`XDATE.rex`** — A Y2K-safe extended replacement for the standard REXX `DATE()` built-in function
* **`SY2.CONTROL`** — Real production example of an `EDSS` GDG metadata cache file

---

## Production JCL & Scheduler Integration (`jcl/`)

The repository includes the complete production JCL chain connecting z/OS SMF dumping, CA-Librarian JCL management, CA-7 job scheduling, and IBM Tivoli Decision Support (`TDS` / `DRLELDML`) ingestion:

| File | Role in Pipeline | Description |
| :--- | :--- | :--- |
| **`SMFDUMP.jcl`** | Started Task (`STC`) | Dumps `SYS1.MANx` via `IFASMFDP` (`USER2(SMFU2)`, `USER3(SMFU3)`) into `SMF.&SID..SMFDUMP(+1)` on DASD, rolling back the GDG generation (`IEFBR14`) if `STEP1` fails (`COND=(4,GE,STEP1)`). |
| **`SASMFA1.jcl`** | Daily Orchestrator | Runs `%EDSS` (`SYSTSIN` member `DAILY`), writes generated JCL to `SMF.LIB.CNTL(SASMFA2)`, updates the production JCL library via **CA-Librarian** (`LIBRPROG` `-REP ALL`), and triggers execution via **CA-7** (`U7SVC` `DEMAND,JOB=SASMFA2`). |
| **`SASMFA2J.jcl`** | Skeleton Template (`JCLIN`) | Daily consolidation template (`IFASMFDP` with `USER1(SMFU1)`, `USER2(SMFU2)`, `USER3(SMFU3)`), WLM scheduling environment `SCHENV=BATCHPROD`, 3490 tape output `SMF.%SID..SMFDUMP.%DAILY.`. |
| **`SASMFA2P.jcl`** | Skeleton Template + TDS | Extended skeleton (`SMFU1`/`SMFU2`/`SMFU3`) embedding the in-stream `LDMLOG` procedure (`%DRLELDML SYSTEM=DSNA SYSPREFIX=DRLSYS LOGTYPE=SMF`) to load daily SMF data directly into DB2 performance tables. |
| **`SASMFA2.jcl`** | Generated Sample (2003) | Real `EDSS`-generated production JCL for `IPO1` (`2003293`), showing resolved `%` variables and concatenated `DUMPIN` GDG generations (`G7484V00`, `G7485V00`). |
| **`SASMFA2M.jcl`** | Generated Sample (1998) | Early 1998 production run (`1998112`) concatenating 9 intraday GDG generations (`G2600V00`–`G2608V00`) with exact sub-second `SMF DATA RANGE` annotations. |
| **`SASMF.jcl`** | Historical Backfill | Multi-day recovery/backfill job invoking `%EDSS` across a 31-day Julian range (`2000176`–`2000207`) into `INTRDR`. |

---

# XDATE — Extended REXX Date Conversion & Calendar Utility (`XDATE.rex`)

**`XDATE`** is a drop-in, Y2K-safe extended replacement for the standard REXX `DATE()` built-in function, written in **2000** for **z/OS TSO/E REXX** and **Object REXX**.

It uses a fast-path `SIGNAL ON SYNTAX` delegation to native `DATE(format1, date, format2)` when supported by the runtime interpreter, and seamlessly falls back to a full Gregorian calendar engine supporting 4-digit year formats (`E`, `J`, `O`, `U`), reverse parsing from weekday/month names (`W`, `M`), leap-year queries (`L`), days-in-month queries (`A`), and Easter Sunday calculation (`H`).

---

## Supported Formats

```text
XDATE([output_format] [, input_date] [, input_format] [, trace_opt])
```

| Code | Format / Meaning | Example | Input | Output |
| :---: | :--- | :--- | :---: | :---: |
| **`B`** | Base days since `0001-01-01` | `730119` | Yes | Yes |
| **`C`** | Days in current century | `36524` | Yes | Yes |
| **`D`** | Day of year (`1`–`366`) | `73` | Yes | Yes |
| **`E`** | European (`DD/MM/YYYY`, 4-digit year) | `13/03/2000` | Yes | Yes |
| **`J`** | Julian (`YYYYDDD`, 4-digit year) | `2000073` | Yes | Yes |
| **`M`** | Full English month name | `March` | Yes | Yes |
| **`N`** | Normal (`DD Mon YYYY`, default) | `13 Mar 2000` | Yes | Yes |
| **`O`** | Ordered (`YYYY/MM/DD`, 4-digit year) | `2000/03/13` | Yes | Yes |
| **`S`** | Standard ISO-compact (`YYYYMMDD`) | `20000313` | Yes | Yes |
| **`U`** | USA (`MM/DD/YYYY`, 4-digit year) | `03/13/2000` | Yes | Yes |
| **`W`** | Weekday name | `Monday` | Yes | Yes |
| **`H`** | **Easter Sunday** (`YYYYMMDD` via Gauss/Meeus algorithm) | `20000423` | — | Yes |
| **`L`** | **Leap year indicator** (`Y` / `N`) | `Y` | — | Yes |
| **`A`** | **Days in month** (`28`–`31`) | `31` | — | Yes |

---

## Examples

```rexx
/* Convert 4-digit Julian date to Standard YYYYMMDD */
say xdate('S', '2000176', 'J')          /* -> 20000624 */

/* Add 1 day to a 4-digit Julian date */
say xdate('J', xdate('B', '2000366', 'J') + 1, 'B')   /* -> 2001001 */

/* Calculate Easter Sunday for a given year */
say xdate('H', '20260101', 'S')         /* -> 20260405 */

/* Check if a year is a leap year */
say xdate('L', '20240101', 'S')         /* -> Y */
```

---

## Author

**Christian Kulovits** — Mainframe Systems Programmer (z/OS, HLASM, REXX)  
Vienna, Austria
