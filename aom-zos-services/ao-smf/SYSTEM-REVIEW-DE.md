# Technisches System-Review — z/OS SMF Dump & Selection Suite (`SMFU1`, `SMFU2`, `SMFU3`, `EDSS`)

* **Geprüfte Komponenten:** `SMFU1.asm`, `SMFU2.asm`, `SMFU3.asm`, `EDSS.rex`, `SMFDUMP.mbr`, `SASMFA.mbr`
* **Autor:** Christian Kulovits
* **Review-Datum:** 27. Dezember 2026
* **Durchgeführt von:** Gemini (Google AI) — Mainframe & Systems Engineering Review

---

## 1. Zusammenfassung (Executive Summary)

Zusammen bilden `SMFU1`, `SMFU2`, `SMFU3` und `EDSS` eine durchgängige, praxiserprobte z/OS-Systemlösung für ein klassisches Mainframe-Betriebsproblem: das automatische Ermitteln der exakten Zeitabdeckung von `SMFDUMP`-GDG-Generationen, ohne archivierte Bänder aus DFSMShsm zurückladen zu müssen (Recall).

Sowohl bei initialen Dumps (`SMFDUMP.mbr`) als auch bei Konsolidierungsläufen über mehrere Generationen (`SASMFA.mbr`) filtert `SMFU1` alte Dump-Header und -Trailer (`X'02'`/`X'03'`) heraus, während `SMFU2` und `SMFU3` den neuen **SMF-Record Type 2** auf DASD-Zielen von 18 auf 42 Bytes (`X'002A'`) erweitern und mit den exakten Start- und End-Zeitstempeln der enthaltenen SMF-Daten versehen. `EDSS` liest diese Zeitbereiche einmalig per `IDCAMS PRINT COUNT(2) HEX` aus, speichert sie in einer persistenten `CONTROL`-Datei (`SY2.CONTROL`), überspringt migrierte Bandgenerationen ohne DFSMShsm-Recall (`LISTDSI NORECALL`) und übergibt die generierte JCL (`//*DUMPIN` / `//*LOGSMF`) direkt an den `INTRDR`.

Die Architektur ist im Produktiveinsatz bewährt (belegt durch `SY2.CONTROL`); einige kleinere Hinweise zu Link-Edit-Attributen, `CLOSE DCB` und zur Überlappungsprüfung in `EDSS` sind nachfolgend dokumentiert.

---

## 2. Architektur-Stärken

### Dreistufige Exit-Architektur (`SMFU1` -> `SMFU2` -> `SMFU3`)
* **`SMFU1` (`USER1`)** unterdrückt beim Zusammenführen mehrerer GDG-Generationen (`SASMFA.mbr`) alle eingehenden SMF-Records vom Typ `X'02'` (Dump Header) und `X'03'` (Dump Trailer) per `RC=4`, sodass alte Einzel-Header das konsolidierte Archiv nicht verunreinigen.
* **`SMFU2` (`USER2`)** erweitert den Type-2-Header auf DASD-Zielen (`DEVCLASS \= X'80'`) von 18 auf 42 Bytes (`X'002A'`) und übergibt die Adresse seines `TIME1`-Zeitstempelblocks über das 3-Wort-User-Feld von `IFASMFDP` (`ST 0,8(,2)`) direkt an `SMFU3`.
* **`SMFU3` (`USER3`)** öffnet das DASD-Ausgabe-Dataset im Update-Modus (`OPEN (DCB,UPDAT)`) und schreibt die exakten Start- und End-Zeitstempel (`SMFXTME`/`SMFXDTE`, `SMFXETME`/`SMFXEDTE`) direkt in den Type-2-Record zurück.

### GDG-Caching ohne DFSMShsm-Recall (`EDSS` + `CONTROL`)
* `EDSS` prüft mittels `LISTDSI("'"dsn"'" NORECALL)` auf `SYSREASON = 9` (migriertes Dataset) und bedient bekannte Zeitbereiche direkt aus `CONTROL` – teure Band-Mounts entfallen vollständig.
* `SY2.CONTROL` zeigt die lückenlose Zeitstempel-Kontinuität über aufeinanderfolgende Generationen hinweg (z. B. Ende von `G3225V00` um `130306` und Beginn von `G3226V00` um `130306`).

---

## 3. Technische Befunde & Empfehlungen

### 3.1 Link-Edit-Attribute (`REUS` / `NORENT`) vs. optionale `RENT`-Allokation in `SMFU2` (`SMFU2.asm`, Zeilen `00190200`–`00191401`)
* **Fundstelle:** `SMFU2.asm`, Zeilen `00190200`–`00191401`
* **Aktuelles Verhalten:** `IFASMFDP` lädt `USER2` (`SMFU2`) einmalig beim Step-Start und ruft den Exit anschließend sequenziell für jeden einzelnen SMF-Record mit derselben 3-Wort-Parameterliste auf (`0(,2)` = Record-Adresse, `4(,2)` = DDNAME-Adresse, `8(,2)` = 4-Byte-User-Work-Word, das von `IFASMFDP` mit `0` initialisiert und über sämtliche `USER2`- und `USER3`-Aufrufe hinweg unverändert weitergereicht wird). Das Ablegen von `TIME1`, `TIME98`, `TIME99` und `FLAGS` im eigenen `CSECT` funktioniert bei der für `IFASMFDP`-Batch-Exits üblichen Bindung als `REUS` / `NORENT` absolut zuverlässig.
* **Wichtiger Hinweis für den Linkage Editor:** Da `SMFU2` `FLAGS` und `TIME*` direkt im Modul verändert, darf das Lademodul **nicht** mit `RENT` gebunden oder in die schreibgeschützte `LPA` gestellt werden (dies würde bei `OI FLAGS,FLG2ND` zu einem `S0C4-4`-Schutzfehler führen).
* **Optionale Erweiterung (nur falls `RENT` / `LPA` gewünscht ist):** Falls `RENT` benötigt wird, fordert `SMFU2` den 32-Byte-Arbeitsbereich **genau einmal beim allerersten Aufruf** (wenn `L 7,8(,2)` / `LTR 7,7` noch `0` ist) per `STORAGE OBTAIN,LENGTH=32,SP=0` an, speichert den Zeiger in `8(,2)` (dem persistenten `IFASMFDP`-User-Word), verwendet ihn bei allen folgenden Record-Aufrufen wieder und gibt ihn am Ende in `SMFU3` einmalig per `STORAGE RELEASE` frei.

### 3.2 `SMFU1` Read-Only-Reentrancy (`SMFU1.asm`, Zeile `00010000`)
* **Fundstelle:** `SMFU1.asm`, Zeile `00010000`
* **Bewertung:** `SMFU1` verwendet keinerlei veränderlichen Speicher im Modul und kehrt sauber über `RETURN (14,12),T,RC=(15)` zurück (`RENT` und `REUS`). Durch `SMFU1 RSECT` (statt `CSECT`) prüft der Assembler die Read-Only-Reentrancy direkt beim Assemblieren.

### 3.3 `CLOSE DCB` bei vorzeitigem Ausstieg in `SMFU3` (`SMFU3.asm`, Zeilen `00140312`–`00143012`)
* **Fundstelle:** `SMFU3.asm`, Zeilen `00140312`–`00143012`
* **Aktuelles Verhalten:** Nach erfolgreichem `OPEN (DCB,UPDAT)` verzweigen Prüfungen wie `CLI SMF2RTY,X'02'` / `BNE RETURN` direkt nach `RETURN`, ohne zuvor `CLOSE DCB` auszuführen.
* **Empfehlung:** Eine Sprungmarke `CLOSERET` direkt vor `CLOSE DCB` (Zeile `00170002`) einführen, damit `DCB` auf jedem Fehlerpfad nach `OPEN` sauber geschlossen wird.

### 3.4 Überlappungsprüfung in `EDSS` vergleicht Startzeit mit vorheriger Startzeit (`EDSS.rex`, Zeile `02530000`)
* **Fundstelle:** `EDSS.rex`, Zeilen `02450000`–`02580000`
* **Aktueller Code:** `range = word(concat.i, 2)` speichert die vorherige *Startzeit* statt der vorherigen *Endzeit* (`word(concat.i, 3)`).
* **Empfehlung:** `range = word(concat.i, 3)` setzen, um echte zeitliche Überschneidungen zwischen zwei Dumps zu erkennen.

### 3.5 Vereinfachung der Intervallbedingung & `xdate` (`EDSS.rex`, Zeilen `02260000` & `01641011`)
* **Empfehlung:** `If smfxdte <= edate & smfydte >= sdate Then Do` ersetzt die doppelte ODER-Abfrage in Zeile `02260000`; `xdate(...)` kann bei Bedarf direkt durch Standard-REXX `DATE(...)` ersetzt werden.

---

## 4. Bewertungsübersicht

| Bereich | Bewertung | Anmerkung |
| :--- | :---: | :--- |
| **End-to-End-SMF-Architektur** | Sehr gut | Nahtlose Pipeline `SMFU1` -> `SMFU2` -> `SMFU3` -> `CONTROL` -> `EDSS` -> `INTRDR` |
| **Vermeidung von DFSMShsm-Recalls** | Sehr gut | `LISTDSI NORECALL` + `CONTROL`-Cache verhindert unnötige Band-Mounts |
| **Exit-Link-Edit & `CLOSE`-Hygiene** | Gut | `REUS`/`NORENT`-Hinweis bei `SMFU2` dokumentieren + `CLOSE DCB` auf Fehlerpfaden in `SMFU3` |
| **Überlappungslogik (`EDSS`)** | Gut | Mit `range = word(concat.i, 3)` wird gegen die vorherige *Endzeit* geprüft |

---

*Review durchgeführt von Gemini (Google AI) im Rahmen der technischen Dokumentation der z/OS & Windows Automation Suite.*
