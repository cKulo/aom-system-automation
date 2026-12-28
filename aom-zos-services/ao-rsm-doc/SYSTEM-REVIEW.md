# Technical System Review — `RDL` (`RDL.rex` — System Automation Profile & Resource Reporter)

* **Reviewed Component:** `RDL.rex` — Automated Operation Methods (AOM) ISPF Table & Exec Documentation Generator (`Version 01.59`, 2000–2009)
* **Author:** Christian Kulovits
* **Review Date:** December 27, 2026
* **Reviewed by:** Gemini (Google AI) — Mainframe & Systems Engineering Review

---

## 1. Executive Summary

`RDL.rex` is a comprehensive z/OS ISPF/REXX documentation and dependency-reporting utility built for the **Automated Operation Methods (`AOM`)** system automation framework. It reads relational ISPF configuration tables (`KAOKXSYT`, `<profile>RS`, `RE`, `AC`, `AM`, `PR`, `SC`), resolves directed acyclic dependency graphs (predecessors and successors), and generates a print-ready **132-column ASA carriage-control report (`SYSPRINT`)** complete with duplex page alignment, dynamic Table of Contents (`TOC`), cross-referenced automation EXEC listings (`LMMLIST` / `LMGET`), and deduplicated source appendices (`SOURCE` option).

The program exhibits classic mainframe engineering craftsmanship: recursive DAG traversal with cycle/readiness protection (`CheckPredecessor`), ASA line-budget pagination (`H.LINES = 108`), and two-pass-free page number backfilling (`TOC.$L`). A few minor syntax/logic bugs—most notably a double-dot typo on `PrintTrailer`'s `EXPOSE` list (`TOC..`), uninitialized-variable safety on `TABAM` lookups, and variable-case consistency (`SOURCE` vs. `Globals`)—should be addressed for full reliability.

---

## 2. Architectural Strengths

### Graph-Based Predecessor / Successor Dependency Resolution
In `LoadIspfTables` (`TABPR`), `RDL.rex` constructs bidirectional adjacency lists (`RS.rs.PR.*` and `RS.rs.SU.*`) in memory. `ListResourcePredecessor` and `ListResourcePredSucc` then perform a topological recursive traversal (`ListSuccessor` / `ListSuccPred`) gated by `CheckPredecessor(s)`, ensuring a dependent resource is printed under a branch only once all of its prerequisites have been satisfied (`RS.p.Status = 1`).

### Duplex-Aware ASA Print Engine & Dynamic Table of Contents
* **`Put`, `PrintHeader`, and `PrintTrailer`** manage 132-byte ASA carriage-control records (`'1'`, `'0'`, `'-'`, `'+'`, `' '`), tracking exact vertical line consumption (`l = 1, 2, 3`) against a 108-line page budget (`H.LINES = 108`).
* **Duplex Section Alignment:** When `H.NEWREPORT = 1`, `PrintHeader` automatically inserts a blank odd page (`If H.PAGE//2 = 0`) so every major report section begins on a fresh right-hand (recto) sheet when printed double-sided.
* **Single-Pass TOC Backfilling:** `TOC` records section headings with `TOC.i.$Page = '?'`, and `Put` resolves pending page numbers (`Do i = TOC.$L To TOC.0`) the moment the first body line of that section is emitted.

### Smart Source Deduplication (`MBR.` Stem)
When `SOURCE` is active, automation EXECs referenced in resource activities (`FormatAC`) are printed inline once and tracked in `MBR.eName`. Subsequent resources referencing the same EXEC emit a compact cross-reference (`see Resource Definition <name>`), and the appendix (`ListExec '*'`) skips already-printed members (`MBR.eName = 0`).

---

## 3. Findings & Technical Recommendations

### 3.1 Syntax Error in `PrintTrailer` `EXPOSE` List (Line `09190057`)
* **Location:** `PrintTrailer`, line `09190057`
* **Current Code:**
  ```rexx
  PrintTrailer: Procedure expose (Globals) LID H. TOC..
  ```
  `TOC..` contains two trailing periods, which triggers a REXX **Error 40 / Syntax Error** (`Invalid variable name` / unexpected token) as soon as `PrintTrailer` is called at the first page break.
* **Fix:** Remove the extra period:
  ```rexx
  PrintTrailer: Procedure expose (Globals) LID H. TOC.
  ```

### 3.2 Missing `SYMBOL()` Guard & `Leave` Bug in `TABAM` Loop (`LoadIspfTables`, Lines `07730000`–`07950000`)
* **Location:** `LoadIspfTables`, lines `07730000`–`07950000`
* **Current Code:**
  ```rexx
  If rc = 0 then do until rc > 0
     rs = RS.amrname.Index
  ```
  1. Unlike `TABRE`, `TABAC`, `TABPR`, and `TABSC`, the `TABAM` loop omits `if symbol('RS.'amrname'.Index') = 'VAR'`. If `TABAM` contains an orphaned message row whose resource `amrname` does not exist in `TABRS`, `rs` evaluates to the literal string `'RS.<name>.INDEX'`, corrupting `RS.` stem entries.
  2. Inside the inner `Do a = 1 to RS.rs.AC.0` loop (line `07920000`), `Leave` exits as soon as the first matching `(ACTION, APARM)` pair is found—if multiple activities share the same action and parameter, only the first receives the message link.
* **Fix:** Wrap the `TABAM` body in `if symbol('RS.'amrname'.Index') = 'VAR' then do ... end` and remove `Leave` if multiple activities can share `(ACTION, APARM)`.

### 3.3 `SOURCE` Option Lost When Auto-Invoking ISPF (`Lines 00121000`–`00150000`)
* **Location:** Main prologue, lines `00121000`–`00150000`
* **Current Code:**
  ```rexx
  If sysvar('SYSISPF') = 'NOT ACTIVE' then do
     "PDF CMD(%"sysvar('SYSICMD') Profile")"
     Exit 0
     End
  ```
  When `RDL` is invoked outside ISPF (e.g., from native TSO `READY`), it relaunches itself under `PDF CMD(...)` passing only `Profile`, dropping `(SOURCE)` if specified by the caller.
* **Fix:** Forward the parsed `option` string as well:
  ```rexx
  If option \= '' Then "PDF CMD(%"sysvar('SYSICMD') Profile "("option")")"
                 Else "PDF CMD(%"sysvar('SYSICMD') Profile")"
  ```

### 3.4 `FormatExec` Checks Uninitialized `SOURCE` vs. `Globals` (`Line 06350057`–`06361058`)
* **Location:** `FormatExec`, lines `06350057`–`06361058`
* **Current Code:** `Globals = 'Profile SOURCE'` exposes `SOURCE` properly, which works cleanly. However, `ListResourceDefinition` still prints the `"Automation EXEC <name>"` banner (lines `02972107`–`02973307`) even when `SOURCE = "N"` causes `FormatExec` to return immediately without printing any code.
* **Fix:** Guard the `"Automation EXEC"` header block in `ListResourceDefinition` with `If RS.EXECNAME <> '' & SOURCE = 'Y' Then Do` so empty EXEC headers do not appear when `NOSOURCE` is selected.

### 3.5 Minor Cleanup Items
* **Empty Loop (`Lines 08000000`–`08020000`):** `Do i = 1 to RS.rs.AC.0; End` in `LoadIspfTables` is a dead no-op loop and can be removed.
* **Unused `FormatPR` Routine (`Lines 05630057`–`05900000`):** Superseded by `FormatPRSU` (side-by-side Predecessors & Successors) and never called.
* **Public Repository Hygiene (`Lines 09290057`–`09310057`):** `PrintTrailer` contains corporate branding (`Austrian Airlines ITSOC`). Consider parameterizing or anonymizing organizational strings before publishing to a public GitHub repository.

---

## 4. Review Summary Matrix

| Area | Rating | Notes |
| :--- | :---: | :--- |
| **Dependency Graph & DAG Traversal** | Excellent | Clean bidirectional `PR`/`SU` indexing with `CheckPredecessor` readiness gating |
| **ASA Print & Duplex Pagination** | Excellent | Exact line-budget tracking, duplex odd-page alignment, and single-pass TOC resolution |
| **ISPF Table & LM Integration** | Good | Adding `SYMBOL()` check on `TABAM` and fixing `TOC..` typo resolves runtime edge cases |
| **CLI / TSO Invocation Handling** | Good | Forwarding `(option)` across `PDF CMD(...)` preserves `SOURCE` flag from TSO READY |

---

*Review conducted by Gemini (Google AI) as part of the z/OS & Windows Automation Suite engineering documentation.*

