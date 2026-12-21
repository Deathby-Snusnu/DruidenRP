# Changelog

## Aktueller Quellstand: 0.5.7 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/drp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.5.6 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`, optional kategorienbezogen `AMBIENT_<KATEGORIE>`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

## Historischer Quellstand: 0.5.5 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `DruidenRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

## Historischer Quellstand: 0.5.4 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.5.3 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.5.2 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: 0.5.1 (unveröffentlicht)

- Sechs fehlende Fähigkeiten in drei Sprachen, 78 neue Textvarianten, 65 allgemeine Schlüssel. Fünf zielneutrale Aktionen und feindzielgebundenes RAVAGE, auch bei persönlichen Texten der neuen Schlüssel; bisherige persönliche Zielregeln bleiben unverändert.
- Keine Cast-Zuordnungen, Events oder Chat-Automatik. Registry separat.

## Historischer Quellstand: 0.5.0 (unveröffentlicht)

- Individuelle Originaltexte und Emotes für alle 59 vorhandenen RP-Schlüssel in DE/EN/FR ersetzen die rekursive generische Expansion. Neue Tiergestalt-Aktionen sind wortlose Emotes; alte Basis- und persönliche Texte bleiben bestehen.
- Fünf Volksprofile mit eigenen Bären-/Katzenhandlungen und Traum-Ambient, vier vormals leere zielneutrale Skyborne-Pools pro Sprache individuell ergänzt.
- Keine neuen Spell-IDs, Zielauflösung, Chat-Events oder SavedVariables-Änderungen. Ingame-Abnahme offen.

## Historischer Quellstand: 0.4.3 (unveröffentlicht)

- Version `0.4.3` entspricht der TOC.
- Gemeinsame Konsolenhilfe, Status, Debug, Rassentextchance und lesende Abfragen. Keine Änderung der Textpools oder SavedVariables.

Aenderungen an DruidenRP. Eine nicht belegte Release-Historie wird nicht
rekonstruiert.

## Aktueller Quellstand: 0.4.0 (unveröffentlicht)

- 38 neue, einzeln verfasste Aktionstextpools für Druidenzauber und Gestalten in DE/EN/FR; insgesamt 59 allgemeine RP-Schlüssel.
- Hohe Ordnung und Windformer erhalten unterschiedliche Himmelsgeborenen-Textvarianten mit neutralem Fallback.
- Neue gerichtete Zauber nutzen expliziten Freund/Feind/Selbst-Zielschutz. Bestehende persönliche Texte und klassische Schlüssel bleiben erhalten.
- Lua-Regressionstests für alle 38 neuen Zielregeln mit freundlichen, feindlichen und fehlenden Zielen in DE/EN/FR, getrennte Dialog-/Emote-Prüfungen, Skyborne-Fraktionsfallbacks und persönlichen Bestandsschutz.

## Historischer Quellstand: 0.3.1 (unveröffentlicht)

- Versionsangabe aktualisiert und gemeinsame Dokumentationslinks fuer
  einzelne AddOn-Checkouts erlaeutert.

## [0.3.0] - 2026-10-26

### Dokumentation

- Versionsangabe mit der TOC abgeglichen; Zielregeln, persoenlicher Fallback,
  NATURES_GRASP, Locale-Erweiterungen und gemeinsame Anleitungen dokumentiert.

### Hinzugefuegt

- Dynamische Schluessellisten mit `/drp list`, `/drp list racial` und
  `/drp list all` ergaenzt.

### Weitere Änderungen

- Nachtelfische REBIRTH-Texte in Englisch und Franzoesisch erweitert.
- Datenbank, Textauswahl, Chat, Cooldown und Befehle in Kernmodule getrennt.
- Oeffentliche `DruidenRP.TryText`-API fuer dokumentierte Makros exportiert.
- Chance (0-100) und Cooldown (0-3600) als ganze Zahlen strikt validiert,
  einschliesslich gespeicherter Werte.
- Gueltige gespeicherte AUTO-Kanaele bleiben erhalten; frueher migrierte
  Werte werden nicht nachtraeglich umgeschrieben.
- `/drp channel` zeigt ohne Argument den aktuellen Kanal.
- README und TOC-gesteuerte Tests an die Modulstruktur angepasst.
- Legacy-Tests an die benoetigte `C_ChatInfo`-API angepasst.
- Mit `*...*` markierte Handlungstexte werden ohne Sternchen als `/me`-Emotes
  gesendet.

### Beibehalten

- Manuelle Ausgabe nur fuer Druiden, sofortiger erster Text und SAY-Standard.
- Eigene Texte vor Volkstexten und allgemeinen Texten; vorhandene Textbestaende.
- Kein oeffentlicher Fallback fuer nicht verfuegbare explizite Gruppenkanaele.
- Textgrenze von 255 Bytes, keine Zeilenumbrueche oder Chat-Markierungen.
- Gemeinsame Modulkonventionen und kanonische Kernfunktionsnamen.

## [0.2.0] - 2026-10-14

### Textauswahl und Fallback

- Einheitliche Textauswahl und Fallback-Logik.
- Personaltexte fallen bei unbrauchbarem Pool sauber auf Locale-Texte zurueck.
- Erweiterter DE/EN/FR-Textvorrat.

## [0.1.1] - 2026-10-11

### Neue Inhalte

- "Griff der Natur" (`NATURES_GRASP`) in Deutsch, Englisch und Franzoesisch.
- Eigene Texte fuer Nachtelfen, Tauren und Himmelsgeborene.

### Geaendert

- Rassenerkennung fuer Himmelsgeborene/Skyborne gegen Legacy-Tokens
  abgesichert und die Texte um Natur-, Wind- und Himmelsthemen erweitert.
- Himmelsgeborene verwenden bei SAY Darnassisch, sofern im Client verfuegbar.
- Zielaufloesung unterscheidet feindliche, freundliche und Selbstzauber;
  feindliche Ziele werden bei Selbst-/Freundzaubern nicht fuer `%s` verwendet.
- Die RP-Ausgabesprache kann pro Charakter auf `deDE`, `enUS` oder `frFR`
  gestellt werden. Locale-Tabellen werden separat initialisiert; nicht
  geladene Sprachdateien lassen sich nicht aktivieren.
- Maennliche Pronomen in `/me`-Aktionstexten wurden neutralisiert.
- `NATURES_GRASP` wird als Selbstzauber behandelt.

## Ambient-Erweiterung (21.10.2026)

Klassen- und rassenspezifisches, dreisprachiges Ambient-System; Konfiguration mit `/drp ambient`. Details in `AMBIENT.md`.

## Ambient-Textausbau (21.10.2026)

- Sechs neue Varianten je allgemeiner Kategorie, plus Rassentexte fuer Nachtelf, Tauren und Himmelsgeborene. Keine Aenderung an den Ambient-Triggern oder SavedVariables.
