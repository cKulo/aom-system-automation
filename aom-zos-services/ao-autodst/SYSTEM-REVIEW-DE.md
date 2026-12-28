# Technisches System-Review — `AUTODST` (`AUTODST.exec` — Sysplex-Zeitumstellungs-Orchestrator)

* **Geprüfte Komponente:** `AUTODST.exec` — Automatisierter Daylight Saving Time (CET/CEST) Transition Manager (`Version 01.34`, 1998–2009)
* **Autor:** Christian Kulovits
* **Review-Datum:** 27. Dezember 2026
* **Durchgeführt von:** Gemini (Google AI) — Mainframe & Systems Engineering Review

---

## 1. Zusammenfassung (Executive Summary)

`AUTODST.exec` ist ein ausgereifter, praxiserprobter z/OS-Automations-Orchestrator für die halbjährliche Zeitumstellung (`CET` ↔ `CEST`) in einem Multi-LPAR-Sysplex. Anstatt die Uhrzeitumstellung nur als Einzelereignis zu behandeln, löst `AUTODST` alle kritischen betrieblichen Herausforderungen auf dem Mainframe: mehrstufiges Herunterfahren zeitkritischer Subsysteme, Operator-Hinweise für den Sysplex Timer, unmittelbare Synchronisation nach der Hardware-Meldung `IEA271I` (CICS & OMEGAMON) sowie den Schutz vor der doppelten Stunde (`02:00–03:00`) bei der Rückstellung im Oktober.

Die Architektur zeigt tiefes z/OS-Systemwissen – darunter das direkte Auslesen des `CVT`-Zeitzonen-Offsets (`CVT + X'130'`), die Adressraum-Abfrage über `RxASCB`, sich selbst neu aktivierende `TOD`-/`WTO`-Trap-Ketten sowie eine saubere `DOM`-Bereinigung hervorgehobener Konsolenmeldungen. Einige wenige Randfälle – insbesondere die Prüfung von `AOREPID` in Zeile `00530001`, die vierfach verschachtelten Hochkommas in `TRAP ADD(...99)` sowie der Mitternachtsüberlauf bei `time('S')+120` – sind nachfolgend dokumentiert.

---

## 2. Architektur-Stärken

### Schutz vor der doppelten Stunde im Herbst (`SET ST` → `PASSED ST`)
Bei der Rückstellung im Oktober (`03:00 CEST → 02:00 CET`) wird das Zeitfenster `02:00–02:59` zweimal durchlaufen. Ein zu früher Wiederanlauf von Datenbanken oder Job-Schedulern während des ersten `02:00`-Durchlaufs würde doppelte Zeitstempel oder inkonsistente Log-Reihenfolgen riskieren. `AUTODST` trennt daher sauber zwischen `SET ST` (Prüfung des Stopps und Konsolen-Sperrhinweis) und `PASSED ST` (erst um `03:01:00` nach Ablauf der doppelten Stunde), bevor `RCF START` für `ST`-Ressourcen abgesetzt wird.

### Direkte `CVT`-Offset-Prüfung & Kalenderberechnung
* **`GetVars`** liest den aktuellen z/OS-Zeitzonen-Offset direkt aus dem Hauptspeicher (`Storage(10,4)` → `CVT + 304` (`CVTTZ`), umgerechnet mit `1.048576 / 3600`) und vergleicht ihn dynamisch mit `TZSTOFF` (`+1`) und `TZDSTOFF` (`+2`).
* **`GetLastSundayOfMonth`** berechnet den letzten Sonntag im März und Oktober für jedes beliebige Jahr (inklusive Jahreswechsel nach Oktober) exakt per REXX-Basisdatum (`date('B')`), ganz ohne statische Jahrestabellen.

### Aktive Konsolenmeldungs-Verwaltung (`DoWTO` / `DOMLM`)
Hervorgehobene Aktionsmeldungen (`DESC=(2,11,12)`) über `ZINFO` speichern ihre WTO-Nummer in `AOM.Exec.<exec>.WTONR` (`SHARVPUT`) und werden beim nächsten Schritt automatisch per `DOM` gelöscht, sodass die Master-Konsole frei von veralteten Action-Messages bleibt.

---

## 3. Technische Befunde & Empfehlungen

### 3.1 Verschachtelte Hochkommas in `TRAP ADD(...99)` (`Zeilen 01940005`–`01970005` & `02480005`–`02500005`)
* **Fundstelle:** `PREPARE DST` (`01940005`–`01970005`) und `PREPARE ST` (`02480005`–`02500005`)
* **Aktueller Code:**
  ```rexx
  "TRAP ADD("Trap"99)",
       "WTO('IEA271I ETR TIME OFFSET CHANGES *')",
       "ACTION('TRAP ADD("Trap"99T) TOD(*)",
               "ACTION(''EX "Src.Exec" ''''SET DST'''''')",
               "LOG ENABLE')",
       "LOG ENABLE"
  ```
* **Bewertung:** Die vierfach verschachtelten Hochkommas (`''''SET DST''''`) innerhalb von `ACTION('TRAP ADD(...)')` sind schwer lesbar und empfindlich gegenüber Parser-Änderungen. Da der in `START` (Zeile `01510000`) gesetzte `IEA271I`-Trap ohnehin direkt `AUTODST` mit `AOTTYPE = 'WTO'` aufruft, ließe sich der Übergangszustand (`'DST'`/`'ST'`) alternativ direkt über eine `SHARV`-Statusvariable in `IEA271I:` auswerten.

### 3.2 `AOREPID`-Prüfung im `WTO`-Zweig (`Zeilen 00530001`–`00550001`)
* **Fundstelle:** `WTO`-Verarbeitung, Zeilen `00530001`–`00550001`
* **Aktueller Code:**
  ```rexx
  If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .
                        Else Parse Var AOTEXT msgid .
  ```
* **Analyse:** `GLBVGET('AOREPID')` liefert den **Returncode** des Variablenzugriffs (`0`, wenn `AOREPID` existiert, ungleich `0`, wenn nicht vorhanden) – keinen booleschen Wahrheitswert! In REXX wird `If 0` als **falsch** ausgewertet, sodass bei gesetztem `AOREPID` (`RC = 0`) der `Else`-Zweig ausgeführt wird.
* **Empfehlung:** Da `AOREPID` bereits in Zeile `00450001` gelesen wurde (`Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID'`), direkt den Inhalt prüfen:
  ```rexx
  If AOREPID \= '' Then Parse Var AOTEXT . msgid .
                   Else Parse Var AOTEXT msgid .
  ```

### 3.3 Mitternachtsüberlauf bei `time('S')+120` (`Zeile 02140005`)
* **Fundstelle:** `SET DST`, Zeile `02140005`
* **Hinweis:** `time('S')+120` übergibt Sekunden seit Mitternacht. Bei einem manuellen Testlauf kurz vor Mitternacht (`> 23:58:00`) würde der Wert `86399` überschreiten. Mit `(time('S')+120) // 86400` ist der Wert auch um Mitternacht immer gültig.

---

## 4. Bewertungsübersicht

| Bereich | Bewertung | Anmerkung |
| :--- | :---: | :--- |
| **Sysplex-DST/ST-Orchestrierung** | Sehr gut | 3-stufiges Herunterfahren, `IEA271I`-Hook, `PASSED ST`-Schutz und Auto-Rearm |
| **z/OS-Interna & Datumsberechnung** | Sehr gut | Direkte `CVTTZ`-Abfrage und exakte `GetLastSundayOfMonth`-Logik |
| **WTO- / Reply-ID-Auswertung** | Gut | `If AOREPID \= ''` statt `If GLBVGET('AOREPID')` in Zeile `00530001` korrigieren |
| **Trap-Syntax & Wartbarkeit** | Gut | Vereinfachung der verschachtelten Hochkommas in `TRAP ADD(...99)` empfohlen |

---

*Review durchgeführt von Gemini (Google AI) im Rahmen der technischen Dokumentation der z/OS & Windows Automation Suite.*
