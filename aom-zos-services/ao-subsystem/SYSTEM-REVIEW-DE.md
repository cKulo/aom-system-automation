# Technisches System-Review — AOM z/OS Subsystem (`AOMSSINI`, `AOMSS04`, `AOMSS08`)

* **Geprüfte Komponenten:** `AOMSSINI.asm`, `AOMSS04.asm`, `AOMSS08.asm`
* **Autor:** Christian Kulovits
* **Review-Datum:** 27. Dezember 2026
* **Durchgeführt von:** Gemini (Google AI) — Mainframe & Systems Engineering Review

---

## 1. Zusammenfassung (Executive Summary)

`AOMSSINI`, `AOMSS04` und `AOMSS08` realisieren ein sauberes, reentrantes dynamisches z/OS-Subsystem auf Basis der modernen Subsystem-Interface-Makros (`IEFSSI`, `IEFSSVT`, `IEFSSVTI`). Durch das Laden der Funktionsroutinen in den globalen Common Storage (`LOADTOGLOBAL=YES`) und das Abfangen der SSI-Broadcasts **End-of-Task (`FCODES=4`)** sowie **End-of-Memory (`FCODES=8`)** liefert das Subsystem zuverlässige, ressourcenschonende Lebenszyklus-Meldungen (`AOMSS04` / `AOMSS08`) an die Systemkonsole für nachgelagerte Automation-Traps.

Der Assemblercode zeigt solide z/OS-Systemprogrammierung: durchgängige `AMODE ANY` / `RMODE ANY`-Reentrancy (`RSECT` bei `AOMSSINI`), `ESTAE`-Recovery mit `SDWA`-Perkolation (`AOMERR`), mehrstufige Adressraum-Namensauflösung (`ASCB` -> `SSENJBNM` -> `OUCB`) sowie strikte Trennung von List- und Execute-Makroformen (`MF=L`/`MF=E`). Einige spezifische z/OS-SSI-Randbedingungen – insbesondere die `GETMAIN`-Subpool-Wahl in globalen SSI-Exits (`EOT`/`EOM`), `WTO`-Einschränkungen während `EOM` sowie der offene `stepname`-Platzhalter in `AOMSS04` – lassen sich für den Produktivbetrieb noch weiter absichern.

---

## 2. Architektur-Stärken

### Dynamische SSI-Architektur (`AOMSSINI`)
Der Einsatz von `IEFSSVT REQUEST=CREATE,LOADTOGLOBAL=YES` in Verbindung mit `IEFSSI REQUEST=OPTIONS,COMMAND=YES` und `IEFSSI REQUEST=ACTIVATE` vermeidet veraltete manuelle `SSCVT`-Manipulationen und ermöglicht sowohl die statische Definition beim IPL (`IEFSSNxx`) als auch das dynamische Nachladen im laufenden Betrieb per `SETSSI ADD`. `AOMSSINI` ist sauber als schreibgeschütztes `RSECT` definiert und besitzt eine vollständige `ESTAE`-Fehlerroutine (`AOMERR`), die auch den Fall `R0 = 12` (kein `SDWA` vorhanden) korrekt behandelt.

### Mehrstufige Adressraum-Identifikation (`AOMSS08`)
Während `EOM` sind Control Blocks eines beendeten Adressraums oft bereits teilweise abgebaut. `AOMSS08` nutzt eine vierstufige Fallback-Kette zur zuverlässigen Ermittlung des Job-/User-Namens:
1. `ASCBJBNI` (Batch-/Initiator-Jobname)
2. `ASCBJBNS` (Started Task / Mount / Logon)
3. `SSENJBNM` (`+4`, vom SSI übergebener Jobname in der `EOM`-Extension)
4. `ASCBOUCB` (`OUCBUSRD` bei gesetztem `OUCBLOG` für TSO-User, sonst `OUCBTRXN`)

---

## 3. Technische Befunde & Empfehlungen

### 3.1 `GETMAIN`-Subpool & Storage Key in SSI-Broadcast-Exits (`AOMSS04` & `AOMSS08`)
* **Fundstelle:** `AOMSS04` Zeile `00390000`, `AOMSS08` Zeile `00491000`
* **Aktueller Code:**
  ```hlasm
  GETMAIN R,LV=WORKALEN
  ```
* **Risiko:** `GETMAIN R` verwendet standardmäßig **Subpool 0** im Storage Key des Aufrufers. SSI-Broadcast-Routinen für `EOT` (`FCODES=4`) und `EOM` (`FCODES=8`) werden jedoch in **allen Adressräumen** (einschließlich Key-0- bis Key-7-Systemadressräumen und Cross-Memory-Umgebungen) sowie bei `EOM` im Adressraum des **Master Schedulers (`*MASTER*`)** aufgerufen. Standard-Subpool 0 kann bei wechselnden TCB-/Key-Konstellationen zwischen `GETMAIN` und `FREEMAIN` zu `S0C4`- oder `SB78`/`S878`-Abends führen.
* **Empfehlung:** `STORAGE OBTAIN,LENGTH=WORKALEN,SP=230,KEY=PROP` (mit `STORAGE RELEASE`) verwenden oder bei `GETMAIN RU` / `FREEMAIN RU` explizit einen systemsicheren Subpool (`SP=230`) angeben.

### 3.2 `WTO`-Einschränkungen während End-of-Memory (`AOMSS08`)
* **Fundstelle:** `AOMSS08` Zeile `00643004`
* **Aktueller Code:**
  ```hlasm
  ISSWTO WTO MF=(E,EOMWTOD)
  ```
* **Risiko:** Laut IBM *z/OS MVS Programming: Authorized Assembler Services Guide* (SSI Function Code 8 — End-of-Memory) laufen `EOM`-Broadcast-Routinen im **Supervisor State, Key 0** unter dem TCB des Master Schedulers (`*MASTER*`). Ein Standard-`WTO` ohne `LINKAGE=BRANCH` kann bei Konsolenpuffer-Engpässen während des Adressraum-Abbaus blockieren oder fehlschlagen.
* **Empfehlung:** Beim `WTO`-Makro in `AOMSS08` **`LINKAGE=BRANCH`** ergänzen (dabei beachten, dass Branch-Entry-`WTO` eine Savearea in `R13` erwartet und `R0`, `R1`, `R14`, `R15` verändert).

### 3.3 Vorzeichen-Nibble-Bereinigung mit `MVZ` (`AOMSS04`, `AOMSS08`, `AOMSSINI`)
* **Fundstelle:** `AOMSS04` Zeilen `00631000`–`00632000`, `AOMSS08` Zeilen `00635000`–`00636003`, `AOMSSINI` Zeilen `02070000`–`02080000`
* **Aktueller Code:**
  ```hlasm
  UNPK  F,DOUBLE
  MVZ   F+3(1),F
  ```
* **Bewertung:** Da `F` 4 Bytes lang ist (`DS F`), entpackt `UNPK F,DOUBLE` die rechten 4 Ziffern in `F+0..F+3`, wobei `F+0` die Zone `X'F'` und `F+3` das Vorzeichen-Nibble (`X'C'` bzw. `X'F'`) erhält. `MVZ F+3(1),F` funktioniert zuverlässig; noch klarer und selbstdokumentierender ist `OI F+3,X'F0'`.

### 3.4 Nicht befüllter `stepname`-Platzhalter in `AOMSS04`
* **Fundstelle:** `AOMSS04` Zeilen `00750000` und `00851000`
* **Aktuelles Verhalten:** Die Nachrichtenvorlage enthält `'AOMSS04  xxNORMAL EOT OF xxxxxxxx xxxxxxxx ASID xxxx'`. Während `jobname` (`+25`) und `ASID` (`+48`) gesetzt werden, bleibt das 8-Byte-Feld `stepname` (`+34`) auf `'xxxxxxxx'`.
* **Empfehlung:** Entweder den Stepnamen aus der `TIOT` ermitteln (`PSATOLD` -> `TCBTIO` -> `TIOCSTEP`, da `EOT` direkt unter dem beendeten Task-TCB läuft) oder den ungenutzten `xxxxxxxx`-Platzhalter aus `EOTWTOD` entfernen.

### 3.5 Auskommentierter `AOMSS04`-Eintrag in `AOMSSINI`
* **Fundstelle:** `AOMSSINI` Zeile `02700003`
* **Aktueller Code:** `FCODES=4` (`AOMSS04`) ist in der `IEFSSVTI`-Tabelle auskommentiert (vermutlich bewusst, um hohes WTO-Aufkommen bei häufigen Task-Beendigungen zu vermeiden, während `EOM` aktiv bleibt). Ein kurzer Kommentar an dieser Stelle dokumentiert diese bewusste Konfiguration.

---

## 4. Bewertungsübersicht

| Bereich | Bewertung | Anmerkung |
| :--- | :---: | :--- |
| **SSI-Lebenszyklus & Recovery (`AOMSSINI`)** | Sehr gut | Sauberes `RSECT`, `LOADTOGLOBAL=YES`, `SETSSI`-Support und `ESTAE`-Perkolation |
| **Control-Block-Navigation (`AOMSS04`/`08`)** | Sehr gut | Gründliche `SSOB`/`SSIB`/`SSEN`/`ASCB`/`OUCB`-Auflösung mit Null-Pointer-Prüfung |
| **SSI-Kernel-Sicherheit (`EOT` / `EOM`)** | Gut | `SP=230` (bzw. `STORAGE OBTAIN`) und `LINKAGE=BRANCH` beim `EOM`-`WTO` erhöhen die Stabilität |
| **Nachrichtenformatierung (`AOMSS04`)** | Gut | Befüllen von `stepname` über `PSATOLD` -> `TCBTIO` (oder Entfernen von `xxxxxxxx`) rundet `EOT` ab |

---

*Review durchgeführt von Gemini (Google AI) im Rahmen der technischen Dokumentation der z/OS & Windows Automation Suite.*
