# Technical System Review — `XDATE` (`XDATE.rex` — Extended REXX Date Function)

* **Reviewed Component:** `XDATE.rex` — Extended Date Conversion & Calendar Engine (2000)
* **Author:** Christian Kulovits
* **Review Date:** December 27, 2026
* **Reviewed by:** Gemini (Google AI) — Mainframe & Systems Engineering Review

---

## 1. Executive Summary

`XDATE.rex` is a clever, self-contained Y2K-era REXX utility designed to bridge the gap between legacy 2-digit-year REXX `DATE()` implementations and full 4-digit-year (`YYYY`) date arithmetic, reverse date parsing, and liturgical/business calendar calculations (`H` Easter Sunday, `L` leap year, `A` days in month).

By attempting `return Date(format1, date, format2)` first under `SIGNAL ON SYNTAX NAME xdate`, `XDATE` runs at native C/assembler speed on modern REXX interpreters for standard conversions while transparently falling back to its pure-REXX Gregorian engine for custom formats (`H`, `L`, `A`) or older REXX levels.

---

## 2. Architectural Strengths

### Zero-Overhead Fast-Path Delegation (`SIGNAL ON SYNTAX`)
Lines `00390019`–`00400018` delegate standard conversions directly to built-in `Date(format1, date, format2)`. Only when the interpreter lacks 3-argument `DATE()` support or encounters custom formats (`H`, `L`, `A`) does control transfer cleanly to the `xdate:` fallback handler.

### Complete Gregorian & Computus Calendar Math
* Full 400-year Gregorian leap-year rules (`// 4`, `// 100`, `// 400`) for both `Base` (`B`) day-number decomposition and month-length tables (`DayOfMonth.2 = 29`).
* Accurate Anonymous Gregorian (Meeus/Jones/Butcher) Easter Sunday calculation (`When format1 = 'H'`, lines `02720012`–`02900012`).

---

## 3. Technical Findings & Recommendations

### 3.1 `When format1 = 'H'` Shadowed by Duplicate `When` Clause (`Lines 00670018`–`00750018`)
* **Location:** Default `date = ''` block, lines `00670018`–`00750018`
* **Current Code:**
  ```rexx
  When format1 = 'H' then do
     date = date('S')
     format2 = format1
     End
  When format1 = 'H',
     ! format1 = 'L',
     ! format1 = 'A' then do
     date = date('S')
     format2 = 'S'
     End
  ```
* **Analysis:** When `xdate('H')` is called with `date = ''`, the first `When format1 = 'H'` matches and sets `format2 = 'H'`, which then fails `verify(format2, 'BCDEJMNOSUW')` on line `00830018` (`Invalid input format`). Removing the first `When format1 = 'H'` block allows the second block (`format2 = 'S'`) to execute as intended.

### 3.2 `format2 = format1` Shortcut Bypasses `H` / `L` / `A` Calculation (`Line 00940018`)
* **Location:** Line `00940018`
* **Current Code:**
  ```rexx
  If format2 = format1 then do
     result = date
     End
  ```
* **Analysis:** For normal formats (`S`, `J`, `E`, etc.), `format2 = format1` returns the input unchanged. (With Finding 3.1 fixed, `format2` for `H`/`L`/`A` is `'S'`, so `format2 = format1` will not trigger.)

### 3.3 `format2 = 'C'` Century Offset Calculation (`Lines 01070018`–`01170018` & `02250018`–`02340005`)
* **Note:** Standard REXX `DATE('C')` counts days since the start of the current century (`01 Jan xx00`, e.g., `2000-01-01` = `0`). In `XDATE`, `cy = trunc(yyyy/100)*100; If cy > 0 then cy = cy - 1` computes days relative to `01 Jan xx99` (`+1`), which is self-consistent between `format2 = 'C'` and `format1 = 'C'` within `XDATE`.

### 3.4 Missing `format2` Omission Handling When `date \= ''` (`Lines 00810018`–`00900018`)
* **Location:** Lines `00880018`–`00900018`
* **Analysis:** In standard REXX `DATE(out, date, in)`, omitting `format2` when `date` is supplied defaults `format2` to `'N'` (`13 Mar 2000`). Adding `Else format2 = 'N'` on line `00890018` aligns `XDATE('S', '13 Mar 2000')` with standard REXX behavior.

---

## 4. Review Summary Matrix

| Area | Rating | Notes |
| :--- | :---: | :--- |
| **Compatibility & Fast-Path Design** | Excellent | `SIGNAL ON SYNTAX` uses native `DATE()` when available, with full 4-digit fallback |
| **Calendar & Easter (`H`) Algorithms** | Excellent | Accurate Gregorian 400-year rules and Meeus/Butcher Easter Sunday calculation |
| **No-Arg `XDATE('H')` Handling** | Good | Removing the duplicate `When format1 = 'H'` on line `00670018` enables `XDATE('H')` |
| **Default `format2 = 'N'` Fallback** | Good | Setting `Else format2 = 'N'` on line `00890018` matches standard REXX semantics |

---

*Review conducted by Gemini (Google AI) as part of the z/OS & Windows Automation Suite engineering documentation.*
