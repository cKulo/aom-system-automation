# GSM.CLS – Object REXX Class for GSM Modems

Eine objektorientierte Bibliothek in **Object REXX (ooRexx)** zur Steuerung von GSM-Modems über die serielle Schnittstelle mittels AT-Befehlen. Die Klasse unterstützt sowohl den **Text-Modus** als auch den **PDU-Modus** (Protocol Description Unit) für das Senden, Empfangen und Verwalten von SMS-Nachrichten.

## Features

* **Verbindungsmanagement:** Öffnen, Konfigurieren (Baudrate, Handshake, Timeouts) und Schließen von seriellen COM-Ports via `RXCOMM`.
* **AT-Befehls-Engine:** Synchrones Senden von AT-Befehlen inkl. Puffer-Scanning und Auswertung von Statuscodes (`OK`, `ERROR`, `+CMS ERROR`).
* **URC-Handling:** Verarbeitung von *Unsolicited Result Codes* (eingehende Anrufe, Netzstatus, neue SMS-Benachrichtigungen wie `+CMTI`, `+CMT`, `+CDS`).
* **SMS-Funktionalität (GSM 07.05):**
  * Senden, Lesen, Auflisten und Löschen von SMS.
  * Integrierter **PDU-Encoder & -Decoder** (7-Bit GSM-Alphabet, Semi-Octet-Adresskonvertierung, Zeitstempel, Message-Typen).
* **Modem- & Netzwerkkontrolle (GSM 07.07):** PIN-Verwaltung, Netzbetreiber-Abfrage (`+COPS`), Signal- und Statusindikatoren (`+CIND`).

## Voraussetzungen

* **Object REXX** (z. B. Open Object Rexx / ooRexx oder IBM Object REXX)
* **RXCOMM Bibliothek** (`RXCOMM.DLL` / `RxCommLoadFuncs`) für den Zugriff auf die serielle Schnittstelle
* **AOMRS.CLS** (wird über `::REQUIRES` eingebunden)

## Schnellstart / Verwendungsbeispiel

```rexx
/* Beispiel: GSM-Modem initialisieren und eine SMS senden */
gsm = .GSM~new
gsm~SetPortName("COM1")

if gsm~Open("COM1") then do
   if gsm~Setup("ATZ") then do
      /* PIN prüfen und ggf. eingeben */
      if gsm~QueryPIN == "SIM PIN" then
         gsm~EnterPIN("1234")

      /* SMS-Format auf PDU oder TEXT setzen */
      gsm~SetMessageFormat("PDU")

      /* SMS senden */
      sms. = gsm~SendMessage("+436641234567", "Hallo aus Object REXX!")
      say "Sendestatus:" sms.!ERROR "Referenz:" sms.!MR
   end
   gsm~Close
end

::REQUIRES "GSM_rb21V4.cls"
```

## Architektur-Überblick

* **`::CLASS GSM`**: Hauptklasse für die Kommunikation mit dem Modem und die Kapselung der AT-Befehle.
* **PDU-Routinen (`::ROUTINE`)**: Eigenständige Hilfsroutinen am Ende der Datei für Bit-Manipulationen, 7-Bit-Zeichensatz-Konvertierung (`C2AlphaNumeric` / `AlphaNumeric2C`) und PDU-Parsing (`BuildSmsSubmit`, `ParsePDU`).

## Lizenz & Autor

Copyright (c) 2004 Christian Kulovits. Alle Rechte vorbehalten.
