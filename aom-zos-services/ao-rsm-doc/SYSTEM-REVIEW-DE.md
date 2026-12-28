# Technisches System-Review — `RDL` (`RDL.rex` — System Automation Profile & Resource Reporter)

* **Geprüfte Komponente:** `RDL.rex` — Automated Operation Methods (AOM) ISPF-Tabellen- & EXEC-Dokumentationsgenerator (`Version 01.59`, 2000–2009)
* **Autor:** Christian Kulovits
* **Review-Datum:** 27. Dezember 2026
* **Durchgeführt von:** Gemini (Google AI) — Mainframe & Systems Engineering Review

---

## 1. Zusammenfassung (Executive Summary)

`RDL.rex` ist ein leistungsfähiges z/OS-ISPF/REXX-Dokumentations- und Abhängigkeits-Reporting-Werkzeug für das **Automated Operation Methods (`AOM`)**-Automationsframework. Es liest relationale ISPF-Konfigurationstabellen (`KAOKXSYT`, `<profile>RS`, `RE`, `AC`, `AM`, `PR`, `SC`), löst gerichtete azyklische Abhängigkeitsgraphen (Vorgänger und Nachfolger) auf und erzeugt einen druckfertigen **132-spaltigen ASA-Vorschub-Report (`SYSPRINT`)** inklusive Duplexdruck-Ausrichtung, dynamischem Inhaltsverzeichnis (`TOC`), quersynchronisierten Automation-EXEC-Listings (`LMMLIST` / `LMGET`) sowie deduplizierten Quellcode-Anhängen (`SOURCE`-Option).

Das Programm zeigt klassische Mainframe-Systemarchitektur: rekursive Graph-Traversierung mit Zyklen- und Bereitschaftsprüfung (`CheckPredecessor`), zeilengenaue ASA-Seitenumbruchsteuerung (`H.LINES = 108`) und ein einstufiges Nachtragen von Seitenzahlen im Inhaltsverzeichnis (`TOC.$L`). Einige kleinere Syntax- und Logikpunkte – insbesondere ein doppelter Punkt in der `EXPOSE`-Liste von `PrintTrailer` (`TOC..`), eine fehlende `SYMBOL()`-Prüfung bei `TABAM` sowie die Weitergabe der `(SOURCE)`-Option beim automatischen ISPF-Start – sollten für volle Betriebssicherheit behoben werden.

---

## 2. Architektur-Stärken

### Graphbasierte Vorgänger-/Nachfolger-Auflösung (DAG)
In `LoadIspfTables` (`TABPR`) baut `RDL.rex` bidirektionale Adjazenzlisten (`RS.rs.PR.*` und `RS.rs.SU.*`) im Hauptspeicher auf. `ListResourcePredecessor` und `ListResourcePredSucc` durchlaufen diesen Abhängigkeitsgraphen rekursiv (`ListSuccessor` / `ListSuccPred`) und prüfen über `CheckPredecessor(s)`, dass eine abhängige Ressource erst dann unter einem Ast ausgegeben wird, wenn alle ihre Vorgänger bereits verarbeitet wurden (`RS.p.Status = 1`).

### Duplex-fähige ASA-Drucksteuerung & Dynamisches Inhaltsverzeichnis
* **`Put`, `PrintHeader` und `PrintTrailer`** erzeugen 132-Byte-ASA-Steuerdatensätze (`'1'`, `'0'`, `'-'`, `'+'`, `' '`) und berechnen den exakten Zeilenverbrauch (`l = 1, 2, 3`) bezogen auf eine Seitenhöhe von 108 Zeilen (`H.LINES = 108`).
* **Duplexdruck-Ausrichtung:** Bei `H.NEWREPORT = 1` fügt `PrintHeader` automatisch eine Leerseite ein (`If H.PAGE//2 = 0`), sodass jedes Hauptkapitel beim beidseitigen Druck auf einer neuen rechten Vorderseite beginnt.
* **Einstufiges TOC-Backfilling:** `TOC` merkt sich Kapitelüberschriften zunächst mit `TOC.i.$Page = '?'`; sobald `Put` die erste Inhaltszeile des Kapitels ausgibt, werden alle offenen Seitenzahlen (`Do i = TOC.$L To TOC.0`) automatisch eingesetzt.

### Intelligente Quellcode-Deduplizierung (`MBR.`-Stem)
Bei aktiver `SOURCE`-Option werden Automation-EXECs aus den Ressourcen-Aktivitäten (`FormatAC`) einmalig ausgegeben und in `MBR.eName` vermerkt. Weitere Ressourcen, die dasselbe EXEC verwenden, erhalten einen kompakten Querverweis (`see Resource Definition <name>`), und der Anhang (`ListExec '*'`) überspringt bereits gedruckte Member (`MBR.eName = 0`).

---

## 3. Technische Befunde & Empfehlungen

### 3.1 Syntaxfehler in der `EXPOSE`-Liste von `PrintTrailer` (Zeile `09190057`)
* **Fundstelle:** `PrintTrailer`, Zeile `09190057`
* **Aktueller Code:**
  ```rexx
  PrintTrailer: Procedure expose (Globals) LID H. TOC..
  ```
  `TOC..` enthält zwei Punkte am Ende, was beim ersten Aufruf von `PrintTrailer` (spätestens beim ersten Seitenumbruch) einen REXX-Syntaxfehler (**Error 40**) auslöst.
* **Empfehlung:** Den überzähligen Punkt entfernen:
  ```rexx
  PrintTrailer: Procedure expose (Globals) LID H. TOC.
  ```

### 3.2 Fehlende `SYMBOL()`-Prüfung & `Leave` in der `TABAM`-Schleife (`LoadIspfTables`, Zeilen `07730000`–`07950000`)
* **Fundstelle:** `LoadIspfTables`, Zeilen `07730000`–`07950000`
* **Aktueller Code:**
  ```rexx
  If rc = 0 then do until rc > 0
     rs = RS.amrname.Index
  ```
  1. Im Gegensatz zu `TABRE`, `TABAC`, `TABPR` und `TABSC` fehlt bei `TABAM` die Prüfung `if symbol('RS.'amrname'.Index') = 'VAR'`. Enthält `TABAM` eine verwaiste Nachricht zu einer nicht existierenden Ressource, wird `rs` zum Literal `'RS.<name>.INDEX'`.
  2. In der inneren Schleife `Do a = 1 to RS.rs.AC.0` (Zeile `07920000`) beendet `Leave` die Suche nach dem ersten Treffer – falls mehrere Aktivitäten dieselbe Kombination `(ACTION, APARM)` nutzen, erhält nur die erste Aktivität die Zuordnung.
* **Empfehlung:** Den Block in `if symbol('RS.'amrname'.Index') = 'VAR' then do ... end` einschließen und `Leave` entfernen, falls mehrere Aktivitäten dieselbe `(ACTION, APARM)`-Kombination teilen können.

### 3.3 Verlust der `SOURCE`-Option beim automatischen ISPF-Start (Zeilen `00121000`–`00150000`)
* **Fundstelle:** Hauptprogramm, Zeilen `00121000`–`00150000`
* **Aktueller Code:**
  ```rexx
  If sysvar('SYSISPF') = 'NOT ACTIVE' then do
     "PDF CMD(%"sysvar('SYSICMD') Profile")"
     Exit 0
     End
  ```
  Wird `RDL` direkt aus TSO `READY` (ohne aktives ISPF) gestartet, ruft es sich selbst über `PDF CMD(...)` neu auf, übergibt dabei aber nur `Profile` und verliert eine angegebene `(SOURCE)`-Option.
* **Empfehlung:** Die geparste `option` beim Neuaufruf mitgeben:
  ```rexx
  If option \= '' Then "PDF CMD(%"sysvar('SYSICMD') Profile "("option")")"
                 Else "PDF CMD(%"sysvar('SYSICMD') Profile")"
  ```

### 3.4 Leere `"Automation EXEC"`-Überschrift bei `NOSOURCE` (Zeilen `02970007`–`02980007`)
* **Fundstelle:** `ListResourceDefinition`, Zeilen `02970007`–`02980007`
* **Aktueller Code:** Wenn `SOURCE = "N"` gesetzt ist, kehrt `FormatExec` zwar sofort ohne Ausgabe zurück, `ListResourceDefinition` druckt zuvor aber dennoch die Überschrift `Automation EXEC <name>`.
* **Empfehlung:** Die Bedingung auf `If RS.EXECNAME <> '' & SOURCE = 'Y' Then Do` erweitern.

### 3.5 Weitere Bereinigungshinweise
* **Leere Schleife (Zeilen `08000000`–`08020000`):** `Do i = 1 to RS.rs.AC.0; End` in `LoadIspfTables` hat keine Funktion und kann entfernt werden.
* **Ungenutzte Prozedur `FormatPR` (Zeilen `05630057`–`05900000`):** Wurde durch `FormatPRSU` (kombinierte Vorgänger-/Nachfolger-Spalten) abgelöst und wird nicht mehr aufgerufen.
* **Hinweis für öffentliches GitHub-Repo (Zeilen `09290057`–`09310057`):** In `PrintTrailer` stehen noch interne Organisationsbezeichnungen (`Austrian Airlines ITSOC`). Vor dem Upload in ein öffentliches GitHub-Repository empfiehlt sich eine Neutralisierung oder Parametrisierung dieser Zeilen.

---

## 4. Bewertungsübersicht

| Bereich | Bewertung | Anmerkung |
| :--- | :---: | :--- |
| **Abhängigkeitsgraph & DAG-Traversierung** | Sehr gut | Saubere bidirektionale `PR`/`SU`-Indizierung mit `CheckPredecessor`-Prüfung |
| **ASA-Drucksteuerung & Duplex-Umbruch** | Sehr gut | Exakte Zeilenbudget-Verwaltung, Duplexdruck-Ausrichtung und einstufiges TOC |
| **ISPF-Tabellen & LM-Integration** | Gut | Nach Korrektur von `TOC..` und `SYMBOL()`-Prüfung bei `TABAM` vollständig abgesichert |
| **TSO-/ISPF-Aufrufverhalten** | Gut | Weitergabe von `(option)` bei `PDF CMD(...)` erhält `SOURCE` beim Start aus TSO READY |

---

*Review durchgeführt von Gemini (Google AI) im Rahmen der technischen Dokumentation der z/OS & Windows Automation Suite.*

