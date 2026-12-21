# Readme

## Aktueller Quellstand: 0.5.7 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/drp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.5.6 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`, optional kategorienbezogen `AMBIENT_<KATEGORIE>`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

Für Ambient und MusicRP im RPTextStudio (ab 2.3.0 über „Persönliche Texte“ als neue lokalisierte persönliche Schlüssel anlegbar):

- `AMBIENT_DEFAULT`: eigene Ambient-Pooltexte in der gewählten RP-Ausgabesprache.
- Ambient-Kategorieschlüssel: `AMBIENT_NATURE`, `AMBIENT_BALANCE`, `AMBIENT_DREAM`, `AMBIENT_SHAPESHIFT`, `AMBIENT_SPIRITS`. Kategoriespezifisch vor dem Standardpool.
- `MUSIC_MARK` (Beispiel): eigener MusicRP-Pool für einen bestehenden Zauberschlüssel, nur bei aktiviertem MusicRP und erfolgreicher Zufallsprüfung. Normale persönliche Zaubertexte bleiben vorrangig.
- Ambient-Texte ohne Zielplatzhalter; MusicRP-Texte ebenfalls ohne Ziel-/Begleiterplatzhalter. `%%` ergibt ein Prozentzeichen. Sternchen-Emotes nutzen den bestehenden Ausgabeweg.
- Die Sonderpools sind in der bestehenden persönlichen Schlüsselsammlung gespeichert und können über deren gewöhnliche manuelle Textfunktion weiterhin ausdrücklich aufgerufen werden. Keine automatische neue Chat-Ausgabe. Leere/ungültige Pools oder nicht ausgewählte Sprachen ändern nichts an der Standardauswahl.

## Historischer Quellstand: 0.5.5 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `DruidenRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

### Sprachbezogene persönliche Textpools

Bei geschlossenem WoW die charakterbezogene SavedVariables-Datei zunächst sichern. Optionaler zusätzlicher Eintrag innerhalb der vorhandenen DB (Beispiel, keine vollständige Datei):

```lua
personalTextsByLocale = {
    deDE = { MARK = { "Mein eigener RP-Text." } },
    enUS = { MARK = { "My own RP line." } },
    frFR = { MARK = { "Mon texte RP." } },
},
```

Flache Listen oder `ziel`/`gruppe`-Pools; `%s` nur bei erlaubtem Ziel, `%%` für Prozentzeichen. Ungültige Zeilen (Steuerzeichen, Chat-Markup, fehlendes Ziel, leer oder über 255 Bytes) werden bei der neuen Auswahl übersprungen. Alte Pools bleiben sprachunabhängig und unverändert. `list` des jeweiligen AddOns enthält die Schlüssel der aktuellen Ausgabesprache und alte persönliche Schlüssel. Persönliche Ambient-/MusicRP-Poolverwaltung und Ergänzungsmodus folgen später.


## Historischer Quellstand: 0.5.4 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.5.3 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.5.2 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: Version `0.5.1`

Sechs neue Textschlüssel in DE/EN/FR: COWER, RAVAGE, TELEPORT_MOONGLADE, BERSERK, SHIFTING_POWER, TRACK_HUMANOIDS. Insgesamt 65 allgemeine RP-Schlüssel, je vier neue allgemeine Varianten, RAVAGE mit zwei zusätzlichen Feindziel-Emotes pro Sprache. Tiergestalt-Aktionen ausschließlich wortlos; nur RAVAGE nutzt ein feindliches Ziel. Die neuen Zielregeln gelten auch für persönliche Texte dieser sechs Schlüssel, alte persönliche Zielregeln unverändert. Keine neuen Events oder automatischen Chat-Ausgaben. Manuell per `/drp <Schlüssel>` nutzbar; Registry-Integration separat nach Merge. Anzeigenamen für neue Talente sind Referenznamen, kein bestätigter lokalisierter /cast-Name. Ingame-Abnahme offen.

## Historischer Quellstand: Version `0.5.0`

Erste redaktionelle Inhaltswelle: alle 59 bestehenden allgemeinen RP-Schlüssel in DE/EN/FR mit jeweils zwei neuen individuellen Varianten. Tiergestalt-Aktionen erhalten neue wortlose Emotes statt gesprochener Fülltexte; bestehende Basis- und persönliche Texte bleiben erhalten. Die rekursive Standard-Expansion entfällt. Alle fünf vorhandenen Volksprofile erhalten eigene wortlose BEAR/CAT-Pools und je zwei DREAM-Ambient-Varianten. Die zuvor leeren zielneutralen MARK/REJUVENATION-Pools der beiden Skyborne-Fraktionen erhalten eigene Texte. Bestehende Fraktionsfallbacks bleiben erhalten. Keine neuen Cast-Zuordnungen, Chat-Events oder Änderungen an der Zielauflösung. Ingame-Abnahme offen.

## Historischer Quellstand: Version `0.4.3`

Gemeinsame Konsolenhilfe, Status und Debug, `racial 0-100` und lesende Einstellungsabfragen für chance, cooldown, racial, language/lang und channel. Diagnose bleibt lokal; keine neuen Events oder Chat-Automatik. Bestehende Makros und Einstellungen bleiben erhalten.

## 0.4.2: Mehrsprachiger RP-Sprachschatz, Entwicklungsentwurf

Diese Erweiterung vertieft die eigenständige Rollenspielstimme für **Druiden in Tiergestalt und mit Naturmagie** in `deDE`, `enUS` und `frFR`. Die neuen `VoicesExpansion.lua`-Dateien werden nach den vorhandenen `Expansion.lua`-Texten geladen. Ihre Einträge erweitern bestehende Pools, ohne eigene Texte zu überschreiben.

- Fünf Zauberschlüssel: `BEAR`, `CAT`, `TRAVEL`, `REJUVENATION`, `MOONFIRE`. Pro Schlüssel eine neue gesprochene Zeile und eine beschreibende `*...*`-Geste je Sprache.
- Drei Ambient-Pools: `NATURE`, `SHAPESHIFT`, `DREAM`. Je zwei neue Varianten pro Pool und Sprache.
- 16 zusätzliche Texte pro Sprache, 48 je Klassen-AddOn. Alle Formulierungen sind original; keine Liedzitate.
- Die `*...*`-Kennzeichnung wird weiterhin vom bestehenden Klassen-Chat-Handler ausgewertet. Textpools enthalten bewusst keine Zielplatzhalter, damit ein Selbstzauber oder eine unabhängige Aktion nicht ein fremdes Ziel anspricht.
- Keine neuen AddOn-Events, kein Zugriff auf geschützte UI-Aktionen und kein automatischer Buff-Dank.
- Regressionstest in `tests/test_voices_expansion_20261128.py`. Vor der Freigabe den GitHub-Workflow sowie die Ingame-Ausgabe für `/say`, `/me` und Ambient prüfen.

**Versionierung:** Die TOC trägt für diese Entwicklung `0.4.2`; es wurde noch kein Release erstellt. Beim späteren Merge müssen RPTextStudio und RPAddOns die neuen Dateien und den Versionsstand übernehmen.

## MusicRP 0.4.1 und kreative Textüberarbeitung

Sechs optional abrufbare Songmotive und vier zusätzliche allgemeine Fähigkeiten-Pools mit selbst verfassten `/say`- und `/me`-Varianten in **deDE**, **enUS**, **frFR**. Songtitel sind nur interne Inspirations-Metadaten, keine reproduzierten Lyrics. Persönliche Texte, vorhandene Rassen- und Standardpools werden nicht überschrieben.

```text
/drp music on
/drp music chance 15
/drp music status
/drp music off
```

MusicRP ist standardmäßig deaktiviert. Die bestehenden Cooldown- und Chatregeln bleiben wirksam. Die TOC enthält die neue Versionsnummer **0.4.1** sowie die Runtime-Dateien `music/CreativeVoices.lua` und `music/MusicRP.lua`. RPTextStudio erkennt neuere Versionen im Development-Kanal nach Merge auf `main`; für Stable muss ein GitHub-Release `v0.4.1` mit passender TOC veröffentlicht werden. Vor Updates lokale Textanpassungen sichern und die Vorschau prüfen.

## Druiden RP

Eigenständiges WoW-RP-Chat-Add-on, abgeleitet vom Aufbau und Verhalten von
PaladinRP (Hannes Weichselbaum; Code MPL-2.0, RP-Texte CC BY-SA 4.0).
PaladinRP wird weder verändert noch als Abhängigkeit benötigt. Die Texte
sind neu für Druiden geschrieben.

## Ausbau 0.4.0: Zauber, Gestalten und Völker

Weitere **38 eigenständig verfasste Aktionstextpools** in DE/EN/FR;
zusammen mit dem bisherigen Bestand gibt es nun 59 allgemeine
RP-Schlüssel. Dazu gehören Mond- und Sternenzauber, Heilung,
Entgiftung, Gestaltwechsel sowie Katzen- und Bärenaktionen.
Die Schlüssel sind Textaktionen und behaupten keine Verfügbarkeit
eines Zaubers auf der aktuellen Stufe.

Beispiele: `/drp STARFIRE`, `/drp WILD_GROWTH`,
`/drp REVIVE`, `/drp POUNCE`, `/drp FRENZIED_REGENERATION`.
Die neuen `ziel`-Texte dürfen nur ein passendes freundliches oder
feindliches Ziel nennen. Ohne geeignetes Ziel wird ein allgemeiner
`gruppe`-Text gewählt. Alte persönliche Texte bleiben unverändert.

Bei den Himmelsgeborenen gibt es jetzt zwei getrennte Volksstimmen:
`SkyborneHighOrder` (Allianz) und `SkyborneWindshaper` (Horde).
Erkennung über die Rassen-ID (95 bzw. 96), ersatzweise über die
Fraktion; ein neutraler `Skyborne`-Fallback bleibt erhalten.
Vorhandene Nachtelfen- und Taurentexte werden nicht ersetzt.

## Beschreibung

Zufällige Rollenspieltexte für Druidenzauber und Gestalten, mit eigenen
Texten pro Charakter und Volkstexten für Nachtelfen, Tauren und
Himmelsgeborene (`Skyborne`).
Die Ausgabe erfolgt ausschließlich auf manuellen Aufruf.

## Dokumentation

[Sammlungsübersicht](https://github.com/Deathby-Snusnu/RPAddOns/blob/main/README.md) · [Changelog](CHANGELOG.md) ·
[Texteditor und Handbuch](https://github.com/Deathby-Snusnu/RPAddOns/blob/main/docs/RPTextStudio/HANDBUCH.md) ·
[Verpackung und gemeinsame Tests](https://github.com/Deathby-Snusnu/RPAddOns/blob/main/docs/VERPACKUNG.md)

Die gemeinsamen Handbücher sind über die oben verlinkten absoluten URLs auch im
einzelnen AddOn-Repository erreichbar; ein vollständiger Sammlungs-Checkout ist
dafür nicht erforderlich.

## Installation

Den Ordner `DruidenRP` aus dem ZIP in diesen Ordner entpacken:

```text
<WoW-Installationsordner>\<Client>\Interface\AddOns
```

Danach muss `AddOns\DruidenRP\DruidenRP.toc` vorhanden sein, ohne einen
zusätzlichen verschachtelten Projektordner. WoW neu starten, das Add-on in der
Charakterauswahl aktivieren und mit einem Druiden einloggen.

Das Installations-ZIP enthält Laufzeitdateien und Lizenz-/Rechtehinweise,
aber keine Entwicklungsdokumentation, Tests, Git- oder IDE-Dateien.
Gemeinsame Dokumentation und Tests sind im vollständigen Quellprojekt
verfügbar.

## Schnellstart

```text
/drp help
/drp list
/drp mark
/drp rejuvenation
/drp bear
/drp status
/drp chance 100
/drp cooldown 20
/drp channel SAY
/drp channel PARTY
/drp channel INSTANCE_CHAT
```

`/druidenrp` ist ein Alias. Standard: 30 Prozent Textchance, 20 Sekunden
Cooldown. Der erste Text ist sofort möglich. Chance und Cooldown gelten
auch für manuelle Befehle; Chance 0 deaktiviert die Ausgabe.
Nur Druiden können RP-Texte senden; andere Klassen können Einstellungen
anzeigen und ändern.

## Befehle

| Befehl | Funktion |
| --- | --- |
| `/drp` oder `/drp help` | Hilfe anzeigen |
| `/drp list` | Für den Charakter verwendbare Textschlüssel auflisten |
| `/drp list racial` | Schlüssel des aktuellen Volks auflisten |
| `/drp list all` | Rassen- und klassenspezifische Schlüssel mit Herkunft auflisten |
| `/drp <schlüssel>` | RP-Text versuchen |
| `/drp status` | Einstellungen anzeigen |
| `/drp chance <0-100>` | Textchance, ganze Zahl |
| `/drp cooldown <0-3600>` | Cooldown in Sekunden, ganze Zahl |
| `/drp channel` | Aktuellen Kanal anzeigen |
| `/drp channel <kanal>` | Kanal setzen |
| `/drp language [deDE\|enUS\|frFR]` | RP-Ausgabesprache anzeigen oder setzen |

Die Herkunfts- und Fallback-Regeln der drei Listenvarianten stehen im
[Listen-Handbuch](../../docs/LISTEN-HANDBUCH.md).

`/druidenrp` unterstützt dieselben Befehle. Groß-/Kleinschreibung der
Befehle und Textschlüssel spielt keine Rolle. Ungültige Zahlen,
Dezimalwerte und zusätzliche Argumente werden abgelehnt, nicht begrenzt.

Texte zwischen `*Sternchen*` werden als `/me`-Emote ausgegeben; die
Sternchen werden entfernt. Solche Handlungen verwenden immer `EMOTE`,
unabhängig vom eingestellten Sprachkanal. Die bestehende manuelle
Kanaleinstellung `EMOTE` bleibt ebenfalls unterstützt.

## Einstellungen

| Einstellung | Standard | Werte |
| --- | --- | --- |
| `outputLanguage` | `deDE` | `deDE`, `enUS`, `frFR` |
| `textChance` | `30` | Ganze Zahl 0-100 |
| `cooldown` | `20` | Ganze Zahl 0-3600 Sekunden |
| `chatChannel` | `SAY` | SAY, YELL, EMOTE, PARTY, RAID, INSTANCE_CHAT, AUTO |

Die Standardwerte stehen in [config/Settings.lua](./config/Settings.lua).
Alle Einstellungen und eigene Texte werden in `DruidenRP_CharacterDB` pro
Charakter gespeichert. Gültige gespeicherte Werte, einschließlich AUTO,
bleiben erhalten; ungültige Werte werden mit einer Meldung repariert.
Die RP-Ausgabesprache kann pro Charakter mit
`/drp language deDE|enUS|frFR` gewählt werden. Fehlende ältere Textpools
fallen auf Deutsch zurück.

Die Ausgabe erfolgt standardmäßig in SAY, auch wenn der Charakter in einer
Gruppe oder einem Schlachtzug ist. Der Kanal kann jederzeit per
`/drp channel <kanal>` gesetzt werden: SAY, YELL, EMOTE, PARTY, RAID,
INSTANCE_CHAT oder AUTO. PARTY, RAID und INSTANCE_CHAT sind damit gezielt
wählbar. AUTO wählt Instanzgruppe, Schlachtzug, Gruppe oder SAY, in dieser
Reihenfolge. Ein nicht verfügbarer Gruppenkanal wird gemeldet, nicht auf
einen öffentlichen Kanal umgeleitet. SAY/YELL verwenden die bekannte
Volkssprache, wenn verfügbar.

Ein abgelehnter Text startet keinen Cooldown. Bei einem erfolgreichen
Chat-API-Aufruf beginnt der Cooldown; Serverbeschränkungen lassen sich
damit nicht als erfolgreiche Zustellung bestätigen.

## Textschlüssel

| Bereich | Schlüssel |
| --- | --- |
| Segen | MARK, GIFT, THORNS |
| Heilung | REJUVENATION, REGROWTH, HEALING_TOUCH, TRANQUILITY |
| Unterstützung | INNERVATE, REBIRTH, BARKSKIN, NATURES_GRASP |
| Kampf | ROOTS, MOONFIRE, WRATH |
| Gestalten | BEAR, CAT, TRAVEL, AQUATIC, MOONKIN, TREE, FLIGHT |

Gestalten und Fähigkeiten sind Textkategorien, keine Prüfung auf bekannte
Zauber. Nicht alle Fähigkeiten existieren in jedem Classic-Client.
Nachtelfen, Tauren und Himmelsgeborene haben eigene Texte für MARK,
REBIRTH und NATURES_GRASP; andere Völker verwenden allgemeine Texte.
Dies beschreibt vorhandene Textdaten, nicht die im jeweiligen Client
spielbaren Völker.

`%s` wird durch den für den Schlüssel aufgelösten Namen ersetzt.
MARK, THORNS, REJUVENATION, REGROWTH, HEALING_TOUCH und INNERVATE verwenden
ein freundliches Ziel, sonst den eigenen Charakter. REBIRTH verwendet nur
ein freundliches Ziel. Gestalten, TRANQUILITY, BARKSKIN und NATURES_GRASP
verwenden keinen Zielnamen. Andere Schlüssel verwenden das aktuelle Ziel,
sofern vorhanden; das Add-on wählt kein Spielziel und bestätigt keinen
Zaubererfolg.

In strukturierten Pools wird mit Namen zuerst `ziel`, dann `gruppe`
versucht. Danach können auch zielunabhängige Einträge aus `ziel`
verwendet werden. Ohne aufgelösten Namen sind Einträge mit `%s` unbrauchbar.

## Makros

Wie PaladinRP reagiert das Add-on nicht automatisch auf Zauberereignisse.
Ein Makro kann Zauber und RP-Aufruf verbinden:

```text
#showtooltip Mal der Wildnis
/cast Mal der Wildnis
/drp mark
```

```text
#showtooltip Bärengestalt
/cast Bärengestalt
/drp bear
```

Zaubernamen an die Sprache und Version des Clients anpassen. Der Textaufruf
prüft nicht, ob der Zauber erfolgreich war: Ein fehlgeschlagener Zauber kann
ebenfalls einen RP-Text auslösen. Alternativ ist
`/run DruidenRP.TryText("MARK")` möglich.
Chatbeschränkungen des Clients gelten weiterhin; insbesondere in
SAY/YELL den Aufruf über einen manuellen Befehl oder Tastendruck auslösen.

`DruidenRP.TryText(key)` erwartet einen nicht leeren String und normalisiert
ihn auf Großbuchstaben. Die Funktion liefert `true` nach einem erfolgreichen
Chat-API-Aufruf, sonst `false`. Vor `PLAYER_LOGIN` werden Aufrufe mit einer
Meldung abgelehnt.

## Eigene Texte

Ein nutzbarer persönlicher Text hat Vorrang. Andernfalls wird der erste
vorhandene Locale-Pool gewählt: Volkstext der Ausgabesprache, allgemeiner
Text der Ausgabesprache, deutscher Volkstext, deutscher allgemeiner Text.
Ein vorhandener, aber unbrauchbarer Locale-Pool wird nicht übersprungen.
Eigene Texte können in `DruidenRP_CharacterDB.personalTexts` unter einem
großgeschriebenen Schlüssel abgelegt werden, zum Beispiel per Makro:

```text
/run DruidenRP_CharacterDB.personalTexts.MARK={"Die Wildnis begleitet Euch, %s.","Der Wald begleitet uns."}
```

Ohne aufgelösten Namen werden Einträge mit `%s` nicht ausgegeben.
Alternativ wird eine Tabelle mit `ziel = {...}` und `gruppe = {...}`
unterstützt. Liefert der persönliche Pool keinen nutzbaren Text, wird der
Locale-Pool versucht.
Zum Entfernen einer Anpassung:

```text
/run DruidenRP_CharacterDB.personalTexts.MARK=nil
```

Texte dürfen nach Ersetzung maximal 255 Bytes enthalten und keine
Zeilenumbrüche oder `|`-Chatmarkierungen.

## Projektstruktur

- [DruidenRP.toc](./DruidenRP.toc): Metadaten und Ladereihenfolge.
- [DruidenRP.lua](./DruidenRP.lua): Login und öffentliche `DruidenRP.TryText`-API.
- [config/Settings.lua](./config/Settings.lua): Standardwerte.
- [core/Database.lua](./core/Database.lua): Charakterdaten und Validierung.
- [core/Text.lua](./core/Text.lua): Poolauswahl und Platzhalterersetzung.
- [core/Chat.lua](./core/Chat.lua): Kanäle, Volkssprache und Textprüfung.
- [core/Cooldown.lua](./core/Cooldown.lua): Wartezeit nach Textausgabe.
- [core/Commands.lua](./core/Commands.lua): Chatbefehle.
- `locales/<locale>/Texts.lua`: Allgemeine Textkategorien auf Deutsch,
  Englisch und Französisch.
- `locales/<locale>/Racial.lua`: Nachtelfen-, Tauren- und Skyborne-Texte je
  Sprache.
- `locales/<locale>/Expansion.lua`: zusätzliche Laufzeittexte; vom
  Texteditor nicht bearbeitet.

Die Kernmodule verwenden die projektweit einheitlichen Funktionen
`BuildText`, `SendText`, `CooldownReady` und `StartCooldown`. `TryText` bleibt
die öffentliche manuelle Schnittstelle; Textauswahl und Priorität bleiben
druidenspezifisch.

Die Dateien unter `data/` sind nicht in der TOC-Ladefolge enthalten; die
Laufzeittexte liegen in den Locale-Dateien.

## Tests

Im Quellprojekt, nicht im Installations-ZIP, liegt
[tests/test_addon.lua](./tests/test_addon.lua). Vom Add-on-Ordner aus mit
Lua 5.1 oder 5.4 ausführen:

```powershell
lua tests\test_addon.lua
```

Der Test lädt die Dateien in TOC-Reihenfolge und simuliert die WoW-APIs.
Er prüft unter anderem Datenbankerhalt, Klassenbeschränkung,
Kanalwahl, Textgrenzen und Cooldown.

## Kompatibilität

Die TOC deklariert Interface `16001` und Version `0.4.0`. Im Spiel zeigt
`/dump select(4, GetBuildInfo())` die benötigte Interface-Version.
Die TOC-Version ist keine Zusage für jeden Classic- oder Beta-Build.
Erforderlich ist `C_ChatInfo.SendChatMessage`; ein Client mit ausschließlich
der alten globalen Chat-API wird mit einer Meldung abgewiesen.
Ein echter Test im WoW-Client steht noch aus; Lua-Tests prüfen nur die
simulierten APIs.

Eigener Namensraum, `/drp` und `DruidenRP_CharacterDB` vermeiden Konflikte
mit PaladinRP. Keine externe Bibliothek, kein automatischer Chat-Spam und
keine unfertige Einstellungsoberfläche. Konfiguration erfolgt per Chatbefehl.

## Lizenz

Dieses Add-on verwendet eine **geteilte Lizenzierung nach Dateityp**:

- Programmcode: **Mozilla Public License 2.0 (MPL-2.0)**, siehe
  [LICENSE](./LICENSE).
- RP-Dialoge, Emote-/Ambient-Texte und Übersetzungen: **CC BY-SA 4.0**, siehe
  [LICENSE-TEXTS](./LICENSE-TEXTS).
- Die verbindliche Zuordnung einer Lua-Datei steht in ihrem
  `SPDX-License-Identifier`.

Weitere Hinweise und der Markenhinweis stehen in [NOTICE](./NOTICE).

## Ambient-Erweiterung (21.10.2026)

Klassen- und rassenspezifisches, dreisprachiges Ambient-System; Konfiguration mit `/drp ambient`. Details in `AMBIENT.md`.
