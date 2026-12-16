## Bildunterschiede der Schleiede-Szene (2026-12-16)

Die beiden abweichenden Bildstichproben wurden pixelweise verglichen. Bei Frame 23.000 unterscheiden sich 784/98.304 Pixel (0,80 %), bei Frame 28.000 sind es 860/98.304 (0,87 %). Die Unterschiede liegen jeweils im oberen rechten Bildbereich beim Antennenmodell und seiner Umgebung. 268 beziehungsweise 322 Pixel haben eine Kanalabweichung über 4.

Die Ursache ist weiterhin ungeklärt. Der Dialog und die gespeicherten Handlungsflags stimmen in den geprüften Kategorien überein. `compare_runtime_frames.py BUILD_RUN REFERENZ_RUN --images` liefert bei unterschiedlichen Frames nun Pixelzahlen und Begrenzungen. Abweichende Hashes behalten den Fehlerstatus.

## Schleiede-Lagerschlüssel-Szene (2026-12-16)

Die Szene wurde nach einem Kartenwechsel am Galaktik-Gebäude in beiden ROMs mit demselben vorbereiteten Spielstand ausgeführt. Beide setzten das Flag für den verlorenen Lagerschlüssel, blendeten den Grunzer aus und Looker ein. Die Spielstände haben gültige Prüfsummen.

**9/10 Speicherkategorien (90 %)** stimmen direkt überein. Nach gesonderter Ausweisung dreier zulässiger Zufallsvariablen stimmen **10/10 Kategorien (100 %)** im geprüften Umfang überein. Zwei von vier Bildstichproben waren bytegleich. Die vollständige Handlung bis zu dieser Szene wurde nicht durchgespielt.

`make_veilstone_key_fixture.py QUELLSAVE TESTSAVE EINGABEN` bereitet den Ablauf vor. `verify_veilstone_key_saves.py TESTSAVE BUILD_SAVE REFERENZ_SAVE` prüft die gespeicherten Ergebnisse.

## Schleiede-Lagerhauswache (2026-12-16)

Build und Referenz liefen mit einem vorbereiteten Spielstand vor der Lagerhauswache jeweils 12.500 Frames in melonDS DS 1.4.0. Beide zeigten den Galactic-Dialog und schoben den Spieler auf dieselbe Position zurück. Vier von fünf Bildstichproben waren gleich. Die letzte Stichprobe nach dem Speichern unterschied sich.

**9/10 Speicherkategorien (90 %)** stimmen direkt überein. Nach gesonderter Ausweisung zweier zulässiger Zufallsvariablen stimmen **10/10 Kategorien (100 %)** im geprüften Umfang überein. Die Speicherblock-Prüfsummen sind gültig. Flags blieben unverändert.

`make_veilstone_warehouse_fixture.py QUELLSAVE TESTSAVE EINGABEN` bereitet den Test vor. `verify_veilstone_warehouse_saves.py TESTSAVE BUILD_SAVE REFERENZ_SAVE` prüft die gespeicherten Ergebnisse. Die spätere Freigabe des Lagerhauses und der vollständige Weg dorthin wurden dabei nicht getestet.

## Mondstein in Ewigenau (2026-12-16)

Build und Referenz liefen mit demselben vorbereiteten Spielstand und denselben Eingaben jeweils 12.500 Frames in melonDS DS 1.4.0. Beide sammelten genau einen Mondstein an der versteckten Fundstelle und setzten ausschließlich Flag 958. Alle geprüften Speicherblock-Prüfsummen sind gültig.

**9/10 Speicherkategorien (90 %)** stimmen direkt überein. Nach gesonderter Ausweisung dreier zulässiger Zufallsvariablen stimmen **10/10 Kategorien (100 %)** im geprüften Umfang überein. Die vier Bildstichproben waren ebenfalls gleich.

`make_eterna_moon_fixture.py QUELLSAVE TESTSAVE EINGABEN` bereitet einen passenden Ewigenau-Spielstand vor. `verify_eterna_moon_saves.py TESTSAVE BUILD_SAVE REFERENZ_SAVE` prüft die Ergebnisse. Der Test belegt diese Fundstelle aus einer vorbereiteten Position. Der Weg dorthin bleibt ungeprüft.

## Versteckte Entwicklungsitems (2026-12-16)

Die Quellenprüfung verknüpft jetzt versteckte Items über ihre Flag-IDs mit den Kartenereignissen. Sie erfasst Koordinaten, Menge und Suchbereich. Für **30/48 ausgewählte Entwicklungsregeln mit Item (62,5 %)** gibt es mindestens einen versteckten Fundstellenkandidaten.

Zusammen mit sichtbaren Fundstellen, Skripten und Märkten haben 48/48 Regeln mindestens einen Kandidaten. Storybedingungen und begehbare Einzelkacheln bleiben ungeprüft. Sechs gezielte Tests bestanden. Die Spiel-ROM blieb unverändert.

## Entwicklungsitems im Spezialmarkt (2026-12-16)

Der Eisstein wird im Marktquellcode jetzt über seinen Renegade-Namen angesprochen. Er belegt weiterhin den ursprünglichen Contest-Pass-Slot. Der neu gebaute ROM-Hash bleibt `5634ae9a503dd593e70f9e4a2f0727975f522ecb`.

Die Quellenprüfung berücksichtigt nun auch Spezialmärkte. Für **26/48 ausgewählte Entwicklungsregeln mit Item (54,17 %)** gibt es einen Marktkandidaten. Für 48/48 gibt es mindestens einen sichtbaren, geskripteten oder Markt-Kandidaten. Die Prüfung wertet Storybedingungen, versteckte Items und tatsächlichen Zugang nicht aus. Drei gezielte Tests bestanden.

## Prüfung geänderter Binärdateien (2026-12-16)

Gegenüber dem festgehaltenen Platinum-Basiscommit wurden **1.568/1.568 geänderte versionierte Binärdateien (100 %)** als PNG mit gültiger Signatur oder als zugehöriger vier Byte großer Sprite-Schlüssel erkannt. Es gab 1.067 PNG-Dateien und 501 Schlüssel. Die Prüfung kontrolliert das Dateiformat und die Zuordnung der Schlüssel, keine Bildinhalte oder unveränderten Basisdateien.

`python3 tools/renegade/audit_changed_binary_assets.py` wiederholt die Prüfung. Unbekannte geänderte Binärdateien führen zum Fehlerstatus.

## Build aus frischer Git-Kopie (2026-12-16)

Der Stand `7f9f728997bb45f2667db9eea5f26bbd7e5c4860` wurde frisch ausgecheckt. Nach Bereitstellung des Metroskrew-SDK und der lokalen Meson-Subprojekte wurden die Quelldateilisten neu erzeugt und die US-ROM mit QEMU gebaut. Alle 14.018 Buildschritte liefen erfolgreich durch.

Die neue ROM hat dieselbe SHA-1-Prüfsumme wie der bisherige Build `5634ae9a503dd593e70f9e4a2f0727975f522ecb`. Damit ist der frische Build mit diesen Abhängigkeiten reproduziert. Die Prüfsumme ist kein Nachweis vollständiger Gleichheit mit Renegade Platinum.

## Gespeicherter Honigbaum-Zustand (2026-12-16)

Die Routine zum Bestreichen stimmt nach Normalisierung der Aufrufadressen überein. **19/19 Aufrufstellen (100 %)** wurden ihren Zielen zugeordnet. Sieben externe Helfer stimmen bytegenau überein. Die lokalen Auswahlroutinen, Zufallszahlengenerator und Division wurden gesondert verglichen. Die tiefere Fehlerausgabe der Assertion bleibt ungeprüft.

Damit sind die geprüften Pfade für erneutes Bestreichen, Auswahl und Speicherung auf Codeebene nachvollzogen. Ein vollständiger Laufzeittest aller Baum- und Spielstandkonstellationen steht aus. Die Spiel-ROM blieb unverändert.

## Honigbäume und Munchlax-Auswahl (2026-12-16)

**7/7 geprüfte Auswahl- und Zeitroutinen (100 %)** stimmen nach Normalisierung der Aufrufadressen mit der Referenz überein. Das umfasst die Auswahl der Baumgruppe, des Slots, der Tabelle und der Munchlax-Bäume sowie das Schütteln und die Sechs-Stunden-Prüfung. Zufallszahlengenerator und Division wurden zusätzlich verglichen. Die Fehlerausgabe hinter einer fehlgeschlagenen Assertion wurde nicht vollständig geprüft.

Die Artenabfrage wurde zusätzlich mit normalisierten Aufrufen verglichen. Die verschobenen Zeiger auf die 21 Karten-IDs und die drei Tabellenindizes wurden separat geprüft. Die externen Aufrufziele der Artenabfrage haben in beiden ROMs dieselben Adressen.

**18/18 Tabelleneinträge (100 %)** stimmen in beiden ROMs und den editierbaren Quelldaten überein. Auch das gesamte Begegnungsarchiv ist bytegleich. Die Prüfung umfasst keine vollständige Spielrunde und belegt keine Gesamtquote für die Erreichbarkeit aller 493 Arten.

Das Prüfwerkzeug ist `tools/renegade/verify_honey_selection.py`. Die Spiel-ROM blieb unverändert.

## Wiederprüfung der Overlay-Diagnose (2026-12-16)

Die Neuprüfung vergleicht den Build, die saubere US-Rev.-0-ROM und die Renegade-Referenz. 117 Overlays sind zwischen sauberer ROM und Ziel unverändert. Drei davon, 61, 66 und 97, haben im Build andere Dateilängen. Overlay 97 enthält das Hauptmenü mit GBA-Migration. Seine Datei ist im Build um 1.280 Bytes kürzer. Die Prüfroutine kann diese Längendifferenz derzeit nicht auf einzelne Funktionen oder Datenbereiche zurückführen.

Für die 114 gleich langen Overlay-Dateien wurden 167.052 Bytes Thumb-Aufrufe mit identischen absoluten Zielen und 51.832 Bytes mögliche interne Zeigerverschiebungen gefunden. 34.564 Bytes Aufrufmuster sowie 10.892 weitere Bytes bleiben ungeklärt. Diese Musteranalyse ist eine Diagnose über gemischte Code- und Datenbereiche. Sie ersetzt keinen Funktionsvergleich. GBA-Save-Migration und die übrigen Funktionen der drei Overlays brauchen gezielte Prüfung.

Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Overlay-Adressen im Rohvergleich (2026-12-16)

Der Diagnosevergleich betrachtet die **117 Overlays**, die zwischen sauberem Platinum und der Referenz unverändert sind. Bei 114 davon sind die Dateilängen im Build und in der Referenz gleich. Die Overlays 61, 66 und 97 haben unterschiedliche Längen und werden gesondert ausgewiesen.

Im gleich langen Bestand erkennt das Werkzeug 51.832 Bytes möglicher interner Zeigerverschiebungen und 167.052 Bytes Thumb-Aufrufe mit identischer absoluter Zieladresse. Weitere 34.564 Bytes entfallen auf nicht zugeordnete Aufrufmuster und 10.892 Bytes auf sonstige ungeklärte Unterschiede. 2.190.252 Bytes sind direkt gleich. Die Analyse arbeitet auf gemischten Code- und Datenbereichen. Die erkannten Muster belegen keine vollständige semantische Gleichheit.

`audit_overlay_relocations.py SAUBERE_ROM BUILD_ROM REFERENZ_ROM --output bericht.json` erzeugt die Zuordnung pro Overlay. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Direkter ROM-Vergleich (2026-12-16)

Der Vergleich liest beide ROMs direkt. **53.301/53.301 gültige NARC-Mitglieder (100 %)** stimmen in 214 Archiven überein. 32 Mitglieder liegen außerhalb der deklarierten GMIF-Größe und innerhalb der tatsächlichen Datei. Sie sind in dieser Quote enthalten. Es gibt keine fehlenden FAT-IDs, keine abweichenden Pfadzuordnungen und keine abweichenden sonstigen Nicht-NARC-Dateien.

ARM7 stimmt bytegenau überein. ARM9 und 116/122 Overlay-Dateien unterscheiden sich roh. Die Overlay-Metadaten enthalten unter anderem unterschiedliche Ladeadressen. Der Rohvergleich weist diese Unterschiede aus und bewertet sie nicht als Spielmechanikfehler. Beide Header melden Revision 1, unabhängig vom Dateinamen der Referenz.

`audit_rom_equivalence.py BUILD_ROM REFERENZ_ROM --output bericht.json` erstellt den Bericht und liefert bei ungeklärten Binärunterschieden einen Fehlerstatus. Der aktuelle Lauf liefert deshalb Status 1. Engine-Äquivalenz und vollständige Laufzeit bleiben offen. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Gehorsam eines fremden Pokémon bei Roark (2026-12-16)

Ein vorbereiteter Spielstand enthält ein Chelast auf Level 60 mit abweichender Besitzer-ID und ohne Orden. Build und Referenz gewannen den Roark-Kampf in jeweils 36.000 Frames und erhielten den Kohle-Orden, 99× TM76 und das Vergabe-Flag. **8/9 Kategorien stimmen direkt überein**. Nach gesonderter Ausweisung der drei Zufallsvariablen stimmen **9/9 Kategorien** im geprüften Umfang überein. Beide Spielstände haben gültige Prüfsummen.

Die Variablen betreffen das tägliche Level, den Villa-Besucher und dessen Nachricht. Die Besucherberechnung liefert Werte von 0 bis 14 oder 255 für keinen Besucher. Die Vergleichsoption prüft diese Grenzen. Die Routinen zur Besucherinitialisierung und täglichen Auswahl stimmen nach Aufrufnormalisierung überein. Die beiden Besuchertabellen wurden an ihren verschobenen Adressen verglichen.

`make_roark_test_fixture.py QUELLE SAV EINGABEN --traded` erzeugt eine Testkopie mit fremder Besitzer-ID. Die Referenz und der Build erlaubten in diesem Versuch den Kampf mit dem hochstufigen Pokémon. Die Spiel-ROM blieb unverändert. Alternative Kampfverläufe und alle möglichen Besitzerkonstellationen sind damit nicht geprüft. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Roark mit aktuellem Build im Emulator (2026-12-16)

Build und Referenz liefen mit demselben vorbereiteten Spielstand und denselben Eingaben jeweils 36.000 Frames in melonDS DS 1.4.0. Beide erhielten den Kohle-Orden, 99× TM76 und das Vergabe-Flag. **8/9 Kategorien stimmen direkt überein**. Die beiden Unterschiede innerhalb der Variablentabelle betreffen das tägliche Zufallslevel (60 gegenüber 86) und die zufällige Villa-Nachricht (4 gegenüber 0). Beide Wertepaare liegen im jeweiligen Bereich. Nach gesonderter Ausweisung stimmen **9/9 Kategorien** im geprüften Umfang überein. Beide Spielstände haben gültige Prüfsummen.

`verify_gym_saves.py roark BUILD_SAV REFERENZ_SAV --allow-random-fields` prüft die begrenzten Zufallsfelder und meldet andere Variablenabweichungen weiterhin. Ohne den Schalter bleibt der Vergleich strikt. Die Eingabefolge in `make_roark_test_fixture.py` entspricht jetzt dem ausgeführten Lauf. Der vorbereitete Spielstand enthält ein Chelast auf Level 60. Der natürliche Weg zur Arena und alternative Kampfverläufe wurden hier nicht geprüft.

Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Verschachtelte Helfer der Schadensberechnung (2026-12-15)

Der Vergleich umfasst jetzt auch **9/9 Helfer der zweiten Ebene (100 %)** mit 730 Bytes und **3/3 Helfer der dritten Ebene (100 %)** mit 474 Bytes. Dazu gehören die Item-Parameter, Attackenparameter und die Typabfrage des Kampfteilnehmers. Die verschobene Item-Archiv-ID-Tabelle wird gesondert verglichen.

Die Instruktionen stimmen nach Normalisierung der Aufrufadressen überein. Die Aufrufziele der dritten Ebene und die Kampflaufzeit wurden in diesem Schritt nicht vollständig geprüft. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Direkte Helfer der Schadensberechnung (2026-12-15)

Die **12/12 direkten Aufrufziele (100 % dieses Bestands)** wurden über 3.266 Bytes mit der Referenz verglichen. Dazu gehören die Fähigkeitshäufigkeit, die Anzahl lebender Kampfteilnehmer, die Pokémon-Datenabfrage und die Divisionsbibliothek. Die Bibliothek wurde über die Symbolgrenzen verglichen.

Die 28 Zielpaare der drei Schadensroutinen sind auf konsistente Zuordnung geprüft. Weitere verschachtelte Aufrufziele und die vollständige Kampflaufzeit bleiben offen. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Schadensberechnung und Trainer-KI (2026-12-15)

Die native Schadensberechnung stimmt in **3.128/3.128 Bytes (100 % dieses Routinenkörpers)** nach Normalisierung der Aufrufadressen und gesonderter Prüfung von vier verschobenen Zeigern überein. Die drei Tabellen mit zusammen 122 Bytes stimmen direkt überein.

Die Skript- und Trainer-KI-Routinen stimmen zusätzlich in 364 beziehungsweise 1.016 normalisierten Bytes überein. Über die drei Routinen wurden 183 Aufrufstellen auf konsistente Zuordnung zu 28 Zielpaaren geprüft. Die Körper dieser Aufrufziele und das Laufzeitverhalten sind damit nicht vollständig bestätigt.

`verify_move_damage.py BUILD_ROM REFERENZ_ROM MAIN_NEF --nm ARM_NM` wiederholt den Vergleich. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Fehleranzeige im verschachtelten Routinenvergleich (2026-12-15)

Der Vergleich erreicht jetzt **22/22 weitere Helfer (100 % dieses Bestands)** mit 1.970 Bytes und 104 Aufrufstellen. Die zuvor ausgelassene Fehleranzeige wird einschließlich ihrer vier statischen Konfigurationsstrukturen verglichen. Der Interrupt-Rückruf wird mit gesonderter Behandlung seines verschobenen RAM-Zeigers geprüft.

Die RAM-Zeiger für Sperr- und Systemzustände werden auf gültige Adressbereiche geprüft. Ihre Identität im Referenz-BSS ist damit nicht bewiesen. Weitere Aufrufziele und das Laufzeitverhalten bleiben offen. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Weitere Helfer der Kampfroutinen (2026-12-15)

Von den 22 weiteren Zielpaaren wurden **21/22 (95,45 %)** bis zu den Routinenkörpern verglichen. Sie umfassen 1.366 Bytes und 52 Aufrufstellen. Die Prüfung berücksichtigt verschobene Tabellenzeiger und vergleicht alle 195 NARC-Pfadzeichenfolgen sowie die Item-Archiv-ID-Tabelle. Beim Kommunikationszustand wird der verschobene RAM-Zeiger auf seinen gültigen Adressbereich geprüft.

Offen bleibt die gesonderte Prüfung von `ErrorMessageReset_PrintErrorAndReset` mit seinen Konfigurationszeigern. Auch die tieferen Aufrufziele und die vollständige Kampflaufzeit sind nicht vollständig geprüft. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Direkte Helfer des Kampfbestands (2026-12-15)

Der Vergleich verfolgt jetzt die **32/32 direkten externen Zielpaare (100 % dieses Bestands)** bis zu ihren Routinenkörpern. Dabei wurden 4.560 Bytes verglichen. Verschobene Zeiger auf die Typen-, Heilblock- und Schwerkrafttabellen sowie auf den Rückruf zur Typabfrage werden gesondert geprüft.

Die 78 Aufrufstellen dieser Helfer wurden zusätzlich auf konsistente Zielzuordnung geprüft. Es bleiben 22 weitere Zielpaare, deren Routinenkörper dieser Vergleich noch nicht prüft. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Bestand ausgewählter Kampfroutinen (2026-12-15)

Der neue Vergleich ordnet **37/37 ausgewählte Routinen (100 %)** eindeutigen Referenzkörpern zu. Die Routinen umfassen 5.124 Bytes. Zwölf Bytes enthalten drei verschobene Datenzeiger, die gesondert geprüft werden. Die übrigen 5.112 Bytes stimmen nach Normalisierung der Aufrufadressen überein.

Von 130 Aufrufstellen führen 23 zu einer der 37 Routinen. Ihre Ziele stimmen mit der Zuordnung überein. Für die übrigen 107 Stellen wurden 32 unterschiedliche Zielpaare auf konsistente Zuordnung geprüft. Die Routinen hinter diesen externen Zielen sind durch diese Prüfung allein nicht bestätigt.

`verify_battle_routine_inventory.py BUILD_ROM REFERENZ_ROM MAIN_NEF --nm ARM_NM` wiederholt den Vergleich. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Typenwirkung und Umleitung von Attacken (2026-12-15)

Die Berechnung der Typenwirkung und die Prüfung von Umleitungsfähigkeiten stimmen in **708/708 Instruktionsbytes (100 %)** nach Adressnormalisierung überein. Der Zeiger auf die Typentabelle wurde aufgelöst. Die 990 Tabellenbytes stimmen direkt überein.

Die acht direkten Helfer stimmen in 1.422 normalisierten Bytes überein. Weitere sieben ausgewählte Helfer wurden über 1.176 Bytes verglichen. Dazu gehören die Item-Abfrage und die Abfrage des Pokémon-Typs. Weitere verschachtelte Aufrufziele und die vollständige Kampflaufzeit bleiben offen.

`verify_type_effectiveness.py BUILD_ROM REFERENZ_ROM MAIN_NEF --nm ARM_NM` wiederholt den Vergleich. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Geldverlust und Schadensschwankung im Kampf (2026-12-15)

Die Geldverlust-Routine stimmt in **48/48 Instruktionsbytes (100 %)** nach Adressnormalisierung überein. Alle neun Orden-Multiplikatoren stimmen direkt überein. Die drei direkten Helfer und drei weitere Routinen zur Levelabfrage ergeben zusammen 280 übereinstimmende normalisierte Bytes.

Die Schadensschwankung stimmt in **42/42 Instruktionsbytes (100 %)** nach Normalisierung überein. Der Zufallshelfer und die Divisionsroutine wurden ebenfalls verglichen. `verify_battle_penalties.py BUILD_ROM REFERENZ_ROM MAIN_NEF --nm ARM_NM` wiederholt die Prüfung. Weitere verschachtelte Aufrufe und das Laufzeitverhalten sind damit noch nicht vollständig geprüft. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Item-Abfragen für kritische Treffer

Die Prüfung verfolgt die Item-Abfrage bis zu vier ARM9-Routinen. Ihre normalisierten Instruktionen stimmen mit der Referenz überein. Alle **3.744/3.744 Bytes (100 %)** der Item-Archiv-ID-Tabelle stimmen ebenfalls direkt überein. Die verschobenen Tabellenzeiger werden einzeln geprüft. Die ROM blieb unverändert. Die Laufzeit aller Item-Effekte ist damit noch nicht belegt.

## Kritische Treffer im Kampfsystem (2026-12-15)

Der neue Vergleich bestätigt **268/268 Instruktionsbytes (100 %)** der Routine für kritische Treffer nach Normalisierung der Aufrufadressen. Der Tabellenzeiger wurde separat aufgelöst. Alle fünf Raten stimmen überein. Die sieben direkten Aufrufstellen wurden den Build-Symbolen zugeordnet. Die fünf direkten Overlay-Helfer stimmen in 324/324 normalisierten Bytes überein. Die 1.008 Bytes des Divisionshelfers stimmen direkt überein.

`verify_critical_hits.py BUILD_ROM REFERENZ_ROM MAIN_NEF --nm ARM_NM` wiederholt den Vergleich. Die Prüfung deckt die genannten Routinen ab. Die verschachtelten Aufrufziele der Helfer und das Laufzeitverhalten sind damit noch nicht vollständig geprüft. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Positionierung von Testspielständen mit gespeicherter Spielfigur (2026-12-15)

Beim Laden eines gespeicherten Felds verwendet das Spiel den Eintrag der Spielfigur in den gespeicherten Kartenobjekten. Eine Änderung der Ortsdaten allein reicht deshalb für diese Teststände nicht aus. `make_player_position_fixture.py QUELLE ZIEL KARTEN_ID X Z RICHTUNG` setzt beide Ortsangaben und die Koordinaten des Spielerobjekts innerhalb derselben Karte. Die Prüfsumme wird neu berechnet. Richtungen 0 bis 3 entsprechen Nord, Süd, West und Ost.

Der vorbereitete Stand auf Karte 73 wurde im Build an x 4, z 4 geladen. Die Positionsmessung bestätigte **1/1 geprüfte Startposition (100 %)**. Drei Werkzeugtests bestanden. Der weitere Weg zur dritten Etage ist noch offen. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Erste Treppe im Galaktik-Gebäude (2026-12-15)

Vom vorbereiteten Zwischenstand im Erdgeschoss wurde in beiden ROMs die zweite Etage erreicht. **1/1 geprüfter Etagenwechsel (100 %)** führte auf Karte 73 an dieselbe Position. Alle gefundenen Prüfsummen sind gültig. **8/9 Spielstand-Kategorien** stimmen exakt überein. Chelast hatte 999 KP im Build und 998 KP in der Referenz. Die Ursache des Unterschieds wurde nicht gesondert geprüft.

Der Referenzlauf verwendete denselben Zwischenstand aus dem Build. Der Kampf wurde mit der sichtbaren Attackenauswahl gespielt. Die neue Option `--battle-command-fight` wählt bei gesetztem `--battle-move-slot` zusätzlich den Kampfknopf per Touchscreen. Es gab keine RAM-Schreibzugriffe.

`make_eterna_floor_route.py QUELLE START EINGABEN` kopiert den Zwischenstand bei x 16, z 6 und erzeugt die Eingaben. `verify_eterna_floor_saves.py START BUILD REFERENZ` prüft den Etagenwechsel. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Eingang zum Galaktik-Gebäude in Ewigenau (2026-12-15)

Der Weg von Cynthias Geschenk zum Gebäude wurde in beiden ROMs mit normalen Tasten ausgeführt. Der Kampf gegen den Wachposten wurde gewonnen und der Eingang freigegeben. **1/1 geprüfter Wachposten (100 %)** wurde besiegt. Beide Spielstände stehen auf Karte 72 im Erdgeschoss. Das Freigabe-Flag ist in beiden gesetzt und alle gefundenen Prüfsummen sind gültig.

Der Kampf nutzte das vorbereitete Chelast und die sichtbare dritte Attacke über `--battle-move-slot 2`. Es gab keine RAM-Schreibzugriffe. **8/9 Spielstand-Kategorien** stimmen exakt überein. Die Zuneigung von Chelast unterscheidet sich um einen Punkt, 86 im Build und 85 in der Referenz. Die Ursache ist weiterhin offen.

`make_eterna_galactic_route.py QUELLE START EINGABEN` kopiert den Spielstand nach dem Cut-Geschenk und erzeugt die Eingaben. `verify_eterna_galactic_saves.py START BUILD REFERENZ` prüft die Freigabe und den Eintritt. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Cynthia übergibt VM01 in Ewigenau (2026-12-15)

In beiden ROMs löste der Weg nach Gardenia die Cut-Szene aus. **1/1 geprüftes Geschenk (100 %)** wurde vergeben. Der Stadtzustand wechselte von 1 auf 2. Die Spielstände enthalten jeweils einmal VM01. Alle gefundenen Prüfsummen sind gültig.

Der Startstand wurde für den bereits abgeschlossenen Statuenabschnitt auf Stadtzustand 1 gesetzt. Der Statuenablauf wurde separat im Build ausgeführt. Der Startstand enthält ein vorbereitetes Chelast. Es gab keine RAM-Schreibzugriffe. **8/9 Spielstand-Kategorien** stimmen exakt überein. Bei Chelast beträgt die Zuneigung im Build 86 und in der Referenz 85. Die übrigen geprüften Partywerte stimmen überein. Die Ursache der Abweichung ist offen.

`make_eterna_cut_fixture.py QUELLE START EINGABEN` erzeugt den Teststand und die Eingaben aus einem Stand nach Gardenia. `verify_eterna_cut_saves.py START BUILD REFERENZ` prüft die Vergabe. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Ewigen-Arena bis zum Orden (2026-12-15)

Der verknüpfte Weg vom vorbereiteten Eingang über Caroline, Jenna und Angela führte in beiden ROMs zu Gardenia und ihrem Sieg. **3/3 Uhrübergänge und 1/1 Leiterin (100 % dieses Arenapfads)** sind bestätigt. Nach dem Sieg stimmen **9/9 Spielstand-Kategorien** überein. Orden, TM86 mit 99 Exemplaren und Vergabe-Flag wurden einzeln geprüft. Die Speicherprüfsummen sind gültig.

Zwischen den Abschnitten wurden die jeweiligen Spielstände gespeichert und erneut geladen. Der Startstand enthält ein auf Level 100 gesetztes Chelast. Crunch hatte nach den drei Trainern nur noch 5 AP. Der Emulator-Prüfer wählte für Gardenia per Touchscreen die dritte Attacke Tackle. Die Option `--battle-move-slot 2` verwendet dazu die sichtbare Attackenauswahl. Es gab keine RAM-Schreibzugriffe.

`make_eterna_clock_fixture.py 3 VORHER NEU EINGABEN --route` erzeugt die Eingaben für den Weg von Angela zu Gardenia und kopiert den vorherigen Spielstand. Beim Emulatorlauf ist `--battle-move-slot 2` zu setzen. `verify_gym_saves.py gardenia BUILD REFERENZ` prüft die gespeicherten Belohnungen. Die ROM selbst blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Zusammenhängende Trainerwege der Ewigen-Arena (2026-12-15)

Vom vorbereiteten Eingang aus wurden Caroline, Jenna und Angela in beiden ROMs über die Uhrwege erreicht und besiegt. Die jeweiligen Spielstände wurden zwischen den Abschnitten gespeichert und erneut geladen. Alle **3/3 Trainer-Uhr-Übergänge (100 %)** stimmen überein. Nach jedem Abschnitt stimmen **9/9 Spielstand-Kategorien** überein und die gefundenen Prüfsummen sind gültig.

Die Eingaben verwenden nur reguläre Tasten. Der vorbereitete Startstand enthält ein auf Level 100 gesetztes Chelast. Es gab keine RAM-Schreibzugriffe. Der Build erreichte danach Gardenia über den Uhrweg, der Kampf war bei den bisherigen Speicherversuchen noch nicht abgeschlossen. Ein durchgehender Sieg ohne vorbereiteten Startstand ist damit weiterhin nicht belegt.

`make_eterna_clock_fixture.py 0 QUELLE START EINGABEN --entrance` erzeugt den ersten Abschnitt. Für die nächsten Abschnitte erzeugt `make_eterna_clock_fixture.py 1 VORHER NEU EINGABEN --route` beziehungsweise derselbe Aufruf mit Zustand 2 die Eingaben und eine unveränderte Kopie des vorherigen Spielstands. `verify_eterna_clock_saves.py` vergleicht jeden Übergang. Die ROM selbst blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Weg vom Eingang zu Caroline in der Ewigen-Arena (2026-12-15)

Mit einem vorbereiteten Startstand am Eingang (Karte 67, x 11, z 26) führten normale Tasten in beiden ROMs über x 14, z 26 und x 13, z 23 zu Caroline. Der Kampf und die Uhränderung von 0 auf 1 wurden ausgeführt und gespeichert. **1/3 der Trainer-Uhr-Übergänge (33,33 %) wurde damit vom Eingang aus durchgehend erreicht.** Alle 9/9 verglichenen Spielstand-Kategorien und alle gefundenen Prüfsummen stimmen überein.

Der Startstand verwendet ein auf Level 100 gesetztes Chelast. Es gab keine RAM-Schreibzugriffe. Der Build erreichte in einem weiteren Versuch über den Uhrsprung x 20, z 16, der zweite Übergang wurde in diesem Lauf noch nicht gespeichert. Der gesamte Weg durch die Arena bleibt offen.

`make_eterna_clock_fixture.py 0 QUELLE START EINGABEN --entrance` erzeugt den Startstand und die geprüften Eingaben. `verify_eterna_clock_saves.py 0 START BUILD REFERENZ` prüft das Ergebnis. Die ROM selbst blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Dateigrenzen der Archive erneut geprüft (2026-12-15)

Aus den beiden aktuellen ROMs wurden die NitroFS-Dateien erneut extrahiert. Der vollständige Abgleich bestätigt **53.301/53.301 Mitglieder (100 %)**. Alle 32 Einträge hinter der deklarierten GMIF-Grenze liegen innerhalb ihrer tatsächlichen Dateien und stimmen überein. Kein Zieleintrag liegt außerhalb der Datei.

`audit_all_narcs.py` führt diese 32 Indizes und die abweichenden Archivgrößen jetzt einzeln im Bericht auf und beendet sich bei fehlenden oder abweichenden Mitgliedern mit einem Fehlerstatus. Vier gezielte Tests bestanden. Bei `we.arc` beträgt die Differenz der deklarierten GMIF-Größe **1.104 Byte**. Die frühere Angabe von 80 Byte war falsch. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Kampfanimationen und Archivkopf (2026-12-15)

Die 501/501 über die FAT erreichbaren Animationsmitglieder stimmen mit der Referenz überein (**100 %**). Die gesamte Datei `wazaeffect/we.arc` weicht an zwei Bytes des GMIF-Größenfeldes ab. Die Referenz deklariert dort 1.104 Byte weniger als der Build. Die physische Dateilänge ist in beiden ROMs gleich. Der Build behält den regulären Archivkopf bei. Die Spielanimationen werden über die FAT-Bereiche verglichen, einschließlich der Daten hinter der deklarierten Grenze.

Der Prüfer unterscheidet jetzt Mitglieds- und Container-Gleichheit und meldet ungültige Dateibereiche als Fehler. Drei Werkzeugtests prüfen diese Fälle. Der ROM-Build und das Spielverhalten wurden durch diese Änderung am Prüfer nicht verändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Blumenuhr der Ewigen-Arena (2026-12-15)

Drei vorbereitete Spielstände starten jeweils vor einem der Trainer. In beiden ROMs wechseln Uhr und Trainerzähler nach dem Kampf wie erwartet von 0 auf 1, 1 auf 2 und 2 auf 3. Damit stimmen **3/3 geprüfte Übergänge (100 %)** überein. Je Lauf stimmen **9/9 Spielstand-Kategorien (100 %)** überein, alle gefundenen Block-Prüfsummen sind gültig.

Die Läufe verwenden ein auf Level 100 gesetztes Chelast und starten an getrennten Positionen. Es gab keine diagnostischen RAM-Schreibzugriffe. Der gesamte Weg durch das Rätsel wurde damit nicht geprüft. Die Skripte `make_eterna_clock_fixture.py` und `verify_eterna_clock_saves.py` erzeugen die Eingaben und vergleichen die gespeicherten Ergebnisse. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Weg durch die Arena von Erzelingen (2026-12-15)

Ein Lauf begann am Eingang der Arena von Erzelingen. In Build und Referenz wurden beide gewöhnlichen Trainer auf dem Weg besiegt. **2/2 Trainer-Flags (100 %)** wechselten gegenüber dem vorbereiteten Startstand auf besiegt. Nach dem Speichern stimmen **9/9 Spielstand-Kategorien (100 %)** überein. Alle gefundenen Block-Prüfsummen sind gültig. Es gab keine diagnostischen RAM-Schreibzugriffe.

Der Startstand verwendet ein auf Level 60 gesetztes Chelast. Roark wurde in diesem Lauf nicht bekämpft. Der Test prüft den Weg durch diese Arena, die übrigen Arenapuzzles bleiben offen. `make_roark_test_fixture.py --approach` erzeugt die Eingaben, `verify_gym_saves.py roark ... --approach-initial START.sav` prüft die Ergebnisse. Der ROM-Build blieb unverändert.

## Frischer Quellbuild (2026-12-15)

Eine neue lokale Kopie von `70b18bd77` wurde mit bereitgestelltem Metrowerks-SDK und den lokalen Meson-Subprojekten vollständig gebaut. Der Build lief ohne Zugriff auf eine Renegade-ROM oder einen Renegade-Patch. `cmp` bestätigt **100 % Bytegleichheit** mit dem bisherigen Build. Beide ROMs haben SHA-1 `6d42e4f7c67bbefc4b364e22d0142fe16113211c`. Dies belegt die Reproduzierbarkeit mit den verwendeten lokalen Abhängigkeiten. Die Gleichheit zur Referenz-ROM und vollständige Spielbarkeit sind damit weiterhin nicht bewiesen.

## Gehorsamsprüfung und ihre direkten Helfer (2026-12-15)

Alle **15/15 direkten Ziele (100 %)** der Gehorsamsprüfung sind anhand ihrer Funktionskörper zugeordnet. 14 zusätzliche Helfer umfassen **2.006/2.006 Byte** nach Aufrufnormalisierung und Prüfung eines versetzten Funktionszeigers. Das fünfzehnte Ziel ist die geprüfte Schadensberechnung. Die Prüfung umfasst die 23 Aufrufstellen der Gehorsamsroutine. Weitere Unterfunktionen sind teilweise ungeprüft. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Direkte Helfer der Schadensberechnung (2026-12-15)

Alle **12/12 direkten Aufrufziele (100 %)** von `BattleSystem_CalcMoveDamage` sind nun anhand der jeweiligen Funktionskörper zugeordnet. Fünf zusätzliche Routinen umfassen **1.052/1.052 Byte** nach Aufrufnormalisierung. Die übrigen sieben wurden bereits bei der Typenberechnung oder im ARM9 geprüft. Die 112 Aufrufstellen der Schadensberechnung sind konsistent zugeordnet. Tiefere Unterfunktionen bleiben teilweise ungeprüft. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Schadensberechnung im Kampf (2026-12-15)

`BattleSystem_CalcMoveDamage` stimmt über **3.128/3.128 Byte (100 %)** nach Aufrufnormalisierung und Prüfung der Tabellenadressen überein. Die drei referenzierten Tabellen stimmen über 122 Byte direkt überein. Die 112 Aufrufstellen sind konsistent zugeordnet. Auch die 23 Aufrufstellen der Gehorsamsprüfung wurden zugeordnet. Die Schadens-Unterfunktionen sind damit noch nicht vollständig inhaltlich geprüft. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## ARM9-Helfer der Typenwirkung (2026-12-15)

`ErrorHandling_AssertFail`, `String_CopyChars` und `MoveTable_CalcMaxPP` stimmen über **164/164 Byte (100 %)** nach Aufrufnormalisierung überein. Die Aufrufziele wurden auf konsistente Zuordnung geprüft. Die vollständige Ausführung der weiteren Unterfunktionen bleibt offen. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Spielrekonstruktion ist nicht belegt.

## Weitere Helfer der Typenwirkung (2026-12-15)

`Battler_HeldItem`, `BattleSystem_GetItemData` und `Battler_MonType` stimmen zusammen über **300/300 Byte (100 %)** nach Aufrufnormalisierung überein. Damit sind zwölf Kampfroutinen unterhalb der Typenberechnung geprüft. Ihre 21 Aufrufstellen wurden auf konsistente Zielzuordnung geprüft. Weitere Unterfunktionen bleiben teilweise ungeprüft. Der ROM-Build blieb unverändert.

## Direkte Helfer der Typenwirkung (2026-12-15)

Die zehn direkten Ziele von `BattleSystem_ApplyTypeChart` sind nun zugeordnet. Neun Kampfroutinen stimmen über **1.650/1.650 Byte (100 %)** nach Aufrufnormalisierung und Prüfung der Tabellenadressen überein. Das zehnte Ziel ist die zuvor byteweise geprüfte Division. Die 15 Aufrufstellen der neun Routinen wurden auf konsistente Zielzuordnung geprüft. Die vollständige Ausführung der Unterfunktionen bleibt ungeprüft. Der ROM-Build blieb unverändert.

## Anwendung der Typentabelle (2026-12-15)

`BattleSystem_ApplyTypeChart` stimmt über **812/812 Byte (100 %)** nach Auflösung der Tabellenadresse und Normalisierung der Aufrufe überein. Alle 26 Aufrufstellen haben konsistente Zuordnungen zu zehn Zielen. Die Körper dieser zehn Unterfunktionen sind durch diesen Vergleich noch nicht vollständig geprüft. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Spielrekonstruktion ist nicht belegt.

## Typenwirkung im Kampf (2026-12-15)

Der Overlay-Prüfer vergleicht `BattleSystem_TypeMatchupMultiplier` über **76/76 Byte (100 %)** nach Aufrufnormalisierung. Die Tabellenadresse verweist auf die bereits verglichenen 990 Byte der Typentabelle. Die beiden Divisionsaufrufe führen jeweils zur gleichen Routine. Deren **1.008/1.008 Byte (100 %)** stimmen direkt überein. Damit sind die Befehle und ihre für diese Berechnung verwendeten Daten zugeordnet. Andere Kampfroutinen und die vollständige Kampfausführung bleiben offen. Der ROM-Build blieb unverändert.

## Gespeicherte Bildschirmfarbe (2026-12-15)

Zwei Helligkeitsfunktionen laden dieselbe Zustandsbasis und greifen über Offset 16 auf das Farbfeld zu. Lese- und Schreibbefehle stimmen in beiden ROMs überein. Nur die belegte Adresse und das Farbfeld werden zugeordnet.

Der Speichergraph ordnet **467/557 Zielpaare (83,84 %)** zu, 90 bleiben offen. Der Begegnungsgraph ordnet **554/648 (85,49 %)** zu, 94 bleiben offen. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Textdrucker-Zustand (2026-12-15)

`Text_CreatePrinterTask` und `Text_ResetAllPrinters` verweisen auf dieselben 32 Byte Laufzeitspeicher. Beide Zugriffe stimmen nach Prüfung der relativen Adressen überein.

Der Speichergraph ordnet **466/557 Zielpaare (83,66 %)** zu, 91 bleiben offen. Der Begegnungsgraph ordnet **553/648 (85,34 %)** zu, 95 bleiben offen. 15 Werkzeugtests bestanden. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Grafik-Ebenen im Aufrufgraphen (2026-12-15)

Die Registerzustände beider Grafik-Engines sind über unabhängige Schreib- und Umschaltfunktionen zugeordnet. Engine A verwendet dabei die Basis von Engine B mit vier Byte Versatz. Die geprüften Zugriffe stimmen in beiden ROMs überein.

Der Speichergraph ordnet **465/557 Zielpaare (83,48 %)** zu, 92 bleiben offen. Der Begegnungsgraph ordnet **552/648 (85,19 %)** zu, 96 bleiben offen. 15 Werkzeugtests bestanden. Die Quoten beschreiben die erreichten Aufrufgraphen. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Fehleranzeige und erweiterte Aufrufgraphen (2026-12-15)

Der Fehlerdialog stimmt über **604/604 Codebytes (100 %)** nach Aufrufnormalisierung und Prüfung der Datenreferenzen überein. Das gilt auch für die referenzierten VBlank- und DMA-Routinen. Der vier Byte große Laufzeit-Lock wird über seine Lade- und Schreibzugriffe zugeordnet.

Der Speichergraph erreicht nun **461/557 Zielpaare (82,76 %)**, davon bleiben 96 offen. Der Begegnungsgraph erreicht **548/648 (84,57 %)**, davon bleiben 100 offen. Die bisherige Quote ist wegen der zusätzlichen Unterfunktionen nicht direkt vergleichbar. Es wurden keine widersprüchlichen Zielzuordnungen gefunden. 15 Werkzeugtests bestanden, der ROM-Build blieb unverändert. Eine Gesamtquote für die Spielrekonstruktion ist weiterhin nicht belegt.

## Weiterführende Speicherstand-Aufrufe (2026-12-15)

Der Speicherprüfer kann mit `--transitive` die Aufrufe der 76 Tabellenfunktionen verfolgen. Von **261 erreichten Zielpaaren** wurden **252 (96,55 %)** zugeordnet. Neun bleiben offen. Ungeklärte Ziele werden nicht weiter verfolgt. Es gab keine widersprüchlichen Zielzuordnungen.

Der Abgleich prüft zusätzlich die beiden Mersenne-Twister-Routinen über **344/344 Codebytes (100 %)** nach Aufrufnormalisierung und Prüfung der Datenadressen. Der 2.496-Byte-Zustand ist Laufzeitspeicher. Die 12 initialisierten Bytes für Index und XOR-Tabelle stimmen überein. Die Prüfung erfasst keine vollständige Ausführung der Unterfunktionen. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist daraus nicht ableitbar.

## Speichertabelle und Initialisierungsfunktionen (2026-12-15)

Der neue Prüfer `verify_save_table.py` vergleicht alle 38 Einträge der Speichertabelle. **38/38 IDs und Blockzuordnungen (100 %)** stimmen überein. Alle 76 Funktionszeiger wurden zugeordnet. **76/76 Funktionskörper (100 %)** stimmen nach Aufrufnormalisierung und Prüfung der zugehörigen Datenadressen überein. Für den Systemzustand und den gespeicherten Zufallszustand werden die referenzierten Adressen gesondert geprüft.

Die Prüfung erfasst die direkten Funktionen der Tabelle. Ihre aufgerufenen Unterfunktionen und das Laufzeitverhalten sind damit noch nicht vollständig bestätigt. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Spielrekonstruktion lässt sich daraus nicht ableiten.

## Speicherstand und Kommunikationszustand (2026-12-15)

Der Begegnungsprüfer ordnet den globalen Speicherstand-Zeiger über zwei unabhängige Zugriffe zu. Für den Kommunikationszustand prüft er zusätzlich den Feldzugriff bei Offset 8 auf eine gemeinsam geladene Basisadresse. Die vier erreichten Kommunikationsroutinen stimmen nach Normalisierung der Aufrufe und Prüfung der Datenadressen überein. Die Aufrufziele werden im transitiven Graphen weiterverfolgt, soweit sie zugeordnet werden können.

Der aktuelle Lauf ordnet **348/369 Zielpaare (94,31 %)** zu. 21 bleiben offen. Durch die zusätzlichen Zuordnungen wurden weitere Ziele erreicht. Es gab keine widersprüchlichen Zielzuordnungen. **15/15 Werkzeugtests** bestanden. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist daraus nicht ableitbar.

## Briefdaten im Begegnungsgraphen (2026-12-15)

Der Prüfer berücksichtigt die einzelnen Sprach- und Versionsbytes, auf die `Mail_Reset` zugreift. Die **88/88 Codebytes (100 %)** stimmen nach Aufrufnormalisierung überein. Die beiden referenzierten Konstanten stimmen jeweils byteweise überein. Der aktuelle transitive Lauf ordnet **340/360 Zielpaare (94,44 %)** zu. 20 Ziele bleiben offen. Ungeklärte Ziele werden nicht weiter verfolgt. **14/14 Werkzeugtests** bestanden. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist daraus nicht ableitbar.

## Erfahrungstabelle bei der Levelberechnung (2026-12-15)

Der Begegnungsprüfer erkennt jetzt den Laufzeitpuffer von `SpeciesData_GetLevelAt`. Die **40/40 Befehlsbytes (100 %)** stimmen nach Normalisierung der Aufrufe überein. Beide Ladevorgänge verweisen in jeder ROM auf den Anfang desselben 404-Byte-Puffers und auf dessen zweites Wort. Der Puffer ist Laufzeitspeicher und wird hier nicht als initialisierter ROM-Inhalt verglichen.

Der aktuelle transitive Lauf untersuchte 358 Zielpaare und ordnete 337 Funktionskörper zu. 21 bleiben offen, es gab keine widersprüchlichen Zielzuordnungen. Die Quote von 94,13 % gilt für diesen erreichten Graphen. Ungeklärte Ziele werden nicht weiter verfolgt. 13 Werkzeugtests bestanden. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Spielrekonstruktion ist daraus nicht ableitbar.

## GTS-Anzeige und Levelauswahl (2026-12-15)

Der Overlay-Prüfer folgt den Aufrufen der geänderten GTS-Ergebnisanzeige bis zur Levelsuche sowie zur Anzeige von Level, Art und Geschlecht. **278/278 geprüfte Codebytes (100 %)** stimmen nach Normalisierung der Aufrufadressen überein. Die drei Level- und Geschlechtstabellen stimmen über **216/216 Bytes (100 %)** überein. Die Aufrufziele der Levelanzeige und der beiden weiteren Textpfade werden geprüft. Der Prüfer erwartet jetzt auch den wiederhergestellten vollständigen Gehorsamspfad. Der ROM-Build blieb unverändert. Eine vollständige GTS- oder Netzwerkprüfung ist damit nicht erfolgt. Eine Gesamtquote für die Spielrekonstruktion lässt sich daraus nicht ableiten.

## Erweiterter DS-Header (2026-12-15)

Die offizielle Complete-3541-Patchdatei wurde erneut auf die saubere US-ROM angewendet. Das Ergebnis ist bytegleich mit der Referenz. Die Renegade-Buildoption übernimmt jetzt auch die 128 erweiterten Headerbytes von `0x180` bis `0x1FF` in die erzeugte Header-Vorlage. **30/30 Headerkontrollen (100 %)** bestanden. Die normale Buildoption bleibt unverändert.

Der neue Build hat SHA-1 `6d42e4f7c67bbefc4b364e22d0142fe16113211c`. Nach Rücksetzen ausschließlich dieser 128 Bytes im Build ergibt sich exakt der vorige SHA-1 `af818ac30738fb12f685803999caa43be66b97db`. Frühere Laufzeittests beziehen sich auf diesen vorigen Build. Die Wirkung der erweiterten Bytes auf echter Hardware wurde nicht geprüft. Eine Gesamtquote für die Spielrekonstruktion ist daraus nicht ableitbar.

## Pal Park: Darach und Teevergabe (2026-12-15)

Ein vorbereiteter Spielstand vor Darach übersprang die erste Oak-Szene und ermöglichte den Kampf. Build und Referenz vergaben jeweils Gegenstand 456 und setzten Flag `0x0A0C`. **17/17 Kontrollen (100 %) und 4/4 Bildmesspunkte (100 %)** stimmten überein. Die Prüfsummen aller vorhandenen Speicherblöcke waren gültig. `make_pal_park_tea_fixture.py` und `verify_pal_park_tea_saves.py` bereiten den Stand vor und prüfen ihn. Der natürliche Weg zum Pal Park und Hardware wurden hier nicht geprüft. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist daraus nicht ableitbar.

## Route 218: Einlass nach Canalave (2026-12-15)

Der koordinatengesteuerte Polizeikontakt wurde mit zwei vorbereiteten Spielständen in Build und Referenz ausgelöst. Mit Tee wurde Gegenstand 456 entfernt und die Freigabevariable `0x406C` auf 1 gesetzt. Ohne Tee blieb sie 0. Die gespeicherten Kategorien und Prüfsummen bestanden in beiden Fällen den Vergleich.

**2/2 Fälle und 6/6 Bildmesspunkte (100 %)** stimmten überein. `make_canalave_gate_fixture.py` erzeugt die Teststände, `verify_canalave_gate_saves.py` prüft die gespeicherten Ergebnisse. Der Weg zum Tor und die Beschaffung des Tees wurden in diesem Test nicht durchgespielt. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist daraus nicht ableitbar.

## DS-Startkonfiguration (2026-12-15)

`verify_boot_header.py` prüft die Startkonfiguration gegen die Referenz. **29/29 Kontrollen (100 %)** bestanden. Dazu gehören die Header- und Logo-Prüfsummen, ARM7- und ARM9-Ladeadressen, Einsprungpunkte, Kartensteuerung sowie die Grenzen der Dateitabellen.

Die Dateipositionen dürfen sich beim Packen unterscheiden. Erweiterte Headerbytes ab 0x180 sind nicht Teil dieses Vergleichs und unterscheiden sich teilweise. Eine Prüfung auf echter DS-Hardware bleibt offen. Der ROM-Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist daraus nicht ableitbar.

## Vollständiger PC-Speichertest (2026-12-15)

Ein vorbereiteter Spielstand nach der Champion-Sequenz wurde mit 540 PC-Einträgen gefüllt. Die Testdaten verwenden 62 unterschiedliche geprüfte Pokémon-Datensätze aus 61 Arten, die sich über die Plätze wiederholen. Die Referenz speicherte den Stand im Spiel. Der Build lud ihn und speicherte erneut.

In beiden Ausgaben blieben **540/540 PC-Plätze (100 %)** erhalten. Zwischen den Ausgaben stimmten **9/9 geprüfte Spielstand-Kategorien (100 %)** überein. Jeweils **4/4 Speicherblöcke** hatten gültige Prüfsummen. Der Test verwendete keine diagnostischen RAM-Schreibzugriffe.

`make_box_stress_fixture.py` erzeugt eine lokale Testkopie aus einem Basisstand und Spender-Spielständen. `late_champion_resave_inputs.json` enthält die Menüeingaben. Die Spiel-ROM blieb unverändert. Die Prozentwerte gelten für diesen Speichertest. Eine Gesamtquote für die Rekonstruktion bleibt unbestimmt.

## Spielstand-Rundtest nach der Liga (2026-12-15)

Ein lokal vorbereiteter Spielstand nach der Champion-Sequenz wurde mit einem Pokémon in PC-Fach 18, Platz 30 ergänzt. Der Build lud ihn und speicherte über das Spielmenü. Die Referenz lud und speicherte diesen Stand erneut. Anschließend lud und speicherte der Build den Referenzstand.

**9/9 geprüfte Kategorien (100 %)** stimmten zwischen den gespeicherten Ständen in beiden Richtungen überein. Dazu gehören Team, Beutel, registrierter Gegenstand, Variablen, Flags, PC, Trainerdaten, Position und Pokédex. Der zusätzliche PC-Eintrag blieb erhalten. Alle vier Speicherblöcke hatten gültige Prüfsummen. Es gab keine diagnostischen RAM-Schreibzugriffe während der Emulatorläufe.

Die Eingaben stehen in `tools/renegade/late_champion_resave_inputs.json`. Den PC-Testeintrag erzeugt `make_box_save_fixture.py`. Der Vergleich erfolgt mit `compare_save_contents.py`. Der Ausgangsstand wurde vorbereitet. Die Prüfung umfasst diesen Speicherpunkt und liefert keine Gesamtquote für die Spielrekonstruktion. Die ROM blieb unverändert.

## Benannte Initialisierungsfunktionen (2026-12-15)

Die bisher als `sub_02073E18` und `sub_02074044` bezeichneten Funktionen heißen im Quellcode jetzt `BoxPokemon_InitWith` und `Pokemon_InitWithNature`. Aufrufer, Deklaration und der ARM9-Prüfer wurden angepasst. Die alten Namen in historischen Graphbefunden beziehen sich auf die damaligen Symbole.

Der vollständige Build ergibt weiterhin SHA1 `af818ac30738fb12f685803999caa43be66b97db`. Der ARM9-Prüfer ordnet alle 94 geänderten Gruppen zu und prüft 41 Initialisierungsaufrufe. **59/59 ausgewählte Engine-Kontrollen (100 %)** bestehen. Die Umbenennung verändert das ROM-Verhalten nicht. Eine Gesamtquote von 99 % ist damit weiterhin nicht belegt.

## Roark im aktuellen Build (2026-12-15)

Mit einem vorbereiteten Arenen-Spielstand liefen Build und Referenz jeweils 29.500 Frames in melonDS DS. **5/5 Bildmesspunkte (100 %)** stimmten bytegleich überein. Es gab keine diagnostischen RAM-Schreibzugriffe. Der Eingabeablauf schloss in diesem Lauf keine neue Speicherung ab. Die früheren Nachweise für gespeicherte Belohnungen gelten für die damaligen Builds.

Der geprüfte Build hat SHA1 `af818ac30738fb12f685803999caa43be66b97db`. Der Vergleich erfasst die Frames 27500, 27650, 28050, 28250 und 29500. Eine Gesamtquote für die Rekonstruktion ergibt sich daraus nicht. Die ROM blieb unverändert.

## Prüfung der Trainererkennung in Herzhofen (2026-12-15)

Die vollständige Routine zur Trainererkennung in der Herzhofen-Arena stimmt nach Normalisierung der Aufrufkodierung mit der Referenz überein. Die Aufrufziele und die geladene Script-ID 3928 stimmen ebenfalls überein. Der Prüfer meldet **59/59 ausgewählte Engine-Kontrollen (100 %)**. Die Prüfung deckt diese Stellen ab. Eine Gesamtquote für die Spielimplementierung ist daraus nicht ableitbar.

Der geprüfte Build hat SHA1 `af818ac30738fb12f685803999caa43be66b97db`. Die Ergänzung betrifft den Prüfer und die Dokumentation. Die ROM wurde dafür nicht geändert.

## Korrigierter NARC-Abgleich (2026-12-15)

Die 32 zuvor ausgeschlossenen Einträge liegen hinter der deklarierten GMIF-Länge, aber innerhalb ihrer NitroFS-Dateien. `NARC_ReadWholeMember` in `src/narc.c` liest ab GMIF-Datenanfang anhand der FAT-Offsets und prüft die GMIF-Länge nicht. Der Vergleich berücksichtigt jetzt diese Dateigrenzen.

**53.301/53.301 NARC-Member (100 %)** stimmen in 214 Archiven überein, einschließlich der 32 zuvor ausgeschlossenen Einträge. Die drei betroffenen Archive sind `pl_batt_obj.narc`, `mmodel.narc` und `we.arc`. Es bleiben keine außerhalb der physischen Datei liegenden Zieleinträge. **6.492/6.492 geänderte Member (100 %)** und **215/215 geänderte Scripts (100 %)** stimmen byteweise überein. Das ist keine Gesamtquote für die Spielimplementierung.

Die vorherigen Angaben über 32 ungültige oder fehlende Zieleinträge sind durch diesen Abgleich überholt. Die ROM selbst blieb unverändert. ARM9 und Overlay-Verhalten sind weiterhin nicht vollständig gleichgeprüft. **88/88 Werkzeugtests (100 %)** bestehen.

## Aktueller Stand (2026-12-15)

- Route 209 Scriptmember 441 stimmt bytegenau mit dem Ziel überein. Floaroma verwendet den Zieldoppelkampf gegen beide Grunts; Member 277 weicht noch in Bewegungsdaten und einem angehängten Scriptbereich ab. In Lake Verity stimmen Eventmember 312 und die fünf betroffenen Trainerdatensätze bytegenau; im Scriptmember stimmen nach der ersten Umordnung die ersten drei Entry-Offsets, spätere Szenenblöcke sind offen.
- Letzter erfolgreicher Vollbuild vor dem aktuellen Source-Stand; SHA-1 `6e9669d5e0d5b13b85d46feae40a1431c70597d7`. Der Script-Archiv-Build gelingt; der Vollbuild ist aktuell durch `mwccarm` SIGSYS blockiert. Byteidentität: **6.452/6.492 (99,38 %) vergleichbarer geänderter NARC-Member** und **175/215 (81,40 %) geänderter Scripts**. Das sind keine Gesamtumsetzungsquoten.
- Noch 40 vergleichbare NARC-Member und 40 Scriptmember weichen ab. Der letzte Gesamt-ROM-Abgleich vor dem aktuellen Floaroma-Source-Stand zeigte 20 benannte Pfade und 304 FAT-Einträge verschieden; ARM7 identisch, ARM9 und Overlays verschieden. Ziel Rev 1, Build Rev 0. Ein aktueller Vergleich, Laufzeit-, Hardware- und Speicherstandtests sind offen.
- Aktuelles Script-Audit: `.toolchain/tmp/script-audit-floaroma-after-goto-alt.json`.
## Distortion World B7F: Script-Member bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 388 stimmt **1.032/1.032 Byte** mit der Renegade-Referenz überein; alle Einstiegsoffsets `[26, 30, 68, 114, 153, 283]` stimmen. Die positionabhängigen Cyrus-/Cynthia-Pfade teilen jetzt korrekt die Zielbewegungsroutinen; der Endmarker ist im nativen Script exakt zweibyte-kodiert.
- Vollständiger US-Rev.-0-ROM-Build erfolgreich; SHA-1 `2d58676b5ca47dbda1a41f898bb48f9c16585220`. NARC-Byteidentität: **6.439/6.492 (99,18 %)**; Script-Member-Identität: **162/215 (75,35 %)**. Das sind geprüfte Member-Bytevergleiche, keine Gesamtumsetzungsquote und keine Gesamt-ROM-Gleichheit.
- Der ROM-Vergleich weist weiterhin 20 geänderte benannte Pfade und 304 geänderte FAT-Einträge aus; ARM7 stimmt, ARM9 und Overlays weichen ab. Ziel Rev 1, Build Rev 0. Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-b7f-endmarker.json`, `.toolchain/tmp/narc-coverage-b7f-endmarker.json`, `.toolchain/tmp/current-vs-renegade-b7f-endmarker.json`.

## Distortion World B7F: positionsabhängige Szenen ergänzt (2026-12-14)

- Die Szenen nach Cyrus’ Kampf sind jetzt nach Spielerposition getrennt: Cyrus’ Abgang, Cynthias Dialog, die Bewegungen und die Heilung vor Giratina haben separate Zielpfade. Alle sechs Script-Einstiegsoffsets bleiben korrekt. Script-Member 388 ist weiterhin **nicht bytegenau**: Ziel 1.032 Byte, Build 1.196 Byte, Audit meldet 315 abweichende Bytes; gemeinsamer Präfix 74 Byte.
- Der vollständige US-Rev.-0-Build ist erfolgreich; SHA-1 `5c46aece444438c3628d7b78fbf4d87cf2573200`. NARC-Byteidentität: **6.438/6.492 (99,17 %)**; Script-Member-Identität: **161/215 (74,88 %)**. Beide Prozente zählen nur byteidentische, vergleichbare geänderte Member und sind keine Gesamtumsetzungsquote.
- Der ROM-Vergleich meldet weiterhin 20 geänderte benannte Pfade und 304 geänderte FAT-Einträge; ARM7 stimmt, ARM9 und Overlays weichen ab. Ziel Rev 1, Build Rev 0. Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-b7f2.json`, `.toolchain/tmp/narc-coverage-b7f.json`, `.toolchain/tmp/current-vs-renegade-b7f2.json`.

## Route 211 East: Script-Member bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 452 stimmt **1.192/1.192 Byte** mit dem Ziel überein; alle acht Einstiegsoffsets `[34, 141, 164, 185, 208, 284, 310, 423]` stimmen. Enthalten sind die Signpost-Daten, Honey-Tree-Artenauswahl, Entei-Portalpfade, vier positionsspezifische Collector-Szenen sowie die Zielbewegungsfolge.
- Vollständiger US-Rev.-0-ROM-Build erfolgreich; SHA-1 `0caf0b591e062bb01cd0efd05af6f9aee54c6d61`. Byteidentität: **6.438/6.492 vergleichbare geänderte NARC-Member (99,17 %)** und **161/215 geänderte Scripts (74,88 %)**. Diese Werte betreffen ausschließlich geprüfte Member-Byteidentität, nicht die Gesamtumsetzung oder ROM-Identität.
- ROM-Vergleich weiterhin 20 geänderte benannte Pfade/304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden. Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-after-route211-movement-order.json`, `.toolchain/tmp/narc-coverage-after-route211-movement-order.json` und `.toolchain/tmp/current-vs-renegade-after-route211-movement-order.json`.
## Distortion World B7F: Cyrus-Kampfpfade und Cynthia-Interaktion erweitert (2026-12-14)

- Rekonstruiert sind Cynthias Spielernamen-Puffer und Blick zum Spieler, die Teamgrößen-Prüfung vor Cyrus' Kampf, der zusätzliche Trainerkampf, Heilung, Cyrus' Anschlussdialog sowie der Ein-Pokémon-Hinweis. Alle sechs Script-Einstiegsadressen stimmen mit dem Ziel überein. Member 388 ist noch nicht bytegenau: **896/1.032 Byte**, 474 abweichende Bytes, gemeinsamer Präfix 74 Byte. Zielbewegungen und restliche Script-Bytefolge bleiben offen.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `5d296dcfccbf36b6311145c14b8a4ed90ccb96b7`. Byteidentität: **6.437/6.492 geänderte NARC-Member (99,15 %)** und **160/215 geänderte Scripts (74,42 %)**. Das sind eng begrenzte Byteidentitätswerte und kein Maß für die Gesamtumsetzung.
- ROM-Vergleich weiterhin 20 geänderte benannte Pfade/304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden. Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-after-b7f-cynthia-dialog-layout.json`, `.toolchain/tmp/narc-coverage-after-b7f-cynthia-dialog-layout.json` und `.toolchain/tmp/current-vs-renegade-after-b7f-cynthia-dialog-layout.json`.
## Celestic Town: GS-Ball-Ereignis bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 1086 stimmt **1.068/1.068 Byte** mit dem Ziel überein; alle 13 Einstiegsoffsets stimmen. Das native Script bildet GS-Ball-/Seal-Bag-Geschenk, Ablehnungs- und Wiederholungswege, Ältesten-Dialoge sowie Zielbewegungen ab.
- Vollständiger US-Rev.-0-ROM-Build erfolgreich; SHA-1 `c33a2a8754323f57d551f3107210a27a885b83b6`. Vergleichbare geänderte NARC-Member: **6.437/6.492 (99,15 %)**; geänderte Script-Member: **160/215 (74,42 %)**. Das sind Byteidentitätswerte im geprüften NARC-Umfang, kein Gesamtfortschrittswert und keine Gesamt-ROM-Gleichheit.
- Der ROM-Vergleich weist weiterhin 20 geänderte benannte Pfade und 304 geänderte FAT-Einträge aus; ARM7 stimmt, ARM9 und Overlays weichen ab; Ziel ist Rev 1, Build Rev 0. Emulator-/Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-after-celestic-gs-ball-movement.json`, `.toolchain/tmp/narc-coverage-after-celestic-gs-ball.json` und `.toolchain/tmp/current-vs-renegade-after-celestic-gs-ball.json`.

## Victory Road 1F Room 2: Marley event exact match (2026-12-14)

- Script member 270 matches all **1,108/1,108 target bytes**, with entry offsets `[31, 132, 257, 18]`. Reconstructed the first-contact battle against trainer 974, partner joining, departure and return scenes, position-based movement and battle outcomes.
- Full US Rev 0 ROM build succeeded; SHA-1 `738a7f8e88faeea0766462eef2eef7b0c6f78cf5`. Changed-NARC identity is **6,436/6,492 (99.14%)** and changed-script identity is **159/215 (73.95%)**. These measure byte identity among comparable changed NARC members only, not overall implementation completion or whole-ROM identity.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and the target is US Rev 1 while the build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-victory-road-layout-v5.json`, `.toolchain/tmp/narc-coverage-after-victory-road-exact.json`, and `.toolchain/tmp/current-vs-renegade-after-victory-road-exact.json`.

## Oreburgh City South House: Steven, Beldum and legendary quests exact match (2026-12-14)

- Script member 70 matches all **936/936 target bytes**. Reconstructed the Beldum gift and nickname helper, menu responses, Magma Stone/Soul Dew quest, Latias/Latios and Regi checks, battle offer, and movement data.
- Full US Rev 0 ROM build succeeded; SHA-1 `bd3a248f7b0738c5cb1aa5b5214b9ec114c07904`. Changed-NARC identity is **6,435/6,492 (99.12%)** and changed-script identity is **158/215 (73.49%)**. These measure byte identity among comparable changed NARC members only, not overall implementation completion or whole-ROM identity.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and the target is US Rev 1 while the build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-oreburgh-city-south-house.json`, `.toolchain/tmp/narc-coverage-after-oreburgh-city-south-house.json`, and `.toolchain/tmp/current-vs-renegade-after-oreburgh-city-south-house.json`.

## Wayward Cave 1F: Mira and Gabite events exact match (2026-12-14)

- Script member 318 matches all **960/960 target bytes**, including all eight entry offsets. Reconstructed Mira's trainer battle and partner paths, both Gabite triggers, the cave-exit branches, Crimson Ribbon sequence and TM85 reward.
- Full US Rev 0 ROM build succeeded; SHA-1 `2281047b4f16c10ce866fba8e93d91246feb9920`. Changed-NARC identity is **6,434/6,492 (99.11%)** and changed-script identity is **157/215 (73.02%)**. These measure byte identity among comparable changed NARC members only, not overall implementation completion or whole-ROM identity.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and the target is US Rev 1 while the build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-wayward-cave-script.json`, `.toolchain/tmp/narc-coverage-after-wayward.json`, and `.toolchain/tmp/current-vs-renegade-after-wayward.json`.
## Wayward Cave 1F: Mira and Gabite events exact match (2026-12-14)

- Script member 318 matches all **960/960 target bytes**, including all eight entry offsets. Reconstructed Mira's trainer battle and partner paths, both Gabite triggers, the cave-exit branches, Crimson Ribbon sequence and TM85 reward.
- Full US Rev 0 ROM build succeeded; SHA-1 `2281047b4f16c10ce866fba8e93d91246feb9920`. Changed-NARC identity is **6,434/6,492 (99.11%)** and changed-script identity is **157/215 (73.02%)**. These measure byte identity among comparable changed NARC members only, not overall implementation completion or whole-ROM identity.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and the target is US Rev 1 while the build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-wayward-cave-script.json`, `.toolchain/tmp/narc-coverage-after-wayward.json`, and `.toolchain/tmp/current-vs-renegade-after-wayward.json`.
## Foreign Building: Old Woman and type-master hub exact match (2026-12-14)

- Script member 122 matches all **868/868 target bytes**, including all 12 entry offsets. Reconstructed the Old Woman's flag-controlled Plate and National Dex/Azure Flute progression, the scene movements, NPC dialogues, and the one-time TM gift.
- Full US Rev 0 ROM build succeeded; SHA-1 `9914f2b717ad45daf75c11378ec358b836f3f64b`. Changed-NARC identity is **6,433/6,492 (99.09%)** and changed-script identity is **156/215 (72.56%)**. These measure byte identity among comparable changed NARC members only, not overall implementation completion or whole-ROM identity.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and the target is US Rev 1 while the build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-foreign-building.json`, `.toolchain/tmp/narc-coverage-after-foreign-building.json`, and `.toolchain/tmp/current-vs-renegade-after-foreign-building.json`.
## Eterna City South House: Oak menus and legendary quests exact match (2026-12-14)

- Script-NARC member 90 matches all **676/676 target bytes**, including entry offsets `[18, 59, 61, 63]`. Native source reproduces Oak’s Letter, menu choices, Pokédex callback, Kanto bird and Johto beast quest branches, rewards and movement.
- Full US Rev 0 ROM build succeeded; SHA-1 `7855dc901b919ae99b182ea9fffe535e42f8f681`. Exact changed-NARC identity is **6,432/6,492 (99.08%)** and exact changed-script identity is **155/215 (72.09%)**. These are scoped byte-identity metrics, not total game completion or whole-ROM identity.
- Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches while ARM9 and overlays differ. Target is US Rev 1 and build is US Rev 0. Emulator/runtime and save compatibility are untested.
- Audits: `.toolchain/tmp/script-diagnostics-after-eterna-final.json`, `.toolchain/tmp/narc-coverage-after-eterna.json`, `.toolchain/tmp/target-vs-current-fullrom-after-eterna.json`.

## Oreburgh Mine B2F: Roark Rock Smash and evolution-stone quiz exact match (2026-12-14)

- Script-NARC member 215 now matches all **800/800 target bytes**, including entry offsets `[22, 67, 98, 129, 160]`. The native source implements the Rock Smash scene, menu answers, seven-stone random selection, item dialogue/reward and Roark's departure.
- Full US Rev 0 ROM build succeeded; SHA-1 `433f2c47a1a56af71fe301e369144abe7506435d`. Exact changed-NARC member identity is **6,431/6,492 (99.06%)** and exact changed-script identity is **154/215 (71.63%)**. These are scoped byte-identity metrics, not total game completion or whole-ROM identity.
- Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches while ARM9 and overlays differ. Target is US Rev 1 and build is US Rev 0. Emulator/runtime and save compatibility are untested.
- Audits: `.toolchain/tmp/script-diagnostics-after-oreburgh-quiz-v3.json`, `.toolchain/tmp/narc-coverage-after-oreburgh-quiz-v3.json`, `.toolchain/tmp/target-vs-current-fullrom-after-oreburgh-quiz-final.json`.

## Route 209 Lost Tower 5F: Ho-Oh-Ablauf überarbeitet

- Der Portalablauf folgt jetzt dem dokumentierten Ablauf: Zustimmung, Rainbow-Wing-Prüfung, Ho-Oh-Kampf auf Level 70 und erneuter Versuch, falls Ho-Oh nicht gefangen wird. Das Rainbow Wing wird nicht verbraucht.
- Vollständiger US-Rev-0-Build erfolgreich; SHA-1: `fbe15f6c13ab2d28e5f724d5ece5dae963264438`. Member 446 ist weiterhin nicht bytegenau: **387/596 Byte**, 463 abweichende Bytes; der dritte Einstieg liegt bei 134 statt Zieloffset 322. Die fehlenden Zielhandler und das Layout werden weiter rekonstruiert.
- Geänderte vergleichbare NARC-Member: **6.419/6.492 (98,88 %)**; geänderte Skript-Member **142/215 (66,05 %)**. Die Quote blieb unverändert und ist nur eine Byteidentitätsmessung, keine Gesamtfortschrittsquote. Gesamt-ROM-Vergleich weiterhin 20 geänderte Pfade/304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden; Ziel Rev 1, Build Rev 0. Laufzeit- und Speicherstandtests offen. Audits: `.toolchain/tmp/script-diagnostics-after-script-entry-parser.json`, `.toolchain/tmp/narc-coverage-after-route209-hooh-flow.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route209-hooh-flow.json`.

## Giratina-Skript vollständig bytegenau rekonstruiert

- Skript-NARC-Member 389 stimmt jetzt vollständig mit dem Ziel überein: **716/716 Byte**, alle acht Einstiegsoffsets exakt. Ergänzt wurde der Sprung vom Fang-Dialog zum gemeinsamen Nachspiel; Cynthias Bewegung entspricht nun der Referenz und springt direkt nach Norden.
- Vollständiger US-Rev-0-Build erfolgreich; SHA-1: `0ec74599dd36b0170a0da87a633ec7ac1b8f88dc`. Byteidentität der vergleichbaren geänderten NARC-Member: **6.419/6.492 (98,88 %)**; 73 Abweichungen und 32 nicht verfügbare Ziel-Member ausgeschlossen. Exakte geänderte Skript-Member: **142/215 (66,05 %)**. Diese Werte messen nur Byteidentität geänderter NARC-Daten, nicht den Gesamtfortschritt oder die Gesamt-ROM-Identität.
- ROM-Vergleich weiterhin 20 geänderte benannte Pfade und 304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden; Ziel Rev 1, Build Rev 0. Laufzeit- und Speicherstandtests offen. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-cynthia-walk-removed.json`, `.toolchain/tmp/narc-coverage-after-distortion-cynthia-walk-removed.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-cynthia-exact.json`.


## Giratina-Nachspiel ergänzt: Red Chain und Dialga/Palkia

- Das Referenzskript vergibt nach Cyrus' Rede die Red Chain (Item-ID 441), blendet die Szene für Dialga und Palkia aus und zeigt den Text „DIALGA and PALKIA fled...“. Diese Schritte sind jetzt im Eventskript enthalten. Die acht Einstiegsoffsets bleiben exakt gleich.
- Vollständiger US-Rev-0-Build erfolgreich; SHA-1: `d4d1cdd29516c6a2d9af42f78be59f8bb341df71`. Skript-Member 389 ist noch unterschiedlich (732 statt 716 Byte, 168 abweichende Bytes). Gesamt-Byteidentität vergleichbarer geänderter NARC-Member: **6.418/6.492 (98,86 %)**; weiterhin 74 Abweichungen und 32 nicht verfügbare Ziel-Member ausgeschlossen. Exakte geänderte Skript-Member: 141/215 (65,58 %). Das ist kein Gesamtfortschrittswert des Spiels.
- Gesamt-ROM bleibt verschieden: 20 geänderte benannte Pfade/304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden; Ziel Rev 1, Build Rev 0. Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-redchain.json`, `.toolchain/tmp/narc-coverage-after-distortion-redchain.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-redchain.json`.

## Giratina-Nachspiel ergänzt: Red Chain und Dialga/Palkia

- Das Referenzskript vergibt nach Cyrus' Rede die Red Chain (Item-ID 441), blendet die Szene für Dialga und Palkia aus und zeigt den Text „DIALGA and PALKIA fled...“. Diese Schritte sind jetzt im Eventskript enthalten. Die acht Einstiegsoffsets bleiben exakt gleich.
- Vollständiger US-Rev-0-Build erfolgreich; SHA-1: `d4d1cdd29516c6a2d9af42f78be59f8bb341df71`. Skript-Member 389 ist noch unterschiedlich (732 statt 716 Byte, 168 abweichende Bytes). Gesamt-Byteidentität vergleichbarer geänderter NARC-Member: **6.418/6.492 (98,86 %)**; weiterhin 74 Abweichungen und 32 nicht verfügbare Ziel-Member ausgeschlossen. Exakte geänderte Skript-Member: 141/215 (65,58 %). Das ist kein Gesamtfortschrittswert des Spiels.
- Gesamt-ROM bleibt verschieden: 20 geänderte benannte Pfade/304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden; Ziel Rev 1, Build Rev 0. Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-redchain.json`, `.toolchain/tmp/narc-coverage-after-distortion-redchain.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-redchain.json`.

## Giratina-Kampfpfade an Referenz angenähert

- Der Blackout-Pfad steht nun vor den Flucht- und Fangpfaden. Alle acht Einstiegsoffsets stimmen weiter überein. Skript-Member 389 ist noch nicht identisch (660/716 Byte, 189 abweichende Bytes); gemeinsamer Präfix: 242 Byte. Die Referenzdaten um den Level-70-Kampf und die ersten Resultatprüfungen stimmen jetzt bis zum Pfad-Layout überein.
- Vollständiger US-Rev-0-Build erfolgreich; SHA-1: `dcdd67557625204dec12ece164ea811054e4c6a1`. Byteidentität der vergleichbaren geänderten NARC-Member bleibt **6.418/6.492 (98,86 %)**; 74 Abweichungen und 32 nicht verfügbare Ziel-Member ausgeschlossen. Exakte geänderte Skript-Member: 141/215 (65,58 %). Das misst nur NARC-Byteidentität, nicht Gesamtfortschritt.
- Gesamt-ROM-Vergleich weiterhin 20 geänderte benannte Pfade/304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden; Ziel Rev 1, Build Rev 0. Laufzeit- und Speicherstandtests bleiben offen. Berichte: `.toolchain/tmp/script-diagnostics-after-distortion-blackout-order.json`, `.toolchain/tmp/narc-coverage-after-distortion-blackout-order.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-blackout-order.json`.

## Giratina-Referenzkampf korrigiert

- Referenzskript zeigt direkt vor Giratinas Kampf `BufferPlayerName 0` und einen Kampf auf Level 70. Beides ist nun im nativen Eventskript umgesetzt. Nachspielpfade bleiben ausgelagert; alle acht Einstiegsoffsets stimmen mit dem Ziel überein. Member 389 ist noch nicht byteidentisch: 660/716 Byte, 262 abweichende Bytes, gemeinsamer Präfix 174 Byte.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1: `25eea7c946ecfd87701442848ed6fbc28191b4b3`. Vergleichbare geänderte NARC-Member: **6.418/6.492 (98,86 %)**; 74 Abweichungen und 32 nicht verfügbare Ziel-Member ausgeschlossen. Exakte geänderte Skript-Member: 141/215 (65,58 %). Diese Zahl misst NARC-Byteidentität, nicht den Gesamtfortschritt im Spiel.
- Gesamt-ROM bleibt verschieden: 20 geänderte benannte Pfade, 304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden; Ziel Rev 1, Build Rev 0. Laufzeit- und Speicherstandtests sind offen. Berichte: `.toolchain/tmp/script-diagnostics-after-distortion-battlelevel.json`, `.toolchain/tmp/narc-coverage-after-distortion-battlelevel.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-battlelevel.json`.

## Giratina-Einstiegslayout vollständig ausgerichtet

- Ergebnis- und Nachspielpfade stehen jetzt hinter den acht Event-Einstiegen. Alle acht Einstiegsoffsets von Skript-Member 389 entsprechen der Referenz: `[34, 38, 51, 83, 121, 262, 281, 302]`. Der Member bleibt unterschiedlich (660 statt 716 Byte; 356 abweichende Bytes), der gemeinsame Byte-Präfix ist aber auf 144 Byte gewachsen.
- Der vollständige US-Rev-0-ROM-Build war erfolgreich; SHA-1: `4abda50a6c2b23aff91ad0295bd1a0fd77647323`. Byteidentität der vergleichbaren geänderten NARC-Member: **6.418/6.492 (98,86 %)**; 74 Abweichungen, 32 nicht verfügbare Ziel-Member ausgeschlossen. Die Zahl der exakten geänderten Skript-Member bleibt 141/215 (65,58 %). Das ist eine begrenzte Byteidentitätsmessung, kein Gesamtfortschrittswert.
- Der Gesamt-ROM-Vergleich weist weiterhin 20 geänderte benannte Pfade und 304 FAT-Einträge aus; ARM7 stimmt, ARM9 und Overlays weichen ab, Ziel ist US Rev 1 und Build US Rev 0. Laufzeit- und Speicherstand-Kompatibilität sind nicht getestet. Prüfberichte: `.toolchain/tmp/script-diagnostics-after-distortion-entry-align.json`, `.toolchain/tmp/narc-coverage-after-distortion-entry-align.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-entry-align.json`.

## Latest layout batch: Distortion World Giratina room

- Moved the Giratina removal and Sendoff Spring portal helpers after the registered event handlers. The first five built script entry offsets now match target exactly: `[34, 38, 51, 83, 121]`. The remaining three do not yet match (`[447, 466, 487]` built vs. `[262, 281, 302]` target), and member 389 is still non-identical (656 built bytes vs. 716 target bytes; 456 differing bytes).
- Full US Rev 0 ROM build succeeded; SHA-1: `e74312de6013d71744e157a3fc49431f15d34737`. Changed-NARC byte identity remains **6,418/6,492 (98.86%)**, with 74 mismatches and 32 unavailable target members excluded. Changed script archive identity remains 141/215 (65.58%). These are byte-identity metrics for comparable changed NARC payloads only, not overall implementation completion.
- Whole-ROM comparison still reports 20 changed named paths and 304 FAT entries; ARM7 matches while ARM9/overlays differ, and target is US Rev 1 vs. this build's US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-layout.json`, `.toolchain/tmp/narc-coverage-after-distortion-layout.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-distortion-layout.json`.

## Latest game-content batch: Vista Lighthouse Electric Master and Volkner scene

- Matched script member 171 byte-for-byte (**684/684 bytes**). Restored the target handler order, duplicated Volkner movement blocks, Electric-type single-Pokémon check, trainer 1047 Elton, Zap Plate reward and repeat flag `0x08EA`, decline path, and the target party-healing loss path.
- Full US Rev 0 build succeeded; SHA-1: `3aec3b4a5b6967c8189f683cef8d5f7d0e87e97e`. Changed-NARC payload identity is **6,416/6,492 (98.83%)**; 76 valid members differ and 32 unavailable target entries are excluded. Changed script archive identity is **139/215 (64.65%)**.
- These percentages measure only byte identity among comparable changed NARC payloads; they are not overall game implementation progress or whole-ROM identity. The ROM comparison still shows 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-vista-lighthouse-exact.json`, `.toolchain/tmp/script-diagnostics-vista-lighthouse-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-vista-lighthouse-exact.json`.

## Latest game-content batch: Old Chateau Dining Area ghosts

- Restored the Old Man transition/departure and the Ghost Maid and two Ghost Old Men dialogue/movement handlers. The Maid checks for Old Gateau and gives one when the player has none. Script member 333 matches **468/468 target bytes**.
- Full US Rev 0 build succeeded; SHA-1: `871573550ba0818955c95ffe247c2935f7413006`. Changed-NARC payload identity is **6,415/6,492 (98.81%)**; 77 valid members differ and 32 unavailable target entries are excluded. Changed script archive identity is **138/215 (64.19%)**.
- These percentages measure only byte identity among comparable changed NARC payloads; they are not overall game implementation progress or whole-ROM identity. The ROM comparison still shows 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-old-chateau-exact.json`, `.toolchain/tmp/script-diagnostics-old-chateau-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-old-chateau-exact.json`.

## Latest source batch: Pastoria Observatory Gate 2F Poison-type Master

Script member 130 now matches all **467/467 target bytes**. The Observatory Scientist challenges a single Poison-type Pokémon with Renegade trainer 1040 Donnie and awards a Toxic Plate; the target repeat flag and loss recovery are preserved. Full US Rev 0 ROM SHA-1: `9314eb35c0011d153b3fbfe57bdbe27f6523facb`. Changed-NARC payload identity is **6,414/6,492 (98.80%)**; changed script archive identity is **137/215 (63.72%)**. These percentages measure scoped NARC member byte identity, not overall game progress or whole-ROM identity. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 and build Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-pastoria-poison-master-exact.json`, `.toolchain/tmp/script-diagnostics-after-pastoria-poison-master-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-pastoria-poison-master-exact.json`.

Script member 491 matches all **446/446 target bytes**. The map now applies the target Relicanth, Wailord, and Lake Valor progression checks; Shade has the target challenge acceptance, win/loss, repeat, and postbattle flow using save flag `0x0908`. Full US Rev 0 ROM SHA-1: `2c0aed5b8b13e4274fc7dcae3f014a2445432589`. Changed-NARC payload identity is **6,413/6,492 (98.78%)**; changed script archive identity is **136/215 (63.26%)**. These percentages measure scoped NARC member byte identity, not overall game progress or whole-ROM identity. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 and build Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-route228-exact.json`, `.toolchain/tmp/script-diagnostics-after-route228-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-route228-exact.json`.

Script member 279 now matches all **488/488 target bytes**. The target Hiker challenge, party validation, reward/repeat paths, and helper layout are reconstructed. Full US Rev 0 ROM SHA-1: `67c3756a9b4836b5fcca2f824f75412937bc6d87`. Changed-NARC payload identity is **6,412/6,492 (98.77%)**; changed script archive identity is **135/215 (62.79%)**. These percentages measure scoped NARC member byte identity, not overall game progress or whole-ROM identity. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 and build Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-oreburgh-gate-exact.json`, `.toolchain/tmp/script-diagnostics-after-oreburgh-gate-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-oreburgh-gate-exact.json`.

The target's party preflight, shared ClearFlag helper, Cynthia branch, challenge requirements, acceptance/reward/repeat flow, loss recovery and movement-routine ordering are reconstructed. Script member 288 matches all 520 target bytes. Full US Rev 0 build SHA-1: `99ebc3f6c33fad67cec65441fbe3574e5314b074`. Changed-NARC identity is 6,411/6,492 (98.75%); changed script archive identity is 134/215 (62.33%). This is scoped NARC payload identity only, not overall completion or whole-ROM identity. The ROM differs in 20 named paths and 304 FAT entries; ARM9 and overlays differ, ARM7 matches, and the target is Rev 1 while this build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-sendoff-exact.json`, `.toolchain/tmp/script-diagnostics-after-sendoff-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-sendoff-exact.json`.

## Latest exact script batch: Iron Island House Byron progression

Byron now gives the target Roark introduction, prompts the player to explore Iron Island, and leaves for Canalave Gym after Riley’s completion flag. The separate Metal Coat script remains in local slot 2; the map object uses slot 3 for Byron’s progression scene. Script member 331 matches the target at 396/396 bytes. Changed-NARC identity is 6,410/6,492 (98.74%); script archive identity is 133/215 (61.86%). Full US Rev 0 ROM SHA-1: `548a76fc579a3ddf2351a41cfc2f2e48d32aac1f`. Zone-event member 490 is exact, with all 163 changed zone-event entries matching. Whole-ROM identity remains false; runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-iron-island-house-byron.json`, `.toolchain/tmp/script-diagnostics-after-iron-island-house-byron-final.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-iron-island-house-byron.json`.

## Latest source batch: Sendoff Spring Dark Master loss handling

The Dark Master defeat path now returns the player to the field, fades in, heals the party, and displays target loss text. Script member 288 is 504/520 bytes and remains non-identical. Full US Rev 0 build SHA-1: `50877ff56d0330a9370e3c701b87df1512d7b8ba`. Changed-NARC byte identity remains 6,409/6,492 (98.72%); changed script archive identity is 132/215 (61.40%). This metric covers comparable changed NARC payloads only, not whole-ROM identity or project completion. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-sendoff-loss-path.json`, `.toolchain/tmp/script-diagnostics-after-sendoff-loss-path.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-sendoff-loss-path.json`.

## Latest exact script batch: Victory Road 1F Route 224 coordinator

Script member 267 now matches all **412/412 target bytes**. The coordinate trigger now performs the target X-position-dependent collector reactions, dialogue and movement sequence. Full US Rev 0 ROM SHA-1: `f93ed42db0ebcc8a21a7c6c8efb6dd14b1452429`. Changed-NARC identity: **6,409/6,492 (98.72%)**, with 83 valid mismatches and 32 unavailable target entries excluded. This is NARC payload identity only, not whole-ROM identity or game completion. Runtime and save compatibility remain untested.

## Latest exact script batch: Veilstone Store elevator

Script member 147 now matches all 1,032 target bytes. Its floor handlers and helper routines match target order, including the player-name buffer call and tail padding. Full ROM SHA-1: `aab850d655c4f613e9a28c6aa55845bbe94a2418`. Changed-NARC byte identity: 6,408/6,492 (98.71%), with 84 mismatches and 32 unavailable target entries excluded. This is NARC payload identity only, not whole-ROM identity or game completion. Runtime and save compatibility remain untested.

## Latest exact script batch: Celestic Town Northwest House glasses

Script member 1092 now matches all 181 target bytes. The target Gym Guide gives Wise Glasses, Choice Specs, and Black Glasses once and uses flag `0x090E`. Full ROM SHA-1: `c36bc684145c44a27d28e3f81a0d52aab0e7e71a`. Changed-NARC byte identity: 6,407/6,492 (98.69%), with 85 mismatches and 32 unavailable target entries excluded. This is NARC payload identity only, not whole-ROM identity or game completion. Runtime and save compatibility remain untested.

## Latest exact script batch: Veilstone City Northeast House

Script member 153 now matches all 178 target bytes. The target gives a Dubious Disc once and uses the target offer, repeat, acceptance and decline messages. Full ROM SHA-1: `8cd5cb520d80e20026ecb7dd5d6bf4ea6ab55373`. Changed-NARC byte identity: 6,406/6,492 (98.68%), with 86 mismatches and 32 unavailable target entries excluded. This is NARC payload identity only, not whole-ROM identity or total game completion. Runtime and save compatibility remain untested.

## Latest script diagnostics

`tools/renegade/audit_script_members.py` now reports changed script members by map name and byte-level difference shape. The current script archive has 128/215 comparable target-changed members exact (59.53%) and 87 mismatches. Across all audited changed NARCs the metric remains 6,405/6,492 (98.66%); this is payload identity only, not overall implementation completion or whole-ROM identity. Full report: `.toolchain/tmp/script-member-diagnostics.json`.

## Latest Sandgem Town Counterpart House exact script reconstruction

Script NARC member 1065 now matches all **147/147 target bytes**. The expert's dialogue follows the National Dex check; the counterpart twin uses the target gender-specific sibling dialogue. The unsupported swarm activation and repeat-outbreak dialogue branches have been removed. The Snowpoint Temple B5F script member 317 also matches all 568 target bytes. Full US Rev 0 ROM SHA-1: `c247b22a758d8b03aa766df59266a705c332bd08`. Changed-NARC identity is **6,405/6,492 (98.66%)**, with 87 valid mismatches and 32 unavailable target entries excluded. This is a scoped NARC payload metric, not overall implementation completion or whole-ROM identity. Full-ROM comparison reports 20 changed named paths and 304 changed FAT entries; runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-snowpoint-regigigas-layout.json` and `.toolchain/tmp/target-vs-current-fullrom-after-snowpoint-regigigas-layout.json`.

## Latest Snowpoint Temple B5F exact script reconstruction

Script NARC member 317 now matches all **568/568 target bytes**, including the Regigigas handler layout, the `0x0964` eligibility flag, level-70 encounter, coordinate cutscene, exact movements, HM08 reward and Snowpoint city state update. Its five script entry pointers match target. Event member 272 is also byte-identical. Full US Rev 0 ROM SHA-1: `8a2d0a8b612ca88bc2752641f41bc525003aa4bd`. Changed-NARC identity is **6,404/6,492 (98.64%)**, with 88 valid mismatches and 32 unavailable target entries excluded. This is a scoped NARC payload metric, not overall implementation completion or whole-ROM identity. Full-ROM comparison reports 20 changed named paths and 304 changed FAT entries; runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-snowpoint-regigigas-layout.json` and `.toolchain/tmp/target-vs-current-fullrom-after-snowpoint-regigigas-layout.json`.

## Latest exact script batch: Grand Lake Valor Lakefront Dray battle

Grand Lake Valor Lakefront West House script member 419 now matches all 411 target bytes. Dray's encounter uses the target game-completed gate, repeat flag `0x08FC`, invitation and trainer battle flow, and sets the repeat flag after the target victory message. Full US Rev 0 ROM SHA-1: `deaf4f5920f43928bdaf0d9699b69d4f785778dd`. Changed-NARC identity is **6,402/6,492 (98.61%)**, with 90 valid mismatches and 32 unavailable target members excluded. Runtime and save compatibility remain untested.

## Latest exact script batch: Twinleaf Rival's House event

Twinleaf Town Rival's House 1F script member 1053 now matches all 197 target bytes. The event follows the target's dialogue order, sets the target flag `0x006E`, and matches both target script entry offsets. Full US Rev 0 ROM SHA-1: `c7f829a3add59f750918b047f84058f6bcce90ad`. Changed-NARC identity is **6,401/6,492 (98.60%)**, with 91 valid mismatches and 32 unavailable target members excluded. Runtime and save compatibility remain untested.

## Latest exact script batch: Verity Cavern Mesprit encounter

Verity Cavern script member 353 now matches all 111 target bytes. The event starts a stationary level-60 Mesprit battle, handles loss and non-capture paths, removes Mesprit after capture, and sets target flag `0x0A30`. Full US Rev 0 ROM SHA-1 and audit evidence are in `VALIDATION_REPORT.md`. Changed-NARC identity is **6,400/6,492 (98.58%)**, with 92 valid mismatches and 32 unavailable target members excluded. Runtime and save compatibility remain untested.

## Latest exact script batch

Route 222 script member 481 matches all 691 target bytes. The event uses the target’s separate policeman time-state branches, preserved duplicate dialogue block, distinct no-Honey/cancel cleanup, and shared Honey Tree species selector. `verify_honey_trees.py` reports 20/20 target values and built triggers match. Full US Rev 0 ROM SHA-1: `b144d1b5d20eccd155db8d70e2badb891864fe6f`. Changed-NARC identity: **6,397/6,492 (98.54%)**; 95 valid mismatches and 32 unavailable target entries are excluded. Runtime and save compatibility remain untested.

## Latest exact script batch

Oreburgh Gate B1F script member 280 matches all 282 target bytes. The event now follows the reference’s invitation check, portal fade sequence, level-70 Mewtwo battle, win/capture checks, captured-portal removal, and blackout behavior. Full US Rev 0 ROM SHA-1: `c3e6f5628345a9859c45f6f4ce8e564312206a87`. Changed-NARC identity: **6,396/6,492 (98.52%)**; 96 valid mismatches and 32 unavailable target members are excluded. Runtime and save compatibility remain untested.

# Renegade Platinum Reconstruction Manifest

## Latest exact script batch: Hearthome Bebe Up-Grade gift

Hearthome City Northwest House script member 117 now matches all 74 target bytes. Bebe gives one Up-Grade through the target common item script, uses the target gift and meeting flags, and follows the target message flow. The counterpart script checks the same target gift flag. Full US Rev 0 ROM SHA-1: `816d8f9135f4e110f08a5357b0cd61ce085caa12`. Changed-NARC identity is **6,399/6,492 (98.57%)**, with 93 valid mismatches and 32 unavailable target members excluded. Runtime and save compatibility remain untested.

## Latest exact script batch: Hall of Origin Arceus event

Hall of Origin script member 238 now matches all 404 target bytes. The event uses separate Hide Arceus and Remove Arceus handlers, the target handler order, and target walking-script layout. Full US Rev 0 ROM SHA-1: `dfc93a39e6da1e95ae24854c70cd568dd266e6c6`. Changed-NARC identity is **6,398/6,492 (98.55%)**, with 94 valid mismatches and 32 unavailable target members excluded. Runtime and save compatibility remain untested.

## Latest script cleanup

The Veilstone Store Elevator script member is now 1,032 bytes, matching the target size after removing unreachable end commands. Branch offsets and floor references still differ, so the member remains non-identical. Changed-NARC identity remains 6,395/6,492 (98.51%); runtime behavior remains untested.


## Latest exact script batch

Veilstone Store 5F script member 146 now matches all 835 target bytes, including the duplicate Collector 2 and Bertha blocks and relocated vending-machine helpers. Fresh changed-NARC identity is 6,395/6,492 (98.51%). This measures comparable changed NARC payload identity only, not whole-ROM identity or total game completion; runtime behavior remains untested.


## Latest exact script batch

Veilstone Store 2F script member 143 now matches all 549 target bytes, including the attendant's duplicated recommendation routine and relocated Pokétch repeat/decline responses. Fresh changed-NARC identity is 6,394/6,492 (98.49%). This measures comparable changed NARC payload identity only, not whole-ROM identity or total game completion; runtime behavior remains untested.


## Latest exact script batch

Veilstone Store 4F script member 145 now matches all 455 target bytes, including the duplicated personalized attendant routine and target response order. Fresh changed-NARC identity is 6,393/6,492 (98.48%). This measures comparable changed NARC payload identity only, not whole-ROM identity or total game completion; runtime behavior remains untested.


Status: partial native reconstruction with exact data batches for species, learnsets/evolutions/moves, trainers, encounters, items, and scripts; remaining engine, event/presentation, runtime, and save validation are incomplete.

Latest full US Rev 0 ROM output after Veilstone Store Elevator script cleanup: SHA-1 `d75e1dd233ed522430e70c342f45d9ddd614ede3`. Changed-NARC identity remains 6,395/6,492 (**98.51%**); 97 comparable members differ and 32 invalid/unavailable target indices are excluded. Elevator script member is now 1,032 bytes, matching target size, but its branch offsets and floor references remain non-identical. This metric covers comparable changed NARC payloads only, not total game completion or whole-ROM identity. Whole-ROM comparison reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target header is Rev 1 while build is Rev 0, and runtime/save compatibility remain unverified. Reports: `.toolchain/tmp/narc-coverage-after-veilstone-elevator-layout.json` and `.toolchain/tmp/target-vs-current-fullrom-after-veilstone-elevator-layout.json`.

## Fullmoon Island Latias/Latios event

Added the hidden mystery rock and two target off-map event objects. Its native handler gates on Soul Dew and opens the documented Red/Blue choice for level-68 Latias or Latios, with repeat battles after escape. Event member 254 matches all 200 target bytes. Script member 282 remains incomplete (480 built bytes vs. 712 target bytes); runtime is untested. Full US Rev 0 build SHA-1: `5f613fd2547dea9653285eece5951bb0b4c8758b`. Scoped changed-NARC identity: 6,316/6,492 (97.29%), with 176 mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-fullmoon-latias-latios.json`.

## Latest exact script batch

Floaroma Town Middle House script member 1075 now matches all 292 target bytes. The target entry pointers, six empty entries, attendant trade handler order, and target item-gift helper match the reference. Fresh changed-NARC identity is 6,391/6,492 (98.44%). Runtime behavior is untested. See `.toolchain/tmp/narc-coverage-after-floaroma-middle-house-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-floaroma-middle-house-exact.json`.

Veilstone Store 3F script member 144 now matches all 455 target bytes. Its entry pointers, attendant menu handler order, duplicated personalized menu bytecode, and relative branch targets match the reference. At that build, changed-NARC identity was 6,390/6,492 (98.43%). Runtime behavior is untested.

## Baseline and references

- Upstream `pret/pokeplatinum` commit: `79f40c44924565dc1e88a498db9728f633dabe01`.
- Pristine vanilla build checks: US Rev 1 SHA-1 `0862ec35b24de5c7e2dcb88c9eea0873110d755c` and US Rev 0 SHA-1 `ce81046eda7d232513069519cb2085349896dec7`; both exact matches before gameplay edits.
- Clean user ROM: US Rev 0, SHA-1 `ce81046eda7d232513069519cb2085349896dec7`.
- Patched official reference ROM: SHA-1 `d4ee068b7e0a19a848436369f145e3154afe13ca`, kept outside Git.
- Detailed machine-readable state: [`RECONSTRUCTION_MANIFEST.json`](RECONSTRUCTION_MANIFEST.json).

## Raw ROM difference inventory

The normalized NitroFS path comparison reports 30 changed paths, ARM9 differs, ARM7 matches, and the overlay tables differ. Four reported ARM9 overlays (11, 16, 21, 73) are known starting points; this analysis also compares all overlay records.

| NitroFS path | Clean bytes | Renegade bytes | NARC member changes | Implementation status |
| --- | ---: | ---: | ---: | --- |
| `application/zukanlist/zkn_data/zukan_enc_platinum.narc` | 71592 | 71592 | 0 / 4954 | 259 structured target map-location overrides; all member payloads match byte-for-byte (outer container hash differs) |
| `battle/graphic/pl_batt_obj.narc` | 169112 | 169128 | 3 / 343 | Target Fairy icon pixel payload reconstructed; target member 342 has an invalid FAT range; remaining differences need normalization |
| `data/mmodel/mmodel.narc` | 1465988 | 1466500 | 0 / 13 valid changed members remain; 14 invalid target entries excluded | All 13 changed valid NSBTX members now match using target-native assets; other model changes remain under audit |
| `demo/title/titledemo.narc` | 219192 | 219180 | 2 / 29 | Logo palette and tile payload match; two NCGR metadata offsets differ |
| `fielddata/areadata/area_build_model/area_build.narc` | 6468 | 6466 | 0 / 71 | Not implemented; semantic comparison pending |
| `fielddata/encountdata/pl_enc_data.narc` | 79108 | 79064 | 118 / 183 | All 183 target records imported into native map JSON; exact data match after normalizing one omitted zero tail |
| `fielddata/eventdata/zone_event.narc` | 157800 | 149692 | 128 / 163 target-changed records match; 35 remain | Battleground, Hearthome Poffin House, and selected map events are implemented |
| `fielddata/land_data/land_data.narc` | 16125840 | 16125838 | 0 / 666 | Not implemented; semantic comparison pending |
| `fielddata/mapmatrix/map_matrix.narc` | 13052 | 13049 | 0 / 289 | Not implemented; semantic comparison pending |
| `fielddata/pokemon_trade/fld_trade.narc` | 404 | 404 | 0 / 4 | Four Renegade trade records imported into native JSON and byte-exact |
| `fielddata/script/scr_seq.narc` | 304476 | 363165 | 101 / 215 target-changed script members remain different in the latest member audit | Multiple native scripts reconstructed; Floaroma Town Middle House member 1075, Veilstone Store 3F member 144, Pokémon Mansion Maid’s Room member 455, Stark Mountain Room 2 member 285, and Oreburgh Reporter member 53 are exact; broad script differences remain. Jubilife City Pokémon Center member 5 now matches 1196/1196 bytes; Jubilife TV 1F member 11 also matches 778/778 bytes. |
| `itemtool/itemdata/item_icon.narc` | 399952 | 399752 | 20 / 711 | Ten replaced icon pixels and palettes match; NARC headers/padding differ |
| `itemtool/itemdata/pl_item_data.narc` | 19676 | 19676 | 0 / 446 | All item records match target byte-for-byte |
| `msgdata/pl_msg.narc` | 4351320 | 4616426 | 224 / 724 | Not implemented; semantic comparison pending |
| `poketool/icongra/pl_poke_icon.narc` | 585336 | 585336 | 0 / 547 | All 547 rebuilt members match target byte-for-byte; 539 native PNG assets imported (one duplicate Unown source) |
| `poketool/personal/evo.narc` | 26468 | 26468 | 44 / 508 | All 508 evolution records match target byte-for-byte |
| `poketool/personal/personal.narc` | 26104 | — | — | Not implemented; semantic comparison pending |
| `poketool/personal/pl_personal.narc` | 26468 | 26468 | 507 / 508 | Native personal data matches all 508 target records exactly |
| `poketool/personal/wotbl.narc` | 19168 | 23000 | 503 / 508 | All 508 learnsets match target byte-for-byte |
| `poketool/poke_edit/pl_poke_data.narc` | 44028 | 44028 | 1 / 1 | Not implemented; semantic comparison pending |
| `poketool/pokegra/height.narc` | 23108 | 23108 | 0 / 1976 | All target offsets imported into 200 native `sprite_data.json` files; archive members exact |
| `poketool/pokegra/pl_pokegra.narc` | 11778676 | 11778676 | 0 / 2964 | All target sprites and palettes imported into native PNG, key, and palette assets; archive members exact |
| `poketool/trainer/trdata.narc` | 26036 | 29900 | 759 / 1066 | All 1,066 trainer headers match target byte-for-byte |
| `poketool/trainer/trpoke.narc` | 28600 | 44808 | 75 raw member padding/unused-byte differences; active party payloads match |
| `poketool/trgra/trfgra.narc` | 1529600 | 1529308 | 0 / 3 changed members remain | Target members 475–477 (male player front NCGR/NCLR/NCER) now match exactly via native Nitro resource imports |
| `poketool/trmsg/trtbl.narc` | 10048 | 10048 | 1 / 1 | Not implemented; semantic comparison pending |
| `poketool/waza/pl_waza_tbl.narc` | 11356 | 11356 | 0 / 471 | All 471 move data records match target byte-for-byte |
| `resource/eng/zukan/zukan.narc` | 73968 | 73788 | 3 / 130 | Fairy icon, cell, and animation data added; only members 88–90 differ from target |
| `wazaeffect/effectdata/waza_particle.narc` | 2419092 | 2419092 | 1 / 485 | Not implemented; semantic comparison pending |
| `wazaeffect/we.arc` | 255820 | 256924 | 0 / 501 | All 501 move effect scripts match target byte-for-byte |

## Findings requiring follow-up

- The reference ROM header reports revision byte 1 even though the clean input matches US Rev 0. Confirm whether the official patch intentionally normalizes that byte before treating revision metadata as a game-data change.
- The raw NitroFS comparison finds 30 changed paths and 197 changed FAT entries. The latter includes at least one path removal and subsequent file-ID shifts; use named-path comparison for content conclusions.
- The latest NARC member comparison parsed 24 archives; 18 have differences (763 raw members). Target `scr_seq.narc` declares a GMIF 154 bytes longer than its actual section; target `pl_batt_obj.narc` has one out-of-range FAT entry, target `mmodel.narc` has 14, and target `we.arc` exposes only 484 of the rebuilt 501 members. These anomalies need independent format inspection.
- The modified ARM9 and overlays are not yet diffed semantically against source/assembly. No claim has been made that only the 30 paths are modified.
- At an earlier build checkpoint, ROM SHA-1 was `78cdfde6858d69829bee0c38387fb99ec4243569`. The ROM target builds with the task-local Fedora toolchain. The baseline target diff reports 25 named path changes, 306 changed FAT entries, ARM7 equal, ARM9 and overlays different, and header revision 0 vs target 1. The NARC comparison reports 18 archives with 763 changed members across the parsed set; see the latest-build section below for current scoped coverage.
- The source now includes the random baby Egg and Hidden Power teller in the Trainers' School, Snowpoint's evolution-item seller, Floaroma's Item Fanatic, and the Cherubi-for-Skorupi trade moved to the middle house. These scripts build but have not been emulator-tested. The Floaroma middle-house script implements the TM40 gift/repeat dialogue; target text IDs 9–18 contain Flying Club dialogue but are not referenced by the target script.
- Oreburgh, Eterna, and Route 226 trade request scripts now require Ponyta, Snorunt, and Magikarp. The compiled target text bank members 74, 97, and 643 match the reference byte-for-byte. Runtime trade interactions remain untested.
- The Pastoria Move Relearner script no longer checks for or removes Heart Scales, matching the official NPC change. Compiled target message bank 140 is byte-exact; teaching behavior remains untested in an emulator.
- Route 212 now has the three target tutor NPCs and free move lists. The built event archive member 358 and text bank member 494 match the target byte-for-byte. Script member 458 is 804 bytes in the build versus 1,686 target bytes; runtime behavior remains untested.
- Route 208 event member 341 and message bank member 479 match target byte-for-byte; the shop offers all twelve documented berries at $10,000 per purchase. Script member 440 is 2,568 built bytes versus 1,490 target bytes; runtime is untested.
- Canalave message bank member 62 and event member 41 now match target byte-for-byte; the target resident uses OBJ_EVENT_GFX_POKEFAN_M. Oreburgh West member 59 remains unchanged. The Move Deleter appears instead in Oreburgh City Middle House: event member 57 and text bank 78 match exactly, with script member 64 shorter than target (250 vs 323 bytes).
- Gameplay implementation remains partial. Item event scripts, map/object placements, gifts and static availability, some trainer messages/nature, broad graphics/audio changes, ARM9/overlay analysis, runtime boot/progression, and save migration remain open.

- Battleground now has all 18 target object records and the warp, with native handlers for the full Gym Leader/partner roster, Barry, and Dawn/Lucas. The nurse gives the invitation and heals; the Gym Guide runs the target's 23-battle Marathon sequence with three-win healing and a Master Ball reward. Target script entry 19 resolves to member 1101 offset 0x4D1; its sequence is 16 fixed opponents, one selected Dawn/Lucas team, Cyrus, and five League opponents. The target text says 24, so this is a verified reference text/code mismatch rather than a missing fight. Event member 433 is now byte-identical at 604 bytes; script member 1101 is 6,536 vs 2,432 bytes. Runtime is untested.

### Battleground local script index alignment

Reordered native script entries to match target event IDs. Zone-event member 433 now matches all 604 bytes; script member 1101 remains 6,536 bytes built vs 2,432 target. Build SHA-1 `ca83cf208de07f4bc4e526a43b650ce82640e273`; scoped exact NARC payload coverage is 6,211/6,492 (**95.67%**), with 281 valid mismatches and 32 unavailable entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-battleground-script-order.json`.


### Pal Park Lobby target NPC events

The target NPC graphics, flags `0x0A0B`/`0x0A0C`, positions, and handler IDs now match; event member 379 is byte-identical. Three unreferenced `End` entries reserve local IDs 5–7; their original meanings are unknown. Build SHA-1 `5b76259ee8555a135a3eed631a6be331614a3d0e`; scoped exact NARC payload coverage is 6,212/6,492 (**95.69%**), with 280 valid mismatches and 32 unavailable entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-pal-park-lobby-events.json`.

## Implemented batch

- Official `PokemonChanges.txt` says every Pokémon has zero egg cycles. Set `hatch_cycles` to 0 in all 508 native species/form records (`res/pokemon/**/data.json`); 507 records changed.
- Decoded the official target `pl_personal.narc` and imported stats, catch rate, base experience, EV yields, held items, friendship, abilities, and TM/HM masks into 491 native records with `tools/renegade/sync_personal_data.py`.
- `tools/renegade/verify_hatch_cycles.py` confirms the rebuilt `pl_personal.narc` contains 508 records with byte 17 zero; 507 records differ from the clean ROM only at byte 17.
- `tools/renegade/verify_personal_records.py` compares all 508 built records with the official target with no different byte positions after the Fairy species types were imported.
- The Fairy type is registered at the former Mystery type ID; native battle effectiveness, Fairy move types, Hidden Power skipping, Curse handling, type labels, and Pokédex/Battle Hall presentation were updated. The rebuilt Pokédex archive has the same 130 members as the target and differs only at the Fairy resource members 88–90.
- All 540 ordered Pokémon icon entries were converted from target NCGR to native per-species PNG with the repository's `nitrogfx`; each PNG round-trips to the target NCGR byte-for-byte, and `tools/renegade/verify_pokemon_icons.py` confirms the rebuilt archive's 547 members exactly match. Four NPC trade records are imported into native JSON by `tools/renegade/import_npc_trades.py`; all four target NARC members now match byte-for-byte, while trade event placement and obedience behavior remain open. All 2,964 battle sprite/palette members and 1,976 y-offset members now match the target exactly. `tools/renegade/import_pokemon_sprites.py` imports changed NCGR/NCLR members into PNG/key/palette sources after exact round-trip validation; `tools/renegade/import_pokemon_sprite_offsets.py` imports target Y offsets into 200 species JSON files.
- The current US Rev 0 build SHA-1 is recorded in `RECONSTRUCTION_MANIFEST.json` and is regenerated after every batch. The direct ROM target builds successfully. The upstream `make` wrapper then runs vanilla checksum checks, which fail as expected for a modified ROM.

## Category status

| Category | Status | Native source areas |
| --- | --- | --- |
| Pokémon records and evolutions | Personal records, learnsets, evolutions, and move compatibility data match target; acquisition behavior remains open | `res/pokemon/*/data.json`, `tools/dataproc/src/speciesproc.c` |
| Moves and battle engine | Move tables, names, descriptions, effect scripts, and animations match; engine behavior remains open | `res/moves/*/data.json`, `src/battle/`, move scripts |
| Trainers | All 1,066 headers and active party payloads match; nature schema, messages, and runtime behavior remain open | `res/trainers/data/*.json`, trainer scripts |
| Encounters and availability | Wild encounter tables match target; static/gift/special availability remains open | `res/field/maps/*/encounters.json`, events and scripts |
| Items and economy | Item definitions exact; some TM reward/shop/reset behavior implemented; locations and NPC event interactions remain open | `res/items/data/*.json`, shop and map scripts |
| NPCs, maps, story events | League reset NPC/object added and matched; broad NPC, item-location, story, and event reconstruction remains open | `res/field/maps/*/{events.json,scripts.s}`, common scripts |
| Presentation/resources | Fairy/Pokédex icons, title logo, all Pokémon icons, battle sprites, palettes, and sprite offsets matched; remaining presentation/audio changes open | `res/graphics/`, `res/text/`, `res/pokemon/*/{sprite_data.json,*.png,*.pal}` |
| Save compatibility | Not tested | save serialization/runtime |


## Solaceon Day Care

The Day Care now has the Farmer berry bundle seller and Cowgirl training flows. The berry bundle contains fifteen each of six EV-reducing berries for $5,000. The Cowgirl grants six Power items once and offers stat training at three intensities and experience training through Lv85, gated by story progression. Text bank 578 matches target exactly; event member 416 differs by three bytes; native script member 1081 is 1,160 bytes compared with 1,592 target bytes. The flow has not been tested in an emulator. ROM SHA-1 at that batch: `3b88d2fed57c89a579d1f6aa1000786ed73ee26b`.


## Oreburgh Move Deleter

The target Old Man Move Deleter is implemented in Oreburgh City Middle House. Its event data and nine-message bank match reference members 57 and 78 byte-for-byte. The native script performs Pokémon selection, validates Eggs and one-move Pokémon, selects and confirms a move, then clears the slot. Script member 64 is shorter than target (250 vs 323 bytes), and emulator validation is still required. ROM SHA-1 at that batch: `3b88d2fed57c89a579d1f6aa1000786ed73ee26b`.


## Floaroma Middle House

The Expert NPC now follows the target's one-time TM40 (Aerial Ace) gift path using flag `0x08B6`, then shows the move description and repeat dialogue. The target event member 411 matches exactly (92 bytes); script member 1075 is 256 bytes versus 292 target bytes. The target quantity of 99 is preserved. Flying Club dialogue at text IDs 9–18 is not referenced by the target script. Runtime behavior remains untested. ROM SHA-1 at this batch: `b166f5e2b31d04d7a2069fd44ac6d3036d53f9bb`.


## Floaroma Pokémon Center Reporter

The Reporter and Cameraman were added to Floaroma Town's Pokémon Center with the target message bank. The Reporter offers an interview, starts the Jenny battle after the three questions, and then gives Chikorita, Cyndaquil, and Totodile in order, allowing another interaction if the party is full. Target event member 407, text member 571, and script member 1070 (706/706 bytes) match byte-for-byte. Flags `0x08C5`, `0x0901`, and `0x0902` track interview completion, Chikorita delivery, and Cyndaquil delivery, routing later interactions to the next gift. Runtime behavior has not been tested. Latest ROM SHA-1: `0b1843f903d37459e5935d0121407317bb2cb163`.

The Floaroma reporter nickname flow now increments `RECORD_POKEMON_NICKNAMED` when the naming screen reports a nickname, matching the target command sequence. Runtime behavior remains untested.


## Oreburgh Pokémon Center Reporter

The reporter quiz and Helen battle award Treecko, Torchic, and Mudkip at level 10 with Miracle Seed, Charcoal, and Mystic Water. Script NARC member 53 matches all 1,054 target bytes; event member 47 (404 bytes) and text bank member 68 (8,176 bytes) also match. The interview flags route the player through the three gifts, with party checks, nickname handling, and reporter/cameraman removal. Target message IDs 43–44 contain unused migration wording and are not referenced by the target script or the 11-object event roster. Runtime behavior remains untested. Latest ROM SHA-1: `e0351d9987de15475885ca8dafea735c61bf561a`.

## Jubilife Pokémon Center Reporter

The reporter quiz and Kayla battle award Bulbasaur, Charmander, and Squirtle at level 5 with Miracle Seed, Charcoal, and Mystic Water. Message bank 26 matches the target byte-for-byte (7,802 bytes). Event member 5 now matches the target at 372 bytes after adding the legacy save migration NPC; script member 5 is 1,252 versus 1,196 bytes. Runtime, save migration, and script equivalence remain unverified. ROM SHA-1: `da75db83e5de46f00a9172cde6675f2d43eb363c`.

The Jubilife legacy save migration NPC and target flag/item checks and variable updates are source-implemented. Event member 5 matches exactly; migration behavior and save compatibility still require actual save and emulator testing.


## Sandgem research lab starter gifts

Rowan's briefcase now offers the two Sinnoh starters not originally selected, with party capacity checks and nickname prompts. Target event member 401 (340 bytes) and message bank 565 (21,448 bytes) match byte-for-byte; script member 1064 is 2,756 bytes versus 2,960 in the target. Rowan's full movement sequence and behavior on full parties need runtime and semantic verification. ROM SHA-1: `da75db83e5de46f00a9172cde6675f2d43eb363c`.


## Twinleaf Eevee gift

Mom's Poké Ball now offers a level-5 Eevee after the journal sequence, with party capacity and nickname handling. Target event member 393 (296 bytes) and message bank 557 (12,116 bytes) match byte-for-byte; script member 1055 is 2,796 versus 2,740 target bytes. The target also omits the original doorway coordinate event; the source event was removed to match. Early progression, gift behavior, and script equivalence remain untested in an emulator. ROM SHA-1: `da75db83e5de46f00a9172cde6675f2d43eb363c`.


## Eterna Galactic Building Porygon gift

A target-placed Poké Ball now offers Porygon at level 22, including refusal, party-full and nickname paths. Target event member 74 (316 bytes) and message bank 95 (2,766 bytes) match byte-for-byte; script member 82 is 732 bytes versus 678 target bytes. Runtime, Jupiter progression, and script equivalence remain unverified. ROM SHA-1: `da75db83e5de46f00a9172cde6675f2d43eb363c`.


## Pastoria Lapras gift

The Socialite in Pastoria North House offers level-35 Lapras holding NeverMeltIce, with refusal, party-full, retry, and nickname handling. Target event member 129 (156 bytes) and message bank 141 (2,950 bytes) match byte-for-byte; script member 134 is 340 bytes versus 362 target bytes. Runtime and script equivalence remain unverified. ROM SHA-1: `da75db83e5de46f00a9172cde6675f2d43eb363c`.


## Eterna fossil gifts

The Underground Man's house now has the fossil scientist and Dig TM NPC. The scientist grants three each of six fossils and one Old Amber, then offers TM80 x99 after seeing Aerodactyl; the other NPC grants TM28 x99. Target event member 83 (260 bytes) and message bank 105 (24,764 bytes) match byte-for-byte; script member 92 is 2,220 versus 2,260 target bytes. The target's item-grant commands and quantities are preserved; full-bag behavior and runtime equivalence remain untested. ROM SHA-1: `da75db83e5de46f00a9172cde6675f2d43eb363c`.


## Oreburgh Steven and Beldum

Steven now offers level-10 Beldum and has source flows for his discussion menu, Magma Stone/Soul Dew exchange, legendary titan requests, orb rewards, and postgame battle. Target event member 63 (60 bytes) and message bank 84 (11,228 bytes) match byte-for-byte; script member 70 is 764 versus 936 target bytes. The quest menu, item substitutions, gates, interactions with legendary events, and runtime behavior require semantic and emulator validation. ROM SHA-1: `da75db83e5de46f00a9172cde6675f2d43eb363c`.

Steven’s menu now follows the target’s four entries: General, Quests, Battle, and Nothing. The Magma Stone exchange precedes the Latias/Latios and titan quests under Quests. Runtime verification remains outstanding.


## Route 209 Spiritomb

Using an Odd Keystone at Hallowed Tower now starts a level-30 Spiritomb battle after a short pause, without the original Underground interaction counter, as in the target command sequence. Script member 441 remains 708 bytes versus 1,368 target bytes; other Route 209 changes remain incomplete. Runtime and repeat encounters have not been tested. ROM SHA-1: `da75db83e5de46f00a9172cde6675f2d43eb363c`.


## Old Chateau Rotom

The TV encounter can be repeated without caught-Rotom, daily-battle, or nighttime gating; the source script no longer sets the target caught/daily flags. Target `scr_seq.narc` member 337 is 109 bytes and the build member is 112 bytes, so exact bytecode equivalence remains unresolved. Build SHA-1: `bc2c32599731a683ae1ec17d80c8486ade2b6c60`. Runtime is untested. The measured byte-exact coverage of members changed between clean Platinum and the target is 5,622/6,491 (86.61%) across 26 parsable changed NARC archives. This is a scoped data metric and does not represent overall implementation completion.


## Pokémon obedience rule

The player Pokémon obedience check now always returns success, removing the vanilla badge/level-based disobedience branches and allowing all traded Pokémon to follow commands. This matches the official release changelog. ROM SHA-1: `cf9caf00199daae5c493670e2264fb93be23711e`. Source compiles; battle runtime remains untested. The scoped NARC byte-exact metric is unchanged at 5,622/6,491 (86.61%) and does not cover engine code or total reconstruction status.


## Pokédex encounter locations

Imported 259 target-specific Pokédex location lists as inspectable map-ID arrays in `res/field/maps/zukan_encounter_overrides.json`. The native `make_pokedex_enc_platinum.py` generator applies these overrides, and `tools/renegade/import_pokedex_encounter_overrides.py` can regenerate them from the target and a generated baseline archive. Rebuilt `zukan_enc_platinum.narc` has 4,954 member payloads that match byte-for-byte (71,592 bytes); its outer container hash differs from the target. ROM SHA-1: `9bff3ca98e260ef9c63f61733a29e5e4c0ab2868`. The scoped target-changed NARC member measure is 5,822/6,491 (89.69%), up 3.08 percentage points from the prior build; this is not an overall implementation percentage.

## Eterna Pokémon Center Idol and save migration

Added the Idol with the target TM85 check/consumption, Clefairy learning scene, and completion flag `0x08DA`. Added the Clefairy cry object and Game Director NPC with the target v1.1.0 save migration flag/item checks and variable updates. All 11 target text messages are imported. Event member 68 (372 bytes) and text member 89 (4,790 bytes) match byte-for-byte; script member 75 is 980 bytes in the build versus 1,152 target bytes, so bytecode and runtime equivalence remain open. ROM SHA-1: `be71eaf82f67ec8b4ac6e58d4e08d4986b45bf3f`.

## Latest scoped NARC audit

The current build matches 6,343 of 6,492 valid shared NARC member indices changed in the target (97.70%). 32 of 6,524 target-changed indices were unavailable or invalid and excluded. The 149 remaining comparable mismatches are all in `fielddata/script/scr_seq.narc`. This does not measure overall game completion and excludes binaries, overlays, non-NARC assets, semantic equivalence, and runtime behavior. Full US Rev 0 ROM SHA-1: `2f490ae7bc65ae96971a4212d60ccfe0792f415b`; whole-ROM diff remains 20 changed named paths and 304 changed FAT entries. Audit: `.toolchain/tmp/narc-coverage-after-route206-north-gate.json`.

## Route 206 North Gate reward and script

Changed the Scientist reward to 99 TM54 after 150 seen Pokémon, matching the target. Reordered script entries and shared handlers; script member 88 matches the target byte-for-byte (368/368). The ROM builds; emulator behavior remains untested.

## Mt. Coronet 2F Looker script

Moved the Looker entry and retry reward block to the target-relative offsets. Script member 224 matches the target byte-for-byte (504/504). The full US Rev 0 ROM builds; emulator behavior remains untested.

## Cycle Shop Pokéfan script

Rebuilt target script member 78 with the exclamation movement, imported follow-up message, one Dawn Stone reward, and target helper placement. The member matches the target byte-for-byte (218/218). The source compiles and the full US Rev 0 ROM builds; emulator behavior is untested.

## Target text bank import

`tools/renegade/import_matching_target_text_banks.py` imports target wording for changed banks with the same message count as native source, preserving all existing message IDs. It imported 95 banks from the verified clean/target ROM pair; 70 native JSON files changed. The built message archive matches 103 of 224 target-changed members; 121 remain open because their message counts differ or no native source file exists. Runtime use of these text changes is not established by this import alone.


## Generated species and trainer text reconciliation

The English names for all 493 base species and 138 trainer messages are now sourced from target data. The item source for Silver Powder was corrected. Trainer-name compression and trailing empty entries are represented in `trainerproc.c`. Rebuilt text members 393, 412, 413, and 617 are byte-identical to target. Member 618's 1,201 decoded strings are identical, but binary size/layout still differs. The full ROM build remains pending because the NitroSDK subproject passes Metrowerks flags to host GCC; the last packaged ROM remains SHA-1 `ddb99a5889373b02a20226d3164157422ee44f88`.


## Refreshed full ROM build and NARC audit

The full ROM target succeeds with SHA-1 `9a45d4e497326c37c783d199c608352bac8520f7`. Fresh byte comparison finds 6,016/6,492 valid shared NARC indices that differ between clean Platinum and the Renegade target now match (92.67%). The generated text archive matches 223/224 target-changed banks; bank 618 is decoded-text-equivalent across 1,201 entries but not byte-identical. This NARC metric is not a completion percentage for the whole game.


## Trainerparty-Restdaten

Die 75 verbliebenen Party-Archivabweichungen hatten keinen Unterschied im aktiven Teampräfix. Der native Importer erhält 73 inaktive Reserveeinträge und die erforderlichen Paddingbytes als strukturierte Daten, ohne das sichtbare Team zu vergrößern. Alle 1.066 Trainerparty-Mitglieder stimmen nun bytegenau überein. Vollbuild SHA-1 `42cedc6833f1e1d7490fc235894d17c25e670ceb`; aktueller NARC-Wert 6.091/6.492 (93,82 %), ausdrücklich keine Gesamtfertigstellungsquote.


## Pokémon-Spriteanimationen und Schattenparameter

Der Importer `tools/renegade/import_pokemon_sprite_data.py` decodiert alle 494 festen Datensätze des Zielarchivs `poketool/poke_edit/pl_poke_data.narc` in die nativen Pokémon-`sprite_data.json`-Dateien. Für 244 Arten wurden Front-/Back-Animationen, zusätzlicher Front-Y-Offset und Schatten-X-Offset/-Größe aktualisiert. Geschlechtsspezifische Y-Offsets aus `height.narc` bleiben davon getrennt. Das gebaute Archiv entspricht dem Ziel bytegenau: ein Mitglied mit 43.966 Nutzdatenbytes.

Der vollständige US-Rev-0-Build hat SHA-1 `f9c511b726b523f858eaea5d848a65ef665fc1c5`. Der neue Dreifach-Auditor `tools/renegade/audit_narc_coverage.py` vergleicht sauberes Platinum, Ziel-ROM und rekonstruierten Build auf genau den im Ziel geänderten NARC-Mitgliedern. 6.092 von 6.492 gültigen gemeinsamen Mitgliedern stimmen bytegenau überein (93,84 %); 32 nicht verfügbare oder ungültige Zielindizes sind ausgeschlossen. 400 gültige geänderte NARC-Mitglieder bleiben abweichend. Diese Zahl misst keine Gesamtfertigstellung und lässt Engine-Code, nicht-NARC-Dateien, semantische Gleichheit und Laufzeitverhalten außen vor.


## Route-217-Begegnungsdatensatz

Das Referenzmitglied 166 in `fielddata/encountdata/pl_enc_data.narc` umfasst 380 Bytes, während der native `WildEncounters`-Datensatz 424 Bytes umfasst. Der gemeinsame Präfix ist bytegenau gleich; die letzten 44 Nullbytes fehlen im Ziel. `tools/dataproc/src/maps/encounterproc.c` akzeptiert deshalb optional `archive_payload_size` aus dem Map-JSON. Die Kürzung wird abgelehnt, sobald sie Nicht-Null-Daten entfernen würde. Nur Route 217 deklariert hier 380 Bytes; Route 216 bleibt unverändert. Alle 183 Encounter-Archivmitglieder stimmen nun bytegenau mit dem Ziel überein.

Der vollständige Build dieses Route-217-Batches hatte SHA-1 `8a7b62e361c22e160eda52e3f125ea998fb8b06e`. Der Dreifach-NARC-Vergleich dieses damaligen Builds betrug 6.093/6.492 gültige gemeinsame target-geänderte Mitglieder (93,85 %); 32 ungültige Zielindizes waren ausgeschlossen. Diese NARC-Metrik ist keine Gesamtfertigstellungsquote.


## Eterna Galactic Building and Snowpoint Temple positions

Target object positions and trainer sight ranges were imported into the three Galactic Building floor event JSON files; the Snowpoint Temple B4F boulder was repositioned. Event members 71, 72, 73 and 271 are byte-identical to the target after a successful full build. Runtime and puzzle behavior remain unverified. Scoped NARC coverage is 6,097/6,492 (93.92%); this is not total project completion.


## Day Care and Route 217 house NPCs

NPC movement and facing now match the target event records; members 373 and 416 are byte-identical after a successful full build. Runtime interactions remain unverified. Scoped NARC coverage is 6,099/6,492 (93.95%), not an overall completion percentage.


## Trainer dialogue mapping

137 rows now reference the target trainer and message type; `trtbl.narc` and text bank 617 match the reference. The generated offset table covers 1,066 trainer IDs; the target offset member covers 928, so behavior beyond the reference member boundary remains unverified. The full build succeeded; battle runtime remains untested. Scoped NARC coverage: 6,100/6,492 (93.96%), not total completion.


## Route 205 South honey tree

Two target-positioned triggers invoke an immediate level-12 encounter with the target 30/20/20/20/10 species distribution after Honey consumption. Reference script flags and battle command were preserved. Built successfully; semantic and runtime verification remain incomplete, as do the other trees. Scoped NARC coverage is 6,100/6,492 (93.96%), not total completion.


## Honey tree map batch

Twenty additional immediate honey encounters are represented in native map sources, with target species rolls and levels and two target-positioned triggers per tree. A reusable verifier checks these values and trigger bindings against the reference; runtime and complete script equivalence remain unverified. With Route 205 South the implementation covers 21 trees. Scoped NARC coverage: 6,104/6,492 (94.02%), not overall completion.


## Visible item assignment reconstruction

The target visible-item script assignments are reproduced in native source: 110 assignments changed, including 57 quantity changes from 1 to 99. All 327 built assignments and full script member 404 match the target byte-for-byte. Placement, other reward scripts and runtime behavior remain to be verified. Scoped NARC coverage: 6,105/6,492 (94.04%), not total completion.


## Hidden item positions and tables

Eight hidden-item positions and two removals were reconciled with target map events. All 257 generated hidden-item table records and the hidden-event multisets of 534 maps now match reference data. Some target positions are 0,0 or 999,999; reachability and emulator behavior are untested. Scoped NARC coverage: 6,106/6,492 (94.05%), not overall completion.


## Visible item positions

Eighteen object positions, a Fullmoon Island item state, and an item relocated to the Mansion Office were matched to target event records. Eight changed, one missing and one extra visible-item object remain across five maps; runtime and accessibility are untested. Scoped NARC coverage: 6,107/6,492 (94.07%), not overall completion.


## Field obstacle positions

202 Cut, Rock Smash and Strength object positions on 31 maps were imported when the target and built objects matched in every other field. Target sentinel coordinates were preserved. Other object mismatches, collision, progression and emulator behavior remain open. Scoped NARC coverage: 6,115/6,492 (94.19%), not overall completion.


## Ravaged Path and item assignments

Removed 27 rocks absent in target, reproduced the four item positions and IDs, and corrected the Mt. Coronet B1F and Route 209 item assignments. Ravaged Path event member 247 matches byte-for-byte. One missing and one extra visible item object remain in maps requiring NPC/script reconstruction. Runtime is untested. Scoped NARC coverage: 6,116/6,492 (94.21%), not overall completion.


## Mt. Coronet 1F tunnel room

Reconstructed three target Grunt dialog scripts, two new Grunt objects, the target hide flag and the relocated TM02 item. Target event member 213 and script member 232 match byte-for-byte. Flag lifecycle and emulator behavior remain open. Scoped NARC coverage: 6,118/6,492 (94.24%), not total completion.


## Victory Road Moltres portal

The target portal object and level-60 Moltres encounter now replace the extra item on Victory Road 2F. A local native script reproduces the decoded prompt, battle, capture/retry and hide-flag flow, while the initial rival and Rowan scripts set and clear the portal flag. Script indices differ from the target shared bank; runtime and existing-save behavior remain unverified. Scoped NARC coverage: 6,118/6,492 (94.24%), not overall completion.


## Articuno and Zapdos portals

Level-60 target portal flows and the mountain healer are represented in native source, with corresponding initial and post-Distortion World visibility flags. Valley Windworks event member 198 matches target bytes; the mountain uses equivalent local script references whose runtime equivalence remains unverified. Emulator and existing-save behavior remain open. Scoped NARC coverage: 6,119/6,492 (94.25%), not total completion.


## Raikou, Entei and Suicune portals

Level-60 target portal flows and initial/Rowan visibility flags are implemented on Routes 208, 211 East and 213. Target portal records match on Routes 208 and 213; Route 211 local indices differ while its separate roadblock NPC and trigger remain open. No emulator or save compatibility tests were performed. Scoped NARC coverage: 6,119/6,492 (94.25%), not overall completion.


## Male player trainer graphics

Native target resources for the male player front sprite are maintained at `res/trainers/classes/dp_player_male/front.NCGR`, `front.NCLR`, and `front_cell.NCER`. `tools/renegade/import_player_male_trainer_graphics.py` reproduces them from target `trfgra.narc` members 475–477, checking their sizes. The Meson pipeline copies these native format assets into the trainer archive.


## Field sprite textures

The lake guardians (members 130–132) and ten unused NPC, Jasmine and Rotom appliance textures (members 86–88, 118, 146, 406–410) are generated from editable PNG spritesheets. Three NPC textures additionally use JSON storage layouts with `tools/renegade/restore_texture_layout.py` to preserve repeated texture slots. All ten generated NSBTX files match their previous target members byte for byte. Fourteen invalid target FAT entries in `mmodel.narc` are not included in byte-identity coverage.


## Native Pokédex- und Partikelressourcen

Die Pokédex-Typensymbole aus zukan.narc, Mitglieder 88–90, werden aus den versionierten JSON- und PNG-Dateien erzeugt. Die ursprüngliche deklarierte Abschnittszahl wird über `declaredSectionCount` erhalten. `shadow_force.spa` entsteht aus der Platinum-Quelle mit einer in `shadow_force_palette.json` beschriebenen RGB555-Änderung. `tools/renegade/edit_particle_palettes.py` prüft die Quellfarbe und ändert den Eintrag 9 der Textur 3. Alle 6.204 Bytes stimmen mit Zielmitglied 484 überein.

## Fairy-Typicon im Kampf

Das 187-Byte-NCGR-LZ-Mitglied 236 wird aus `res/graphics/battle/type_icons/mystery.png` mit nitrogfx erzeugt. Die Optionen für 1D-Mapping, Größenkorrektur und ungepolsterte Kompression reproduzieren das Zielmitglied bytegenau.


## Jubilife TV Idol and Route 208 Aaron

- Added the one-time TM42 x99 gift from the Jubilife TV Idol; target event member 10 matches. Fantina's TM65 quantity now matches the target. Removed dead unused-script stubs and terminal alignment from Ravaged Path and nine Turnback Cave pillar rooms; all ten script members match.
- Implemented the Route 208 Gate Aaron encounter with healing, trainer 946, acceptance prompts, TM81 x99, and the one-time event variable. Target event member 108 matches byte-for-byte; script member 111 remains 308 bytes versus 1,212 target bytes and has not been runtime-tested.
- Full ROM build SHA-1: `1130c60393c9f6fdd345a7fc76092f15dc4665ea`. Fresh scoped NARC coverage: 6,189/6,492 (**95.33%**); 303 mismatches remain and 32 invalid/unavailable target indices are excluded. This is not an overall completion percentage.


## Hearthome City Buneary object

The target Hearthome City event uses `OBJ_EVENT_GFX_HAPPINY` for the hidden Buneary-local-ID object. Event member 85 now matches all 1,444 target bytes. Full ROM build SHA-1: `38da03f9ec32de0ce4b2d2d14a70566e03c8a485`. Fresh scoped NARC coverage is 6,190/6,492 (**95.35%**); 302 valid target-changed members differ and 32 unavailable target indices are excluded. This is not an overall completion percentage.


## Route 214 Maniac Tunnel entrance

Removed the two Unown-count-dependent Ruin Maniac Cave entrances from Route 214, leaving the target Maniac Tunnel warp. Route 214 target NPC records, warp table, and event callback indices now match member 366 byte-for-byte; Maniac Tunnel member 489 also matches. The retained old cave maps use the target raw destination warp ID 4, accepted numerically by mapproc. Full ROM build SHA-1: `43ae477c333559c08d47e0741b4569f95738da5d`. At that checkpoint, scoped NARC coverage was 6,192/6,492 (**95.38%**); 300 valid target-changed members differed, excluding 32 invalid/unavailable target indices. Route 214 script semantics and runtime were then unverified.


## Route 214 NPC scripts

Added native scripts for the one-time Choice Band gift, Artist dialogue, and Psyduck cry/dialogue; factored the Honey Tree's random species selector into a shared routine. The build aligns all eight Route 214 script entry offsets with the target. Event member 366 and Maniac Tunnel member 489 match exactly. Script member 466 matches the target byte-for-byte at all 536 bytes. Current full build SHA-1: `42c8de0a6e159d542b3d6417df06e7a6c2d49819`. Scoped NARC coverage is 6,193/6,492 (**95.39%**); runtime remains untested.


## Sunyshore City East House Hyper Beam gift

The NPC now uses the target Ace Trainer graphic and awards TM15 ×99 once with target dialogue and one-time flag. Event member 162 matches exactly; script member 170 remains different at the byte level (372 bytes each), so exact control-flow equivalence and runtime behavior remain unverified. Build SHA-1 `43f5c6dc7bf878ef738966d2952de0e42102750c`; scoped NARC payload coverage 6,194/6,492 (**95.41%**), with 298 valid differences remaining and 32 unavailable entries excluded. This is not overall completion.


### Sunyshore script-layout correction

Reordering the native helper blocks aligned the target's relative branch destinations. Event member 162 and script member 170 now match exactly. Build SHA-1 `e394ba711edb1e727431b64bd5639caf5b457c6e`; scoped exact NARC payload coverage is 6,195/6,492 (**95.43%**), with 297 valid differences and 32 unavailable target indices excluded. Runtime and save compatibility remain untested.


### Floaroma reporter bytecode correction

The target-native script flow is now reconstructed exactly: member 1070 matches all 706 bytes, while event 407 and text 571 remain exact. The three flags represent interview completed, Chikorita received, and Cyndaquil received, driving the sequential Chikorita → Cyndaquil → Totodile gifts. Build SHA-1 `c9f02fa2c3d9723d93a42a4ae8a9b1c13995ac47`; scoped exact NARC payload coverage is 6,196/6,492 (**95.44%**), with 296 valid differences and 32 unavailable target indices excluded. Runtime and save compatibility remain untested.


### Hearthome Gym Fantina reward

Corrected the reward item to TM30 (Shadow Ball), as shown by official documentation and target item ID 357. Script member 98 matches all target bytes. Build SHA-1 `86a147eef1777a442a5aa186336ebe50e62705f7`; scoped NARC payload coverage is 6,197/6,492 (**95.46%**), with 295 valid mismatches remaining and 32 unavailable indices excluded.


### Pokémon Center 2F Union Room text reference

The shared script uses the target's blank text ID 70 for its initial Union Room prompt. Script member 213 now matches exactly. Build SHA-1 `cd9dfff1a225592016205116daf2076aa4cfaafe`; scoped NARC payload coverage is 6,198/6,492 (**95.47%**), with 294 valid mismatches remaining and 32 unavailable indices excluded.


### Old Chateau TV event script

The handler order and final payload now match the target; script member 337 is byte-identical at 109 bytes. Build SHA-1 `1745fc0fcc79389ebfea60aa90c11361e3c8d245`; scoped NARC payload coverage is 6,199/6,492 (**95.49%**), with 293 valid mismatches and 32 unavailable entries excluded.


### Victory Road 2F Moltres portal local ID

Five reserved inert local entries align the portal with target local script ID 6; event member 239 is now byte-identical. Their semantics are unknown and they are not referenced by current event records. Full build SHA-1 `0adc59c9301300f7a09daaaef50126f3b1c82060`; scoped NARC payload coverage is 6,200/6,492 (**95.50%**), with 292 valid mismatches and 32 unavailable entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-victory-road-2f-script-id.json`.


### Iron Island House Byron event

Byron's event now uses target hide flag `0x0A0D` and local handler ID 3; initial and transition scripts set and clear the same flag. Event member 490 is byte-identical. One reserved local `End` entry fills ID 2 and is not referenced by current event data. Build SHA-1 `177d20c8d8ba58f6595ce034b2ed1ce656227a84`; scoped exact NARC payload coverage is 6,201/6,492 (**95.52%**), with 291 valid mismatches and 32 unavailable entries excluded. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-house-event.json`.


### Snowpoint Pokémon Center Maylene position

Maylene's event coordinates now match the target's `655,655`; zone-event member 167 is byte-identical. The coordinates are outside the walkable map and emulator behavior is unverified. Build SHA-1 `35c4cbd401421f770e7473529ac81da1ba6cc37c`; scoped exact NARC payload coverage is 6,202/6,492 (**95.53%**), with 290 valid mismatches and 32 unavailable entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-center-maylene-coords.json`.


### Fight Area fisherman position

The hidden Fisherman object now matches the target's `0,0` coordinates; event member 187 is byte-identical. The off-map position is unverified in-game. Build SHA-1 `8da9af32c6918038fca2009d9ec55e56e114d3f5`; scoped exact NARC payload coverage is 6,203/6,492 (**95.55%**), with 289 valid mismatches and 32 unavailable entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-fight-area-fisherman-coords.json`.


### Route 208 Hiker Alexander position

Hiker Alexander's event now matches the target's static south-facing movement and `(420,713)` coordinates; member 340 is byte-identical. Build SHA-1 `3fecc903a1de1d0b63c136afa72837e8d7f12f01`; scoped exact NARC payload coverage is 6,204/6,492 (**95.56%**), with 288 valid mismatches and 32 unavailable entries excluded. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route-208-hiker-npc.json`.


### Route 211 East trainer events

Katherine and Nick now use target coordinates `(425,525)` and `(432,521)`; Harry's sight range is 3. Event member 352 is byte-identical. Build SHA-1 `ddd30dee55d2502758784e63908cae1e928f12be`; scoped exact NARC payload coverage is 6,205/6,492 (**95.58%**), with 287 valid mismatches and 32 unavailable entries excluded. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route-211-east-trainers.json`.


### Oreburgh City Battle Girl event

The object now matches the target's Clown graphic, movement, shared flag `0x0A14`, and `(298,759,0)` position; event member 44 is byte-identical. Reporter/Cameraman flag interactions and runtime remain untested. Build SHA-1 `c2e01c6a5c85d65314970a5dbb524c323f3f533f`; scoped exact NARC payload coverage is 6,206/6,492 (**95.59%**), with 286 valid mismatches and 32 unavailable entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-city-battle-girl.json`.


### Snowpoint East House events

The Expert's `(6,6)` position and the Fisherman NPC's graphic, `(4,3)` position, and local script ID 3 now match target event member 170. An unreferenced local `End` entry reserves ID 2. Build SHA-1 `acdaa9cdc25dbe5a86f8fd436f573b14a9f92516`; scoped exact NARC payload coverage is 6,207/6,492 (**95.61%**), with 285 valid mismatches and 32 unavailable entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-east-house-events.json`.


### Mt. Coronet 1F North Room 1 grunt positions

The three hidden Grunt objects now use target coordinates `(0,0)`; member 215 is byte-identical. Hidden-state runtime remains untested. Build SHA-1 `1c2e30d45efdf539c0702f1cc26ed84237d72f47`; scoped exact NARC payload coverage is 6,208/6,492 (**95.63%**), with 284 valid mismatches and 32 unavailable entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-coronet-north-room-grunt-coords.json`.


### Route 210 North Dragon Tamer

Patrick now matches target movement, facing, sight range, and `(501,541)` position; event member 349 is byte-identical. Build SHA-1 `2236b659c01bd4a3dcbbf52c08b8da086055b654`; scoped exact NARC payload coverage is 6,209/6,492 (**95.64%**), with 283 valid mismatches and 32 unavailable entries excluded. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route-210-north-dragon-tamer.json`.


### Route 205 South event data

Hiker, Grunt, and Youngster event fields now match target; the Grunt trigger is at `(207,637)` with width 3. Member 333 is byte-identical. Trigger progression and runtime remain untested. Build SHA-1 `a1faf97e60d2064c45d77c349278e95c395ed509`; scoped exact NARC payload coverage is 6,210/6,492 (**95.66%**), with 282 valid mismatches and 32 unavailable entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route-205-south-coord-trigger.json`.

### Pal Park Lobby and Mt. Coronet Outside North events

Pal Park Lobby event member 379 and Mt. Coronet Outside North event member 207 are byte-identical to the target. Coronet's coordinate event uses position `(49,36)` and variable `0x4049` (`VAR_UNDERGROUND_TALK_COUNTER`). Its associated target script member is unavailable in the valid target script archive; the handler implementation is therefore inferred and requires runtime validation. Build SHA-1: `d43df98ee4b572ed01c1a1b75789c41f501b4508`. NARC coverage: 6,213/6,492 (**95.70%**); 279 mismatches, 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-coronet-outside-north-fixed.json`.

### Pastoria Observatory Gate 2F scientist

Added the target male Scientist object at `(8,3)`, flag `0x0A27`, and local script ID 6 (`End`). Event member 125 now matches byte-for-byte. The same map's script member 130 still differs in other handlers. Build SHA-1: `34467c62cbe8f0e2a81092aba13662f2ea39f3f8`. NARC coverage: 6,214/6,492 (**95.72%**); 278 mismatches, 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-pastoria-observatory-scientist.json`.

### Route 209 Gate event placeholders

Event member 109 now matches target after adding the zeroed BG event and the off-map Maid object at `(99,99)`, both with script ID 0. Build SHA-1: `30b59091e3ad74b1c5c0efb055b3a6846cd1af60`. NARC coverage: 6,215/6,492 (**95.73%**); 277 mismatches, 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route209-maid-placeholders.json`.

### Canalave City Gym Guide

Added target event member 32's hidden Gym Guide at `(39,732)`, flag `0x0A0D`, and script ID 26; the event member is byte-identical. The Gym Guide handler uses target text 44 through `NPCMessage` and matches all 19 target bytes. Script member 36 still differs in other routines. Build SHA-1: `3aa0776dc49c85daab12c43b78899133d73bd519`. NARC coverage: 6,216/6,492 (**95.75%**); 276 mismatches, 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-canalave-gym-guide.json`.

### Eterna City Galactic Grunt

Added the target hidden Grunt at `(305,520)`, flag `0x0A28`, local ID 34, script slot 29; also aligned Gardenia's target GFX and script slot. Event member 64 is byte-identical. Target script slot 29 checks the Forest Badge and runs further progression logic; the local handler remains an `End` placeholder, so the Grunt behavior is outstanding. Build SHA-1: `7b0cea6bd65d4eee44acfb0b6561304f493eb736`. NARC coverage: 6,217/6,492 (**95.76%**); 275 mismatches, 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-eterna-city-grunt-gardenia-slots.json`.

### Eterna City Galactic Grunt handler

The source handler now checks for the Forest Badge, shows the no-badge response, starts trainer 939 when acquired, exits after a loss, and removes the Grunt after victory with the target message and fade flow. Event member 64 remains byte-identical; script member 71 is not exact because other Eterna handlers and relative layout differ. Full build SHA-1 `657bb4246a29fc95972cb87325e1ec125bd89afc`. Fresh NARC payload coverage remains 6,217/6,492 (**95.76%**), with 275 valid mismatches and 32 unavailable target entries excluded. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-eterna-grunt-handler.json`.

### Turnback Cave pillar-room and Ruin Maniac events

Removed source-only object events from the 18 Turnback Cave pillar rooms while preserving the four warps in each; members 263–265 and 494–508 now match target byte-for-byte. Corrected the Ruin Maniac Cave Short and Long return warp IDs to 2 and 3; members 275 and 488 are exact as well. Full build SHA-1 `6858314f4250a80a31cb626b9693fd7a0039c9e2`. Scoped exact changed-NARC coverage is 6,235/6,492 (**96.04%**), with 257 valid mismatches and 32 unavailable target entries excluded. Members 275 and 488 are unchanged from clean Platinum and sit outside the metric denominator. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-ruin-maniac-warps.json`.

### Snowpoint Temple 1F script entry

Added the third target script entry, including `LockAll; ScrCmd_29F 1; ReleaseAll; End`; script member 312 now matches all 47 bytes. The event member was already exact. Build SHA-1 `d5579f2a73cc50f97eeeb0a19ad4c6124514755b`. Scoped exact changed-NARC coverage is 6,236/6,492 (**96.06%**), with 256 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-temple-1f.json`.


## Route 230 Luna battle event

Luna is present at `(729,432)` with the target east-facing direction, `ACE_TRAINER_SNOW_F` graphics, and script slot. Event member 449 matches byte-for-byte. The new source handler uses imported Route 230 dialogue and Renegade trainer 1028, with win/loss and post-battle branches. Script member 1123 is still non-identical; runtime behavior and Moon Badge reward semantics are not verified. Full US Rev 0 build succeeded; SHA-1 `e8bce5390f2231517c5e5cb20d8fd1e39888e2b1`. Scoped exact changed-NARC coverage is 6,238/6,492 (**96.09%**), with 254 valid mismatches remaining and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route230-luna.json`.


## Route 229 Gene battle event

Added the target Gene NPC at `(827,438)` with `ACE_TRAINER_SNOW_M` graphics, south-facing direction, and script slot 3. Event member 389 matches byte-for-byte. The source handler uses imported Route 229 dialogue and trainer 1024 for a one-time battle with victory, loss, and post-battle branches. Script member 495 remains non-identical; runtime and badge-reward behavior are not verified. Full US Rev 0 ROM build succeeded; SHA-1 `2bce09cd66d1b5243773517b8fb2862a8a9822fa`. Scoped exact changed-NARC coverage is 6,239/6,492 (**96.10%**), with 253 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route229-gene.json`.


## Route 228 Shade battle event

Added the target Shade NPC at `(790,404)` with `ACE_TRAINER_SNOW_M` graphics, south-facing direction, and script slot 5. Event member 388 matches byte-for-byte. The source handler uses imported Route 228 dialogue and trainer 1026 for the exact target yes/no, win/loss, repeat, and post-battle flow. Script member 491 now matches all 446 target bytes; the Rock Peak Ruins warp gate checks Relicanth, Wailord, and Lake Valor progress. Runtime remains untested. Full US Rev 0 ROM build succeeded; SHA-1 `6328dc826375b02e4ba549e1500755f954a34e7d`. Scoped exact changed-NARC coverage is 6,240/6,492 (**96.12%**), with 252 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route228-shade.json`.


## Route 227 Slythe battle event and Buck trigger

Added the target Slythe NPC at `(748,280)` with `ACE_TRAINER_SNOW_F` graphics, wander movement, and script slot 6. Matched Buck and Black Belt Griffin event fields, and moved Buck's trigger to `(758,258)` with width 1 and length 3. Event member 387 is byte-identical. The source handler uses imported Route 227 text and trainer 1025 for a battle with victory, loss, and post-battle branches. Script member 489 remains non-identical; runtime and badge-reward behavior are not verified. Full US Rev 0 ROM build succeeded; SHA-1 `4551186b2783d5521969ae2bd1ef570341cc32db`. Scoped exact changed-NARC coverage is 6,241/6,492 (**96.13%**), with 251 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route227-slythe.json`.


## Route 226 Wyver and Fire-type challenge

Added Wyver and the hidden Fire Master with target graphics, flags, positions, and script slots. Event member 448 is byte-identical. The source scripts add Wyver's battle against trainer 1024 and validate a single Fire-type party member before Edmund's trainer-1044 battle. At this earlier audit point, the Flame Plate reward was inferred from dialogue and script member 1121 was still non-identical. The later exact reconstruction is recorded in the Route 226 Wyver and Edmund batch below; runtime remains untested. Full US Rev 0 ROM build succeeded; SHA-1 `c4b9057dc1608198600a01667b198b2b1cdf8625`. Scoped exact changed-NARC coverage is 6,242/6,492 (**96.15%**), with 250 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route226-wyver-firemaster.json`.


## Route 225 Heather battle event

Added Heather with target position `(617,400)`, `ACE_TRAINER_SNOW_F` graphics, wander movement, and script slot 3. Event member 386 matches byte-for-byte. The source handler implements trainer 938's Wind Badge challenge and post-battle dialogue; the promised reward item/award flow is unresolved. Script member 486 remains non-identical and runtime behavior is unverified. Full US Rev 0 build succeeded; SHA-1 `4affd6cd2d40f7d45b26411ffe922ee109435b92`. Scoped exact changed-NARC coverage is 6,243/6,492 (**96.16%**), with 249 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route225-heather.json`.


## Buck's six-leader Battle Zone gate

Route 227 now checks all six custom leader trainer flags before Buck's challenge, displays the target missing-leader dialogue when needed, battles Renegade trainer 1023 after completion, heals the party after a win, and begins the Stark Mountain patrol story. Full US Rev 0 build succeeded; SHA-1 `28f87dbac12a981cf3f961e7c15e6841ecbd9fd8`. The whole route script member 489 remains non-identical and runtime behavior is untested. Scoped exact changed-NARC coverage remains 6,243/6,492 (**96.16%**), with 249 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route227-six-boss-gate.json`.


## Route 219 Water Master challenge and repeated Local ID support

Added the target Water Master at `(172,878)` using Local ID 3, which duplicates the existing Antidote's ID as in the target. Mapproc now accepts an optional `local_id` field. Event member 377 is byte-identical. The source handler checks for a one-Pokémon Water-type team and battles trainer 1045. The target script directly sets item ID `0x012B`, confirmed as `ITEM_SPLASH_PLATE`; the earlier Water Stone inference was incorrect, and the reward has been corrected. The reward is Splash Plate, the loss branch follows the target heal-and-dialogue sequence, and script member 477 now matches all 266 target bytes. Runtime behavior remains untested. Full US Rev 0 ROM build succeeded; SHA-1 `1029d83db77c4d07180633c35aa5932668984f9d`. Scoped exact changed-NARC coverage is 6,244/6,492 (**96.18%**), with 248 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route219-water-master.json`.


## Stark Mountain Room 3 off-map boulder record

Added the target Strength Boulder at `(999,999)` without a script; event member 258 is byte-identical. Full US Rev 0 build succeeded; SHA-1 `6976268d612a9265eff6617d7c7a3413c664499a`. Scoped exact changed-NARC coverage is 6,245/6,492 (**96.20%**), with 247 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-stark-mountain-room3-placeholder.json`.


## Hearthome save migration

The target Game Director object and event record in Hearthome City PokéCenter 1F match target member 100 byte-for-byte. The script reuses the legacy-save flag/item migration checks, variable updates, one-time removal, and target migration dialogue. The compiled script is not yet verified against target bytecode or through actual save migration. Current ROM SHA-1: `fe91351a6cf5842bb05beadc773a23391c08f3b9`; scoped NARC payload coverage: 6,246/6,492 (96.21%), excluding 32 unavailable target entries.


## Hearthome Poffin House Collector

Added the target Collector NPC at `(6,8)` with graphics `OBJ_EVENT_GFX_COLLECTOR`. The source now reconstructs the target Burn Heal-for-99-TM55 interaction, including one-time flag `0x08AD`; event member 115 is byte-identical. Whole script member 118 remains non-identical, so byte-exact script equivalence and runtime behavior are unverified.


## Veilstone City Southwest House Black Belt

Added the target stationary Black Belt event at `(8,4)`, hidden by flag `0x0A27`; event member 147 is byte-identical. The source now implements the Fighting-type Master interaction and trainer 1039 challenge with Fist Plate reward, but script member 154 remains non-identical and runtime behavior is unverified.


## Route 217 West House additional NPC

Added the target PokéCenter Nurse object at `(7,5)`, facing west; event member 372 is byte-identical. Her source handler reconstructs the target heal flow. The Hiker handler ends with `End` and no `ReleaseAll`, matching the reference; script member 472 now matches byte-for-byte. Runtime behavior remains untested.


## Vista Lighthouse hidden Guitarist

Added the target Guitarist object at `(4,3)`, hidden by flag `0x0A27`; event member 163 is byte-identical. The target handler has not yet been reliably mapped to the source entry, so the current `Noop; End` body is not claimed equivalent; script member and runtime remain open.


## Route 217 West House script reconciliation

Full US Rev 0 build SHA-1 `7928e7c9f319791a15345330b52cfc90f1cc3377`. Event member 372 and script member 472 match the target byte-for-byte. The Hiker's terminal command is `End` with no `ReleaseAll`; the additional Nurse handler implements the target party-healing flow. Fresh scoped NARC coverage is 6,251/6,492 (96.29%), with 241 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route217-fix2.json`.


## Vista Lighthouse Electric-type Master script

The hidden Guitarist now runs the Electric-type Master challenge. Source uses the imported target dialogue (texts 14–21), validates a single Electric-type party member, battles Renegade trainer 1047 (Elton), and awards one Zap Plate after victory. Event member 163 is exact; script member 171 is not byte-identical. US Rev 0 build SHA-1 `3d7d5e2afdc319f339210bd6135dde57c4f3d0ef`. Scoped NARC byte identity is 6,251/6,492 (96.29%), with 241 valid mismatches and 32 unavailable target members excluded. Runtime is untested.

## Foreign Building postgame/type-master hub

Seven NPC event records now match target zone-event member 118 byte-for-byte. The Old Woman source handler gates the Type Master reveal on game completion, checks all sixteen Plates, checks National Dex completion, and awards the Azure Flute. The 12-slot local script table preserves target event script references; overall script archive member 122 remains non-identical and runtime behavior is untested. See the latest entry in `PROGRESS.md` and the audit in `.toolchain/tmp/narc-coverage-after-foreign-building-script.json`.

## Grand Lake Valor Lakefront Dray battle

Added target Dray NPC and battle in the Valor Lakefront west house. Zone-event member 325 and script member 325 both match the target byte-for-byte; the handler uses trainer 1053. Runtime remains untested. See `.toolchain/tmp/narc-coverage-after-dray-house-fix.json` for the latest scoped NARC audit.

## Lost Tower 1F Ghost-type Master

Added the target Scientist and hidden Ghost-type Master event objects. Zone-event member 343 matches exactly. The source challenge enforces one Ghost-type party Pokémon, uses Renegade trainer 1037 Ross, and awards the Spooky Plate. Script member 442 and runtime equivalence remain unresolved. See `.toolchain/tmp/narc-coverage-after-ghost-master-rewardfix.json` for the latest NARC audit.

## Lost Tower 5F Ho-Oh portal

Event member 347 matches byte-for-byte, including both existing NPCs and the new portal record. The source portal handler checks postgame completion, the Rainbow Wing and Raikou/Entei/Suicune, asks to open the rift, consumes the Red Chain, and starts the level-70 Ho-Oh battle; a successful capture removes the portal. Script member 446 remains non-identical and runtime behavior is untested. Full US Rev 0 build SHA-1: `7ddc9d1d0b9deaeb87d21bf4be8bbe526c2337c9`. Scoped NARC byte identity: 6,255/6,492 (**96.35%**), with 237 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-hooh-bytefix.json`.

## Veilstone City Deoxys postgame encounter

Added the meteorite postgame reveal and repeatable level-70 Deoxys portal flow with target object and coordinate-event records. Zone-event member 131 matches target exactly; script member 136 and runtime behavior remain unresolved. Build SHA-1: `0bc24221e744ee6045b086eafae072374c21ac17`. Scoped NARC byte identity: 6,256/6,492 (**96.36%**), not a total implementation percentage. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-final.json`.

## Veilstone Pokémon Center Nils and Game Director

Added Dragon Tamer Nils (Renegade trainer 935; four Dragon-types, levels 35–36) and the hidden v1.1.0 save-migration Game Director. Nils uses target flag `0x08C2`, awards a Dragon Scale with the target common item script, and has the target post-battle dialogue. Event member 133 and script member 138 match byte-for-byte. Runtime and legacy-save compatibility are untested. Build SHA-1: `b3d02b0f94039bd947c5c1090beb48c038a0ce0f`. Scoped NARC byte identity: 6,258/6,492 (**96.40%**), not an overall completion percentage. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-center-targeted.json`.

## Veilstone Department Store Bertha TM26 gift

Added the hidden Bertha NPC on 5F. Her 76-byte handler matches target and awards 99 TM26 Earthquake items before removing her under flag `0x0A0A`. Event member 140 is byte-identical; whole script member 146 differs elsewhere in the map. Runtime is untested. Build SHA-1: `2dafe3d98257e26af67d533ad4c54178bfc95501`. Scoped NARC byte identity: 6,259/6,492 (**96.41%**), not an overall completion percentage. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-bertha.json`.

## Sendoff Spring Dark-type Master

Added the hidden Ace Trainer at `(17,48)` under flag `0x0A27`. The source enforces a single Dark-type Pokémon, battles Renegade trainer 1051 Kimberly, and awards the Dread Plate after victory. Event member 259 and text bank 265 match the target byte-for-byte; script member 288 remains non-identical. Build SHA-1: `64f76e64fac5203046d0d19f07edd92458013086`. Scoped NARC identity: 6,260/6,492 (**96.43%**); 232 valid mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-sendoff-dark-master.json`.

## Route 207 Rock-type Master

Added the hidden Hiker at `(314,723)` under flag `0x0A27`, enforcing a single Rock-type Pokémon, battling trainer 1042 Hisato, and awarding the Stone Plate. Route 207 event member 339 remains non-identical because other target-only map events and record changes are outstanding; runtime is untested.

## Solaceon Ruins Psychic-type Master

Added the hidden Psychic at `(4,7)` under flag `0x0A27`, enforcing a single Psychic-type Pokémon, battling trainer 1048 Frasier, and awarding the Mind Plate. Zone-event member 221 and script member 250 are byte-identical; script member 250 is 271 bytes. Runtime is untested. Current scoped byte identity: 6,261/6,492 (**96.44%**); this is NARC-only coverage, not overall completion. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-psychic-master.json`.

## Celestic Town Dragon-type Master

Added the hidden Ace Trainer at `(9,11)` under flag `0x0A27`, enforcing one Dragon-type Pokémon, battling trainer 1052 Thea, and awarding the Draco Plate. Zone-event member 428 is byte-identical; full script member 429 remains non-identical. Runtime is untested. Current scoped byte identity: 6,262/6,492 (**96.46%**), an NARC-only metric. Audit: `.toolchain/tmp/narc-coverage-after-celestic-dragon-master.json`.

## Floaroma Meadow Grass-type Master

Added the hidden Lass at `(47,41)` under flag `0x0A27`, enforcing one Grass-type Pokémon, battling trainer 1046 Sal, and awarding the Meadow Plate. Zone-event member 249 is byte-identical; the full map script member remains non-identical. Runtime is untested. Current scoped byte identity: 6,263/6,492 (**96.47%**), an NARC-only metric. Audit: `.toolchain/tmp/narc-coverage-after-floaroma-grass-master.json`.

## Iron Island Steel-type Master

Added the hidden male Scientist at `(116,505)`, facing south under flag `0x0A27`. The encounter enforces one Steel-type Pokémon, uses Renegade trainer 1043 Julian, and awards the Iron Plate. Zone-event member 277 matches byte-for-byte; the whole map script member remains non-identical. Runtime behavior is untested. Scoped changed-NARC byte identity is 6,264/6,492 (**96.49%**), not overall completion. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-steel-master.json`.

## Snowpoint City temple sequence

Restored the Gym Guide and Palmer objects, both hidden Ace Trainer objects, and all six target coordinate-event slots. The temple gate challenge uses Renegade trainers 936 Aran and 937 Nephenee; stage triggers use target variable `VAR_WIFI_FRONTIER_CLEARED`. The Palmer coordinate trigger advances `VAR_WIFI_FRONTIER_CLEARED`; the former source-side battle handler was removed after comparison showed the target entry only advances the state. The Ice Master Hazel event remains at local ID 17. Zone-event member 164 matches all 760 target bytes exactly. At this earlier checkpoint, only the noted entry bodies were validated. The latest audit now confirms all 21 entry offsets, while the full member remains different. Full US Rev 0 build succeeded; SHA-1 `326b788fdc5167b2412cb029ade42c6c1c0fad26`. Changed-NARC identity is 6,284/6,492 (**96.80%**), with 208 mismatches and 32 unavailable target entries excluded. This is NARC byte identity, not overall completion. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-city-temple.json`.

## Iron Island Riley exterior battle

Replaced the vanilla exterior HM04 gift with the reference script's battle against trainer 970 Riley, followed by party healing and his departure into the cave. The imported dialogue and reference trainer team are used. Target script entry 3 contains the battle and heal sequence and does not award HM04; the target's actual HM04 acquisition remains unresolved and must be reconstructed. The whole script member is still non-identical and runtime is untested. Full US Rev 0 build succeeded, SHA-1 `103ce0861c03d65f6d2b9dea5bef3e4c9d2b0691`. Scoped changed-NARC identity remains 6,264/6,492 (**96.49%**), with 228 mismatches and 32 unavailable target entries excluded; this is not overall completion. Audit: `.toolchain/tmp/narc-coverage-after-iron-riley.json`.

## Riley HM04 gift after Galactic battle

Replaced the original Riolu Egg gift flow with the target script's HM04 gift after the Galactic battle in Iron Island B2F. It uses imported text 23–24 and preserves the target's four flag operations and follower state update, including raw target flag `0x08B3` (symbolically `FLAG_DEFEATED_TRAINER_ELITE_FOUR_BERTHA_REMATCH`). The target script's apparent flag reuse needs further behavior analysis. The old egg helper code remains unreachable from the gift entry. Full script member remains different and runtime is untested. US Rev 0 build succeeded, SHA-1 `6fa4fa1f55b15fc83d4d0a43e84cc8f2a3defba9`. Changed-NARC byte identity remains 6,264/6,492 (**96.49%**); 228 mismatches and 32 unavailable target entries excluded. This metric is not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-riley-hm.json`.

## Pokémon League Flying-type Master

Added the hidden Beauty at `(859,564)` with local ID 3 and the Type Master hide flag `0x0A27`. The encounter checks for exactly one Flying-type Pokémon, challenges Renegade trainer 1038 Louie (Yanmega), and awards one Sky Plate after victory. The map event member remains non-identical because another target-only object is still missing, and the script member/runtime remain unverified. Full US Rev 0 build succeeded, SHA-1 `6b4516d7480b256b1a8a99611241acd4ed6faed5`. Scoped changed-NARC byte identity remains 6,264/6,492 (**96.49%**); 228 valid mismatches and 32 unavailable target entries remain. This is not overall completion. Audit: `.toolchain/tmp/narc-coverage-after-pokemon-league-flying.json`.

## Pokémon League Game Director event

Added the target Game Director object at `(847,572)` under flag `0x0A37`, alongside the Flying Master. The event member still differs from target: the Game Director and Master graphics IDs are each one higher in the target archive than their current source enum values. The Game Director interaction is only a stub, and the target rift dialogue is not implemented. Full US Rev 0 build succeeded, SHA-1 `7631ccb81c4151a91e70df57d963fe11abfa61a3`. Scoped changed-NARC identity remains 6,264/6,492 (**96.49%**); the League event is not counted as an exact match. Audit: `.toolchain/tmp/narc-coverage-after-pokemon-league-director.json`.

## Pokémon League Rayquaza rift

Replaced the Game Director stub with a portal flow based on the official SpecialEvents requirements and imported dialogue: it requires postgame completion, checks the Jade Orb (internally `ITEM_COUPON_3`), asks to connect the rift, consumes the Red Chain, and starts a level-70 Rayquaza encounter. A caught Rayquaza hides the portal; an uncaught result leaves it available for another battle. Build succeeded, SHA-1 `fcef4134a59b2270587b6331f328c999ebfa21d5`. Scoped changed-NARC byte identity remains 6,264/6,492 (**96.49%**); the full Pokémon League event and script members remain non-identical. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-pokemon-league-rayquaza.json`.

## Pokémon League event record alignment

Aligned the Game Director and Flying Master records to the target graphics IDs, movement type, and facing direction. Zone-event member 171 now matches the target byte-for-byte. The target uses slot 243 (currently named `OBJ_EVENT_GFX_OVEN_UNUSED` in the source enum) for the roaming Game Director and the Ace Trainer F slot for the Flying Master. Exact event-member coverage rose to 6,265/6,492 (**96.50%**). Full US Rev 0 build succeeded, SHA-1 `6e84f79f925dbc81c531f560e4904c255aa24a2f`. Script member remains non-identical and runtime presentation is untested. Audit: `.toolchain/tmp/narc-coverage-after-pokemon-league-sprite-ids.json`.

## Route 202 Bug-type Master

Added the hidden Bug Catcher at `(170,824)`, using flag `0x0A27`. The script requires exactly one Bug-type Pokémon, battles Renegade trainer 1030 Bugsy (Scizor), and awards one Insect Plate. The target dialogue was already present. Route 202 event member 329 and script member 318 remain non-identical because other map records and handlers still differ. Full US Rev 0 build succeeded, SHA-1 `2da7ac873ac84a85c02356383c4f3b9a778f9738`. Scoped changed-NARC byte identity remains 6,265/6,492 (**96.50%**), with 227 valid mismatches and 32 unavailable target entries excluded; this is not overall game completion. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route202-bug-master.json`.


## Route 202 event ordering alignment

Reordered Route 202's first two trainer object records to match the target ordering. The Route 202 event member is now four differing bytes from the target (down from six before alignment), but remains non-identical; its script member also remains non-identical. Full US Rev 0 build succeeded, SHA-1 `012e5ecd312f2470d02f88374967ed7063461a2f`. Scoped changed-NARC byte identity remains 6,265/6,492 (**96.50%**); runtime behavior and the remaining event-byte differences are unresolved. Audit: `.toolchain/tmp/narc-coverage-after-route202-event-alignment-final.json`.


## Route 202 trainer position correction

Restored the target object order and swapped Tristan and Natalie to the target coordinates `(181,818)` and `(166,813)`, respectively, preserving their symbolic trainer identities and target sight ranges. Zone-event member 329 now matches byte-for-byte; Route 202 script member 318 remains different. Full US Rev 0 build succeeded, SHA-1 `743f298023134bd45f23daac89075afb9e4949b3`. Scoped changed-NARC byte identity is now 6,266/6,492 (**96.52%**), with 226 valid mismatches and 32 unavailable target entries excluded; this is not total implementation completion. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-route202-position-fix.json`.


## Snowpoint Temple B2F event cleanup

Removed the two Rock Smash objects from Snowpoint Temple B2F; the target contains no objects and retains both warp records. Zone-event member 269 now matches byte-for-byte. Full US Rev 0 build succeeded, SHA-1 `4c3b7bbb946163afce94be0261eacdbd0e2d9cc4`. Scoped changed-NARC byte identity is 6,267/6,492 (**96.53%**), with 225 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-temple-b2f-events.json`.


## Jubilife City clown event reconstruction

Matched the target's object records: Clowns 1 and 2 are retained as zeroed placeholders, while Clown 3 uses the target Idol graphics and stationary movement with its hide flag and script retained. Zone-event member 2 now matches byte-for-byte; the full Jubilife map script remains non-identical. Full US Rev 0 build succeeded, SHA-1 `642a2a2e1bc5bc32b6446c0f346e7bf0c5497576`. Scoped changed-NARC byte identity is 6,268/6,492 (**96.55%**), with 224 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-jubilife-events-final.json`.

## Mew and Pastoria wish events

Implemented the four-stage official Mew sequence and Pastoria's Jirachi wish interaction. Zone-event members 330, 119, and 328 match target; Route 209 member 342 differs only on Skier F's target graphics ID. Script members 429, 441, 123, and 427 remain non-identical. Full US Rev 0 ROM build SHA-1: `4cc4412a3becf67f6a2cfe96430d40bae35f738e`. Scoped changed-NARC identity: 6,276/6,492 (**96.67%**), with 216 valid mismatches and 32 unavailable target entries excluded. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-mew-events-v2.json`.


## Professor Oak legendary quest rewards

Added the postgame Oak dialogue menu for Pokédex, legendary information, and quests. Presenting Articuno, Zapdos, and Moltres awards `ITEM_POINT_CARD` (Silver Wing); presenting Raikou, Entei, and Suicune awards `ITEM_RULE_BOOK` (Rainbow Wing). Each reward is guarded by a one-time event flag. The Oak script member remains different from target, and behavior is not emulator-tested.

## Route 220 Lugia portal

Added the postgame portal requiring Silver Wing plus Articuno, Zapdos, and Moltres in the party, followed by a level-70 Lugia battle. The portal hides after capture. Route 220 event member 446 is byte-identical to target. The rebuilt script archive's extra entries prevent a direct valid target-index comparison for its new member. Full US Rev 0 build SHA-1: `f6b6607a83184ada0bfcda65207fd3b5149ce7bd`. Latest scoped changed-NARC byte identity: 6,277/6,492 (**96.69%**), with 215 valid mismatches and 32 unavailable target entries excluded. This is not overall game completion. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-oak-quests.json`.


## GS Ball at the Celestic shrine

The postgame Celestic cave painting now awards one GS Ball (`ITEM_SEAL_BAG`) using the existing shining-sphere dialogue and one-time flag `0x0A3C`. Event member 428 is unchanged and remains byte-identical; script member 1095 differs from target. Full US Rev 0 build SHA-1: `de24cc3bcfbc7d71df2f4fd673250005d502afaa`. Scoped changed-NARC identity remains 6,277/6,492 (**96.69%**); 215 valid mismatches and 32 unavailable target entries are excluded. This is not a total implementation percentage. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-gs-ball.json`.


## Eterna Forest Celebi portals

The native map data now includes the ten target portal/placeholder object records and both target coordinate records; `zone_event.narc` member 201 is byte-identical to the 1,276-byte reference member. Native scripts gate the event on the postgame GS Ball flag and Eterna City-side entrance, assign eight memory portals to trainer IDs 1029–1036, and hide each after victory. The central encounter is a repeatable level-40 Celebi battle, gated on all eight wins and hidden after capture. Script member 219 remains non-identical to the target (whose NARC section sizing is malformed). The extra coordinate handlers now implement Cheryl's fear interaction and trainer battle/farewell using the decoded target command sequence, with some target movement and dialogue details still missing. Runtime behavior is untested. Full ROM SHA-1: `959c1bf679f1b7b683977ac256308c1eab6c524e`. Changed-NARC byte identity: 6,278/6,492 (96.70%); this measure is not whole-game completion. Audit: `.toolchain/tmp/narc-coverage-after-eterna-cheryl-portals.json`.


## Route 209 Mew event record alignment

Changed the target Mew event's `LOCALID_HONEY_TREE_SKIER` graphics enum to index 34. Route 209 event member 342 now matches all bytes; the reference graphics choice is preserved as encoded. Full US Rev 0 build SHA-1: `4ba628fed393b7a95b95d096bae5858956934bf1`. Scoped changed-NARC payload identity is 6,279/6,492 (**96.72%**), with 213 mismatches and 32 unavailable target entries excluded. The four Mew event scripts still differ and the event chain has not been emulator-tested. Audit: `.toolchain/tmp/narc-coverage-after-route209-skier.json`.


## Oreburgh Gate Mewtwo portal

Restored the target portal object and implemented its documented requirements and battle flow: the player needs the Odd Invitation (awarded by the existing Battleground nurse) and Red Chain to encounter level-70 Mewtwo. The Red Chain is consumed; the portal stays available until capture, then sets the target hide flag. Oreburgh Gate B1F event member 252 matches all 604 bytes. Native script member 280 is 192 bytes versus 282 target bytes and remains semantically incomplete/unverified. Full US Rev 0 build SHA-1: `284ad5a835973cd53000e5102a04d4ca80568e2a`. Scoped changed-NARC byte identity is 6,280/6,492 (**96.73%**), with 212 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-mewtwo-oreburgh-final.json`.


## Survival Area North House event alignment

Aligned the Hiker and Psychic event records to target and restored the target Psyduck object at `(4,3)` with the imported Psyduck cry dialogue. Zone-event member 435 now matches all 164 target bytes. Script member 1103 has the same 635-byte size as target but 460 byte differences; runtime semantics remain unverified. Full US Rev 0 build SHA-1: `b75c726dd525215aadf833849831d96ddc0cb597`. Scoped changed-NARC payload identity is 6,281/6,492 (**96.75%**), with 211 mismatches and 32 unavailable target entries excluded. This is not a total implementation percentage. Audit: `.toolchain/tmp/narc-coverage-after-survival-npcs.json`.


## Sunyshore City Dahlia challenge

Added the target Dahlia object at `(882,747)` and a challenge flow gated on all eight Sinnoh badges. It uses Renegade trainer 973 (Arcade Star Dahlia, level-63 team), offers the target yes/no dialogue, and hides her after victory with the Frontier farewell. Zone-event member 149 matches all 944 target bytes. Script behavior is not emulator-tested or byte-verified. Full US Rev 0 build SHA-1: `02b005034fd4791c19ed4c7710521516701846e1`. Scoped changed-NARC payload identity is 6,282/6,492 (**96.77%**), with 210 valid mismatches and 32 unavailable target entries excluded. This is not a whole-game completion percentage. Audit: `.toolchain/tmp/narc-coverage-after-dahlia.json`.


## Eterna Forest Outside Beedrill swarm

Added the target Worker and three Bug Catcher objects under `FLAG_TRAVELED_WITH_CHERYL` and restored the two dialogue scripts. Event member 200 matches the target's 536 bytes exactly; the 19-byte script bodies for entries 5 and 6 also match. Overall script member 218 still differs because the existing Breeder and Honey Tree handlers are not byte-equivalent. Full US Rev 0 ROM build succeeded; SHA-1 `638eeac604d9f979f7d250c1e44926d1b72c75c9`. Fresh changed-NARC payload identity is 6,283/6,492 (96.78%), with 209 valid mismatches and 32 unavailable target entries excluded; this is not a total game completion percentage. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-eterna-beedrill.json`.


## Mt. Coronet 2F event alignment

Removed the extra Strength Boulder object, which is absent from the reference map data. Zone-event member 205 now matches all 400 target bytes. Full US Rev 0 build SHA-1: `326b788fdc5167b2412cb029ade42c6c1c0fad26`. Fresh changed-NARC payload identity is 6,285/6,492 (**96.81%**), with 207 valid mismatches and 32 unavailable target entries excluded. This is NARC byte identity, not overall completion. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-2f.json`.


## Mt. Coronet B1F event restoration

Restored target object local ID 24 with graphics `OBJ_EVENT_GFX_OVEN_UNUSED`, movement `MOVEMENT_TYPE_WANDER_WEST_AND_EAST`, hidden flag `FLAG_UNK_0x0A35`, script slot 9, and coordinates `(22,36)`. Zone-event member 216 now matches all 920 target bytes. Full US Rev 0 build SHA-1: `f84a9a15ea54c75e68de13d425bdba12a8206c5f`. Fresh changed-NARC payload identity is 6,286/6,492 (**96.83%**), with 206 valid mismatches and 32 unavailable target entries excluded. This is NARC byte identity, not overall completion. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-b1f.json`.


## Iron Island B2F Left nurse object

Restored the target Pokecenter Nurse object at local ID 17 and coordinates `(31,2)`, with target event script ID 10. Zone-event member 282 matches all 740 target bytes. Full US Rev 0 build SHA-1: `484a1c006ff4bdb656d6e70c5bd0bcd776b70a29`. Fresh changed-NARC payload identity is 6,287/6,492 (**96.84%**), with 205 valid mismatches and 32 unavailable target entries excluded. This is NARC byte identity, not overall completion. The script ID binding and runtime interaction are unverified. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-nurse.json`.


## Iron Island B2F Left healing nurse script

Added the tenth local handler and linked the Nurse object to it. The script displays imported messages 25 and 26, fades out, plays the healing fanfare, calls `HealParty`, and fades back in. The 56-byte command body matches target script ID 10 through `End`. Script member 329 as a whole remains non-identical. Zone-event member 282 still matches all 740 target bytes. Full US Rev 0 build SHA-1: `060f1ae87306f0e27c0aac05e7392c600a79bc30`. Changed-NARC identity remains 6,287/6,492 (**96.84%**), with 205 mismatches. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-healer.json`.


## Stark Mountain Room 1 object alignment

Restored the target object at local ID 17 with the unused oven graphic, west/east wandering movement, flag `FLAG_UNK_0x0A36`, script ID 3, and position `(6,6)`. Zone-event member 256 matches all 636 target bytes. Full US Rev 0 build SHA-1: `826ed8bd9614436969881639de6518d0c1e7c396`. Fresh changed-NARC payload identity is 6,288/6,492 (**96.86%**), with 204 valid mismatches and 32 unavailable target entries excluded. This is NARC byte identity, not overall completion. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-stark-mountain-object.json`.


## Route 221 Nurse and Honey Tree script order

Added the target Nurse at `(249,912)` and inserted its healing handler as local script ID 5, shifting the Honey Tree handler to ID 6. The Nurse handler uses imported text messages 3 and 4, fades, plays the healing fanfare, and heals the party; its 56-byte body matches target ID 5. Zone-event member 378 matches all 768 target bytes. Script member 478 remains non-identical elsewhere. Full US Rev 0 build SHA-1: `93dac9c292e3fd783d3aadc1ac6e882ddeeca312`. Fresh changed-NARC identity is 6,289/6,492 (**96.87%**), with 203 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route-221-nurse.json`.


## Mt. Coronet Outside South event cleanup

Removed the seven Rock Smash objects and Strength Boulder from `mt_coronet_outside_south/events.json`. The reference map has no object records; zone-event member 208 now matches all 172 target bytes. Full US Rev 0 build SHA-1: `3e255c9cac44201781d0457accf31ce991ce61e8`. Fresh changed-NARC identity is 6,290/6,492 (**96.89%**), with 202 valid mismatches and 32 unavailable target entries excluded. This is NARC byte identity, not overall completion. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-outside-south.json`.


## Route 204 North Youngster position

Moved the existing Youngster to the target coordinates `(177,695)`. His complete object record now matches target member 332; the full zone-event member remains different because three target object records are still absent. Full US Rev 0 build SHA-1: `f9e8839f7c0872dd5d138e3f3af7357ffa87f3c9`. Changed-NARC identity remains 6,290/6,492 (**96.89%**), with 202 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route-204-north-youngster.json`.


## Route 216 Gardenia and Ice Beam gift

Added the target Ice Beam NPC and Gardenia to Route 216, aligned the existing Hiker and bundled-up NPC records, and restored the five-badge TM13 gift/repeat dialogue. The Ice Beam NPC gives 99 TM13. Gardenia uses the target dialogue, leaves Route 216, and sets `FLAG_HIDE_ETERNA_CITY_GARDENIA`; the Eterna City guide now uses the target message explaining that she is away. Zone-event member 370 matches all 196 target bytes. Script member 470 remains different (372 rebuilt bytes vs. 504 target bytes); movement/exit details and runtime behavior remain unverified. Full US Rev 0 build SHA-1: `e76da93221bace003a37283e9975481790456d3b`. Changed-NARC identity is 6,291/6,492 (**96.90%**), with 201 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route-216-gardenia-gift.json`.


## Route 216 Gardenia exit movement

Added the target exclamation animation and two direction-dependent walking routes for Gardenia. Both walking sequences and the exclamation movement data match the target byte-for-byte; the full script member 470 remains different although both versions are 504 bytes. Full US Rev 0 build SHA-1: `b8e299fbf37ff4b4af5d8f6b657295003297835b`. Changed-NARC identity remains 6,291/6,492 (**96.90%**), with 201 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route-216-gardenia-movement.json`.


## Route 216 script exact reconstruction

Reordered native handler and branch labels to match the target script layout, including the five-badge TM13 gift, Hiker and bed healing branches, Gardenia dialogue, direction-dependent exit, return flag, sound, and movement sequences. Route 216 script member 470 matches all 504 target bytes; event member 370 also remains byte-identical. Full US Rev 0 build SHA-1: `f3eb722165110c7dfdccacdb50e04ba087ddefdc`. Fresh changed-NARC identity is 6,292/6,492 (**96.92%**), with 200 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route-216-script-exact.json`.


## Route 213 second Fisherman

Added the extra Fisherman at `(661,845)` with a dedicated handler using the existing hotel dialogue. Zone-event member 359 matches all 1,544 target bytes. The local handler body is not verified against the target script. Full US Rev 0 build SHA-1: `cce4c6e7e7964327d361d6aa635f4e1fa7097b87`. Changed-NARC identity: 6,299/6,492 (**97.03%**), 193 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route213-fisherman.json`.


## Hearthome Pokémon Center script alignment

Removed an extra alignment byte before the Game Director handler. Script archive member 102 now matches all 552 target bytes. Full US Rev 0 build SHA-1: `3435d986da82cbbe7767cc97427095f7075387b7`. Changed-NARC identity is 6,300/6,492 (**97.04%**), with 192 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-hearthome-pc-align.json`.


## Route 216 script padding alignment

Removed three trailing alignment bytes from the Route 216 script source. Script archive member 469 matches all 125 target bytes. Full US Rev 0 build SHA-1: `8f1f3ce981c5445e2f66b046ea090043f94e54c3`. Changed-NARC identity is 6,301/6,492 (**97.06%**), with 191 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route216-trim.json`.


## Lake Acuity rival dialogue name buffer

Added the target `BufferPlayerName 1` call before the Jupiter confrontation line. Script archive member 360 now matches all 572 target bytes. Full US Rev 0 build SHA-1: `3584fc791d310765f53904d80ec92be5a12548e5`. Changed-NARC identity is 6,302/6,492 (**97.07%**), with 190 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-lake-acuity-name-buffer.json`.


## Eterna City Condominiums 2F script alignment

Reordered the two simple NPC handlers before the gift branches and removed two trailing alignment bytes. Script archive member 85 now matches all 142 target bytes. Full US Rev 0 build SHA-1: `0e6fd7c048a661725df79c692d625ea01dcd41b7`. Changed-NARC identity is 6,303/6,492 (**97.09%**), with 189 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-eterna-condo-script.json`.


## Celestic Town Southwest House script order

Moved the Happiny cry/dialogue handler before the Analog/Digital branch, preserving the original condition and matching the target layout. Script archive member 1094 now matches all 100 target bytes. Full US Rev 0 build SHA-1: `2d11bf97a7d17a989856389bd53c829353a76442`. Changed-NARC identity is 6,304/6,492 (**97.10%**), with 188 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-celestic-southwest-script.json`.


## Route 226 Meister's House script layout

Placed the BG sign interaction between the terminating first-visit dialogue and the jumped-to trade branch. Script archive member 1122 matches all 248 target bytes. Full US Rev 0 build SHA-1: `1b448bf77a4c628d22d43bddbbd307f6beb80442`. Changed-NARC identity is 6,305/6,492 (**97.12%**), with 187 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route226-sign-layout.json`.


### Old Chateau ghost interaction (partial)

The new facing BG event at `(12,2)` matches the target 20-byte record. Its native handler displays Jubilife message 110 and checks/sets `VAR_HIDDEN_LOCATION_NEW_MOON_ISLAND`. The 36-byte handler body differs only in its conditional branch displacement, which in the target jumps into a later shared script path. Target event member 291 remains 112/128 bytes and script member 339 remains 148/240 bytes; the target coordinate event at `(13,7)` and fourth handler are unresolved. Build SHA-1 `dce186a94e0ccd4ec4e1d86c119b8f9f10397449`; scoped changed-NARC identity remains 6,305/6,492 (97.12%). Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-oldchateau-ghost-bgevent-final3.json`.


### Old Chateau one-time Gengar encounter

Zone-event member 291 now matches all 128 target bytes, including the north-facing painting interaction and the exit trigger at `(13,7)`. Native scripts gate the event with `VAR_HIDDEN_LOCATION_NEW_MOON_ISLAND` and run the documented one-time level-20 Gengar battle. Script member 339 remains non-identical (220 built bytes vs. 240 target bytes); branch layout and runtime behavior are unverified. Full US Rev 0 build SHA-1 `83d647b88aed36e3a8bb0a58476b39a2fa96ce6c`; scoped changed-NARC identity is 6,306/6,492 (97.13%). Audit: `.toolchain/tmp/narc-coverage-after-oldchateau-gengar-exact-event.json`.

### Old Chateau Gengar script exact follow-up

Script member 339 now matches all 240 target bytes. The target sequence uses the slow fade and waits around Gengar’s cry, starts a legendary encounter, clears `FLAG_MAP_LOCAL_REMOVE_OBJECT`, shows message 111 when the painting is checked again, and only advances the event state after a won battle. The shared show-twin, repeat-message, and blackout paths now occupy the target order. Full US Rev 0 build SHA-1: `de6062871a246f7679521aa042694f121171c34e`. Scoped NARC identity: 6,309/6,492 (97.18%), with 183 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-oldchateau-gengar-exact-final.json`.


### Old Chateau one-time Gengar encounter

Zone-event member 291 now matches all 128 target bytes, including the north-facing painting interaction and the exit trigger at `(13,7)`. Native scripts gate the event with `VAR_HIDDEN_LOCATION_NEW_MOON_ISLAND` and run the documented one-time level-20 Gengar battle. Script member 339 remains non-identical (220 built bytes vs. 240 target bytes); branch layout and runtime behavior are unverified. Full US Rev 0 build SHA-1 `83d647b88aed36e3a8bb0a58476b39a2fa96ce6c`; scoped changed-NARC identity is 6,306/6,492 (97.13%). Audit: `.toolchain/tmp/narc-coverage-after-oldchateau-gengar-exact-event.json`.


## Seven Stars Restaurant second waiter

Restaurant event member 323 now matches all 668 target bytes, including zero hide flags on the 18 trainer objects and the second waiter at `(8,12)`. The new native handler reuses the existing waiter's generic greeting as a placeholder; target script member 417 remains non-identical (8,532 built bytes vs. 7,884 target bytes), so the exact target interaction is still to be reconstructed. Full US Rev 0 build SHA-1: `e58860a7004ea87977418d081a2a786e804702cb`. Scoped changed-NARC identity: 6,307/6,492 (**97.15%**), with 185 mismatches and 32 unavailable target entries excluded. This is not an overall completion percentage. Audit: `.toolchain/tmp/narc-coverage-after-restaurant-second-waiter-final.json`. Runtime is untested.


## Route 224 nurse and counterpart event

Added the target nurse at `(879,557)` with the imported greeting, party-healing sequence, and closing text. Added the dynamic player counterpart at `(908,492)`; the handler chooses Dawn or Lucas by player gender and the corresponding level-69 Renegade trainer team among IDs 975–980 from the selected starter. Winning sets target hide flag `0x0A12`. Zone-event member 385 matches all 972 target bytes. Script member 485 remains non-identical: 1,976 built bytes vs. 2,900 target bytes, so other target scene/script behavior remains unresolved. Full US Rev 0 build SHA-1: `981e7a2f7e5ffe7e709ab1c27c1505b3f0f3f61f`. Scoped changed-NARC identity is 6,308/6,492 (**97.17%**), with 184 mismatches and 32 unavailable target entries excluded; this is not overall completion. Audit: `.toolchain/tmp/narc-coverage-after-route224-complete-final.json`. Runtime is untested.


### Solaceon Town Lucian TM29 gift

Event member 412 matches the target byte-for-byte (880 bytes). Added Lucian's coordinate-triggered entrance, imported dialogue, TM29 gift, and exit sequence in native map scripts. Script member 1076 remains non-identical (812 built bytes vs. 804 target bytes); target layout and emulator behavior remain unverified. Full US Rev 0 ROM SHA-1: `e8736fb496c0acc341a2a1ae64114e12f674e33f`. Scoped changed-NARC identity is 6,310/6,492 (97.20%), excluding 32 unavailable target entries. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-lucian.json`.


### Celestic Town reserviertes Objekt

Das fehlende Objekt mit lokaler ID 12 (Expert-M-Grafik, keine Bewegung, Position `(0,0)`) ist in `res/field/maps/celestic_town/events.json` wiederhergestellt. Eventmitglied 421 wuchs von 628 auf 660 Bytes; das zusätzliche Ziel-BG-Ereignis bleibt ungelöst. Full US Rev 0 ROM SHA-1: `af3eaa950cbc4285c7baabcf55d7342b350c0b42`. Die scoped NARC-Identität bleibt 6,310/6,492 (97.20%). Audit: `.toolchain/tmp/narc-coverage-after-celestic-placeholder.json`.


### Survival Area Rival object removal

Removed the extra Barry object; event member 429 now matches all 468 target bytes. Full US Rev 0 ROM SHA-1: `88f47e5c947f9fad900871a2dbbc22a25346f9d4`. Scoped changed-NARC identity is 6,311/6,492 (97.21%), with 181 mismatches and 32 unavailable target members excluded. Audit: `.toolchain/tmp/narc-coverage-after-survival-area-no-rival.json`.

## Wayward Cave 1F event corrections

Mira’s coordinates and movement range and the sight ranges for Collector Terry and Ruin Maniac Gerald now match the target. Build SHA-1: `8fb8ff248613536f8626376081624565486c981a`. The map event member remains incomplete because a target-only item event has not yet been identified. Scoped changed-NARC byte identity remains 6,316/6,492 (97.29%); this is not total implementation or whole-ROM identity.

## Wayward Cave 1F Mira and Gabite events

Added the target Crimson-Ribbon object and three coordinate events. Native map scripts now handle Mira’s leave/return/item scenes, the TM85 reward and the level-25 Gabite battle entry points. Event member 273 is byte-exact (1,112/1,112); script member 318 is still incomplete (924/960 bytes). Full build SHA-1: `33f8c33ad663e9e621806a1aa288e81f7e983c4a`. Scoped changed-NARC identity: 6,317/6,492 (97.30%), not whole-ROM identity or total implementation progress. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-wayward-mira-gabite.json`.

## Oreburgh City Middle House Move Deleter exact reconstruction

Reconstructed the target one-time introduction flag, dialogue branching, party and move selection, cancellation paths, and move-forgotten fanfare with native script commands. Event member 57, text member 78, and script member 64 (323 bytes) match the reference byte-for-byte. The fresh changed-NARC payload identity is 6,336/6,492 (97.60%), with 156 valid mismatches and 32 invalid/unavailable target entries excluded. This is not a whole-ROM equivalence claim. Full ROM rebuild currently fails at the SDK precompiled-header target; runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-middle-house-script.json`.

## Oreburgh City Gym script exact reconstruction

Reordered the native helper routines to match the target's script entry offsets and removed trailing padding. Script member 52 matches all 401 target bytes. The fresh changed-NARC payload identity is 6,337/6,492 (97.61%), with 155 valid mismatches and 32 invalid/unavailable target entries excluded; this is not a whole-ROM equivalence claim. Full ROM rebuild remains blocked at the NitroSDK precompiled-header step; runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-city-gym-script.json`.

## Veilstone City Gym script exact reconstruction

Moved the Maylene reward and follow-up handlers after all seven target entry scripts. Script member 137 matches all 451 target bytes. The fresh changed-NARC payload identity is 6,338/6,492 (97.63%), with 154 valid mismatches and 32 invalid/unavailable target entries excluded; this is not a whole-ROM equivalence claim. Full ROM rebuild remains blocked at the NitroSDK precompiled-header step; runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-gym-script.json`.

## Pastoria City Gym script exact reconstruction

Reordered Wake's reward and follow-up handlers to match the target's seven script entries, removed the unreachable end command after its reward jump, and corrected the prize to one HM07 (Waterfall). Script member 125 matches all 481 target bytes. The fresh changed-NARC payload identity is 6,339/6,492 (97.64%), with 153 valid mismatches and 32 invalid/unavailable target entries excluded; this is not a whole-ROM equivalence claim. Full ROM rebuild remains blocked at the NitroSDK precompiled-header step; runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-pastoria-gym-script.json`.


## Latest validated build and remaining script members

The latest successful US Rev 0 build is SHA-1 `821180c3e8744c1b7400e326a038be624e23e572`. A fresh three-way NARC audit reports 6,360/6,492 comparable changed members byte-identical (**97.97%**), with 132 differing members, all in `fielddata/script/scr_seq.narc`; 32 malformed/unavailable target entries are excluded. This is NARC payload identity only, not whole-ROM identity or total game completion. The target ROM is US Rev 1 and the rebuild is US Rev 0.

The corrected honey-tree verifier reports **20/20** entries matching target species, levels, text references, and built background triggers. Eterna Forest's fixed Beedrill encounter and Route 209's wrapper script are handled as their actual source patterns require. Runtime play and save compatibility remain untested. Latest audit: `.toolchain/tmp/narc-coverage-after-honey-handler-order.json`.

## Latest validated build and remaining script members

The latest successful US Rev 0 build is SHA-1 `afc2ab0fa6e49c928c646245db5473a23d86f567`. A fresh full-ROM extraction and three-way NARC audit reports 6,362/6,492 comparable changed members byte-identical (**98.00%**), with 130 differing members, all in `fielddata/script/scr_seq.narc`; 32 malformed/unavailable target entries are excluded. The `everywhere` script member 401 and Canalave City Gym member 38 now match exactly. This is NARC payload identity, not overall completion or whole-ROM identity. The target ROM is US Rev 1 and this build is US Rev 0; runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-batch.json`.

The newest validated build is US Rev 0 SHA-1 `dbe72b8347d6c43d3b64b56a13f8ff67d4b374b4`. After the Route 218 and Fuego Ironworks Honey Tree layout follow-up, exact changed-NARC identity remains 6,362/6,492 (**98.00%**). Those members are 524/528 and 350/356 bytes respectively and remain unresolved; the 130 remaining mismatches are all scripts. Audit: `.toolchain/tmp/narc-coverage-after-honey-fix.json`.

## Snowpoint City Gym validation update

The latest successful US Rev 0 build is SHA-1 `f5e32aeb2da200796accf2556cae7ebe0cb5a4a3`. Snowpoint City Gym script member 176 now matches all 431 target bytes. The fresh changed-NARC audit is 6,363/6,492 (**98.01%**), with 129 remaining script-member mismatches and 32 malformed/unavailable target entries excluded. This remains a member-level byte identity metric, not overall implementation completion or whole-ROM identity. Runtime and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint.json`.

## Route 209 guard follow-up

The newest validated US Rev 0 build is SHA-1 `6ea435df3fe8a498a0606007dc2033e7592ab6a6`. The Route 209 mansion-guard handler now appears before the Honey Tree handler and closes its dialogue before player movement. Member 441 is still 1,272/1,368 bytes. Changed-NARC identity remains 6,363/6,492 (**98.01%**), with 129 remaining script-member mismatches. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-route209-guard.json`.

## Latest validated script batch

The latest successful US Rev 0 build is SHA-1 `09c80617d267e03c4b4613b532013e63cb0f3258`. Acuity Cavern member 361 (107 bytes) and Flower Paradise member 310 (189 bytes) now match exactly. Route 218 member 474 and Fuego Ironworks Outside member 220 have target-sized payloads but remain byte-different; Route 221 member 478 is 478/496 bytes. The fresh changed-NARC audit is 6,365/6,492 (**98.04%**), with 127 remaining script mismatches and 32 invalid/unavailable target entries excluded. This does not measure overall gameplay completion or whole-ROM identity. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-script-batch-final.json`.

## Route 205 North follow-up

The newest validated US Rev 0 build is SHA-1 `069b617858ac0340461810a26c7af5dba864d1bb`. Route 205 North member 434 is now 406 bytes, matching the target length, after reconstructing the handler offset, NoHoney cleanup, species helper, and trailing Return; it remains byte-different. Changed-NARC identity remains 6,365/6,492 (**98.04%**), with 127 script mismatches. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-route205.json`.

## Latest validated Honey Tree scripts

The newest successful US Rev 0 build is SHA-1 `976f8a2a10b7376a7176e38efc3310ac94f81b7b`. Fuego Ironworks Outside member 220 (356 bytes) and Route 205 North member 434 (406 bytes) now match exactly. The fresh changed-NARC audit is 6,367/6,492 (**98.07%**), with 125 remaining script mismatches and 32 malformed/unavailable target entries excluded. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-route205-return-target.json`.

## Route 221 Honey Tree exact script

- Rebuilt the target's `Call`-based species helper, separated the no-honey and cancel cleanup paths, and matched the helper return offsets and shared `End` target. Script member 478 now matches all 496 target bytes.
- Full US Rev 0 build SHA-1: `e72bb58075836a497958a636104e81fbbf063da2`. Fresh changed-NARC identity is **6,368/6,492 (98.09%)**, with 124 mismatches and 32 invalid/unavailable target entries excluded. Every remaining comparable mismatch is in `fielddata/script/scr_seq.narc`.
- This percentage is exact payload coverage among comparable target-changed NARC members; it is not overall game completion or whole-ROM identity. The whole ROM still differs from the US Rev 1 target. Runtime and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-route221-exact2.json`.

## Grand Lake Route 213 Lobby gift scripts

- Restored the target's one-time Electirizer and Magmarizer gifts, repeat dialogue, target flags `0x08FF`/`0x0900`, and Looker follow-up placement. Script member 462 matches all 312 target bytes.
- Full US Rev 0 build SHA-1: `fea40d77da90311f282f10a3c859391571b18c38`. Changed-NARC identity is **6,369/6,492 (98.11%)**, with 123 mismatches and 32 invalid/unavailable target entries excluded. All remaining comparable mismatches are in `fielddata/script/scr_seq.narc`.
- This percentage is exact payload coverage among comparable target-changed NARC members; it is not overall game completion or whole-ROM identity. Runtime and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-grand-lake-hotel-exact.json`.

## Oreburgh Gate Mewtwo invitation flow

- Reordered the portal event to ask first, fade the BGM, show the Red Chain dialogue, check item ID 463 (the renamed Odd Invitation), then show the Odd Invitation reaction after the first portal fade. The separate Red Chain requirement and consumption are removed.
- Added the target `ClearFlag 0x008E` after the encounter command; source opcodes confirm `0x2BD` is StartLegendaryBattle and `0x2BC` is CheckDidNotCapture.
- Full US Rev 0 ROM SHA-1: `f9de00eaaae29622418bad7965115b973a69b71a`. Changed-NARC identity remains **6,369/6,492 (98.11%)**, with 123 mismatches and 32 invalid/unavailable target entries excluded. Target script member 280 is 282 bytes; rebuilt member is 200 bytes.
- Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-mewtwo-clearflag.json`.

## Route 206 Honey Tree exact reconstruction

- Reordered the cycling-road and Honey Tree helpers to match the target script layout. The Honey Tree now uses the target `Call`-based species helper, separate no-Honey/cancel cleanup, and the two return destinations surrounding the blackout handler.
- Route 206 script member 435 matches all 556 target bytes. The focused Honey Tree verifier passes 20/20 maps.
- Full US Rev 0 ROM SHA-1: `3bc331c70adbbb0a1c9f1168ed90ef116b4f72d6`. Changed-NARC identity is **6,370/6,492 (98.12%)**, with 122 mismatches and 32 invalid/unavailable target entries excluded. Whole-ROM comparison still reports 20 changed paths and 304 FAT entries; runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route206-final.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route206-final.json`.


## Route 226 Wyver and Edmund exact script reconstruction

- Rebuilt the Wyver badge challenge and Edmund Fire-type challenge using the target’s direct flag checks, prompt and dialogue order, trainer setup, Flame Plate reward item ID, and post-loss behavior. Script member 1121 matches all **423/423 bytes**.
- Full US Rev 0 build SHA-1: `6a685e7b4b1e6ff550a27b0b1508f9b92926c8a6`. Changed-NARC identity is **6,371/6,492 (98.14%)**, with 121 mismatches and 32 invalid/unavailable target entries excluded. Whole-ROM comparison still reports 20 changed paths and 304 changed FAT entries. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route226-final.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route226-final.json`.


## Route 218 Guitarist and Honey Tree exact script reconstruction

- Added the target `0x2532` flag to the Guitarist dialogue, aligned the Honey Tree entry offset, and moved the shared species-helper return label to the target destination. Script member 474 matches all **528/528 bytes**.
- Full US Rev 0 build SHA-1: `6524c03ddf2cdf334b3ca194b30723b94d7ac422`. Changed-NARC identity is **6,372/6,492 (98.15%)**, with 120 mismatches and 32 invalid/unavailable target entries excluded. Whole-ROM comparison still reports 20 changed paths and 304 changed FAT entries. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route218-final.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route218-final.json`.
# Route 209 Lost Tower 1F exact script reconstruction

Script NARC member 442 matches all 349 target bytes. The Scientist's one-time Reaper Cloth gift and repeat flag `0x08BA` match the target flow. The Ghost Master checks for exactly one Ghost-type party member, uses flag `0x08DF`, awards the Spooky Plate after victory, and follows the target field-return, screen-fade, party-heal, and loss-dialogue sequence. Full US Rev 0 build SHA-1: `c9be3c0a26b03c681eb4a19613b64ab5285af21b`. Changed-NARC byte identity: 6,373/6,492 (**98.17%**), with 119 mismatches and 32 unavailable target entries excluded. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route209-final-exact.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route209-final-exact.json`.
# Champion Cynthia random team selection

Champion Room script NARC member 196 matches all 424 target bytes. The first Cynthia battle now selects randomly among the base Champion team (`0x010B`) and Renegade Cynthia teams 993–995 (`0x03E1`–`0x03E3`); the rematch trainer remains `0x0366`. Target-changed trainer data is exact across 759 `trdata` and 852 `trpoke` entries. Full US Rev 0 build SHA-1: `a838f387ca195b04068ac5811cc81bd59206efcc`. Changed-NARC identity: 6,374/6,492 (**98.18%**), with 118 mismatches and 32 unavailable target entries excluded. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-champion-randomizer.json`, `.toolchain/tmp/target-vs-current-fullrom-after-champion-randomizer.json`.
# Latest validation snapshot

- Route 208 script NARC member 439 matches the Renegade Platinum target exactly (**695/695 bytes**) after matching the honey-tree species selector and Raikou interaction handlers.
- Current full US Rev 0 build SHA-1: `ba04c7d56955730df0eaff1b5dc43b8a3c18b0f3`.
- Scoped changed-NARC identity: **6,386/6,492 (98.37%)**; 106 valid target-changed members differ and 32 unavailable/invalid target entries are excluded. This is not a percentage of total game implementation or whole-ROM identity.
- Whole-ROM comparison: 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while the build is Rev 0. Runtime and save compatibility are untested.
- Audits: `.toolchain/tmp/narc-coverage-after-route208-final.json` and `.toolchain/tmp/target-vs-current-fullrom-after-route208-current.json`.


## Stark Mountain Room 2

Script NARC member 285 matches all 548 target bytes. Buck's follow, departure, and room-transition handlers, entry pointers, and movement routines follow the target layout. Runtime behavior remains untested. Latest ROM SHA-1: `6c52573d0aaf40167ed1601b19499866418bf24b`.


## Pokémon Mansion Maid’s Room

Script NARC member 455 matches all 361 target bytes, including target handler order, duplicated freed-maid dialogue, party-healing bed flow, and Jigglypuff sound sequence. Event member 355 matches the target byte-for-byte. Runtime behavior remains untested. Latest ROM SHA-1: `a0eeab37efd3c4784742bba394a97dc0f06d5bdb`.

## Route 215 Honey Tree exact script reconstruction

Rebuilt the target’s duplicate Arrow sign handler, moved Payback and Bag Is Full handlers, matched Jogger transition handlers, and separated the no-Honey and cancel cleanup blocks. The Honey Tree species helper preserves target weights: Aipom three rolls, Vigoroth two, Metapod two, Kakuna two, and Munchlax one. Script NARC member 468 matches all 705 target bytes; the Honey Tree verifier passes 20/20 maps. Full US Rev 0 build SHA-1: `c7eae202081ae74f3065e5415319422b3423f204`. Changed-NARC identity is 6,403/6,492 (**98.63%**), with 89 mismatches and 32 unavailable target entries excluded. This scoped metric is not overall implementation completion. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches while ARM9 and overlays differ, and the target is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route215-exact.json` and `.toolchain/tmp/current-fullrom-after-route215-exact.json`.

## Sendoff Spring Dark Master and script layout (in progress)
Moved the caught-Giratina item helper and Cynthia movement routines after the scene handler. The first three script entry pointers match target values `0x1B`, `0x8B`, and `0x06`. The Dark Master now checks target flag `0x08EE` once and uses target message 11 after victory or on a repeat visit. Script member 288 remains non-identical at 480 bytes vs. 520 target bytes; its fourth entry pointer is `0xB6` built vs. `0xD4` target, and the remaining handler layout still differs. Full US Rev 0 build SHA-1: `c3633c06d763dd4bda7431bc477673dace855f02`. Changed-NARC identity remains 6,403/6,492 (**98.63%**), with 89 mismatches and 32 unavailable target entries excluded. Runtime and save compatibility remain untested.
Audits: `.toolchain/tmp/narc-coverage-after-sendoff-darkmaster-flag-final.json` and `.toolchain/tmp/target-vs-current-fullrom-after-sendoff-darkmaster-flag-final.json`.


## Latest exact batch: Route 218 Gate to Canalave City

Script NARC member 476 matches all 708 target bytes. Rebuilt the scientist's gender-specific Pokédex upgrade, scripted movement, guard branches and policeman S.S. Ticket sequence. Full US Rev 0 build SHA-1: `44c0dd212c4084584d65681ead4df61ce7b0bda5`. Changed-NARC identity remains 6,416/6,492 (**98.83%**), with 76 differing members and 32 unavailable target indices excluded. Script archive identity is 140/215 (**65.12%**). Zone-event member 376 still differs in its script-number fields. This is a scoped NARC payload metric, not whole-ROM identity or overall game implementation completion. Full-ROM comparison: 21 changed named paths, 305 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and target Rev 1 differs from build Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route218-gate-exact.json`, `.toolchain/tmp/script-diagnostics-route218-gate-exact.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route218-gate-exact.json`.


## Latest exact batch: Route 218 Gate to Canalave City script and event

Script NARC member 476 matches all 708 target bytes and zone-event member 376 matches all 88 target bytes. The policeman event uses the target script ID. Full US Rev 0 build SHA-1: `0b66f3582f4c1b4127ed8601801ae3b718f99833`. Changed-NARC identity is 6,417/6,492 (**98.84%**), with 75 differing members and 32 unavailable target indices excluded. Script archive identity is 140/215 (**65.12%**). This is a scoped NARC payload metric, not whole-ROM identity or overall game implementation completion. Full-ROM comparison: 20 changed named paths, 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and target Rev 1 differs from build Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route218-event-exact.json`, `.toolchain/tmp/script-diagnostics-after-route218-event-exact.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route218-event-exact.json`.


## Solaceon Ruins Jirachi activation update

Script member 264 now checks the three Jirachi prerequisites before revealing the hidden object; the sign-complete flag is set after the reveal, and the final event-complete flag is moved to the successful capture path. The member remains non-identical at 424/608 bytes; Jirachi dialogue and choreography still need reconstruction. Full US Rev 0 build SHA-1: `7ebaa977be68bedf8c9b10a85369f778ea59d154`. Changed-NARC identity remains 6,417/6,492 (**98.84%**), and script archive identity is 140/215 (**65.12%**). This is a scoped NARC payload metric, not whole-ROM identity or overall game implementation completion. Whole-ROM comparison: 20 changed named paths, 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and target Rev 1 differs from build Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-solaceon-jirachi-reveal.json`, `.toolchain/tmp/script-diagnostics-after-solaceon-jirachi-reveal.json`, `.toolchain/tmp/target-vs-current-fullrom-after-solaceon-jirachi-reveal.json`.

## Current source checkpoint: Solaceon Ruins Jirachi event (2026-12-14)

Script NARC member 264 now matches the target byte-for-byte (**608/608 bytes**), with target entry offsets `[14, 32, 177]`. The source reconstructs the sign prerequisite flags and reveal, Jigglypuff-assisted cutscene, activation flag `0x08D9`, level-40 Jirachi battle, clearing flag `0x008E`, capture removal and completion flags, no-op escape path, and the target handler order.

The full ROM target built successfully using `PATH="$PWD/.toolchain/bin:$PATH" ninja -C build pokeplatinum.us.nds`. Current US Rev 0 ROM SHA-1 is `4a6824a0babd6d03541d922c1b1e7da2cc235a61`. Fresh changed-NARC identity is 6,418/6,492 (**98.86%**); changed script archive identity is 141/215 (**65.58%**), with 74 changed script members remaining. Whole-ROM comparison remains 20 named paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ, and target Rev 1 differs from build Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/script-diagnostics-after-solaceon-flag-match.json`, `.toolchain/tmp/narc-coverage-after-solaceon-flag-match.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-exact-solaceon.json`.


## Route 209 Lost Tower 5F Ho-Oh script member

Script-NARC member 446 now matches the target byte-for-byte (596/596 bytes; entry offsets `[14, 33, 322]`). The native source retains the target's unreferenced script copy and shared repeat/error handlers. Changed-NARC identity is 6,420/6,492 (**98.89%**) and changed script-member identity is 143/215 (**66.51%**); these are scoped archive byte-match ratios, not overall implementation completion. The script NARC was rebuilt and audited. Full-ROM rebuilding is pending because the 32-bit `mwccarm` compiler cannot load its missing 32-bit libc in the current container; the last complete ROM remains SHA-1 `fbe15f6c13ab2d28e5f724d5ece5dae963264438`. Runtime and save compatibility are untested. Evidence: `.toolchain/tmp/script-diagnostics-after-route209-layout-reconstruction.json` and `.toolchain/tmp/narc-coverage-after-route209-layout-reconstruction.json`.


## Floaroma Town Item Fanatic

Script-NARC member 1074 is byte-identical to the target (568/568 bytes; entry offsets `[14, 48, 67]`). Native source now matches the target introduction and repeat paths, item eligibility checks, item order, and flags `0x08BB–0x08C1`. Changed-NARC identity is 6,421/6,492 (**98.91%**); changed script-member identity is 144/215 (**66.98%**). These are scoped byte-match ratios, not overall implementation completion. Script archive rebuilding and member audits passed. Full-ROM linking remains pending because `mwccarm` cannot load 32-bit libc in the container; last complete ROM SHA-1 is `fbe15f6c13ab2d28e5f724d5ece5dae963264438`. Runtime/save compatibility remain untested. Evidence: `.toolchain/tmp/script-diagnostics-after-floaroma-item-fanatic-reconstruction-v2.json` and `.toolchain/tmp/narc-coverage-after-floaroma-item-fanatic-reconstruction.json`.

## Route 208 Gate Aaron prompt-flow correction (2026-12-14)

- Source: `res/field/maps/route_208_gate_to_hearthome_city/scripts.s`. Added the player-name buffer and matched the target's two-stage no/confirm loop.
- Script member 111 is 752 bytes vs. 1,212 target bytes; 925 bytes differ, with all four entry offsets matching. It is not yet byte-exact and runtime is untested.
- Latest full build SHA-1: `678cef5107dec012168fff3a41efe79f3ea1b570`. Changed-NARC identity remains **6,439/6,492 (99.18%)**, and script identity **162/215 (75.35%)**; these are payload byte-identity measures only. The full ROM still differs in 20 named paths and 304 FAT entries.

## Route 208 Gate: aktiver Itempfad an die Referenz angeglichen (2026-12-14)

- Entfernt wurde der zusätzliche Taschen-voll-Abzweig vor TM81; der aktive Zielpfad übergibt die Menge direkt an das gemeinsame Add-Item-Script. Das verändert das Quellverhalten zugunsten der Referenz.
- Vollbuild erfolgreich; SHA-1 `61c67f3f28e07e0c23b45fd258b7b09edc6ab5b5`. Member 111: 720 Byte statt 1.212, 896 Byte-Differenzen, vier Einstiegsoffsets identisch. Die doppelte historische Scriptpassage der Zieldatei fehlt weiterhin im Build.
- NARC-Byteidentität: **6.439/6.492 (99,18 %)**; Script-Byteidentität: **162/215 (75,35 %)**. Keine der beiden Quoten ist eine Gesamtumsetzungsquote. ROM- und Runtime-Differenzen siehe aktuellen Stand oben.
- Audits: `.toolchain/tmp/script-audit-route208-item-target.json`, `.toolchain/tmp/narc-coverage-route208-item-target.json`, `.toolchain/tmp/current-vs-renegade-route208-item-target.json`.

## Route 208 Gate Aaron-Script bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 111 stimmt **1.212/1.212 Byte** mit der Renegade-Referenz überein; alle Einstiegsoffsets `[18, 37, 56, 87]` stimmen. Die Rekonstruktion nutzt native Scriptbefehle und Bewegungsdaten-Makros. Enthalten sind die historische Zielpassage, aktive positionabhängige Anmarsch-/Abgangswege, die Ziel-Bestätigungsschleife, Trainer 946 Aaron, Heilung und TM81 x99.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `853dcdb314dec0fa49ce1a0ac7418259dbe2e79b`. Frische NARC-Abdeckung: **6.440/6.492 (99,20 %)**; Script-Abdeckung: **163/215 (75,81 %)**. Die Werte messen Byteidentität vergleichbarer geänderter Payloads, keine Gesamtumsetzung.
- ROM ist nicht byteidentisch: 20 benannte Dateipfade und 304 FAT-Einträge weichen ab; ARM7 stimmt, ARM9 und Overlays weichen ab. Ziel Rev 1 gegen Build Rev 0. Runtime, Hardware und Save-Kompatibilität bleiben offen.
- Auditbelege: `.toolchain/tmp/script-audit-route208-exact.json`, `.toolchain/tmp/narc-coverage-route208-exact.json`, `.toolchain/tmp/current-vs-renegade-route208-exact.json`.

## Eterna City Pokécenter 1F: Script-Layout teilweise angeglichen

Script-NARC-Member 75 hat nun Zielgröße (1.152 Byte) und korrekte erste sechs Entry-Offsets. Die beiden letzten Zieladressen liegen noch 6/10 Byte hinter den Build-Offets; 538 Bytes unterscheiden sich. Der archivierte Idol-Altpfad und die hinteren Branch-Handler sind als native Macros abgebildet. Der Batch ist **nicht bytegenau**. Vollbuild SHA-1 `4b0ae49ab23709cdc19bbd6fe45649c1a1a0bdbe`. Geprüfte NARC-Identität: **6.440/6.492 (99,20 %)**; Script-Identität: **163/215 (75,81 %)**. Audits: `.toolchain/tmp/script-audit-eterna-pc-legacy.json`, `.toolchain/tmp/narc-coverage-eterna-pc-legacy.json`.

## Eterna City Condominiums 1F: Script-Member bytegenau rekonstruiert

Script-NARC-Member 84 stimmt **1.063/1.063 Byte** überein; alle drei Entry-Offsets `[14, 262, 476]` stimmen. Die gespeicherten alten Script-Kopien und aktiven Dialog-/Handelspfade sind mit nativen Makros umgesetzt. Vollbuild SHA-1 `70106d1764d859931157671c39cc44c270f9d31a`. Gesamtaudit: **6.441/6.492 (99,21 %) vergleichbare geänderte NARC-Member** und **164/215 (76,28 %) geänderte Scripts** exakt. 51 NARC-Member weichen ab; Laufzeit-/Save-Tests offen.

## Eterna City Pokécenter 1F: Idol-/Clefairy-Ablauf weiter angeglichen

Script-Member 75 hat nun alle acht passenden Entry-Offsets. Die Ziel-Wartezeiten, Fades, Text-IDs und der Clefairy-`WaitSE` sind im nativen Script nachgebildet. Noch **11 Byte-Differenzen**: Referenz 1.152 Byte, Build 1.160 Byte; ein Legacy-Bewegungszeiger und die Bewegungsdaten am Ende weichen ab. Build SHA-1 `274105f4479ad6b2de4e82424f27415cac8cf524`. Gesamtaudit: **6.441/6.492 (99,21 %) NARC-Member** und **164/215 (76,28 %) Scripts** exakt.

## Eterna City Pokécenter 1F: Script-Member bytegenau rekonstruiert

Script-NARC-Member 75 stimmt **1.152/1.152 Byte**; alle acht Entry-Offsets `[34, 46, 65, 95, 126, 382, 548, 579]` entsprechen dem Ziel. Beide Idol-Pfade nutzen nun die gemeinsame Ziel-Bewegungsroutine als natives Scriptmakro. Vollbuild SHA-1 `06cc45b21011ba36ae87e2e0769499a94b880645`. Gesamtaudit: **6.442/6.492 (99,23 %) vergleichbare geänderte NARC-Member** und **165/215 (76,74 %) geänderte Scripts** byteidentisch. 50 NARC-Abweichungen, Laufzeit- und Save-Tests offen.

## Route 205 South Galactic Grunt coordinate event

The coordinate handler matches target player X checks `0xCF`, `0xD0`, and `0xD1`, position-specific grunt movements, and `FLAG_DUMMY_0x007F`. Honey Tree probabilities match the target (Combee 3/10, Wurmple 2/10, Burmy 2/10, Pineco 2/10, Heracross 1/10). Script archive member 432 is byte-identical: **1,220/1,220 bytes**, with all eleven entry offsets matching. Full build SHA-1: `c3dcdd994f51cd0b16a5448181f0e846a1ea6c75`.

Latest comparable changed-NARC payload identity: **6,443/6,492 (99.25%)**. Exact changed-script member identity: **166/215 (77.21%)**. These measurements do not represent total implementation completion or whole-ROM identity. Thirty-two invalid target NARC entries are excluded. ROM-level comparison: 20 named paths and 304 FAT entries differ; ARM7 matches, ARM9 and overlays differ; build Rev 0 vs. target Rev 1. Runtime and save tests remain outstanding. Evidence: `.toolchain/tmp/script-audit-route205-exact.json`, `.toolchain/tmp/narc-coverage-route205-exact.json`, `.toolchain/tmp/current-vs-renegade-route205-exact.json`.


## Route 210 North rival, nurse, and Honey Tree scripts

Script NARC member 449 matches **1,324/1,324 bytes**, including all six target entry offsets. The source uses native script and movement macros to reproduce nurse healing presentation, position-dependent counterpart reveal and retreat, Dawn/Lucas trainer teams selected by starter, target progression flags, and the 10-roll Honey Tree distribution. Full US Rev 0 build SHA-1: `bc86ee7b18699db65bf49804da13adeb146d1736`. Latest comparable changed-NARC identity is **6,444/6,492 (99.26%)** and exact changed-script identity is **167/215 (77.67%)**. These count byte-identical archive payloads, not total implementation completion. Forty-eight comparable NARC members still differ; 32 invalid target members are excluded. ROM-level comparison still differs in 20 named paths and 304 FAT entries (ARM7 equal, ARM9 and overlays differ; build Rev 0 vs. target Rev 1). Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-audit-route210-exact.json`, `.toolchain/tmp/narc-coverage-route210-exact.json`, `.toolchain/tmp/current-vs-renegade-route210-exact.json`.


## Route 207 Psychic, rival, Honey Tree, and Rock Master scripts

Script NARC member 438 matches all **1,316/1,316 target bytes**, including eleven entry offsets and movement sequences. Native scripts reproduce the gender- and starter-dependent rival teams and Vs. Seeker reward, Psychic dialogue and coordinate event, cyclist message, target Honey Tree odds, and Rock Master single-Rock-type battle and Stone Plate reward. Runtime behavior remains untested. Latest comparable changed-NARC identity is **6,445/6,492 (99.28%)** and exact changed-script identity **168/215 (78.14%)**; these are scoped byte-identity measures rather than overall completion percentages. See `.toolchain/tmp/script-audit-route207-final.json`, `.toolchain/tmp/narc-coverage-route207-final.json`, and `.toolchain/tmp/current-vs-renegade-route207-final.json`.


## Valley Windworks exterior story and encounter scripts

Script NARC member 216 matches **1,348/1,348 target bytes**. The native source reproduces transition/load state handling, the Galactic Grunt and door scripts, Friday Drifloon encounter, Looker cutscene, target Honey Tree odds, and Zapdos portal sequence, with all ten entry offsets and movement data aligned. Runtime behavior remains untested. Latest comparable changed-NARC identity is **6,446/6,492 (99.29%)** and exact changed-script identity **169/215 (78.60%)**; these are byte-identity metrics, not overall completion percentages. See `.toolchain/tmp/script-audit-windworks-final.json`, `.toolchain/tmp/narc-coverage-windworks-final.json`, and `.toolchain/tmp/current-vs-renegade-windworks-final.json`.


## Sandgem Town opening and Rowan gift flow

Script member 1059 has all twelve target entry offsets. The source now grants Poké Radar ×1 and Repel ×10 and uses the target farewell text. It is **not byte-identical**: rebuilt size is 2,288 bytes versus 2,284 target bytes, with 1,019 differing bytes. Full-build SHA-1 is `a01418f79eb97860bd87f2efeaf06a4f02518efe`; runtime equivalence remains untested. The exact changed-script count remains **169/215 (78.60%)**, and comparable changed-NARC identity remains **6,446/6,492 (99.29%)**. See `.toolchain/tmp/script-audit-sandgem-final.json`, `.toolchain/tmp/narc-coverage-sandgem-final.json`, and `.toolchain/tmp/current-vs-renegade-sandgem-final.json`.


## Iron Island B2F left room and Snowpoint West House script updates

Iron Island member 329 now places the Riley gift and nurse-heal blocks at the target positions. Nine of ten entry offsets match; Nurse is at 678 rather than 676. The member remains different (1,480 rebuilt bytes, 1,352 target bytes, 610 differing bytes). Snowpoint member 180 has a second entry with an `End` stub, but its rebuilt offsets `[12, 10]` do not match target `[10, 29]`, and the shop payload remains different (1,380 versus 473 bytes). Runtime behavior remains untested. Latest exact changed-script identity is **169/215 (78.60%)** and comparable changed-NARC identity is **6,446/6,492 (99.29%)**. See `.toolchain/tmp/script-audit-iron-snowpoint-v2.json`, `.toolchain/tmp/narc-coverage-iron-snowpoint-v2.json`, and `.toolchain/tmp/current-vs-renegade-iron-snowpoint-v2.json`.


## Iron Island B2F left room byte-exact follow-up

Script NARC member 329 matches the target byte-for-byte (**1,352/1,352 bytes**) with all ten entry offsets aligned. The native source reproduces the Riley egg path, dialogue branches, nurse healing event, and target movement/helper layout. Runtime behavior remains untested. Latest comparable changed-NARC identity is **6,447/6,492 (99.31%)** and exact changed-script identity **170/215 (79.07%)**. See `.toolchain/tmp/script-audit-iron-v5.json`, `.toolchain/tmp/narc-coverage-iron-exact.json`, and `.toolchain/tmp/current-vs-renegade-iron-exact.json`.

## Sandgem Town: Script-Member 1059 bytegenau

Ziel und Build stimmen bei Member 1059 mit 2.284 Byte und zwölf identischen Einstiegsoffsets überein. Vollbuild SHA-1 `05ba54ac86a2f14a52ecf6dbbc3286a112630c78`; exakte Script-Member 171/215 (79,53 %), vergleichbare geänderte NARC-Member 6.447/6.492 (99,31 %). Gesamt-ROM nicht byteidentisch; Laufzeit- und Speicherstandtests offen. Siehe `.toolchain/tmp/script-audit-sandgem-v6.json`, `.toolchain/tmp/narc-coverage-sandgem-exact.json`, `.toolchain/tmp/current-vs-renegade-sandgem-exact.json`.

## Pokémon Mansion Office: Script-Member 456 bytegenau

Ziel und Build stimmen bei Member 456 mit 660 Byte und acht identischen Einstiegsoffsets überein. Vollbuild SHA-1 `3c9474b542af1cc0716b1e91cce0cd9c1c3a4c32`; exakte Script-Member 172/215 (80,00 %), vergleichbare geänderte NARC-Member 6.448/6.492 (99,32 %). Gesamt-ROM nicht byteidentisch; Laufzeit- und Speicherstandtests offen. Siehe `.toolchain/tmp/script-audit-office-v5.json`, `.toolchain/tmp/narc-coverage-office-exact.json`, `.toolchain/tmp/current-vs-renegade-office-exact.json`.

## Twinleaf Town Player House 2F: Script-Member 1056 bytegenau

Ziel und Build stimmen bei Member 1056 mit 1.556 Byte und zehn identischen Einstiegsoffsets überein. Vollbuild SHA-1 `18959c41ac01fbb5e2ae74e331d78bf37074844a`; exakte Script-Member 173/215 (80,47 %), vergleichbare geänderte NARC-Member 6.449/6.492 (99,34 %). Gesamt-ROM nicht byteidentisch; Laufzeit- und Speicherstandtests offen. Siehe `.toolchain/tmp/script-audit-twinleaf2f-v3.json`, `.toolchain/tmp/narc-coverage-twinleaf2f-exact.json`, `.toolchain/tmp/current-vs-renegade-twinleaf2f-exact.json`.

## Route 209: Spiritomb-Kampf-Verhaltenskorrektur

Der Zielbytecode zeigt `StartWildBattle SPECIES_SPIRITOMB, 30`; die frühere Level-27-Annahme gehörte zur Honigbaum-Begegnung und wurde verworfen. Member 441 hat jetzt alle 13 Ziel-Einstiegsoffsets, ist aber noch verschieden (1.504 Buildbytes/1.368 Zielbytes, 650 Differenzen). Vollbuild SHA-1 `0baf826bac9f63bb134cd4afb2730d5ff5f40020`; Byteidentität der geänderten Inhalte 173/215 Scripts (80,47 %) und 6.450/6.492 vergleichbare geänderte NARC-Member (99,35 %). Gesamt-ROM nicht byteidentisch; Laufzeit- und Speicherstandtests offen. Audit: `.toolchain/tmp/script-audit-route209-final.json`.

## Route 209: NPC-, Honigbaum-, Mew- und Spiritomb-Abläufe

Der Mansion-Blockadepolizist zeigt die Zielmeldung aus Textbankeintrag 21. Der Honigbaum nutzt seinen eigenen BG-Event-Einstieg mit der Zielverteilung auf Level 27; Spiritomb ist ein normaler Level-30-Wildkampf. Die Buneary/Mew-Sequenz enthält Ziel-Cry-Wartepunkte, Bewegungen, Objekt-Neupositionierung und weiße Fades. Member 441 hat alle 13 Ziel-Einstiegsoffsets, bleibt aber verschieden (1.504 Buildbyte/1.368 Zielbyte, 650 Differenzen); Zone-Event-Member 342 stimmt bytegenau. Vollbuild SHA-1 `0baf826bac9f63bb134cd4afb2730d5ff5f40020`. 20/20 Honigbaumtabellen und Trigger validiert; 173/215 (80,47 %) geänderte Scripts und 6.450/6.492 (99,35 %) vergleichbare geänderte NARC-Member sind byteidentisch. Keine Gesamtumsetzungsquote; ROM nicht byteidentisch; Laufzeit- und Speicherstandtests offen. Siehe `.toolchain/tmp/script-audit-route209-final.json`, `.toolchain/tmp/narc-coverage-route209-mew-complete.json`, `.toolchain/tmp/current-vs-renegade-route209-mew-complete.json`.

## Regi-Ruinen: Statuen-Sperren an Ziel angepasst (2026-12-15)

Die Ziel-Scriptmember der Eisen-, Eisberg- und Felsgipfelruine (392, 394, 396) lassen den Statuenablauf ohne Abschluss des Spiels und ohne Regigigas in der Party zu. Die entsprechenden beiden zusätzlichen Prüfungen und exklusiven Textpfade wurden entfernt. Die Bodenpunkt- und Zustandslogik bleibt bestehen. Alle drei Member bleiben byteverschieden (Ziel 1.255 Byte, Build 524 Byte; 1.157 unterschiedliche Bytes je Member). Der vollständige Build `build/pokeplatinum.us.nds` wurde erstellt (SHA-1 `7f68da6031dc1bc6db4901a538f758df9d61b2b0`). Auditquote: **173/215 (80,47 %) Scripts** und **6.450/6.492 (99,35 %) vergleichbare geänderte NARC-Member** byteidentisch; keine Gesamtumsetzungsquote. Runtime und Saves ungetestet. Siehe `.toolchain/tmp/script-audit-regi-gates.json`, `.toolchain/tmp/narc-coverage-regi-gates.json` und `.toolchain/tmp/current-vs-renegade-regi-gates.json`.

## Snowpoint City West House: Evolutionsitem-Shop bytegenau rekonstruiert (2026-12-15)

Script-NARC-Member 180 stimmt **473/473 Byte** mit der Referenz überein; die beiden Einstiegsoffsets `[10, 29]` stimmen ebenfalls. Die Ziel-Menüaufteilung bietet Dragon Scale, Dubious Disc, Electirizer, Magmarizer und Prism Scale auf Seite eins sowie Protector, Razor Claw, Razor Fang, Reaper Cloth und Up-Grade auf Seite zwei. „More Items“ wechselt die Seite; die Auswahl „No Thanks“ zeigt den Zielhinweis zu Veilstone und weiteren Evolutionsitems. Der Kaufablauf nutzt die Zielbestätigung, Geldanzeige, Preisabwicklung und das Common Script zur Itemübergabe.

Vollbuild `build/pokeplatinum.us.nds` erfolgreich, SHA-1 `12d1f8434893d6fa08a864b92bde88fdced76cee`. Exakte geänderte Scripts: **174/215 (80,93 %)**; vergleichbare geänderte NARC-Member: **6.451/6.492 (99,37 %)**. Das sind Byteidentitätsmetriken, keine Gesamtumsetzungsquote. ROM bleibt unterschiedlich (20 benannte Pfade, 304 FAT-Einträge; ARM7 identisch, ARM9/Overlays abweichend; Ziel Rev 1, Build Rev 0). Laufzeit und Saves ungetestet. Audits: `.toolchain/tmp/script-audit-snowpoint-shop-final.json`, `.toolchain/tmp/narc-coverage-snowpoint-shop.json`, `.toolchain/tmp/current-vs-renegade-snowpoint-shop.json`.


## Floaroma Meadow one-Pokémon branch

Script member 277 now checks party size before the two Galactic battles. With exactly one Pokémon, it shows the two target messages, applies the target movement actions, releases the event lock, and ends without starting either battle. Larger parties continue through the existing double battle. The native member is 1,468 bytes versus 1,424 target bytes, so it remains structurally different and has not been runtime-tested. Full US Rev 0 build succeeded (SHA-1 `94fceb7e996165961ce0f1989ff3d13bf8aaec47`). Exact changed-script identity is **174/215 (80.93%)**; comparable changed-NARC identity is **6,451/6,492 (99.37%)**. These are scoped byte-identity metrics, not total implementation completion or whole-ROM identity. Target Rev 1 vs build Rev 0; 20 named paths and 304 FAT entries differ, ARM7 matches, ARM9 and overlays differ. Runtime and save compatibility remain untested. Evidence: `.toolchain/tmp/script-audit-floaroma-one-pokemon.json`, `.toolchain/tmp/narc-coverage-floaroma-one-pokemon.json`, `.toolchain/tmp/current-vs-renegade-floaroma-one-pokemon.json`.


## Route 209: nicht vorhandenen Spiritomb-Zählerpfad entfernt (2026-12-15)

- Der Zielbytecode in Scriptmember 441 enthält keinen `GetSpiritombCounter`-Befehl und keine fünf Zwischenmeldungsroutinen. Diese unreferenzierten Vanilla-Scriptabschnitte wurden aus dem nativen Script entfernt; der Zielablauf nach Verbrauch des Odd Keystone bleibt erhalten.
- Member 441 schrumpfte von 1.504 auf 1.372 Byte gegenüber 1.368 Zielbytes; alle 13 Entry-Offsets stimmen. Die Byteabweichungen sanken von 650 auf 501, der Member bleibt jedoch nicht byteidentisch. Geänderte Scriptquote: **174/215 (80,93 %)**; vergleichbare geänderte NARC-Byteidentität: **6.451/6.492 (99,37 %)**. Das sind keine Gesamtumsetzungsquoten.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `303edf6785f6e8203e3d42273901eb5bd760219f`. Gesamt-ROM bleibt verschieden (20 benannte Pfade, 304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden; Ziel Rev 1, Build Rev 0). Laufzeit- und Speicherstandtests offen. Honigbaumprüfung: 20/20.
- Audits: `.toolchain/tmp/script-audit-route209-counter-removal.json`, `.toolchain/tmp/narc-coverage-route209-counter-removal.json`, `.toolchain/tmp/current-vs-renegade-route209-counter-removal.json`.


## Route 209: gemeinsamer Mew-Abbruchpfad (2026-12-15)

- Die Zielpfade „keine Sitrusbeere“ und „Angebot abgelehnt“ springen beide zum selben Close/Release/End-Block. Das native Script nutzt nun ebenfalls einen gemeinsamen Block.
- Member 441 hat jetzt genau die Ziellänge **1.368 Byte**; alle 13 Entry-Offsets stimmen. Abweichende Bytes: **471** (vorher 501 nach Entfernen des nicht vorhandenen Spiritomb-Zählerpfads). Die Scriptquote ist **174/215 (80,93 %)**, die vergleichbare geänderte NARC-Quote **6.451/6.492 (99,37 %)**. Keine davon ist eine Gesamtumsetzungsquote.
- Vollständiger Build erfolgreich; SHA-1 `7e175b29edf5f38dcab49bd00a6774e0a0b22b6f`. ROM weiterhin nicht byteidentisch; Laufzeit- und Save-Tests offen. Honigbaumprüfung 20/20.
- Audits: `.toolchain/tmp/script-audit-route209-cancel-merge.json`, `.toolchain/tmp/narc-coverage-route209-cancel-merge.json`, `.toolchain/tmp/current-vs-renegade-route209-cancel-merge.json`.


## Route 209: Good Rod-Menübranch ausgeglichen (2026-12-15)

Eine frühere Auswertung deutete die Branchziele falsch: Die Good-Rod-Vergabe bei „Yes“ gehört zum ersten Angebot, nicht zur Erklärungsfrage nach Erhalt der Angel. Die Zieladressen für diese Erklärungsfrage sind `0x04D5` (Erklärung) und `0x04E0` (Angelhinweis); die native Quelle folgt jetzt diesem Ablauf. Der darauffolgende Batch stellt den gesamten Member bytegenau wieder her.


## Route 209: Scriptmember bytegenau rekonstruiert (2026-12-15)

- Scriptmember 441 stimmt jetzt **1.368/1.368 Byte** mit dem Ziel überein; alle 13 Entry-Offsets stimmen. Native Scriptblöcke sind in Zielreihenfolge angeordnet. Die Good Rod-Erklärungsfrage springt korrekt zu den Zielroutinen `0x04D5`/`0x04E0`; auch der Hallowed-Tower-Flow, Honey-Tree-Helper, Spiritomb-Kampf und Bewegungsdaten stimmen bytegenau.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `eb1e9ec6b23bc6055303c05a6dff2c77d221b4e7`. Geänderte Script-Member: **175/215 (81,40 %)**; vergleichbare geänderte NARC-Member: **6.452/6.492 (99,38 %)** byteidentisch. Das sind keine Gesamtumsetzungsquoten.
- ROM nicht byteidentisch (20 benannte Pfade, 304 FAT-Einträge; ARM7 identisch, ARM9/Overlays abweichend; Ziel Rev 1, Build Rev 0). Laufzeit- und Save-Tests offen. Honigbaumprüfung 20/20.
- Audits: `.toolchain/tmp/script-audit-route209-exact.json`, `.toolchain/tmp/narc-coverage-route209-exact.json`, `.toolchain/tmp/current-vs-renegade-route209-exact.json`.


## Floaroma-Wiese: Ziel-Kontrollfluss weiter angeglichen (2026-12-15)

- Der Zielbytecode startet einen Doppelkampf mit Trainer-IDs `0x0128` und `0x0129`; nach dem Sieg folgt `FloaromaMeadow_DefeatedGrunts`. Die Honigbaum-Artenwahl ist eine eigene Rückgabe-Routine. Grass-Master-Flags, Wiederholungs-, Ablehnungs- und Niederlagenpfade folgen den Zielsequenzen.
- Member 277 ist 1.456 statt 1.424 Byte lang, weicht an **75 Bytes** ab und hat alle neun Entry-Offsets passend. Die Scriptquote bleibt **175/215 (81,40 %)**; die vergleichbare NARC-Quote **6.452/6.492 (99,38 %)**. Das sind Byteidentitätsquoten, keine Gesamtumsetzungsquoten.
- Script-Archiv-Build erfolgreich. Vollbuild aktuell blockiert: `mwccarm` wird beim C-Compile mit `Bad system call` (SIGSYS) beendet. Letzter erfolgreicher Vollbuild-SHA-1: `6e9669d5e0d5b13b85d46feae40a1431c70597d7`.
- Audit: `.toolchain/tmp/script-audit-floaroma-after-goto-alt.json`.


## Lake Verity: erste Entry-Offsets angeglichen (2026-12-15)

- Setup-Hilfen wurden hinter die Lake-Verity-Entry-Scripts verschoben. Die ersten drei Entry-Offsets stimmen jetzt mit dem Ziel überein: `[30, 97, 99]`.
- Member 352: Ziel 1.392 Byte, rekonstruiert 800 Byte; 1.122 Bytes weichen ab (vorher 1.148). Vier spätere Entry-Offsets und mehrere Trainer-Szenen sind noch offen.
- Geänderte Script-Member byteidentisch: **175/215 (81,40 %)**; vergleichbare geänderte NARC-Member byteidentisch: **6.452/6.492 (99,38 %)**. Der Script-Archiv-Build gelingt; der Vollbuild ist aktuell durch `mwccarm` SIGSYS blockiert.
- Audit: `.toolchain/tmp/script-audit-lake-verity-order1.json`.


## Lake Verity: Event- und Trainerdaten verifiziert (2026-12-15)

Eventmember 312 stimmt mit **592/592 Byte** überein. Mars (Trainer 405) und Grunts (508–511) stimmen in `trdata.narc` und `trpoke.narc` ebenfalls bytegenau. Die verbleibende Abweichung ist Scriptmember 352 (1.392 Zielbyte, 800 Buildbyte, 1.122 abweichende Bytes); die ersten drei Entry-Offsets stimmen. Gesamtquoten bleiben **175/215 Scripts (81,40 %)** und **6.452/6.492 vergleichbare geänderte NARC-Member (99,38 %)**.

## Lake Verity: Scriptmember bytegenau rekonstruiert (2026-12-15)

Map-Scriptmember 352 stimmt **1.392/1.392 Byte** mit Renegade Platinum überein. Alle sieben Entry-Offsets `[30, 97, 99, 406, 658, 868, 1043]` matchen. Die wiederholten, im Map-Entry-Array nicht referenzierten Storyfragmente bleiben in der nativen Quelle über benannte Assembler-Makros nachvollziehbar; der Ablauf setzt außerdem den Referenzflag `FLAG_UNK_0x0A0E`. Eventmember 312 (592 Byte) sowie Mars (405) und Grunts (508–511) sind separat byteidentisch verifiziert.

Nach diesem Batch sind **176/215 geänderte Scriptmember (81,86 %)** und **6.453/6.492 vergleichbare geänderte NARC-Payloads (99,40 %)** byteidentisch. Die Quoten messen Payload-Byteidentität, keine Gesamtumsetzungsquote und keine ROM-Gleichheit. Der Script-NARC-Build war erfolgreich; der Voll-ROM-Build bleibt durch den bereits dokumentierten `mwccarm`-SIGSYS-Fehler offen. Laufzeit- und Speicherstandtests sind nicht ausgeführt. Audit: `.toolchain/tmp/script-audit-lake-verity-order3.json`.

## Floaroma-Wiese: Scriptmember bytegenau rekonstruiert (2026-12-15)

Scriptmember 277 stimmt **1.424/1.424 Byte** mit dem Renegade-Ziel überein; alle neun Entry-Offsets matchen. Die verwendeten Bewegungsroutinen folgen der Zielreihenfolge; nicht referenzierte Bewegungsfragmente sind entfernt. Der Script-NARC-Build war erfolgreich. Damit stimmen **177/215 geänderte Scripts (82,33 %)** und **6.454/6.492 vergleichbare geänderte NARC-Payloads (99,41 %)** bytegenau. Keine dieser Payload-Quoten ist eine Gesamtumsetzungsquote oder ROM-Gleichheit. Voll-ROM-, Laufzeit- und Speicherstandvalidierung bleiben offen; der Vollbuild ist weiterhin durch `mwccarm` SIGSYS blockiert. Audit: `.toolchain/tmp/script-audit-floaroma-movement-order.json`.

## Regi-Ruinen: Dot-Abschluss ohne Postgame-Sperre (2026-12-15)

Die abschließenden Dot-Helfer in Eisen-, Eisberg- und Felsgipfelruine prüfen jetzt ebenfalls nicht mehr `FLAG_GAME_COMPLETED`: Nach allen aktivierten Punkten führt der Ablauf direkt zur Statue, wie im Referenzbytecode. Die drei Member bleiben strukturell verschieden (je 1.255 Zielbyte, 516 Buildbyte, 1.157 abweichende Bytes). Geänderte Scriptmember stehen weiterhin bei **177/215 (82,33 %)** und vergleichbare NARC-Payloads bei **6.454/6.492 (99,41 %)**. Script-NARC-Build erfolgreich; Voll-ROM-, Runtime- und Speicherstandvalidierung offen. Audit: `.toolchain/tmp/script-audit-regi-gates-final.json`.

## Drei Regi-Ruinen: Dot-Scripts bytegenau rekonstruiert (2026-12-15)

Die Scriptmember 392 (Eisenruine), 394 (Eisbergruine) und 396 (Felsgipfelruine) stimmen jetzt jeweils **1.255/1.255 Byte** mit der Referenz überein. Alle neun Entry-Offsets matchen `[38, 53, 319, 502, 660, 793, 901, 984, 1042]`. Native Assembler-Makros erzeugen die wiederholten map-lokalen Dot-Sequenzen und erhalten die Zielreihenfolge. Nach Aktivierung aller Punkte führt der Ablauf ohne `FLAG_GAME_COMPLETED`-Sperre zur Statue; alle drei statischen Regi-Kämpfe verwenden Level 60.

Der Script-NARC-Build gelingt. Damit sind **180/215 geänderte Scripts (83,72 %)** und **6.457/6.492 vergleichbare geänderte NARC-Payloads (99,46 %)** byteidentisch. Das sind keine Gesamtumsetzungsquote und keine ROM-Gleichheit. Der Voll-ROM-Build scheitert weiterhin an `mwccarm` (Fehlercode 287/SIGSYS) bei `src_rtc.c` und `src_string_template.c`; Laufzeit und Saves sind nicht getestet. Audit: `.toolchain/tmp/script-audit-regi-expanded.json` and `.toolchain/tmp/narc-coverage-regi-expanded.json`.

## Contest Hall Lobby

Scriptmember 119 stimmt **1.684/1.684 Byte** mit dem Ziel überein; alle elf Entry-Offsets matchen. Das native Intro-Script vergibt Shiny Stone und Accessory, zeigt die Outfit-Dialoge nach Spielergeschlecht und bildet Rich-Boy- und Fantina-Abläufe ab. Die Bewegungsdaten stehen in Zielreihenfolge; vier unreferenzierte Vanilla-Bewegungsblöcke sind entfernt. Der Script-NARC-Build gelingt. Damit sind **181/215 geänderte Scripts (84,19 %)** und **6.458/6.492 vergleichbare geänderte NARC-Payloads (99,48 %)** byteidentisch. Diese Quoten messen Payload-Byteidentität, keine Gesamtumsetzungsquote oder ROM-Gleichheit. Audits: `.toolchain/tmp/script-audit-contest-final.json`, `.toolchain/tmp/narc-coverage-contest-final.json`.


## Snowpoint City: laufende Script-Rekonstruktion

- In `scripts_snowpoint_city` (Member 174) sind jetzt die Flag-Dialoge der fünf Snowpoint-NPCs in nativer Form ergänzt. Direkte `CallIf`-Bedingungen vermeiden je NPC die zwei überflüssigen Vergleichsbefehle; die physischen Einstiegsoffsets 0–15 stimmen mit der Referenz überein.
- Script-NARC-Build erfolgreich. Der Member ist noch **1.736 statt 1.640 Byte** groß und weist 961 abweichende Bytes auf. Die Ice-Master- und folgenden Palmer-Einstiege liegen noch falsch; die Temple- und Ice-Master-Abläufe müssen weiter an die Referenz angepasst werden.
- Byteidentität bleibt **181/215 Scripts = 84,19 %** und **6.458/6.492 vergleichbare NARC-Payloads = 99,48 %**. Beide Werte sind ausschließlich Bytevergleichsquoten, keine Gesamtumsetzungsquote. Kein vollständiger ROM-Build und kein Laufzeittest in diesem Schritt. Audit: `.toolchain/tmp/script-audit-snowpoint.json`.


## Snowpoint City: Temple- und Ice-Master-Script, Layoutstand

- Der Temple-Challenge-Ablauf enthält nun die Ziel-Partyprüfung, Fade-Sequenzen, Trainerflag- und Objektfolgen. Der Ice-Master-Handler nutzt den Ziel-Flag `0x08EC`, die Einzel-Pokémon-/Eistyp-Prüfung, Hazel-Kampf, Icicle-Plate-Belohnung und Referenzpfade für Wiederholung und Niederlage.
- Die Script-NARC wurde erfolgreich gebaut. Alle **21/21 Einstiegsoffsets** von Member 174 stimmen jetzt mit dem Ziel überein. Der Member selbst ist noch **1.644 statt 1.640 Byte** groß und weist 668 abweichende Bytes auf. Der Palmer-Entry entspricht nun dem Ziel-State-Setter; nachgelagerte Handler und Sprungziele brauchen weitere bytegenaue Anpassung.
- Die aggregierten Bytequoten bleiben **181/215 Scripts = 84,19 %** und **6.458/6.492 vergleichbare NARC-Payloads = 99,48 %**. Das sind keine Gesamtumsetzungsquoten. Kein vollständiger ROM-Build und kein Laufzeittest in diesem Schritt. Audit: `.toolchain/tmp/script-audit-snowpoint-v2.json`.


## Snowpoint City: Palmer-Trigger an Referenz angepasst

Der zuvor rekonstruierte Palmer-Kampfhandler gehörte nicht zum Ziel-Scriptmember und wurde entfernt. Der Map-Trigger führt jetzt den Zielablauf aus: `ScrCmd_29F 1`, `VAR_WIFI_FRONTIER_CLEARED = 5`, Freigabe und Ende. Der Script-NARC-Build ist erfolgreich. Alle 21 Einstiegsoffsets stimmen; Member 174 liegt bei 1.644 statt 1.640 Byte und hat 668 unterschiedliche Bytes. Die vollständige Script-Byteidentität bleibt ausstehend. Die Gesamt-Audits bleiben bei **181/215 Scripts = 84,19 %** und **6.458/6.492 NARC-Payloads = 99,48 %**; dies sind keine Gesamtumsetzungsquoten. Kein vollständiger ROM-Build und kein Laufzeittest. Audit: `.toolchain/tmp/script-audit-snowpoint-v3.json`.


## Snowpoint City-Scripts: vollständiger Member auf Zielgröße gebracht

- Der Ziel-Text für den männlichen NPC ist jetzt korrekt zugeordnet; der unnötige Alt-Handler wurde entfernt. Die Ice-Master-Wiederholungs- und Niederlagetexte sowie die National-Dex-Verzweigungen entsprechen den Referenzdialogen. Die Hilfsroutinen stehen nun in Referenzreihenfolge.
- Script-NARC-Build erfolgreich. Member 174 hat exakt **1.640 Byte**, alle **21/21 Einstiegsoffsets** stimmen; im Bytevergleich bleiben **95 abweichende Bytes** (gemeinsamer Präfix 107 Byte, gemeinsamer Suffix 3 Byte). Der Member ist also noch nicht byteidentisch.
- Gesamt-Byteidentität unverändert: **181/215 Scripts = 84,19 %** sowie **6.458/6.492 vergleichbare NARC-Payloads = 99,48 %**. Das sind keine Gesamtumsetzungsquoten. Kein vollständiger ROM-Build und kein Laufzeittest in diesem Schritt. Audit: `.toolchain/tmp/script-audit-snowpoint-v9.json`.

## Snowpoint City: Scriptmember bytegenau rekonstruiert (2026-12-15)

Member 174 stimmt **1.640/1.640 Byte** mit der Renegade-Referenz überein; alle 21 Einstiegsoffsets passen. Script-NARC-Build erfolgreich. Gemessene Byteidentität: **182/215 geänderte Scripts (84,65 %)** und **6.459/6.492 vergleichbare geänderte NARC-Payloads (99,49 %)**. Das sind Payload-Bytequoten, keine globale Umsetzungsquote oder ROM-Gleichheit. Kein Voll-ROM-Build oder Laufzeittest in diesem Batch; der dokumentierte `mwccarm`-SIGSYS-Fehler und die offenen Laufzeit-/Save-Tests bleiben bestehen. Audits: `.toolchain/tmp/script-audit-snowpoint-v11.json` und `.toolchain/tmp/narc-coverage-snowpoint-v11.json`.

## Route 213 und Vollbuild (2026-12-15)

Scriptmember 459 stimmt **1.684/1.684 Byte** mit der Referenz überein. Alle zehn Einstiegsoffsets passen. Ereignisse und Bewegungen liegen in nativen Makros vor. Der Script-Konverter wurde für diesen Member durch einen bytegenauen Rückbau geprüft.

Der Voll-ROM-Build unter QEMU erzeugte ROM-SHA-1 `a208d38870305683c0a3cb8943ac9859c5c7e558`. Der Vergleich der gebauten ROM ergibt **183/215 geänderte Scripts (85,12 %)** und **6.460/6.492 vergleichbare geänderte NARC-Payloads (99,51 %)**. Die Quoten gelten für die geprüften Payloads. Laufzeit und Save-Kompatibilität bleiben offen. ARM9 und Overlays weichen weiterhin ab.

## 20 weitere Karten-Scripts (2026-12-15)

Die im JSON unter `latest_bulk_script_batch.members` aufgeführten 20 Member stimmen vollständig mit der Referenz überein. Die Quellen verwenden native Script- und Bewegungsmakros. Bei Hilfslabels mit Hexzahl bezeichnet diese den Referenzoffset. Der Vollbuild unter QEMU gelang mit SHA-1 `4531b162d059f838fed7289b49dffdbee92db104`.

Der Audit der gebauten ROM ergibt **203/215 geänderte Scripts (94,42 %)** und **6.480/6.492 vergleichbare geänderte NARC-Payloads (99,82 %)**. 32 ungültige Zielindizes sind ausgeschlossen. Die Quoten gelten für die geprüften Payloads. Laufzeit und Save-Kompatibilität sind offen, ARM9 und Overlays weichen ab.

## Abschluss der geänderten Ereignisskripte (2026-12-15)

Zwölf weitere Karten-Scriptmember wurden in native Befehls- und Bewegungsmakros übertragen. Der Voll-ROM-Build unter QEMU gelang mit SHA-1 `4ac0fdaa8f3c448b0202360f9914b826c5cc151f`.

Der Audit ergibt **215/215 geänderte Scripts (100,00 %)** und **6.491/6.492 vergleichbare geänderte NARC-Payloads (99,98 %)**. Die 32 ungültigen Zielindizes sind ausgeschlossen. Der verbleibende geänderte NARC-Member ist `zone_event.narc` 385. Dies sind Bytequoten der jeweiligen Prüfmenge. Unveränderte Zielmember, Engine, Overlays, Laufzeit und Save-Kompatibilität sind damit nicht vollständig bestätigt.

Audits liegen unter `.toolchain/tmp/script-audit-final.json`, `.toolchain/tmp/narc-coverage-scripts-final.json` und `.toolchain/tmp/target-vs-current-scripts-final.json`.

## Ressourcenindizes und Route 224 (2026-12-15)

Die Pokédex-Typindizes verwenden für 49 geänderte Arten die ursprünglichen Index-Typen. Die englische Nummernnamensliste verwendet Großbuchstaben. Die Trainer-Offsettabelle und die gemeinsame Trainer-Scripttabelle folgen dem Referenzumfang. Drei abweichende Trainer-Dialogzuordnungen sind explizit abgebildet. Der Route-224-NPC verweist auf den richtigen Einstieg. Zwei zuvor unnötig veränderte, im Ziel unveränderte Scripts wurden zurückgesetzt.

Der Vollbuild unter QEMU gelang mit SHA-1 `57f04209fe110037c7bd3494eafda731398cf4f2`. Der Audit misst **6.492/6.492 vergleichbare geänderte NARC-Payloads (100,00 %)** und **215/215 geänderte Scripts (100,00 %)**. 32 ungültige Zielindizes sind ausgeschlossen. Dies sind begrenzte Payload-Vergleiche. Die ROM enthält weiterhin Abweichungen, darunter ARM9, Overlays, Header und drei zusätzliche Scriptmember. Laufzeit und Save-Kompatibilität wurden noch nicht geprüft.

Audits liegen unter `.toolchain/tmp/script-audit-resources.json`, `.toolchain/tmp/narc-coverage-resources.json` und `.toolchain/tmp/target-vs-current-resources.json`.

## Kartenheader und gemeinsame Skripte (2026-12-15)

Die Kartenheader übernehmen jetzt die Referenzwerte für Wetter, Musik, Textbanken und gemeinsam genutzte Begegnungstabellen. Drei Karten verwenden wieder das gemeinsame Skriptarchiv `everywhere`. Alle **1.124 Skriptmember** und **534 Kartenevent-Member** stimmen bytegenau überein.

Der Vollbuild unter QEMU gelang mit SHA-1 `6ecaf44ba11d3edf778e5c2bb3c0a06c4d58cb1d`. Der neue ARM9-Headervergleich bestätigt **596/596 Kartenheader (100,00 %)**. Die geänderten vergleichbaren NARC-Payloads liegen weiterhin bei **6.492/6.492 (100,00 %)**. Die 32 ungültigen Zielindizes sind ausgeschlossen. Engine, Overlays, Laufzeit und Save-Kompatibilität bleiben offen. Auditwerkzeug `tools/renegade/audit_map_headers.py`, Bericht `.toolchain/tmp/map-headers-final.json`.

## Kampftypen, Darstellung und Header

Die Typentabelle in `src/battle/type_matchups.inc` bildet die 330 Einträge aus Overlay 21 einschließlich neutraler Treffer und Sondermarkierungen symbolisch ab. `verify_type_matchups.py` prüft die Einträge gegen die Referenz. Die Feen-Bewegungspalette in `src/overlay011/move_palettes.c` und die Evoli-Auswahl in `src/applications/rowan_intro/rowan_intro_app.c` wurden angepasst. Zwei Bildmesspunkte der Evoli-Animation zeigen weiterhin Farbabweichungen. Die GTS-Levelanzeige verwendet das Referenzfenster. `platinum.us/rom_renegade.ini` setzt den Header-Revisionswert 1 für den US-Rev-0-Quellstand.

Der Vollbuild und die frühe Laufzeitprüfung gelangen. Die vollständige NARC-Prüfung bestätigt 53.269/53.269 gültige Member in 214 Archiven. 32 ungültige Zielindizes sind ausgeschlossen. Die beiden frühen Spielstände ließen sich wechselseitig laden. Weitere Laufzeit- und Speicherstandprüfungen stehen aus.

## Engine-Referenzstellen und weiterer Spieltest

`tools/renegade/audit_engine_patches.py` inventarisiert die Unterschiede der rohen Overlays zwischen sauberer ROM und Referenz. Die Gehorsamsinstruktion in Overlay 16, zehn Zeiger auf die Typentabelle und zwei Evoli-Literale in Overlay 73 wurden geprüft. Overlay 94 enthält zusätzlich Änderungen der GTS-Anwendung. Die Levelanzeige ist im Quellcode angepasst. Eine vollständige semantische Prüfung dieses Overlays steht aus.

Der erste Rivalenkampf wurde im Build ausgeführt. Ein danach gespeicherter Build-Spielstand ließ sich in der Referenz mit Turtwig im Team öffnen. Der Testumfang ist in `VALIDATION_REPORT.md` beschrieben.

## Pokémon-Icon-Paletten im ARM9

86 Artendateien enthalten nun die Palettenindizes der Referenz. Die vorhandene Generierung erzeugt daraus die native Tabelle `sPokemonIconPaletteIndex`. Der Vollbuild unter QEMU gelang mit SHA-1 `4ef20a928c05e9141884f1568ec2e8fb23dc9919`.

`verify_icon_palettes.py` bestätigt **540/540 Tabellenbytes (100,00 %)** einschließlich der Formeinträge und Ausrichtung. Der erneute NARC-Audit bestätigt **53.269/53.269 gültige Member (100,00 %)** in 214 Archiven. 32 ungültige Zielindizes bleiben ausgeschlossen. Eine Gesamtquote für die ROM und die Engine lässt sich daraus nicht ableiten.


## Spezialsortimente und Spielhalle (2026-12-15)

Die beiden leeren Kaufhauslisten für 3F oben und unten enthalten jetzt die Referenzartikel. Die Liste der Spielhallenpreise übernimmt die 19 Referenzpaare aus Item und Preis. Der Vollbuild gelang mit SHA-1 `c5c4b1ccf526daeb106b1c2ba22d20d209da7edb`.

Der zeigerbasierte Vergleich bestätigt **20/20 Spezialsortimente und 19/19 Spielhallenpreise (je 100 %)**. Der NARC-Vergleich bestätigt weiterhin **53.269/53.269 gültige Member (100 %)** in 214 Archiven. 32 ungültige Zielindizes sind ausgeschlossen. Die Gesamt-ROM ist nicht byteidentisch. Der Rohvergleich meldet 17 abweichende benannte Pfade und 302 abweichende FAT-Einträge. ARM7 stimmt überein, ARM9 und Overlays weichen ab. Ein Laufzeittest der Läden steht aus.

Das Prüfwerkzeug `tools/renegade/verify_economy_tables.py` folgt den Sortimentszeigern und liest die Preistabelle über das ELF-Symbol. Die Zieladressen gelten für v1.3.0 Complete US. Berichte liegen unter `.toolchain/tmp/economy-final.json`, `.toolchain/tmp/all-narcs-economy.json` und `.toolchain/tmp/whole-economy.json`.


## Spielstand-Rundtest nach dem ersten Rivalenkampf (2026-12-15)

Der zuvor im Build gespeicherte Spielstand wurde in der Referenz geladen und über das Spielmenü erneut gespeichert. Die neue Speicherdatei unterscheidet sich von der Eingabe. Der Build lud diese Datei und öffnete das Teamfenster mit Turtwig. Die Aufnahmen bei Frame 7.600, 8.000 und 8.500 stimmen mit der Referenz pixelgenau überein. Das sind **3/3 geprüfte Team-Aufnahmen (100 %)**. Bei Frame 7.200 weichen 171 Pixel eines kleinen Kartenbereichs ab. Die Ursache ist noch ungeklärt.

Die Eingabefolgen stehen in `tools/renegade/late_save_reference_inputs.json` und `tools/renegade/late_party_roundtrip_inputs.json`. Die Tests bestätigen diesen frühen Spielstand. PC, Pokédex, spätere Storyflags und weitere Spielstände sind weiterhin ungeprüft.


## Engine-Prüfstellen und Fernsehbild-Animation (2026-12-15)

`verify_engine_reconstruction.py` bestätigt **8/8 ausgewählte Kontrollen (100 %)**. Die Prüfung umfasst die Feen-Attackenpalette, die Gehorsamsprüfung, Evoli in der Professor-Einleitung und die GTS-Levelanzeige. Ein Teil der Kontrollen prüft Referenzstellen, die übrigen prüfen die gebauten Symbole und Instruktionen. Daraus folgt keine vollständige Engine-Äquivalenz.

Der zuvor beobachtete Unterschied im kleinen Kartenbereich stammt aus den wechselnden Bildern des Fernsehers. In zehn Aufnahmen zeigen Build und Referenz dieselben zwei beobachteten Bildzustände. Die Wechsel liegen teilweise zeitlich versetzt. `compare_frame_regions.py` vergleicht die Regionen anhand der PPM-Aufnahmen. Die Berichte liegen unter `.toolchain/tmp/engine-rebuilt-checks.json` und `.toolchain/tmp/tv-animation-comparison.json`.


## Weitere Ladenprüfungen (2026-12-15)

Der erweiterte Vergleich bestätigt **19/19 Standardartikel samt Abzeichenanforderung, 2/2 Deko-Sortimente und 7/7 Tageslisten**. Die Listen stimmen mit der Referenz überein. Das Prüfwerkzeug liest die Bestände über die jeweiligen Zeigertabellen. Der Bericht liegt unter `.toolchain/tmp/economy-extended.json`. Die Ladenabläufe wurden dabei nicht im Emulator ausgeführt.


## NitroFS-Dateireihenfolge (2026-12-15)

Der Renegade-Build lässt das ungenutzte ursprüngliche Archiv `personal.narc` aus. Die Pokémon-Daten stammen aus `pl_personal.narc`. Der ROM-Packer verwendet für diese Konfiguration eine Groß-/Kleinschreibung beachtende Sortierung. Damit steht `UTF16.dat` an derselben Stelle wie in der Referenz. Die ursprüngliche Sortierung bleibt für die übrigen Konfigurationen verfügbar.

Der Vollbuild gelang mit SHA-1 `5f86e2e03981c564bbdf94334000524140519645`. Der Audit bestätigt **461/461 Dateiplätze und 122/122 ARM9-Overlay-Datei-IDs (100 %)**. Die NARC-Prüfung bestätigt **53.269/53.269 gültige Member (100 %)**, 32 ungültige Zielindizes sind ausgeschlossen. Die drei Team-Aufnahmen nach dem Laden des Referenz-Spielstands stimmen erneut pixelgenau überein.

Der Rohvergleich meldet noch 16 abweichende benannte Pfade und 132 abweichende FAT-Einträge. ARM7 stimmt, ARM9 und Overlay-Binärdateien weichen ab. Die Dateiplatzprüfung erfasst Pfade und IDs, keine Bytegleichheit aller Dateiinhalte. Berichte liegen unter `.toolchain/tmp/filesystem-id-check.json`, `.toolchain/tmp/whole-ordered.json` und `.toolchain/tmp/all-narcs-ordered.json`.

## NARC-Verpackung und Bytevergleich (2026-12-15)

Der zusätzliche Audit `tools/renegade/audit_narc_packing.py` vergleicht die gültigen Zielmember und prüft bei gleicher Memberanordnung die Position abweichender Bytes. Von 214 gemeinsamen Archiven unterscheiden sich 16 als Rohdatei. Bei allen 214 stimmen die 53.269 gültigen Zielmember überein. 32 ungültige Zielindizes bleiben ausgeschlossen. Der Build enthält dort 32 zusätzliche gültige Einträge.

Bei acht der 16 Rohabweichungen sind die Memberbereiche gleich angeordnet. In diesen acht Archiven unterscheiden sich jeweils zwei Containerbytes und keine Memberbytes. Bei den übrigen acht ändern sich die Memberbereiche oder die Archivstruktur. Die gültigen Zielmember stimmen auch dort überein. Die Bedeutung der ungültigen Zielindizes ist ungeklärt. Der Audit bewertet keine Laufzeitwirkung der Containerdaten. Der Bericht liegt unter `.toolchain/tmp/narc-packing-audit.json`.

Die Laufzeitprobe erreichte auf Route 201 den Rivalen-Folgezustand 3 aus Zustand 2. Der weitere Verlauf bis zum See wurde in dieser Probe nicht abgeschlossen.

## Pokétch-Attacken-Tester und Feen-Typ (2026-12-15)

Der Attacken-Tester besaß eine eigene Feen-Zeile mit zusätzlichen Typenwechselwirkungen. Overlay 43 ist zwischen der sauberen ROM und der Referenz identisch. Seine Tabelle enthält für Typ 9 ausschließlich neutrale Werte. Die native Tabelle wurde entsprechend korrigiert. Der Vollbuild gelang mit SHA-1 `bf47b7a346f7dc7ef1c3c5dbabe03bf0bd2e0115`.

Der Tabellenvergleich bestätigt **324/324 Bytes (100 %)** im Attacken-Tester. Der erweiterte Engine-Audit besteht **9/9 ausgewählte Kontrollen**. Der NARC-Audit bestätigt weiterhin **53.269/53.269 gültige Zielmember (100 %)** bei 32 ausgeschlossenen ungültigen Zielindizes. Ein Laufzeittest des Attacken-Testers steht aus. Die gesamte Engine und ROM sind weiterhin nicht als gleichwertig bestätigt.

Berichte liegen unter `.toolchain/tmp/engine-movetester.json`, `.toolchain/tmp/narcs-movetester.json`, `.toolchain/tmp/fs-movetester.json` und `.toolchain/tmp/whole-movetester.json`.

## Conversion und Typ 9 (2026-12-15)

Die Referenz behält im Conversion-Befehl die ursprüngliche Sonderbehandlung für Typ 9. Der native Code berücksichtigt nun wieder beide Stellen. Typ 9 wird dort abhängig vom Geist-Typ des Anwenders als Geist oder Normal behandelt. Das betrifft damit auch als Fee gespeicherte Attacken.

Der Vollbuild gelang mit SHA-1 `23c4262fa14d37f7e50f86101fda04330c149e2a`. Der gebaute Conversion-Befehl stimmt nach Ausblenden der relativen Thumb-Aufrufadressen mit der Referenz überein. Die Aufrufziele selbst sind durch diesen Vergleich nicht bestätigt. Der erweiterte Engine-Audit besteht **10/10 ausgewählte Kontrollen**. Der NARC-Audit bestätigt **53.269/53.269 gültige Zielmember (100 %)**. Ein Laufzeittest von Conversion steht aus.

Berichte liegen unter `.toolchain/tmp/engine-conversion.json`, `.toolchain/tmp/narcs-conversion.json`, `.toolchain/tmp/fs-conversion.json` und `.toolchain/tmp/whole-conversion.json`.

## Kampfsaal-Cursorbelegung (2026-12-15)

Overlay 104 ist zwischen sauberer ROM und Referenz unverändert. Die Referenz verwendet zwei Einträge für die Teamübersicht und Typ 9 als Matron-Auswahl. Die native Belegung wurde auf diese Reihenfolge zurückgesetzt. Typ 9 bleibt im Kampfsaal damit für die Matron-Auswahl reserviert.

Der Vollbuild gelang mit SHA-1 `335483b7ffdfa878e75f2625832ec84c00d910fd`. Der Vergleich bestätigt **20/20 Cursor-Einträge (100 %)**. Der Engine-Audit besteht **11/11 ausgewählte Kontrollen**. Der NARC-Audit bestätigt weiterhin **53.269/53.269 gültige Zielmember (100 %)**. Ein Laufzeittest des Kampfsaals steht aus.

Berichte liegen unter `.toolchain/tmp/engine-hall.json`, `.toolchain/tmp/narcs-hall.json`, `.toolchain/tmp/fs-hall.json` und `.toolchain/tmp/whole-hall.json`.

## TV-Gruppen und Typauswahl (2026-12-15)

Die Referenz überspringt Typ 9 bei der zufälligen Typauswahl für die TV-Sendung über Gruppen. Die native Auswahl verwendet wieder 17 mögliche Typen und überspringt Typ 9. Die Änderung folgt der geprüften Thumb-Befehlsfolge im ARM9.

Der Vollbuild gelang mit SHA-1 `a60d19eba689d4ba2c8336b77c6766eb516d2e9b`. Der Engine-Audit besteht **12/12 ausgewählte Kontrollen**. Der NARC-Audit bestätigt **53.269/53.269 gültige Zielmember (100 %)**. Ein Laufzeittest der TV-Sendung steht aus.

Berichte liegen unter `.toolchain/tmp/engine-tv-type.json`, `.toolchain/tmp/narcs-tv-type.json`, `.toolchain/tmp/fs-tv-type.json` und `.toolchain/tmp/whole-tv-type.json`.

## Pokédex-Typanimationen (2026-12-15)

Der Engine-Audit dekodiert jetzt die Thumb-Sprungtabelle für die Typanimationen im Pokédex. Alle 18 Typen liefern dieselbe Animations-ID wie die Referenz. Typ 9 verwendet dort Animation 18. Die bereits vorhandene native Zuordnung bleibt erhalten. Der erweiterte Audit besteht **13/13 ausgewählte Kontrollen**. Die gebaute ROM bleibt bei SHA-1 `a60d19eba689d4ba2c8336b77c6766eb516d2e9b`. Bericht `.toolchain/tmp/engine-pokedex-animations.json`.

## Shiny-Grenzwert (2026-12-15)

Der Engine-Audit prüft zusätzlich den Thumb-Vergleich für den Shiny-Grenzwert. Referenz und Build verwenden den Grenzwert 128. Bei gleichverteilten 16-Bit-XOR-Werten entspricht das 1/512. Der erweiterte Audit besteht **14/14 ausgewählte Kontrollen**. Eine statistische Messung über erzeugte Pokémon wurde nicht durchgeführt. Bericht `.toolchain/tmp/engine-final-selected.json`.

## Kraftreserve und Startbilder (2026-12-15)

Der Engine-Audit vergleicht nun auch die vollständigen kompilierten Kraftreserve-Routinen im Kampf und im Feld mit der Referenz. Nach Normalisierung relativer Thumb-Aufrufadressen stimmen 236/236 und 234/234 Bytes überein. Die Aufrufziele selbst sind durch diese Normalisierung nicht geprüft. Die Normalisierung erhält jetzt die Unterscheidung zwischen BL und BLX. Der Audit besteht 16/16 ausgewählte Kontrollen. Die ROM wurde durch diese Prüfwerkzeugänderung nicht verändert.

Ein wiederholter melonDS-Startvergleich erfasst 16 Bilder zwischen Frame 2380 und 4850 einschließlich des Abschlussbilds. Einzelne Vollbilder stimmen überein, darunter Frame 3590 und 4820. Andere Bilder weichen ab. Die Ursache ist noch nicht eindeutig bestimmt. Aus diesen Bildern folgt keine vollständige Gleichheit der Startsequenz. Berichte liegen unter `.toolchain/tmp/engine-hidden-power.json` und `.toolchain/tmp/boot-repeat-comparison.json`. Kraftreserve wurde in dieser Prüfung nicht im Spiel ausgeführt.

## Trainer-KI und Schadensberechnung (2026-12-15)

Der Engine-Audit vergleicht nun auch die vollständigen ARM-Routinen für die Attackentyp-Auswahl und Schadensberechnung der Trainer-KI. Nach Normalisierung der relativen BL-Adressen stimmen 376/376 und 1.016/1.016 Byte überein. Die Aufrufziele selbst und das Verhalten im Kampf sind dadurch noch nicht geprüft. Der Audit besteht 18/18 ausgewählte Kontrollen. Die ROM bleibt unverändert. Bericht `.toolchain/tmp/engine-ai.json`.

## Zuordnung der Emulatorbilder zum Testlauf (2026-12-15)

Der Bildvergleich liest bei vorhandener Laufmetadatei nur die dort aufgeführten Aufnahmen und prüft ihre SHA-256-Prüfsummen. Ältere Aufnahmen im selben Ausgabeordner fließen dadurch nicht mehr versehentlich in den Vergleich ein. Ohne Metadatei bleibt der bisherige Verzeichnisvergleich verfügbar. Drei automatisierte Tests bestehen (100 %). Der erneut geprüfte Startvergleich enthält 16 Aufnahmen, davon sind vier Vollbilder zwischen Build und Referenz identisch. Bericht `.toolchain/tmp/boot-repeat-comparison-verified.json`.

## Vollständiger Neubau und SDK-Auswahl (2026-12-15)

Ein separater Neubau deckte eine abweichende SDK-Compiler-Auswahl im QEMU-Runner auf. Bei einer zusätzlichen Anforderung von `2.0/sp2` verwendet der Runner nun den dazugehörigen Compiler. Zuvor wurde der Compiler von `2.0/sp2p2` verwendet. Nach der Korrektur gelang ein weiterer vollständiger Build aus einem leeren Build-Verzeichnis. Die ROM stimmt mit dem bisherigen Build bytegenau überein. Beide haben SHA-1 `a60d19eba689d4ba2c8336b77c6766eb516d2e9b`.

Die Prüfung bestätigt **1/1 identische Build-Paare (100 %)** für diese Umgebung. Sie bestätigt keine Bytegleichheit mit Renegade Platinum. Der Engine-Audit besteht auch mit dem Neubau **18/18 ausgewählte Kontrollen**. Für die lokale Toolchain waren ein pkg-config-Pfad für die Build-Maschine sowie `BISON_PKGDATADIR` und `M4` erforderlich. Die vollständigen lokalen Build-Protokolle liegen unter `/tmp/renegade-final-setup.log` und `/tmp/renegade-final-build.log`.

## Verity-See und Spielstandprüfung (2026-12-15)

Der Vergleich mit einem gemeinsamen geladenen Spielstand erreicht in Build und Referenz die See-Handlung. Die schwarze Anzeige während des Übergangs tritt in beiden ROMs auf. Von neun synchron aufgenommenen oberen Bildschirmen stimmen sieben vollständig überein. In vier späteren Aufnahmen stimmt der Textbereich in 4/4 Fällen überein. Die übrigen Bildbereiche weichen teilweise ab. Die Ursache aller Pixelabweichungen ist noch nicht abschließend geklärt.

Der Libretro-Runner lädt einen explizit übergebenen SRAM-Spielstand nach dem Emulatorzustand, da der Zustand sonst den Spielstand überschreiben kann. Drei automatisierte Tests prüfen diese Reihenfolge und Fehlerfälle. `tools/renegade/check_save_blocks.py` prüft die CRC-16/CCITT der gefundenen Speicherblöcke. Der Ausgangsspielstand, der erneut gespeicherte Spielstand und die Ausgaben beider ROMs enthalten jeweils 3/3 gültige gefundene Blockprüfsummen. Dies belegt die geprüften Blöcke und keine vollständige Kompatibilität aller Spielstände.

Die ROM wurde in diesem Schritt nicht geändert. Die Gesamtgleichheit und der Fortschritt des vollständigen Spielverlaufs sind weiterhin offen. Die Eingaben für den See-Vergleich liegen in `tools/renegade/lake_verity_inputs.json`. Der verwendete lokale Spielstand hat SHA-256 `f85c31c7930b096ed70b08da6e6f54115ef607801b937241f10f014b69db8346` und wird nicht eingecheckt.

## Rückweg vom Verity-See und feste Emulatorzeit (2026-12-15)

`tools/renegade/make_lake_return_inputs.py` erzeugt die Eingaben für einen durchgehenden Lauf bis zum Rückweg auf Route 201. Mit `--option melonds_start_time_mode=absolute --option melonds_threaded_renderer=disabled` ergaben zwei Läufe derselben Build-ROM 13/13 identische Vollbilder und 13/13 gleiche beobachtete Kartenpositionen. Die lokale Startdatei ist im vorherigen Abschnitt über ihren SHA-256 dokumentiert.

Beim Vergleich mit der Referenz erreichten beide Versionen die See-Handlung und kehrten zum Seeufer zurück. Auf Route 201 traten bei identischen Eingaben unterschiedliche wilde Begegnungen auf. Die Ursache der unterschiedlichen Zufallspfade ist offen. Der Lauf bestätigt daher keine durchgehend gleiche Spielsimulation. Mit laufender Uhr wurden zuvor 7/9 obere Bildschirme sowie 4/4 spätere Textbereiche exakt verglichen. Die ROM blieb unverändert.

## Begegnungsroutinen im Engine-Audit (2026-12-15)

Sechs vollständige Thumb-Routinen für die Auslösung und Erzeugung wilder Begegnungen stimmen mit der Referenz nach Normalisierung relativer Aufrufadressen überein. Dazu gehören die Prüfung der Begegnungsrate, die Auswahlroutine und die Initialisierung der Feldparameter. Der Engine-Audit besteht **24/24 ausgewählte Kontrollen (100 %)**. Die Ziele der normalisierten Aufrufe sind noch nicht verifiziert. Die unterschiedlichen Zufallsbegegnungen im Laufzeittest bleiben deshalb offen. Der ROM-Build ist unverändert. Bericht `.toolchain/tmp/engine-encounters.json`.

## Direkte Aufrufe der Begegnungsroutinen (2026-12-15)

Der Audit dekodiert Thumb-BL/BLX-Ziele und prüft zusätzlich die direkten Aufrufe zwischen den sechs bereits zugeordneten Begegnungsroutinen. Die drei gefundenen Zielzuordnungen stimmen überein. **25/25 ausgewählte Kontrollen (100 %)** bestehen, ebenso 10/10 Werkzeugtests. Weitere externe Aufrufziele bleiben ungeprüft. Der ROM-Build blieb unverändert. Bericht `.toolchain/tmp/engine-encounter-call-edges.json`.

## Zufallsstart und Laufzeitbeobachtung (2026-12-15)

Die Initialisierung des Zufallszustands stimmt in 68/68 Byte nach Normalisierung relativer Aufrufe und der um 0x200 verschobenen Systemdatenadresse überein. Der Engine-Audit besteht **26/26 ausgewählte Kontrollen (100 %)**. Beim Start mit fester Emulatorzeit war der beobachtete LCRNG-Zustand in Frame 4800 gleich. In Frame 5200 betrug er im Build `0x1c001351` und in der Referenz `0x1c00134d`. Die native Initialisierung bezieht den VBlank-Zähler ein. Die beobachtete Differenz ist damit vereinbar, ihre genaue Ursache wurde noch nicht nachgewiesen. Die unterschiedlichen späteren wilden Begegnungen bleiben ungeklärt. Der ROM-Build ist unverändert. Bericht `.toolchain/tmp/engine-rng-init.json`.

## Kontrollierter Zufallszustand im Verity-Test (2026-12-15)

Der Libretro-Runner unterstützt mit `--write-memory FRAME:ADRESSE:WERT` gezielte diagnostische 32-Bit-Schreibzugriffe in den emulierten Hauptspeicher. Die Zugriffe werden in `run.json` protokolliert. Der Frame ist nullbasiert. Die ROM-Datei wird dabei nicht verändert.

Im Verity-Vergleich wurde vor Frame 6500 in beiden Versionen der LCRNG-Zustand auf `0x12345678` gesetzt. Die für diese ROMs ermittelten Adressen sind `0x021bf914` im Build und `0x021bfb14` in der Referenz. Danach stimmten **13/13 beobachtete Zufallszustände (100 %)** überein. **10/14 Vollbilder (71,43 %)** und **13/14 Textbereiche (92,86 %)** stimmten im selben Versuch überein. Die verbleibenden Bildabweichungen sind offen. Die ursprüngliche Abweichung im spontanen Zufallsstart bleibt ungeklärt. Dieser Versuch verändert den emulierten Zustand und belegt keine allgemeine Gleichheit unkontrollierter Spielverläufe.

Für die Wiederholung erzeugt `python3 tools/renegade/make_lake_return_inputs.py` die Eingabedatei. Verwendet wurden der lokal dokumentierte See-Spielstand, melonDS mit `melonds_start_time_mode=absolute` und `melonds_threaded_renderer=disabled` sowie die Snapshots 6500,6501,7000,12000,18000,18800,19400,20200,20800,21128,21200,22000,23000,24500. Der Spielstand ist nicht im Repository enthalten. Der ROM-Build blieb unverändert.

## Sandgem-Labor und Rückkehr nach Zweiblatt (2026-12-15)

Ein manuell gesteuerter melonDS-Lauf des Builds erreichte nach dem Verity-See Sandgem, das Labor und Zweiblatt. Die Szenen zeigten die Übergabe von Poké-Radar und Schutz sowie den Eintrag des Journals durch die Mutter. Nach dem Gespräch wurde in Zweiblatt gespeichert. Dies ist ein Lauf des Builds mit zwischenzeitlichen Emulatorzuständen, kein vollständiger Durchlauf der Referenz.

Der in Zweiblatt erstellte Build-Spielstand wurde in der Referenz geladen. Anschließend wurde in der Referenz erneut gespeichert und dieser Spielstand im Build geladen. Die gefundenen drei Blockprüfsummen waren in beiden Dateien gültig. Beide Richtungen zeigten im National-Pokédex 5 gesehene und 1 erhaltenes Pokémon. Im Vergleich der Referenz mit dem Build nach dem Rückladen waren 3/3 ausgewählte spätere Vollbilder identisch. Die beiden früheren Ladeaufnahmen unterschieden sich teilweise. Weitere Pokédex-Seiten, PC-Inhalte und spätere Storyflags wurden hier nicht geprüft.

Die Eingaben stehen in `tools/renegade/twinleaf_load_dex_inputs.json` und `tools/renegade/twinleaf_target_resave_inputs.json`. Build-Spielstand SHA-256 `f63bf8afdcf10743edb740c64c2409c19ab4c2d745188fcc626f66e18a07fbb6`, Referenz-Neuspeicherung SHA-256 `53cc05e595e931364fc11429b3093604ec6b74eb2d634bf5d04e2d1a570529dc`. Die Dateien bleiben lokal. Die ROM wurde nicht verändert.

## Trainer-Annäherung und gemeinsamer Skriptindex (2026-12-15)

Beim Test auf Route 202 fiel ein möglicher Stillstand beim Betreten einer Trainer-Sichtlinie auf. Der anschließende Binärvergleich zeigte einen falschen Skriptindex in der gebauten Annäherungsroutine. Durch die zusätzlichen Trainer war `MAX_TRAINERS` auf 1066 gestiegen. Die gemeinsame Skripttabelle enthält weiterhin 928 Trainer-Einträge und danach das Annäherungsskript. Die Referenz verwendet dafür die Skript-ID 3928.

`FIELD_TRAINER_SCRIPT_COUNT` hält die Grenze für Skriptgenerator, Einzel- und Doppeltrainer sowie die entsprechende Gym-Routine zusammen. Die drei Aufrufstellen verwenden nun den Index 928. Die gebaute ARM9-Routine stimmt an dieser Stelle nach Normalisierung relativer Aufrufadressen mit der Referenz überein.

Der neue Build hat SHA-1 `53c24ed14b6aa2d4d5661d0b1bded74584ac059d`. Der Engine-Audit besteht **50/50 ausgewählte Kontrollen (100 %)**. Er umfasst 22 zusätzliche Kontrollen für Trainer-Erkennung, Annäherungszustände und deren Sprungtabelle. Die Aufrufziele wurden nur für Aufrufe zwischen den erfassten Routinen geprüft. Der erneute NARC-Audit bestätigt **53.269/53.269 gültige Zielmember (100 %)** in 214 Archiven. 32 ungültige Zielindizes bleiben ausgeschlossen. 13/13 Python-Tests bestehen.

Ein erneuter Emulatorlauf erreichte den Rivalenkampf und spielte ihn bis zur Rückkehr ins Feld. Die gezielte Wiederholung der ursprünglichen Trainer-Sichtlinie blieb bei einem weiteren Stillstand uneindeutig. Die Korrektur des falschen Index ist statisch belegt. Ein erfolgreicher Lauf durch diese konkrete Trainerbegegnung und die Ursache aller beobachteten Stillstände stehen noch aus.

## Trainer-Besiegt-Flags nach Trainer-ID (2026-12-15)

Der ARM9-Vergleich der Referenz zeigt für Prüfen, Setzen und Löschen jeweils die Addition von `0x550` zur Trainer-ID. Die bisherige eigene Zuordnung zusätzlicher Trainer zu einer lückenlosen Liste benannter Story-Flags wich davon ab. `TrainerID_GetDefeatedFlag` verwendet nun für gültige IDs 0 bis 1065 die Referenzformel. Ungültige IDs werden abgefangen. Explizite `SetFlag`- und `CheckFlag`-Aufrufe in Story-Skripten bleiben unverändert, auch wenn ihre symbolischen Namen Trainer enthalten.

Der neue Build hat SHA-1 `e05812fceb2aa57a10454cbd7670fc2158b7f67e`. **51/51 ausgewählte Engine-Kontrollen (100 %)** und **53.269/53.269 gültige NARC-Zielmember (100 %)** bestehen. 32 ungültige Zielindizes sind ausgeschlossen. Die Referenzroutine prüft keine obere ID-Grenze. Der Build weist ungültige IDs ab. Ein Laufzeittest aller zusätzlichen Trainer-Flags steht aus.

Spielstände aus früheren Builds können für über die alte Zuordnung gesetzte zusätzliche Trainer-Flags abweichen. Eine automatische Migration wurde wegen der möglichen Überschneidung mit expliziten Story-Flags nicht eingeführt. Für diese alten Spielstände ist eine gesonderte Prüfung erforderlich.

Der Build mit der korrigierten Trainer-Flag-Berechnung wurde zusätzlich in melonDS gestartet. Ein zuvor in Zweiblatt erstellter Spielstand ließ sich laden und zeigte das Haus in Zweiblatt. 3/3 gefundene Blockprüfsummen waren gültig. Die zusätzlichen Trainer-Flags wurden dabei nicht im Spiel ausgelöst.

## Gehorsam und Ordenzahl im Engine-Audit (2026-12-15)

Die Referenz prüft vor der Erfolgsrückgabe die von `TrainerInfo_BadgeCount` ermittelte Ordenzahl auf einen negativen Wert. Die Routine zählt die gesetzten Bits eines Bytes und liefert damit 0 bis 8. Der Audit prüft jetzt den direkten Aufruf, die anschließende Verzweigung und alle 26 Byte der Zählroutine. Der Build gibt in der rekonstruierten Gehorsamsroutine ebenfalls Erfolg zurück.

**51/51 ausgewählte Engine-Kontrollen (100 %)** und **13/13 Werkzeugtests** bestehen. Die ROM bleibt bei SHA-1 `e05812fceb2aa57a10454cbd7670fc2158b7f67e`. Diese Prüfung deckt den statischen Gehorsamspfad ab. Ein Kampf mit einem getauschten Pokémon wurde hier nicht ausgeführt. Eine Gesamtumsetzungsquote lässt sich daraus nicht ableiten.

## Inhalt der Spielstände in beide Richtungen (2026-12-15)

`tools/renegade/compare_save_contents.py` liest gültige US-Platinum-Speicherblöcke und wählt die neueren Kopien aus. Es entschlüsselt die Team- und PC-Pokémon, prüft deren Prüfsummen und vergleicht die entschlüsselten Daten. Dazu kommen Beuteltaschen, registrierter Gegenstand, Variablen und Flags.

Beim zuvor in Zweiblatt ausgeführten Hin- und Rückladen stimmen jeweils **6/6 geprüfte Kategorien (100 %)** überein. Das Team enthält ein Chelast und der Beutel fünf Einträge. Alle 540 PC-Plätze waren leer. Die Belegung wurde zusätzlich mit synthetischen Testdaten geprüft. Die Prüfung umfasst keine Pokédex-Daten, Boxnamen, Spielereinstellungen oder Spielerposition. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote ist weiterhin nicht bestimmbar.

Aufruf mit zwei lokalen Rohspielständen

`python3 tools/renegade/compare_save_contents.py erster.sav zweiter.sav`

**17/17 Werkzeugtests** bestehen. Die verwendeten Spielstände bleiben außerhalb von Git.

## Trainer, Position und Pokédex im Spielstandvergleich (2026-12-15)

Der Spielstandvergleich prüft nun zusätzlich Trainerinformationen mit Optionen und Münzen, die gespeicherte Spielerposition und die vollständigen Pokédex-Daten. Die Ausgabe nennt auch die gesehenen und gefangenen Arten. Nicht verwendete Bits oberhalb von 493 werden bei den Artenlisten ignoriert. Der vollständige Pokédex-Datenbereich wird weiterhin per SHA-256 verglichen.

Bei den Zweiblatt-Spielständen stimmen in beiden Richtungen **9/9 geprüfte Kategorien (100 %)** überein. Der Pokédex enthält 5 gesehene und 1 gefangene Art. Die Position lautet Karten-ID 414, x 7, z 9. Die 540 PC-Plätze sind in diesen Spielständen leer. Weitere Spielstände mit belegten Boxen und späterem Storyfortschritt bleiben zu prüfen. Die ROM blieb unverändert und die Gesamtumsetzungsquote bleibt offen.

## Spielstand mit belegtem PC-Platz (2026-12-15)

`make_box_save_fixture.py` erstellt eine lokale Testkopie eines Spielstands und kopiert ein Team-Pokémon in einen freien PC-Platz. Die Prüfsumme des betroffenen Speicherblocks wird neu berechnet. Die Quelldatei bleibt unverändert. Die Ausgabe darf noch nicht existieren.

Für den Test wurde Chelast aus dem Zweiblatt-Team zusätzlich auf Platz 1 in Box 1 abgelegt. Die Referenz lud die Testkopie und speicherte erneut. Anschließend lud der Build diesen Spielstand und speicherte ebenfalls. Die Zähler des normalen Speicherblocks stiegen jeweils. In beiden Schritten stimmen **9/9 geprüfte Kategorien (100 %)** einschließlich des belegten PC-Platzes überein. Der Zähler des Boxblocks blieb unverändert. Das erneute Schreiben des Boxblocks und die Anzeige des Pokémon im PC wurden nicht geprüft.

Die Testkopie und Emulatorausgaben bleiben lokal unter `.toolchain/tmp`. Die ROM blieb unverändert. Die Gesamtumsetzungsquote ist weiterhin offen.

## GTS-Anzeige und Aufrufziele (2026-12-15)

Der Engine-Audit vergleicht nun die vollständige Routine zur Anzeige der Suchanforderungen im GTS. Alle 112 Byte stimmen nach Normalisierung der relativen Aufrufadressen überein. Zusätzlich werden alle fünf direkten Aufrufziele gegen die zugeordneten Symbole geprüft. Der Engine-Audit besteht **53/53 ausgewählte Kontrollen (100 %)**. **18/18 Werkzeugtests** bestehen.

Die ROM blieb unverändert. Ein GTS-Lauf mit einer Online-Suche wurde nicht ausgeführt. Die Gesamtumsetzungsquote bleibt offen.

## Evoli-Argumente in der Professor-Einleitung (2026-12-15)

Der Audit prüft jetzt die Übergabe der Art-ID 133 an den jeweiligen Sprite- und Ruf-Aufruf. In der Referenz wird die ID über PC-relative ARM- und Thumb-Ladevorgänge gelesen. Der Build lädt sie als unmittelbaren Wert in dasselbe Argumentregister. Beide Stellen enthalten danach einen direkten Aufruf.

**55/55 ausgewählte Engine-Kontrollen (100 %)** und **19/19 Werkzeugtests** bestehen. Die ROM blieb unverändert. Die vollständige Einleitung mit allen Animationen wurde in diesem Schritt nicht erneut ausgeführt. Eine Gesamtumsetzungsquote bleibt offen.

## Youngster Logan auf Route 202 (2026-12-15)

Ein gezielter melonDS-Test erreichte die Sichtlinie von Youngster Logan auf Route 202. Der Trainer erkannte den Spieler, ging auf ihn zu und startete den Kampf. Mit einem vorbereiteten Level-30-Chelast wurde der Kampf in Build und Referenz gewonnen. Nach der Rückkehr ins Feld wurde in beiden Versionen gespeichert.

Beide Spielstände enthalten das gesetzte Besiegt-Flag 1362 für Trainer-ID 2. Die Position lautet Route 202, x 185, z 809. Chelast hat in beiden Spielständen 22.077 Erfahrungspunkte. **9/9 geprüfte Spielstand-Kategorien (100 %)** stimmen überein.

Die Testkopie wurde über den Sonderziel-Ladepfad erstellt, damit das Spiel die Kartenobjekte regulär erzeugt. Das Level wurde für diesen Test erhöht. Der Test belegt den Ablauf mit diesem vorbereiteten Spielstand. Ein natürlicher Durchlauf ab Spielbeginn und alle anderen Trainer bleiben offen.

`make_trainer_test_fixture.py` erzeugt die Testkopie und die Eingaben. Beispiel mit einem lokalen US-Platinum-Spielstand mit Chelast und Absorber an erster Teamposition

`python3 tools/renegade/make_trainer_test_fixture.py quelle.sav test.sav inputs.json --save-inputs`

Die Ausgabedateien dürfen noch nicht existieren. Die Eingaben wurden mit der Echtzeituhr und dem Standard-Renderer von melonDS DS ausgeführt. Die Testkopie und die Emulatorausgaben bleiben lokal. Die ROM blieb unverändert. Die Gesamtumsetzungsquote bleibt offen.

## Jubilife-Erstankunft und Looker (2026-12-15)

Der vorbereitete Spielstand nach Youngster Logan wurde in Build und Referenz geladen. Mit einem Schutz- und Eingabeablauf erreichten beide die Jubilife-Erstankunft, spielten die Dawn-/Looker-Szene ab und speicherten in Jubilife. Die beobachteten Szenen und die gespeicherte Position stimmen überein.

Der Spielstandvergleich meldet **8/9 vollständig identische Kategorien (88,89 %)**. Die verbleibende Kategorie ist das Team. Bei Chelast unterscheidet sich im entschlüsselten Datensatz nur die Freundschaft (Build 82, Referenz 81). Die Laufzeitursache dieses Unterschieds wurde nicht nachgewiesen. Die Laufbewegungen und der Echtzeitbetrieb können die Zufallsfolge beeinflussen.

`make_jubilife_inputs.py neue-eingaben.json` erzeugt die Eingaben für `run_libretro.py` ab dem gespeicherten Zustand nach dem Trainerkampf. Der Ablauf verwendet eine vorbereitete Testkopie mit erhöhtem Chelast-Level und ist kein natürlicher Spieldurchlauf. Die ROM blieb unverändert. Die Gesamtumsetzungsquote bleibt offen.

## Jubilife-Spielstand erneut geladen (2026-12-15)

Der in der Referenz gespeicherte Jubilife-Spielstand wurde in beiden ROMs geladen und ohne Laufbewegung erneut gespeichert. Die aktive normale Speicherkopie wechselte in beiden Versionen von Blockzähler 7 auf 8. **9/9 geprüfte Kategorien (100 %)** stimmen überein. Damit ist das Laden dieses Referenz-Spielstands im Build geprüft. Die zuvor beobachtete Freundschaftsdifferenz bleibt ungeklärt.

Die Eingaben lassen sich mit `python3 tools/renegade/make_jubilife_inputs.py neue-eingaben.json --resave` erzeugen. Die Zieldatei darf noch nicht existieren. Die ROM blieb unverändert. Die Gesamtumsetzungsquote bleibt offen.

## Erste Arena: Roark und Kohle-Orden (2026-12-15)

Mit einem vorbereiteten Spielstand wurde Roarks Kampf in der Erzählung beider ROMs gewonnen. Chelast wurde für diesen Test auf Level 60 gesetzt und Absorber an die erste Attackenposition verschoben. Der Spieler startet unmittelbar vor Roark in der Arena. Ein natürlicher Weg durch die Arena wurde nicht geprüft.

Nach dem Kampf und der Vergabe von TM76 wurde in beiden Versionen gespeichert. Beide Spielstände enthalten den Kohle-Orden, 99 Exemplare von TM76 und das Flag für die TM-Vergabe. **9/9 geprüfte Spielstand-Kategorien (100 %)** stimmen überein. Das prüft diesen Kampf und seine unmittelbaren Belohnungen. Die übrigen sieben Arenen und alternative Kampfverläufe bleiben offen.

`python3 tools/renegade/make_roark_test_fixture.py quelle.sav test.sav eingaben.json` erzeugt die lokale Testkopie und die Eingaben. Die Ausgabedateien dürfen noch nicht existieren. Benötigt wird ein Spielstand mit Chelast und Absorber an erster Teamposition. Die ROM blieb unverändert. Die Gesamtumsetzungsquote bleibt offen.

## Acht Arenaleiter und ihre Belohnungen (2026-12-15)

Die Kämpfe gegen Roark, Gardenia, Fantina, Maylene, Crasher Wake, Byron, Candice und Volkner wurden in Build und Referenz jeweils aus einem vorbereiteten Spielstand gespielt. **8/8 Arenaleiter-Kämpfe (100 %)** erreichten den Sieg. Für jeden Kampf stimmen **9/9 geprüfte Spielstand-Kategorien (100 %)** überein. Orden, Vergabe-Flag und Belohnungsmenge wurden zusätzlich einzeln geprüft.

Roark vergab 99× TM76. Gardenia vergab 99× TM86, Fantina 99× TM30, Maylene 99× TM60, Wake 1× VM07, Byron 99× TM91, Candice 99× TM72 und Volkner 99× TM57. Die Namen der Vergabe-Flags folgen teilweise den ursprünglichen Platinum-Bezeichnungen.

Die Testkopien beginnen vor dem jeweiligen Arenaleiter. Roarks Chelast war auf Level 60. Für die übrigen sieben Kämpfe wurde Chelast auf Level 100 gesetzt und mit künstlich erhöhten Statuswerten, der Attacke Knirscher und der Fähigkeit Magmapanzer ausgestattet. Bei Maylene und Wake wurden die Story-Versteckflags für den Test gelöscht. Bei Byron wurde der anfängliche Zustand der Plattformen aus `PersistedMapFeatures_InitForCanalaveGym` gesetzt und die rote Plattform im Spiel benutzt. Diese Tests belegen die Kampf- und Belohnungspfade. Natürliches Erreichen, Rätsel, Trainer und sämtliche alternativen Kampfverläufe bleiben gesondert zu prüfen.

`python3 tools/renegade/make_gym_test_fixture.py LEADER quelle.sav test.sav eingaben.json` erzeugt eine lokale Testkopie für die sieben weiteren Leiter. `LEADER` ist einer der englischen Namen in Kleinschreibung. `python3 tools/renegade/verify_gym_saves.py LEADER build.sav referenz.sav` prüft die gespeicherten Belohnungen und alle neun Kategorien. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote ist weiterhin nicht belastbar.

## Pokémon League und Cynthia (2026-12-15)

Die Einzelkämpfe gegen Aaron, Bertha, Flint, Lucian und Cynthia wurden in beiden ROMs mit vorbereiteten Spielständen gewonnen. **5/5 geprüfte Siege (100 %)** setzten jeweils das entsprechende Besiegt-Flag. Für Aaron, Bertha, Flint und Lucian stimmen **9/9 Spielstand-Kategorien** überein.

Bei Cynthia stimmen **7/9 Kategorien (77,78 %)** vollständig überein. Alle Flags stimmen überein. Im Team hat die Testattacke im Build 91 AP und in der Referenz 89 AP. Die Variable `VAR_TOTAL_TURNS_LAST_BATTLE` (Index 77) enthält 7 im Build und 9 in der Referenz. Sie wird aus der Kampfrundenzahl plus eins gebildet. Die Ursache der unterschiedlichen Kampfdauer ist offen. Beide Versionen erreichten die Hall-of-Fame-/Abspann-Sequenz.

Die Testkopien verwenden ein künstlich verstärktes Chelast und erhöhte AP. Sie starten in den jeweiligen Räumen und prüfen einzelne Kämpfe. Ein durchgehender Ligadurchlauf, natürliche Teamzusammenstellungen und die Rückkehr nach dem Abspann wurden hier nicht geprüft.

`python3 tools/renegade/make_league_test_fixture.py LEADER quelle.sav test.sav eingaben.json` erzeugt die Testkopie. `python3 tools/renegade/verify_league_saves.py LEADER build.sav referenz.sav` prüft die Siegflags und listet abweichende Kategorien auf. Die ROM blieb unverändert. Die Gesamtumsetzungsquote bleibt offen.


## Ho-Oh am verlorenen Turm (2026-12-15)

Mit vorbereiteten Spielständen wurde das Portal im fünften Stock des verlorenen Turms in beiden ROMs geprüft. Ohne Rainbow Wing startete kein Kampf. Mit Rainbow Wing startete Ho-Oh auf Level 70. Nach einem K. o. blieb das Portal für einen weiteren Versuch vorhanden. Beim Fang mit dem Meisterball verschwand es in beiden Versionen. Das Rainbow Wing blieb im Beutel und Ho-Oh wurde im Team und im Pokédex gespeichert.

Nach dem Fang stimmen **9/9 geprüfte Spielstand-Kategorien (100 %)** überein. Die Tests verwenden künstlich erhöhte Statuswerte und einen vorbereiteten Standort. Der natürliche Weg zum Portal und alle weiteren Voraussetzungen wurden in diesem Lauf nicht vollständig durchgespielt.

`python3 tools/renegade/make_hooh_test_fixture.py quelle.sav test.sav eingaben.json --capture` erzeugt die lokale Testkopie und die Eingaben für den Fang. Ohne `--capture` wird der Ablauf für den Nichtfang-Test erzeugt. `--without-wing` erstellt eine Kopie ohne Rainbow Wing. `python3 tools/renegade/verify_hooh_saves.py build.sav referenz.sav` prüft die gespeicherten Fangfolgen und vergleicht die Kategorien. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote ist weiterhin nicht belastbar.


## Feen-Typwirkung gegen Garchomp (2026-12-15)

Dazzling Gleam (Attacken-ID 295) wurde in einem vorbereiteten Cynthia-Kampf gegen Garchomp eingesetzt. In **2/2 Läufen (100 %)** zeigten Build und Referenz nach dem Treffer „It's super effective!“ an. Die Textanzeige und Garchomps sinkende KP wurden anhand von Emulatorbildern geprüft. Die Kämpfe liefen zu unterschiedlichen Zeitpunkten durch. Die gespeicherten Kategorien stimmen in diesem Versuch in 7/9 Fällen überein. Die Abweichungen liegen im Team und im Rundenzähler.

Der Test verwendet ein künstlich verstärktes Chelast mit Dazzling Gleam und erhöhten AP. Die übrigen Feen-Typkombinationen wurden hier nicht im Kampf geprüft. Die statische Typentabelle wurde gesondert mit 330/330 identischen Einträgen gegen die Referenz geprüft.

`python3 tools/renegade/make_league_test_fixture.py cynthia quelle.sav test.sav eingaben.json --move 295` erzeugt die Testkopie für diesen Versuch. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote bleibt offen.


## Levelentwicklung von Chelast (2026-12-15)

Chelast wurde im vorbereiteten Kampf gegen Youngster Logan von Level 17 auf 18 gebracht und entwickelte sich in beiden ROMs zu Chelcarain. Der Fangregistereintrag für beide Arten ist im gespeicherten Spielstand vorhanden. **2/2 Entwicklungsabläufe (100 %)** und **9/9 Spielstand-Kategorien (100 %)** stimmen für diesen Test überein.

Die Testkopie setzt die Erfahrung auf einen Punkt unter Level 18 und verwendet Surfer mit erhöhten AP. Der Test prüft die gewöhnliche Levelentwicklung nach einem Trainerkampf. Andere Entwicklungsmethoden und abgebrochene Entwicklungen bleiben gesondert zu prüfen.

`python3 tools/renegade/make_trainer_test_fixture.py quelle.sav test.sav eingaben.json --evolve` erzeugt die Testkopie und Eingaben. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote bleibt offen.


## Spielstandwechsel nach der Entwicklung und erneuter ROM-Audit (2026-12-15)

Der Spielstand nach Chelasts Entwicklung wurde in beide Richtungen übertragen. Der Build lud den Referenz-Spielstand und die Referenz den Build-Spielstand. Beide speicherten erneut. Der Blockzähler stieg jeweils von 6 auf 7 und die Prüfsummen waren gültig. In jeder Richtung blieben **9/9 geprüfte Kategorien (100 %)** einschließlich Chelcarain erhalten.

Ein erneuter Vergleich des gebauten ROMs mit der Referenz ergab **53.269/53.269 gültige NARC-Member (100 %)** in 214 Archiven. 32 ungültige Zieleinträge sind ausgeschlossen. Unter den durch den Zielpatch geänderten gültigen Membern stimmen **6.492/6.492** überein. Alle **215/215** geprüften geänderten Script-Member sind byteidentisch.

Beide ROMs haben 461 benannte NitroFS-Dateien. Der Rohvergleich meldet 16 geänderte Pfade und 132 geänderte FAT-Einträge. ARM7 stimmt überein, ARM9 und die Overlay-Gesamttabelle unterscheiden sich. Der vollständige ROM-Vergleich ist weiterhin offen. Build-SHA-1 ist `e05812fceb2aa57a10454cbd7670fc2158b7f67e`. Eine Gesamtumsetzungsquote lässt sich aus diesen Prüfungen nicht ableiten.


## Inventar der ARM9-Änderungen (2026-12-15)

Der direkte Vergleich des ARM9-Bereichs der sauberen US-ROM mit der Referenz findet 266 geänderte Byte. Bei einem Abstand von höchstens sieben unveränderten Byte werden sie zu 94 Gruppen zusammengefasst. **94/94 Gruppen (100 %)** wurden Quellsymbolen zugeordnet.

66 Gruppen liegen in den Kartenheadern, 20 in der Icon-Palettentabelle, drei in der TM-/VM-Tabelle, zwei in den Spielhallenpreisen und je eine in zwei Ladenbeständen. Die sechs vollständigen Datensymbole stimmen byteweise mit der Referenz überein. Eine Gruppe betrifft `Pokemon_IsPersonalityShiny`. Die Shiny-Schwelle wird im Engine-Audit gesondert geprüft.

Die Zuordnung außerhalb der Kartenheader nutzt eindeutige unveränderte Bytefolgen und prüft bei Datensymbolen den vollständigen Inhalt. Die Zuordnung ist ein Diagnoseverfahren für die Änderungen von sauberer ROM zu Referenz. Sie beweist keine vollständige Gleichheit aller ARM9-Routinen oder Overlays.

Das Werkzeug `tools/renegade/audit_arm9_patch_inventory.py` erzeugt das Inventar. Der aktuelle Engine-Audit besteht **55/55 ausgewählte Kontrollen (100 %)**. Die vollständige ROM bleibt verschieden. Der Rohvergleich der 16 unterschiedlichen NitroFS-Dateien zeigt ausschließlich NARC-Container mit identischen gültigen Zielmembern. Bei 32 ungültigen Zieleinträgen sind im Build zusätzliche gültige Einträge vorhanden. Ihre Referenzinhalte sind nicht zuverlässig bestimmbar.


## Abbruch der Levelentwicklung (2026-12-15)

Im vorbereiteten Logan-Kampf wurde die Entwicklung von Chelast mit der B-Taste abgebrochen. In **2/2 Läufen (100 %)** blieb Chelast auf Level 18. Der Pokédex erhielt keinen Chelcarain-Eintrag. **9/9 Spielstand-Kategorien (100 %)** stimmen zwischen Build und Referenz überein.

`python3 tools/renegade/make_trainer_test_fixture.py quelle.sav test.sav eingaben.json --cancel-evolution` erzeugt die Testkopie und die Eingaben. Die ROM blieb unverändert. Andere Entwicklungsmethoden bleiben gesondert zu prüfen.


## Entwicklung mit Feuerstein (2026-12-15)

Eevee wurde in beiden ROMs mit einem Feuerstein zu Flamara entwickelt. Der Stein wurde verbraucht und Flamara im Pokédex registriert. Nach dem Speichern stimmen **9/9 geprüfte Spielstand-Kategorien (100 %)** überein. Beide Speichervorgänge erhöhten den Blockzähler von 6 auf 7.

Die Testkopie setzt Eevee auf die erste Teamposition und fügt einen Feuerstein hinzu. Der Ablauf prüft die Anwendung aus dem Beutel. Weitere Entwicklungssteine und andere Methoden bleiben gesondert zu prüfen.

`python3 tools/renegade/make_stone_evolution_fixture.py quelle.sav test.sav eingaben.json` erzeugt die lokale Testkopie und Eingaben. `python3 tools/renegade/verify_stone_evolution_saves.py test.sav build.sav referenz.sav` prüft die gespeicherten Ergebnisse. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote ist weiterhin nicht belastbar.


## Kampftypentabelle und Zeiger im kompilierten Code (2026-12-15)

Der Engine-Audit vergleicht die vollständigen 330 Einträge der gebauten Kampftypentabelle direkt mit den 990 Byte am Ende des Referenz-Overlays 21. Alle Einträge stimmen überein. Im Build liegt die Tabelle im Battle-Overlay 16. Die zehn ausgerichteten Tabellenzeiger im Referenz-Battle-Overlay und im Build haben dieselbe Folge von Spaltenversätzen. Vier zeigen auf Spalte 0, drei auf Spalte 1 und drei auf Spalte 2.

Der Audit besteht **58/58 ausgewählte Kontrollen (100 %)**. Die Zeigerprüfung erfasst die gefundenen Literalwerte. Sie prüft keine vollständige Zuordnung aller aufrufenden Routinen. **37/37 Werkzeugtests** bestehen. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote ist weiterhin nicht belastbar.


## Getrennte Ninja-Zustände beim Kartenbau (2026-12-15)

Der Karten-Unterbuild verwendet ein eigenes Ninja-Zustandsverzeichnis für Protokoll und Sperre. Dadurch können Ninja 1.13 und spätere Versionen den Unterbuild innerhalb des Hauptbuilds ausführen. Die Ausgabepfade bleiben unverändert. Ein Integrationstest prüft verschachtelte Aufrufe mit einem Pfad, der Leerzeichen enthält.

Der inkrementelle ROM-Build lief erfolgreich und erzeugte erneut SHA-1 `e05812fceb2aa57a10454cbd7670fc2158b7f67e`. **38/38 Werkzeugtests (100 %)** bestehen mit Ninja 1.13. Die Prüfung eines vollständigen Neuaufbaus aus einem frischen Checkout läuft gesondert.


## Erfolgreicher Neuaufbau aus frischem Checkout (2026-12-15)

Ein frischer lokaler Git-Clone von `a74906df925584c1d25907267029ea151df04ac6` wurde mit den dokumentierten Metroskrew-, QEMU- und Host-Werkzeugen gebaut. Die externen Meson-Abhängigkeiten wurden lokal bereitgestellt. Nach der Quelldateigenerierung und Meson-Konfiguration lief der vollständige Ninja-1.13.2-Build einschließlich Karten-Unterbuild erfolgreich durch.

**2/2 geprüfte Builds (100 %)** erzeugten byteidentische ROMs mit SHA-1 `e05812fceb2aa57a10454cbd7670fc2158b7f67e`. Ein direkter Bytevergleich bestätigt die Gleichheit. Der Engine-Audit des frischen Builds besteht **58/58 Kontrollen (100 %)**. Die Referenz-ROM wird beim Build nicht angewendet. Die Gleichheit mit der Referenz-ROM und der gesamte Spielverlauf bleiben gesondert zu prüfen.


## Evoli mit Sonnen- und Mondstein (2026-12-15)

Evoli entwickelte sich mit dem Sonnenstein in beiden ROMs zu Psiana und mit dem Mondstein zu Nachtara. Beide Steine wurden jeweils verbraucht. Die entwickelten Arten wurden im Pokédex gespeichert. **2/2 zusätzliche Entwicklungswege (100 %)** bestanden. Für jeden Weg stimmen **9/9 Spielstand-Kategorien (100 %)** überein. Die Blockzähler stiegen von 5 auf 6.

Die Testkopien verwenden ein vorbereitetes Evoli und jeweils einen Stein. Zusammen mit dem Feuerstein sind drei der sieben in den Quelldaten definierten Evoli-Entwicklungswege im Spiel geprüft. Die übrigen vier Wege bleiben für eigene Laufzeittests offen.

Die lokalen Werkzeuge akzeptieren `--stone sun`, `--stone moon` und `--stone fire`. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote ist weiterhin nicht belastbar.


## Alle sieben Evoli-Entwicklungswege (2026-12-15)

Die weiteren Tests mit Donnerstein, Wasserstein, Blattstein und Eisstein ergaben in beiden ROMs jeweils die erwartete Entwicklung. Die verwendeten Steine wurden verbraucht und die entwickelten Arten im Pokédex registriert. **7/7 Evoli-Entwicklungswege (100 %)** sind damit im Spiel geprüft. Für jeden Weg stimmen **9/9 Spielstand-Kategorien (100 %)** überein.

Die Tests verwenden vorbereitete Spielstände. Der Eisstein nutzt intern die Item-ID `ITEM_CONTEST_PASS`. Die Optionen des Testwerkzeugs umfassen `fire`, `sun`, `moon`, `thunder`, `water`, `leaf` und `ice`. Andere Pokémon und Entwicklungsmethoden bleiben gesondert zu prüfen. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote ist weiterhin nicht belastbar.


## Geschlechtsabhängige Entwicklung mit Funkelstein (2026-12-15)

Weibliches Snorunt entwickelte sich zu Froslass und männliches Kirlia zu Galagladi. Bei männlichem Snorunt und weiblichem Kirlia blieb die Entwicklung aus und der Funkelstein im Beutel. Die erwarteten Ergebnisse stimmen in **4/4 Fällen (100 %)** zwischen Build und Referenz überein. Je Fall stimmen **9/9 Spielstand-Kategorien (100 %)** überein.

Die Tests verwenden vorbereitete Team-Pokémon mit gesetztem Persönlichkeitswert für das jeweilige Geschlecht. Der Stein wurde aus dem Beutel benutzt. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote ist weiterhin nicht belastbar.

`python3 tools/renegade/make_dawn_evolution_fixture.py quelle.sav test.sav eingaben.json snorunt female` erzeugt eine Testkopie. `python3 tools/renegade/verify_dawn_evolution_saves.py test.sav build.sav referenz.sav snorunt female` prüft das Ergebnis. Die Werkzeuge unterstützen auch `kirlia` sowie `male`.


## Freundschaftsschwelle bei Knospi (2026-12-15)

Knospi wurde im vorbereiteten Logan-Kampf von Level 17 auf 18 gebracht. Bei anfänglich 217 Freundschaft stieg der Wert auf 219 und Knospi blieb unverändert. Bei anfänglich 218 stieg der Wert auf 220 und Knospi entwickelte sich zu Roselia. Beide ROMs zeigten in **2/2 Fällen (100 %)** das erwartete Ergebnis. Je Fall stimmen **9/9 Spielstand-Kategorien (100 %)** überein.

Die Testkopien verwenden Knospi mit Surfer für den Kampf. Für andere Karten oder Freundschaftsboni kann der Zuwachs abweichen. Die ROM blieb unverändert. Eine Gesamtumsetzungsquote ist weiterhin nicht belastbar.

`python3 tools/renegade/make_friendship_evolution_fixture.py quelle.sav test.sav eingaben.json 218` erzeugt die Testkopie. `python3 tools/renegade/verify_friendship_evolution_saves.py test.sav build.sav referenz.sav` prüft die beiden getesteten Schwellenfälle.


## Zusammenfassung der aktuellen Messungen (2026-12-15)

Der aktuelle, maschinenlesbare Stand steht am Anfang von `RECONSTRUCTION_MANIFEST.json` unter `current_validation`. Ältere Prüfungen und Implementierungsbatches bleiben im Manifest als Verlauf erhalten. Frühere Typentabellen- und Engine-Erstprüfungen sind als historische Einträge gekennzeichnet.

Die Messung bestätigt **53.269/53.269 gültige NARC-Member (100 %)**, **6.492/6.492 geänderte gültige Member (100 %)**, **215/215 geänderte Script-Member (100 %)** und **58/58 ausgewählte Engine-Kontrollen (100 %)**. 32 ungültige Zieleinträge sind ausgeschlossen. Die Gesamtumsetzungsquote bleibt unbekannt. Die ROMs unterscheiden sich weiterhin in ARM9 und Overlays.

`tools/renegade/summarize_reconstruction.py` fasst die lokalen JSON-Berichte zusammen. Die Berichte müssen aus demselben Build stammen. Das Werkzeug berechnet die Prüfsumme der angegebenen ROM, prüft die Herkunft der einzelnen Berichte jedoch nicht automatisch.


## GTS-Overlay 94 und verschobene Adressen (2026-12-15)

Der Vergleich der sauberen ROM mit der Referenz zeigte im GTS-Overlay viele Rohbyte-Unterschiede. Der neue Audit ordnet die bekannten Änderungen nach Layoutverschiebung und Adresskodierung ein. Zwei entfernte Thumb-Halbwörter liegen bei der Levelanzeige und der Ausrichtung. Der Build verwendet dort bereits das aktuelle Fenster für den Text.

Von 47.488 Byte werden 38.046 als gleiche Halbwörter, 8.468 als passende oder verschobene Aufrufe, 964 als verschobene Wörter, 6 als verschobene Literal-Ladevorgänge und 4 als entfernte Halbwörter klassifiziert. **47.488/47.488 Byte (100 %)** sind damit im Layoutvergleich eingeordnet. Vier zusätzliche Ausrichtungsbyte am Ziel werden separat geprüft.

Das Werkzeug `tools/renegade/audit_gts_overlay_relocation.py` untersucht die bekannten Layoutpositionen dieser US-Referenz. Die Klassifikation arbeitet mit Byte- und Instruktionsmustern in gemischten Code- und Datenbereichen. Sie beweist keine vollständige semantische Gleichheit. Die eigentliche GTS-Anzeigeroutine und ihre fünf Aufrufziele werden im Engine-Audit gesondert geprüft. Die ROM blieb unverändert.


## Inventar der fünf geänderten Overlays (2026-12-15)

Der saubere US-Build und die Referenz unterscheiden sich bei **5/122 Overlay-Payloads**. Die übrigen 117 sind byteidentisch. Die fünf geänderten Payloads enthalten die Feen-Attackenpalette (11), Gehorsamsprüfung und Typentabellenzeiger (16), Pokédex-Typanimation und angehängte Typentabelle (21), Evoli in der Professor-Einleitung (73) sowie die GTS-Levelanzeige mit Layoutverschiebungen (94).

`tools/renegade/audit_changed_overlays.py` prüft die bekannten Änderungsregionen aller **5/5 geänderten Overlays (100 %)**. Für den Build prüft `verify_engine_reconstruction.py` weiterhin **58/58 ausgewählte Kontrollen (100 %)**. Die vollständige semantische Gleichheit aller Overlay-Routinen bleibt unbewiesen. **46/46 Werkzeugtests** bestehen. Die ROM blieb unverändert.

## Pokémon-Verfügbarkeit

Die statische Prüfung in `tools/renegade/audit_species_availability.py` findet für 493/493 Arten mögliche Erwerbswege. Einzelbelege stehen in `tools/renegade/species_availability.json`. Die Erreichbarkeit bedingter Wege und die Übereinstimmung der Fortschrittspunkte bleiben offen.

## Cynthia-Kampfverlauf

Die Laufzeitdiagnose vergleicht bei einem vorbereiteten Cynthia-Kampf die Runden und Zustände des Kampfgenerators. **89/90 Messwerte (98,89 %)** stimmen in der Reihenfolge überein. Ein Zwischenpaar passt zur gleichen Zufallsfolge und bleibt als mögliche Abtastabweichung eingeordnet. Die frühere AP-Differenz und vollständige Kampfähnlichkeit bleiben offen. Die Diagnose verändert die ROM nicht.

Im anschließenden Versuch mit fester Uhrzeit stimmen Cynthias gespeicherte Ergebnisse in **9/9 Kategorien (100 %)** und über die gesamte ausgegebene SRAM-Datei überein. Der Test verwendet eine vorbereitete Kampfsituation mit Ice Beam.

## Erreichbarkeit auf Kartenebene

Für **364/493 Arten (73,83 %)** wurde ein direkter Kartenpfad als Kandidat ermittelt. Für 122 Arten sind Entwicklung oder Zucht erforderlich, sieben Arten haben bedingte Fossilquellen. Die erzeugte Datei `tools/renegade/species_map_connectivity.json` enthält die Zuordnungen und bei Fossilien die Abbaugewichte. Storybedingungen, Gegenstände und begehbare Tiles bleiben gesondert zu prüfen.

Die Wiederbelebung wurde für **7/7 Fossilien (100 %)** in beiden ROMs mit vorbereiteten Spielständen geprüft. Die Bedingungen für den tatsächlichen Erwerb der Fossilien bleiben gesondert nachzuweisen.

## Geänderte ARM9-Bereiche vollständig zugeordnet

Der neue `verify_arm9_changed_data.py`-Abgleich vergleicht die vollständigen nativen Datensymbole für Kartenköpfe, Symbolpaletten, TM/HM-Attacken, Spielhallenpreise und beide Schleiede-Kaufhausbestände. Die sechs Tabellen umfassen **15.078/15.078 Byte (100 %)**. Sie decken 93 der 94 gruppierten Änderungen zwischen sauberer und Ziel-ARM9 ab.

Die letzte Gruppe ist die Shiny-Prüfung. Der vorhandene Thumb-Prüfer führt für Build und Referenz alle **65.536/65.536 XOR-Werte (100 %)** aus. Damit sind **94/94 bekannte ARM9-Änderungsgruppen (100 %)** zugeordnet. Die Gleichheit aller übrigen kompilierten ARM9-Routinen und aller Overlay-Verhaltensweisen ist weiterhin unbewiesen.

`verify_arm9_changed_data.py clean.nds referenz.nds build.nds build/main.nef` erzeugt den Bericht. Die lokale Toolchain stellt `arm-none-eabi-nm` bereit. Die Spiel-ROM blieb unverändert. **90/90 Werkzeugtests (100 %)** bestehen.


## Geänderte Overlays und native Gegenstücke

Der Abgleich `verify_overlay_patch_coverage.py` prüft die fünf gegenüber der sauberen ROM geänderten Overlays. Die übrigen **117/122 Overlay-Nutzdaten** sind zwischen sauberer ROM und Referenz unverändert. Im Build wurden die Fairy-Palette mit 32 Byte, die Typentabelle mit 990 Byte und ihre zehn Zeigerstellen, die Gehorsamsprüfung, die Pokédex-Animationen für 18 Typen und die beiden Eevee-Argumente des Intros geprüft. Bei der GTS-Anzeige stimmen 112 Byte nach Normalisierung der Thumb-Aufrufe überein. Alle fünf Aufrufziele wurden zusätzlich anhand der Build-Symbole geprüft.

Das belegt die untersuchten Änderungen und die Zuordnung der GTS-Aufrufe. Die vollständige semantische Gleichheit aller Overlay-Routinen und der externen GTS-Funktionen ist damit nicht nachgewiesen. Die Spiel-ROM blieb unverändert. **90/90 Werkzeugtests (100 %)** bestehen. Eine belastbare Gesamtquote der Rekonstruktion liegt weiterhin nicht vor.

Aufruf mit aktivierter Toolchain: `python3 tools/renegade/verify_overlay_patch_coverage.py clean.nds referenz.nds build/pokeplatinum.us.nds build/main.nef`.


## Aufrufgraph der wilden Begegnungen

Der Abgleich `verify_encounter_call_graph.py` verfolgt sechs bekannte Einstiegspunkte in `wild_encounters.c` und vergleicht **37/37 erreichte Funktionen (100 %)** mit der Referenz. Die Thumb-Aufrufverschiebungen werden normalisiert. **54/54 interne Aufrufstellen** führen zu konsistent zugeordneten Funktionen. Bei 195 externen Aufrufen ergeben sich 75 widerspruchsfreie Zielpaare.

Zwei verschobene Zeiger in der Unown-Behandlung verweisen in beiden ROMs auf dieselbe Tabelle. **8/8 Gruppen mit 28 Formeinträgen (100 %)** stimmen einschließlich der referenzierten Formen überein. Für `LCRNG_Next` stimmen die 36 Byte nach Prüfung des verschobenen Zeigers auf den von `InitRNG` verwendeten Zustand überein.

Von den 75 direkten externen Zielpaaren stimmen bei **36/75 (48 %)** die ARM9-Funktionsbytes ohne Normalisierung überein. Mit ELF-Befehlsgrenzen, normalisierten Aufrufen, geprüften Tabellen- und Funktionszeigern sowie den aus `InitRNG` und `LCRNG_Next` abgeleiteten Zustandsadressen stimmen **71/75 (94,67 %)** überein. Die Aufrufe und geprüften Funktionszeiger lassen sich über 17 Ebenen verfolgen. Von **1.260 Zielpaaren** wurden **1.137 (90,24 %)** auf diese Weise zugeordnet. Für 123 Ziele bleibt der Vergleich offen. Im erfassten Graphen wurden keine widersprüchlichen Zielzuordnungen gefunden. Die einzelnen offenen Ziele stehen im JSON-Manifest. Die vollständige Verhaltensgleichheit und die Ursache späterer zeitlicher Zufallsabweichungen bleiben offen. Der ROM-Build blieb unverändert. **103/103 Werkzeugtests (100 %)** bestehen. Der transitive Vergleich lässt sich mit `--transitive` aufrufen.

Aufruf mit aktivierter Toolchain: `python3 tools/renegade/verify_encounter_call_graph.py build/pokeplatinum.us.nds referenz.nds build/main.nef build/main.nef.p/src_overlay006_wild_encounters.c.o`.


## Begegnungsroutinen in Overlay 6

Der Vergleich nutzt die Symbole und Befehlsgrenzen von Overlay 6 aus dem Build-ELF. Von **6/6 erkannten Einstiegspunkten** aus wurden **10/10 Routinen (100 %)** einschließlich ihrer lokalen Aufrufe zugeordnet. Verschobene Tabellen werden anhand ihrer Inhalte verglichen. Für die Sondertage stimmen **12/12 Monatsdatensätze und 43/43 Tageseinträge** überein. Die Aufrufe und Zustandsreferenzen sind separat erfasst.

Von den 20 externen Zielpaaren dieser Routinen konnten **20/20 (100 %)** anhand des ARM9-Codes mit Aufruf- und Datenreferenzprüfung zugeordnet werden. Die Zuordnung umfasst die Heap- und NARC-Routinen sowie die beiden Divisionsziele der Bibliothek. Die vollständige Laufzeitgleichheit ist weiterhin ungeprüft. Der ROM-Build blieb unverändert. **103/103 Werkzeugtests (100 %)** bestehen.

Der Vergleich ist im Aufruf von `verify_encounter_call_graph.py` mit `--transitive` enthalten. Die Einzelbefunde stehen unter `current_validation.encounter_overlay6` im JSON-Manifest.


## NARC-Pfade, Heap, Echtzeituhr und Division

Alle **195/195 NARC-Pfade** stimmen einschließlich der nullterminierten Zeichenketten überein. Die verschobenen Zustandsadressen für Heap und Echtzeituhr wurden über die eindeutig passenden Initialisierungsroutinen `Heap_InitSystem` und `InitRTC` zugeordnet. Dabei stimmen 300 beziehungsweise 56 Code-Bytes nach Prüfung der Zustandsreferenzen und Normalisierung der Aufrufe überein.

Die beiden Divisionsziele ohne Größenangaben im ELF wurden über ihre Symbole und den zusammenhängenden Bibliotheksbereich geprüft. **1.008/1.008 Byte** stimmen überein. Die Referenzadressen der beiden Einsprungpunkte behalten ihren Abstand bei. Die zugehörigen Prüfbelege stehen unter `current_validation.encounter_call_graph` im JSON-Manifest. Die ROM selbst blieb unverändert.


## Neustart bis zur ersten Speicherung

Build und Referenz liefen jeweils 22.000 Frames ab einem leeren Cartridge-Speicher in melonDS DS 1.4.0. Verwendet wurden `early_save_inputs.json`, der absolute Startzeitmodus mit Jahr 2004 und der deaktivierte Thread-Renderer. Beide ROMs speicherten in Zweiblatt im Spielerzimmer im zweiten Stock. Es gab keine RAM-Schreibzugriffe zur Diagnose.

Von sechs Bildmesspunkten waren **4/6** bytegleich. Bei Frame 4.800 und 22.000 unterschieden sich die Bilder. Die Rohvergleiche der gespeicherten Kategorien ergeben **7/9** Übereinstimmungen. Die Unterschiede betreffen die Trainer-ID, die Lotterievariable `0x403c` und das tägliche Zufallslevel `0x4041`. Nach gesonderter Erfassung dieser drei Zufallsfelder stimmen **9/9 Kategorien (100 %)** überein. Alle übrigen Felder werden weiterhin verglichen.

Die native Lotterie-Schreibroutine verwendet in beiden ROMs zweimal die Variable für die untere Hälfte. Die nach Aufrufnormalisierung übereinstimmenden 36 Code-Bytes bestätigen, dass dieses Verhalten zur Vorlage gehört. Es wurde beibehalten.

`compare_new_game_saves.py build.sav referenz.sav` prüft diesen frühen Speicherpunkt und meldet jede unerwartete Abweichung. Der Lauf endet vor der Starterwahl. Eine vollständige Spielstrecke bleibt ungeprüft. Die Spiel-ROM blieb unverändert. **105/105 Werkzeugtests (100 %)** bestehen.


## Starterwahl und erster Rivalenkampf

Build und Referenz liefen jeweils 70.450 Frames ab dem eigenen frischen Zimmer-Spielstand in melonDS DS 1.4.0 durch. Die Eingaben führten über das Rivalenhaus zur Professor-Szene auf Route 201, zur Wahl von Turtwig, durch den ersten Rivalenkampf und zurück zur Speicherung im Elternhaus. Es wurden ausschließlich normale Tasten verwendet. **23/23 ausgewählte Vollbilder (100 %)** waren identisch.

Beide gespeicherten Turtwig waren auf Level 6. Alle drei geprüften Blockprüfsummen waren je Spielstand gültig. Von neun verglichenen Inhaltskategorien waren **6/9** roh identisch. Nach gesonderter Behandlung der Trainer-ID, der zugehörigen Besitzer-ID im Pokémon sowie der Zufallsvariablen `0x403c` und `0x4041` stimmen **9/9 (100 %)** überein. Der Vergleich prüft alle entschlüsselten Box-Bytes des Starters nach Entfernung ausschließlich seiner Besitzer-ID. Weitere Abweichungen werden gemeldet.

Mit `python3 tools/renegade/make_first_starter_inputs.py eingaben.json` lassen sich die Eingaben erzeugen. Sie gelten für den beschriebenen Startspielstand, den absoluten Zeitmodus mit Jahr 2004 und deaktivierten Thread-Renderer. `compare_first_starter_saves.py build.sav referenz.sav` prüft den Speicherpunkt. Der Lauf deckt eine Starterwahl ab. Die weitere Geschichte und ein vollständiger Durchlauf bleiben ungeprüft. Die Spiel-ROM blieb unverändert. **110/110 Werkzeugtests (100 %)** bestehen.


## Weg vom ersten Rivalenkampf nach Sandgem

Die Eingaben in `make_sandgem_inputs.py` starten mit dem jeweils eigenen Spielstand nach dem ersten Rivalenkampf. Der Build erreicht damit Dawn in Sandgem. Die Referenz erreicht auf Route 201 eine Zufallsbegegnung. Von 14 gemeinsamen Bildmesspunkten waren 8 identisch. Bis einschließlich des Kartenwechsels nach dem See waren es 8 von 9. Der Messpunkt während der See-Handlung unterschied sich.

Der optionale Schalter `--auto-escape-wild` pausiert die geplanten Feldtasten und bedient das Kampfmenü anhand von Bildpunkten. Im Referenzversuch wurden 3 von 3 erkannten Begegnungen beendet. Bei 24.190 geplanten Frames waren dafür 27.977 tatsächliche Frames nötig. Die Referenz erreichte mit diesem Ablauf Dawn weiterhin nicht. Die Steuerung ist für den geprüften Feldabschnitt vorgesehen und erkennt Trainerkämpfe nicht zuverlässig. Die Fluchtsteuerung verändert keine RAM-Werte.

Die ROM blieb unverändert. **113 von 115 Werkzeugtests** bestanden, 2 wurden übersprungen. Eine Gesamtquote der Rekonstruktion ist aus diesen Messungen nicht ableitbar.


## Zustandsreferenzen im Begegnungs-Aufrufgraphen

Die Prüfroutine ordnet zusätzlich den unbekannten Flag-Bereich über `VarsFlags_GetFlagChunk` sowie drei Zustände der Sound- und Kommunikationsverwaltung über jeweils zwei unabhängige Zugriffe zu. Bei diesen Zugriffen werden die PC-relativen Ladebefehle, die vollständigen Instruktionen und die übereinstimmenden Zieladressen des jeweiligen Zustands geprüft.

Im selben transitiven ARM9-Aufrufgraphen sind jetzt **1.157/1.260 Zielpaare (91,83 %)** zugeordnet. 103 bleiben offen. Zuvor waren es 1.137. Diese Zahlen beschreiben den Aufrufgraphen, die ROM blieb unverändert. **117/117 Werkzeugtests** bestanden. Die Gesamtquote der Spielrekonstruktion lässt sich daraus nicht bestimmen.


## Korrektur der Besitzer-ID-Erzeugung

Die Referenz verwirft bei `OTID_NOT_SHINY` einen zufälligen Besitzer-ID-Wert nur bei einem XOR-Wert unter 8. Der Build verwendete hier bisher die allgemeine Shiny-Schwelle 128. Der native Pfad verwendet jetzt wie die Referenz 8. Die allgemeine Shiny-Prüfung bleibt bei 128 und damit bei 1/512.

Der ROM-Build lief erfolgreich durch. Der gezielte Thumb-Abgleich bestätigte in beiden ROMs die Schwelle 8 und den Rücksprung zu beiden RNG-Aufrufen. Der neue Build hat SHA-1 `1bc6cbdf15ff6f8f57e705ecead704fb60c26657`. Der gesamte Spielverlauf wurde für diese Änderung nicht erneut ausgeführt. Die bisherigen Laufzeitmessungen beziehen sich auf den vorherigen Build. Eine Gesamtquote von 99 % ist weiterhin nicht nachgewiesen.

Der gezielte Nachvergleich der Pokémon-Erzeugungsroutine erfasst zusätzlich **41/41 Aufrufstellen (100 %)** mit konsistenter Zielzuordnung. Die RNG- und SetValue-Ziele wurden direkt gegen die Referenz geprüft. Das ist eine Aufrufprüfung, kein Nachweis aller Parameter oder des gesamten Spiels. Die ROM blieb für diesen Nachvergleich unverändert.


## Trainer-Besiegt-Flags ohne zusätzliche ID-Grenze

Die drei Skriptfunktionen prüfen, setzen und löschen jetzt wieder das Flag durch direkte Addition von `0x550` zur Trainer-ID. Die zuvor ergänzte obere ID-Grenze entfällt, da die Referenz diese Prüfung nicht ausführt.

Der ROM-Build lief erfolgreich durch. **3/3 Routinen (100 %)** stimmen nach Aufrufnormalisierung einschließlich geprüfter Aufrufziele mit der Referenz überein. **58/58 ausgewählte Engine-Prüfungen** bestanden. Der neue Build hat SHA-1 `3480f858522fa8774544e4fdefefaea208c013aa`. Die bisherigen Laufzeittests wurden für diesen Build nicht wiederholt. Eine Gesamtquote von 99 % ist weiterhin nicht belegt.


## Vollständiger Gehorsamspfad

Der native Gehorsamspfad enthält wieder die Vorprüfungen und die ursprünglichen Fehlerpfade. Die erste Orden-Schwelle beträgt wie in der Referenz 0. Der Build lief erfolgreich durch. **796/796 Code-Bytes (100 %)** stimmen nach Normalisierung der relativen Aufrufe überein. Die Aufrufstellen und die Zuordnung wiederholter Ziele werden geprüft. **58/58 ausgewählte Engine-Prüfungen** bestanden.

Der neue Build hat SHA-1 `af818ac30738fb12f685803999caa43be66b97db`. Die vollständige Laufzeit wurde für diesen Build nicht erneut geprüft. Die 100 % gelten für die normalisierte Gehorsamsroutine. Eine Gesamtquote von 99 % ist weiterhin nicht belegt.

## Giratina in Turnback Cave

Ein vorbereiteter Spielstand löste in beiden ROMs die Begegnung und den Fang mit dem Meisterball aus. **1/1 geprüfte Fangabläufe (100 %)** bestanden. Giratina befindet sich im Team und im Pokédex. Fang- und Ausblendflag sind gesetzt, das temporäre Flag ist gelöscht und der Meisterball verbraucht. **9/9 ausgelesene Speicherkategorien (100 %)** stimmen überein.

Der Zugang zur Höhle und andere Kampfausgänge wurden nicht nachgespielt. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist weiterhin nicht belegt.

`make_giratina_test_fixture.py QUELLSAVE TESTSAVE EINGABEN` erzeugt die Testdaten. `verify_giratina_saves.py BUILD_SAVE REFERENZ_SAVE` prüft die Ergebnisse und gültige Speicherblöcke.

## NARC-Containerlängen

Die drei betroffenen Archive werden beim Packen mit den GMIF-Längen der Referenz geschrieben. Die vollständigen Dateien stimmen bytegenau überein. Die Option `renegade_archive_headers` steuert dies für US Rev 0. Siehe `verify_archive_headers.py` und VALIDATION_REPORT.md.

## Feen-Typwirkung im Kampf

Dazzling Gleam gegen Giratina zeigte im Emulator in beiden ROMs dieselbe Überlegenheitsmeldung. Der Test umfasst eine Typkombination. Siehe `make_fairy_matchup_fixture.py` und VALIDATION_REPORT.md.

Die ergänzenden Emulatorproben gegen Ho-Oh und Dialga decken Widerstand und neutrale Typwirkung ab. Der Vergleich nutzt vorbereitete Testteams. Details stehen in VALIDATION_REPORT.md.

## Trainer-KI und Overlay-Zuordnung

Die Trainer-KI liegt in Overlay 14. Die früheren zwei Prüfungen aus Overlay 18 wurden korrigiert. Der vollständige native KI-Skriptbereich und die 136 mit Größenangabe erfassten Routinen wurden abgeglichen. Der Prüfer dokumentiert die Normalisierung und die Grenzen der Aufrufprüfung in VALIDATION_REPORT.md.

## Nachprüfung der Kampf- und Overlay-Prüfer

Die Zuordnung der Trainer-KI im Schadensvergleich wurde auf Overlay 14 korrigiert. Sieben betroffene Prüfer wurden erneut ausgeführt. Die Symbolzuordnung verhindert die Verwechslung überlappender Ladeadressen.

## GBA-Migration

Für Overlay 97 sind **8/8 ausgewählte zeigerfreie Tabellen** mit insgesamt 2.208 Bytes exakt nachgewiesen. Die Daten liegen in `src/main_menu`. Der Prüfer `tools/renegade/verify_gba_migration_tables.py` nutzt die Link-Map und sucht eindeutige Nutzdaten in der Referenz. Die vollständige Migration und ihre zeigerhaltigen Daten bleiben offen.

Der GBA-Prüfer bestätigt außerdem 4/4 ausgewählte Routinen mit 226 bytegleichen Bytes. Die vollständige Übertragung bleibt ungeprüft.

Der Prüfer `tools/renegade/verify_gba_migration_calls.py` ordnet 7/7 ausgewählte Routinen der Konvertierung samt 16 Aufrufstellen zu. Zwei externe Routinen stimmen bytegenau überein. Die vollständige Migration bleibt offen.

Die Migration wurde an **4/4 dokumentierten Orten** mit künstlich vorbereiteten Speicherständen geprüft. Die drei zusätzlichen Orte Eterna, Hearthome und Veilstone bestätigten jeweils 19 Variablen und 9/9 Speicherkategorien. Echte ältere Spielstände bleiben offen.

Im Eterna-Test liegen die vier abweichenden Bytes in zwei internen Kartenobjektzuständen (`unk_30[2]`) und der Prüfsumme. Die Schlussbilder sind gleich. Die Bedeutung der Objektzustände ist nicht ermittelt.

## Aktueller Gesamt-ROM-Audit

Build 1401dfc2af59755074c2b91eea1ac0afd77cf857, Referenz d4ee068b7e0a19a848436369f145e3154afe13ca. **53.301/53.301 gültige NARC-Member** und alle Dateipfade stimmen überein. ARM7 und übrige Nicht-NARC-Dateien sind identisch. ARM9 und 116 von 122 Overlays unterscheiden sich byteweise. Der Bericht liegt unter .toolchain/tmp/current-fullrom-audit-1401dfc2.json. Die Gesamtumsetzung ist nicht prozentual belegt.

## NARC-Container-Metadaten

Für `trdata.narc`, `trpoke.narc`, `wotbl.narc` und `zukan_enc_platinum.narc` ist der unbenannte BTNF/FNTB-Wurzeleintrag auf den Referenzwert abgebildet. Der Datenprozessor schaltet dies je Archiv ein; der Pokédex-Generator behandelt sein separates Archiv. Die neu erzeugten Dateien stimmen **4/4 bytegenau** mit der Referenz überein. Das behebt vier von 13 zuvor rohdifferenten NARC-Containern. Der Voll-ROM-Audit wurde nach dieser Änderung nicht erneut ausgeführt.

## Gesamt-ROM nach Archivkorrektur

Der neue Vollbuild hat SHA-1 `463578f3ae2b18ec9ef6674201c61e871f4da5e1`. Der Audit bestätigt **53.301/53.301 NARC-Payloads**. **205/214 Archive (95,79 %)** sind im Rohformat bytegleich; neun NARC-Container unterscheiden sich trotz identischer Member-Payloads. ARM7 und Nicht-NARC-Dateien stimmen überein. ARM9 und 116/122 Overlays weichen ab. Das ist keine Gesamtquote der Rekonstruktion. Details: `.toolchain/tmp/current-fullrom-audit-463578f3.json`.

## NARC-Endauffüllung

Der Nitroarc-Packer und Datenprozessor entfernen bei den gezielt ausgewählten Archiven nur unreferenzierte Bytes hinter dem letzten FATB/BTAF-Member. `map_matrix.narc`, `land_data.narc` und `pl_msg.narc` sind nach der Änderung bytegenau zur Referenz. Im Gesamt-ROM-Audit stimmen **208/214 Roharchive** und **53.301/53.301 Nutzdaten** überein. Sechs NARC-Container und mehrere Codebereiche bleiben offen.

## `area_build.narc`-Archivalias

Der NitroFS-Eintrag `area_build.narc` wird aus `prop_model_sets.narc` bereitgestellt. Beim Packen werden zwei unreferenzierte Endbytes entfernt. Die Referenzdatei ist bytegenau. Der aktuelle Voll-ROM-Audit bestätigt **209/214 rohe NARC-Container** und **53.301/53.301 Payloads**. Fünf Archive und Codebereiche bleiben offen.

## Member-Ausrichtung der NARC-Ressourcen

Der Packer unterstützt opt-in eine enge Member-Packung. `titledemo.narc`, `item_icon.narc`, `trfgra.narc` und `zukan.narc` stimmen bytegenau mit der Referenz überein. Auch `scr_seq.narc` hat 1.124/1.124 identische Member. Dessen einzige drei Rohabweichungsbytes sind zwei Größenfelder, die in der Referenz 154 Bytes mehr deklarieren, als die tatsächliche Datei enthält. Der Neubau schreibt konsistente Längen.

Aktueller Audit: **213/214 Roharchive**, **53.301/53.301 NARC-Payloads**, ARM9 und 116/122 Overlays weiter unterschiedlich. Vollbuild-SHA-1 `c7f630043a430bb0d24ea22e8b5f935e1f783d78`. Keine Gesamtquote abgeleitet.

## Vollständige NARC-Gleichheit

Alle **214/214 NARC-Container** stimmen roh bytegenau mit der Referenz überein, einschließlich `scr_seq.narc` mit seinen 154 Byte überdeklarierten Längenfeldern. Alle **53.301/53.301 Member** stimmen ebenfalls überein. ARM7 und Nicht-NARC-Dateien stimmen; ARM9 und 116/122 Overlays weichen roh ab. Audit: `.toolchain/tmp/current-fullrom-audit-narcs-all-exact.json`. Dies ist keine Gesamtquote.

## Aktueller Audit der nativen Code-Patches

Build `5634ae9a503dd593e70f9e4a2f0727975f522ecb`: **94/94 ARM9-Patchgruppen** zugeordnet; 15.078 Bytes in nativen Datensymbolen exakt verglichen; Shiny-Schwellenpatch separat geprüft. Der Engine-Audit besteht **59/59** ausgewählte Kontrollen. Die erwarteten Änderungen in Overlays 11, 16, 21, 73 und 94 sind in den geprüften Bereichen zugeordnet. 10.892 Bytes Differenz in Overlays, die zwischen sauberem Platinum und Renegade unverändert sind, bleiben beim Build-Vergleich ungeklärt. Das belegt keine allgemeine Codegleichheit.

## Aktueller Vergleich und reproduzierbarer Build

Für Build `5634ae9a503dd593e70f9e4a2f0727975f522ecb` sind **214/214 NARC-Container** und **53.301/53.301 gültige Nutzdaten** bytegleich zur Referenz. Die 32 Einträge außerhalb der deklarierten GMIF-Länge liegen innerhalb der tatsächlichen Dateien und sind mitverglichen. ARM7 und übrige NitroFS-Dateien stimmen überein. ARM9 und 116/122 Overlays unterscheiden sich roh.

Der Symbolvergleich ordnet von 10.892 zuvor ungeklärten Bytes 3.416 über gleiche Zielsymbolbytes und 158 über interne SDK-Relokationen zu. Weitere 5.078 sind als BSS-Verweise erschlossen; 2.240 bleiben offen. Die BSS-Zuordnung belegt keine Zielidentität. Die untersuchten Overlays sind zwischen sauberem Platinum und Renegade unverändert. Siehe `docs/renegade_overlay_relocations.md`.

Eine frische Arbeitskopie von `b6c71712f` ergab mit lokal bereitgestellten Abhängigkeiten denselben Build-Hash. Die Gesamtumsetzung und vollständige Laufzeitgleichheit sind weiterhin nicht prozentual belegt.

## Cynthia mit aktuellem Build (2026-12-16)

Mit vorbereitetem Spielstand und fester Emulatorzeit wurden Build `5634ae9a` und Referenz jeweils 66.000 Frames ausgeführt. Beide besiegten Cynthia und speicherten. **9/9 Speicherkategorien** und alle 524.288 Bytes der beiden Ausgabedateien stimmen überein. SHA-256 `9b60e614beaa33b35758c3c8ac43b921f93812034ff8e57255f2f14a32539767`. Das belegt diesen Kampf und die Speicherung, keinen vollständigen Spieldurchlauf.

## Sandgem-Labor und Pokédex im A/B-Test (2026-12-16)

Build `5634ae9a` und Referenz erreichten aus demselben vorbereiteten Starter-Spielstand mit identischen Tasteneingaben das Labor. Nach 42.810 logischen Frames stimmen Laborstatus 1, Pokédex-Flag und Karten-ID 422 überein. Beide Läufe flohen vor fünf wilden Begegnungen. Auch das Schlussbild ist identisch. **3/3 geprüfte Zustandswerte (100 %) und 1/1 Schlussbild** stimmen überein. Die Quote gilt nur für diese Stichprobe.

`python3 tools/renegade/make_sandgem_lab_inputs.py eingaben.json` erzeugt die Eingaben für melonDS DS 1.4.0 mit absoluter Startzeit im Jahr 2004, deaktiviertem Thread-Renderer und `--auto-escape-wild`. Die Tests lesen den Spielspeicher, schreiben keine Werte hinein. Die Speicheradressen unterscheiden sich zwischen Build und Referenz und müssen bei anderem Linklayout neu bestimmt werden. Der Ablauf verwendet eine vorbereitete Spielstandkopie und ist kein vollständiger Spieldurchlauf. Die ROM blieb unverändert. Eine Gesamtquote ist weiterhin nicht belegt.

## Erweiterter Vergleich der Codeverweise (2026-12-16)

Der Overlay-Prüfer vergleicht nun auch MSL-Routinen und größere initialisierte Datentabellen. BSS-Verweise dürfen über übereinstimmende direkte Anker oder zwischen zwei widerspruchsfreien Ankern mit gleicher Verschiebung erschlossen werden. Für Build `5634ae9a` sind von 10.892 zuvor ungeklärten Bytes 3.500 über gleiche Zielsymbolbytes und 556 über interne Relokationsvergleiche zugeordnet. Weitere 5.962 Bytes beruhen auf BSS-Annahmen. **874 Bytes bleiben offen**. Die Zuordnung von 10.018/10.892 Bytes (91,98 %) gilt ausschließlich für diesen Vergleich.

Der ROM-Build blieb unverändert. Die BSS-Zuordnung belegt keine Identität der Zielobjekte. Die drei unterschiedlich langen Overlays und die allgemeine Laufzeitgleichheit bleiben außerhalb dieser Prüfung. Details und Aufruf stehen in `docs/renegade_overlay_relocations.md`.

## Verweise zwischen Overlays (2026-12-16)

Der Prüfer sucht für die noch offenen Verweise nun auch vollständige, bytegleiche Symbole in anderen Overlays. Für **308/874 Bytes** wurden Kandidaten gefunden. Bei überlappenden Speicherbereichen gibt es teilweise mehrere Kandidaten. Die tatsächlich geladenen Overlays sind damit ungeklärt. **566 Bytes** bleiben ohne Zuordnung.

Fünf gezielte Werkzeugtests bestehen. Die ROM blieb unverändert. Eine Gesamtquote für die Umsetzung ist weiterhin nicht belegt.

## Kleine Datensymbole und Zeigertabellen (2026-12-16)

Der Prüfer vergleicht jetzt auch vollständige Vier-Byte-Datensymbole und verfolgt Zeiger in SDK-Datentabellen. Für die ursprünglich 10.892 offenen Bytes sind **3.504 über gleiche Symbolbytes und 906 über interne Relokationen** zugeordnet. 5.970 Bytes beruhen auf BSS-Annahmen. Für 312 Bytes gibt es Kandidaten in anderen Overlays. 200 Bytes bleiben ohne Zuordnung.

Die 4.410 direkt oder intern verglichenen Bytes entsprechen 40,49 % dieser Stichprobe. BSS-Annahmen und Overlay-Kandidaten sind gesondert ausgewiesen. Die ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Sandgem bis Route 202 (2026-12-16)

Build `5634ae9a` und Referenz wurden aus derselben regulär gespeicherten Labor-Spielstandkopie geladen. Nach 20.750 Frames erreichen beide Route 202 (Karte 343), mit Laborstatus 1, Stadtstatus 2 und gesetztem Pokédex-Flag. **4/4 Zustandswerte (100 %) und 3/3 Bildaufnahmen** stimmen überein.

`python3 tools/renegade/make_sandgem_town_inputs.py eingaben.json` erzeugt die Tasteneingaben für melonDS DS 1.4.0 mit absoluter Startzeit im Jahr 2004 und deaktiviertem Thread-Renderer. Der Startspielstand stammt aus dem vorherigen Labortest. Der Ablauf prüft einen vorbereiteten Spielstand und keinen vollständigen Spieldurchlauf. Die ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Vorbedingungen der Fangvorführung auf Route 202 (2026-12-16)

Die zuvor verwendete Labor-Spielstandkopie enthält das Pokédex-Flag, aber das Paket-Flag fehlt. Der Vergleich bis Route 202 bleibt gültig. Er belegt keine anschließende Fangvorführung. Das Routenskript verzweigt bei fehlendem Paket-Flag zum Gespräch über die Familie.

`python3 tools/renegade/check_route202_prerequisites.py SPIELSTAND.sav` prüft die Karte, das Paket- und Pokédex-Flag sowie den noch offenen Routenzustand. Bei fehlenden Bedingungen endet es mit Fehlerstatus. Die Prüfung kontrolliert keine begehbaren Kacheln oder die tatsächliche Ausführung der Szene. Der vorhandene Spielstand `route202-save-built` erfüllt die vier Grundbedingungen. Die Labor-Spielstandkopie erfüllt drei davon. Die Fangvorführung ist mit diesem Test noch nicht belegt.

## Expliziter Vergleich der Spieloptionen (2026-12-16)

Der Spielstandprüfer liest Texttempo, Ton, Kampfstil, Kampfszene, Tastenbelegung und Rahmen einzeln aus dem nativen Optionswort. Das reservierte Bit wird separat verglichen. Ein Werkzeugtest prüft die Bitgrenzen mit abweichenden Werten.

Die vorhandenen Cynthia-Spielstände von Build `5634ae9a` und Referenz stimmen in **10/10 geprüften Kategorien (100 %)** überein, einschließlich der sechs Optionen. Beide verwenden dieselbe Standardkombination. Andere Einstellungen wurden hier nur am Decoder geprüft. Die ROM blieb unverändert. Eine globale Umsetzungsquote lässt sich daraus nicht ableiten.

## Unterschiedlich lange Overlays nach Symbolnamen (2026-12-16)

Der Prüfer `tools/renegade/audit_named_overlay_functions.py` vergleicht benannte Textsymbole der Overlays 61, 66 und 97 anhand der in den Symbolnamen enthaltenen ursprünglichen Adressen. Er prüft Grenzen und akzeptiert abweichende ARM- und Thumb-Sprünge nur bei zugeordnetem Ziel. PC-relative ARM- und Thumb-Ladevorgänge können zusätzlich zugeordnete Daten- und BSS-Verweise erklären. Die Zuordnung beruht auf Symbolnamen und Linker-Markierungen.

Für Build `5634ae9a` stimmen **649/924 benannte Symbole (70,24 %)** in dieser begrenzten Prüfung überein. Das sind 29.548 Bytes. 272 Symbole bleiben ungeklärt, drei wurden wegen überlappender oder ungültiger Grenzen ausgeschlossen. Nicht benannte Daten und die Laufzeitsemantik sind damit nicht geprüft. Die ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Fangvorführung auf Route 202 (2026-12-16)

Build `5634ae9a` und Referenz liefen mit identischen Tasteneingaben aus derselben vorbereiteten Spielstandkopie. Der Ablauf zeigte die Vorführung durch Dawn, den Kampf gegen Piplup und die Übergabe der Pokébälle. **5/5 Vollbilder (100 %) stimmen** bei Frames 7470, 8500, 11000, 13000 und 15000 überein. Dies belegt diese Szene für den verwendeten Spielstand. Die gespeicherten Folgeflags wurden in diesem Lauf nicht geprüft.

Die lokale Startdatei `.toolchain/tmp/route202-save-built/cartridge.sav` hat SHA-256 `f0e20055c03d43439a45fbe8987aabc92cd5afe948303caa1b91d5623f7d2539`. Sie ist nicht Teil des Git-Repositories. `python3 tools/renegade/make_route202_tutorial_inputs.py eingaben.json` erzeugt die Eingaben. Verwendet wurden melonDS DS 1.4.0, absolute Startzeit und deaktivierter Thread-Renderer. Die automatische Flucht vor wilden Kämpfen muss für diese Szene ausgeschaltet bleiben, da sie die Vorführung unterbrechen kann. Die ROM blieb unverändert.

## Route 202 nach dem Speichern (2026-12-16)

Nach der Fangvorführung wurde in beiden ROMs über das Spielmenü gespeichert. Beide Spielstände enthalten 30 Pokébälle und Routenzustand 1. Die Anzahl folgt dem Referenzskript. **20/20 Prüfungen (100 %) bestehen**, einschließlich Prüfsummen, erneutem Speichern und zehn Inhaltskategorien. Die beiden Ausgabedateien sind bytegleich und haben SHA-256 `7c3fd73392bde7d66e8f944267bd8fe8a0aad92e5d239f099e989e0122df990a`.

`python3 tools/renegade/make_route202_tutorial_inputs.py eingaben.json --save-after` erzeugt die Eingaben. `python3 tools/renegade/verify_route202_tutorial_saves.py START.sav BUILD.sav REFERENZ.sav` prüft die Ergebnisse. Der Test verwendet die zuvor dokumentierte vorbereitete Spielstandkopie und melonDS DS mit absoluter Startzeit und deaktiviertem Thread-Renderer. Die ROM blieb unverändert. Die Quote gilt für diese Prüfungen.

## Route 202 bis Jubelstadt (2026-12-16)

Ein lokaler Feldpfad-Controller führte Build `5634ae9a` und Referenz aus dem gespeicherten Zustand nach der Fangvorführung bis zum Kartenübergang. Beide Läufe erreichten das Pfadende. Die Referenz meldete Karten-ID 3 (Jubelstadt), das Schlussbild und alle weiteren drei Aufnahmen stimmen überein. **4/4 Vollbilder (100 %) stimmen** bei Frames 7000, 14000, 22000 und 30000 überein. Der Controller spielte Kämpfe mit dem ersten Attackenplatz und setzte Dialoge per Taste fort. Es wurden keine RAM-Werte geschrieben. Ein natürlicher vollständiger Spieldurchlauf wurde nicht ausgeführt.

Den Kandidatenpfad erzeugt `python3 tools/renegade/plan_route202_city_path.py build-verify-final pfad.json`. Er nutzt Kollisionsdaten und meidet Trainer-Sichtfelder mit höheren Kosten. Höhen und dynamische Hindernisse werden dabei nicht vollständig modelliert. Die Ladeeingaben erzeugt `python3 tools/renegade/make_route202_tutorial_inputs.py laden.json --load-only`. Der Emulatoraufruf benötigt zusätzlich `--field-path pfad.json --field-pointer 0x021c047c --field-path-start 7000 --battle-command-fight --battle-move-slot 0`. Für die Referenz wurde `0x021c07dc` verwendet. Die Adressen stammen aus dem Build-Linkerplan und dem entsprechenden Referenz-Literal und gelten für diese ROMs. Verwendet wurden absolute Startzeit und deaktivierter Thread-Renderer. Die ROM blieb unverändert.

## Rivalengespräch in der Trainerschule (2026-12-16)

Build `5634ae9a` und Referenz wurden aus derselben vorbereiteten Jubilife-Spielstandkopie geladen. Nach dem Kartenwechsel und dem Gespräch wurde über das Spielmenü gespeichert. **5/5 Bilder der Gesprächsphase (100 %) und 13/13 Zustandsprüfungen je ROM (100 %) stimmen** mit den erwarteten Ergebnissen überein. Alle zehn geprüften Spielstandkategorien stimmen zwischen den ROMs überein. Die vollständigen gespeicherten Dateien sind bytegleich. Die Ankunftsphase zeigte nur 1/4 gleiche Bilder und wird durch die Bildprüfung nicht als vollständig gleich belegt.

Der Startspielstand `.toolchain/tmp/jubilife-combined-built/cartridge.sav` hat SHA-256 `6e5600cefb147dd2421cbf14dc88f8054788fa98104c4c716ca8114a2f99bfb2`. Er enthält ein Paket. Nach dem Gespräch ist es entfernt, die Stadtkarte vergeben, der Kampagnenzustand auf 1 gesetzt und die Jubilife-Clowns sowie der Präsident sind sichtbar. Das Pokétch-Flag bleibt ungesetzt. Die Ausgangsdatei und ROMs sind lokal und nicht im Git enthalten.

`python3 tools/renegade/make_jubilife_school_inputs.py STUFE AUSGABE.json` erzeugt die Eingaben für `path`, `load`, `rival` oder `save`. Für den Pfad ab Frame 7400 wurden die Feldzeiger `0x021c047c` und `0x021c07dc` verwendet. Nach 13000 Frames wird der jeweilige Emulatorzustand separat geladen, dann folgen 6500 Frames Gespräch und 2500 Frames Speichermenü. melonDS DS 1.4.0 lief mit absoluter Startzeit und deaktiviertem Thread-Renderer. Der Prüfer `python3 tools/renegade/verify_jubilife_school_saves.py START.sav BUILD.sav REFERENZ.sav` prüft die Folgeflags und Gegenstände. Die ROM blieb unverändert. Ein vollständiger Spieldurchlauf ist damit nicht belegt.

## Pokétch-Ausgabe in Jubelstadt (2026-12-16)

Ausgehend vom gespeicherten Rivalengespräch führten beide ROMs den Spieler aus der Trainerschule zum Kampagnenauslöser. Die Einführung und Pokétch-Ausgabe stimmen in **5/5 Bildaufnahmen (100 %) und 11/11 Zustandsprüfungen je ROM (100 %)** überein. Alle zehn geprüften Spielstandkategorien stimmen überein. Die vollständigen Spielstände sind bytegleich. Kampagnenzustand 2 und das Pokétch-Flag sind gespeichert. Die drei Couponfragen wurden in diesem Lauf noch nicht beantwortet.

`python3 tools/renegade/make_jubilife_poketch_inputs.py STUFE AUSGABE.json` erzeugt `exit-path`, `leave`, `campaign-path` und `scene-save`. Der Ausstieg verwendet den Feldpfad ab Frame 7400 und anschließend 300 Frames mit `leave`. Der Kampagnenpfad beginnt ab Frame 30. Nach 5000 Frames folgen die Gesprächs- und Speichereingaben. Für die Feldzeiger gelten dieselben Adressen wie beim Schulbesuch. Der Prüfer `python3 tools/renegade/verify_jubilife_poketch_saves.py START.sav BUILD.sav REFERENZ.sav` prüft die gespeicherten Flags. Verwendet wurden melonDS DS 1.4.0, absolute Startzeit und deaktivierter Thread-Renderer. Die ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Rivalenkampf auf Route 203 (2026-12-16)

Aus der gespeicherten Pokétch-Ausgabe erreichten beide ROMs Route 203. **3/3 Ankunftsbilder und 4/4 Bilder der Rivalen-Einleitung** stimmen überein. Im anschließenden Kampf stimmen **2/4 Bildaufnahmen** überein. Beide ROMs vergeben den EP-Teiler und speichern den Rivalenzustand 1. **8/8 Ereignisprüfungen je ROM (100 %)** bestehen, ebenso die Prüfsummen.

Die vollständigen Spielstände unterscheiden sich. Acht von zehn Inhaltskategorien stimmen überein. Chelasts erster Attackenplatz hat 29 AP im Build und 31 in der Referenz. Die Variable `VAR_TOTAL_TURNS_LAST_BATTLE` enthält 6 gegenüber 4. Die Ursache der unterschiedlichen Kampfverläufe ist ungeklärt. Der Test verwendet ein vorbereitetes Chelast auf Level 30. Er belegt keine Gleichheit aller Kampfentscheidungen.

`python3 tools/renegade/make_route203_rival_inputs.py STUFE AUSGABE.json` erzeugt `city-path`, `load`, `rival-path`, `battle` und `save`. Der Stadtpfad beginnt ab Frame 7400, der Rivalenpfad ab Frame 400. Nach dem jeweiligen Pfad wird der Emulatorzustand separat geladen. Für die Kampfphase werden 18000 Frames mit `--battle-command-fight --battle-move-slot 0` verwendet. Der Prüfer `python3 tools/renegade/verify_route203_rival_saves.py START.sav BUILD.sav REFERENZ.sav --event-only` prüft die Ereignisse und meldet die gespeicherten Unterschiede. Ohne den Schalter verlangt er zusätzlich bytegleiche Spielstände. Die ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Route 203 bis zum Erzelingen-Tor (2026-12-16)

Der Feldpfad führt vom Rivalenkampf über Route 203. Beide ROMs betraten das Tor und besiegten die drei Trainer Madeline, Kaitlin und Sebastian. **5/5 Ereignisprüfungen je ROM (100 %)** bestehen. Die zwei aufgenommenen Schlussbilder stimmen überein. Alle drei Spielstandprüfsummen sind gültig.

**9/10 Spielstandkategorien** stimmen überein. Chelast hat im Build 60 KP und 21 AP auf dem ersten Platz, in der Referenz 66 KP und 23 AP. Die Ursache der unterschiedlichen Kampfverläufe bleibt offen. Der Lauf verwendet ein vorbereitetes Chelast auf Level 30.

`python3 tools/renegade/make_route203_gate_inputs.py STUFE AUSGABE.json` erzeugt `path`, `load`, `enter` und `save`. Der Pfad beginnt ab Frame 9000. `--field-battle-assist --battle-command-fight --battle-move-slot 0` pausiert die Feldsteuerung bei erkannten Kämpfen und bestätigt Kampftexte. Die Erkennung unterstützt die leere untere Anzeige und die verwendete Pokétch-Uhr. Andere Pokétch-Apps sind dafür nicht geprüft. Nach 42000 Frames folgt `enter` für 300 Frames und anschließend `save` für 2500 Frames. Der Prüfer `python3 tools/renegade/verify_route203_gate_saves.py START.sav BUILD.sav REFERENZ.sav --event-only` meldet die Ereignisse und den Inhaltsvergleich. Ohne Schalter verlangt er bytegleiche Spielstände. Die ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Erzelingen und Roark in der Mine (2026-12-16)

Beide ROMs durchquerten das Tor, erhielten HM06, erreichten Erzelingen und erhielten den Ewigstein. In der Mine wurde Roarks Gespräch mit der ersten Antwort Wasserstein ausgeführt. Beide ROMs vergaben den Wasserstein und setzten die Rückkehr- und Ausblendflags. **12/12 Ereignisprüfungen je ROM (100 %)** und alle vier Spielstand-Prüfsummen bestehen.

**8/10 Inhaltskategorien** stimmen überein. Die Party unterscheidet sich bei KP und AP aus vorherigen Kämpfen. Im Pokédex ist zusätzlich in einem Lauf Onix gesehen. Die Kampfverläufe und diese Unterschiede sind nicht vollständig erklärt. Die Gesprächsbilder unterscheiden sich durch bewegliche Machop und die Uhr. Eine vollständige Bildgleichheit wurde nicht belegt.

`python3 tools/renegade/make_oreburgh_mine_inputs.py STUFE AUSGABE.json` erzeugt die getesteten Pfade und Eingaben. Die Stufen stehen in der Hilfe des Programms. Der Stadtpfad beginnt nach dem Laden bei Frame 7400, der Pfad zur Mine bei 9000. Für B1F beginnt der Pfad bei Frame 30, für B2F nach der Schutzanwendung bei 1800. Die Feldsteuerung kann mit `--field-battle-assist --battle-command-fight --battle-move-slot 0` Kämpfe bearbeiten. Die getestete Route nutzt in B2F Schutz. Die Pfade gelten für die dokumentierten Startpositionen.

`python3 tools/renegade/verify_oreburgh_mine_saves.py TOR.sav STADT.sav BUILD.sav REFERENZ.sav --event-only` prüft die Ereignisse. Ohne `--event-only` verlangt der Prüfer bytegleiche Endspielstände. Für das Speichern nach Roarks Gespräch muss der Menücursortest die vorherige Auswahl berücksichtigen. Die Eingabestufe `roark-save` setzt den Cursor mit zwei Aufwärtseingaben von der im Lauf beobachteten Bag-Auswahl zurück. Die ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Rückweg aus der Mine und Arenakampf mit Rasierblatt (2026-12-16)

Beide ROMs erreichten nach Roarks Minengespräch über B2F und B1F die Stadt und betraten die Arena. Der Arena-Versuch mit dem bisherigen Test-Attackensatz scheiterte. Ein gesonderter Spielstand wurde am Arenaeingang vorbereitet, Chelasts KP wurden aufgefüllt und Tackle durch das auf Level 8 erlernbare Rasierblatt ersetzt. Die Spezialposition wird beim Laden verwendet. Der anschließende Lauf umfasst die beiden Arenatrainer und Roark.

**10/10 Spielstandkategorien (100 %) stimmen überein.** Die vollständigen Dateien sind bytegleich und haben SHA-256 `053486917e82f902ddaee2f61f47bc43ae7e3b5578b335a3844054f461a4c703`. Beide Prüfsummen sind gültig. Kohle-Orden, 99× TM76, Vergabe-Flag, Trainerflags und Stadtzustände sind geprüft. Der Test belegt den Ablauf mit diesem vorbereiteten Team.

`python3 tools/renegade/make_roark_story_approach.py QUELLE.sav TEST.sav` erstellt die Testkopie aus dem dokumentierten Minenspielstand. `make_roark_story_inputs.py STUFE AUSGABE.json` erzeugt Rückweg-, Pfad-, Kampf- und Speichereingaben. Für die Feldpfade werden `--field-battle-assist --battle-command-fight --battle-move-slot 0` verwendet. Nach dem Laden beginnt der Arenapfad bei Frame 7400. Nach 20000 Frames folgen 16000 Frames Kampf, 12000 Frames Fortsetzung und 4300 Frames Speichermenü.

`python3 tools/renegade/verify_roark_story_saves.py TEST.sav BUILD.sav REFERENZ.sav` prüft die gespeicherten Ergebnisse. Die Feldsteuerung erkennt jetzt auch den grauen unteren Bildschirm der Arenakämpfe. Die Erkennung wird erst ab dem Beginn des Feldpfads aktiviert. Die Spiel-ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Rückweg aus der Arena und Rivalenbegegnung in Erzelingen (2026-12-16)

Beide ROMs verließen die Arena nach Roarks Sieg und durchliefen die Rivalenszene in Erzelingen. Der Stadtzustand wechselte von 2 auf 3. **10/10 Spielstandkategorien (100 %) stimmen überein.** Die vollständigen Spielstände sind bytegleich und ihre Prüfsummen gültig. Der Test beginnt mit dem vorbereiteten Roark-Spielstand.

`python3 tools/renegade/make_oreburgh_return_inputs.py STUFE AUSGABE.json` erzeugt die Eingaben für Laden, Arenarückweg, Ausgang, Rivalenpfad, Szene und Speichern. Der Arenapfad beginnt bei Frame 7400 nach dem Laden, der Stadtpfad bei Frame 30 nach dem Ausgang. Die Szene erhält 5000 Frames und das Speichermenü 2500 Frames.

`python3 tools/renegade/verify_oreburgh_return_saves.py START.sav BUILD.sav REFERENZ.sav` prüft die Zustände und die vollständige Gleichheit. Die Spiel-ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Galactic-Begegnung in Jubelstadt (2026-12-16)

Beide ROMs durchquerten Erzelingen, das Tor und Route 203 und beendeten die Galactic-Doppelkampfszene in Jubelstadt. **8/8 Ereignis- und Prüfsummenprüfungen (100 %)** bestehen. Der Stadtzustand wechselte von 3 auf 4, der Pal-Pad-Zustand auf 2. Die Grunts werden ausgeblendet und Professor Rowan ist im Labor wieder verfügbar.

**8/10 Spielstandkategorien (80 %) stimmen überein.** Chelast hat 28 KP im Build und 24 in der Referenz. `VAR_TOTAL_TURNS_LAST_BATTLE` enthält 2 beziehungsweise 3. Die Ursache der unterschiedlichen Kampfverläufe ist offen. Die vollständigen Spielstände sind verschieden. Der Lauf verwendet den vorbereiteten Roark-Spielstand.

`python3 tools/renegade/make_jubilife_galactic_inputs.py STUFE AUSGABE.json` erzeugt die getesteten Eingaben. Nach dem Laden beginnt `city-west` bei Frame 7400. Die Feldpfade durch Tor, Route und Stadt beginnen jeweils bei Frame 30 nach dem entsprechenden Übergang. Für die Feldpfade werden `--field-battle-assist --battle-command-fight --battle-move-slot 0` verwendet. Nach `scene` mit 18000 Frames folgen `continue` mit 10000 und `save` mit 2500 Frames.

`python3 tools/renegade/verify_jubilife_galactic_saves.py START.sav BUILD.sav REFERENZ.sav` prüft die Storyzustände und meldet die Unterschiede. Die Spiel-ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Zufallsstart der Galactic-Doppelschlacht (2026-12-16)

Ein gezielter Vergleich mit fester Emulator-Jahreseinstellung 2004 erfasste den ursprünglichen Kampfsamen in beiden ROMs. Bei Frame 6630 betrug er im Build `0x1800fdcb` und in der Referenz `0x1701231a`. Die gleichzeitig beobachteten VBlank-Zähler waren 65141 und 74693. Die Feld-Kampfdaten erzeugen den Samen aus Datum, Uhrzeit und VBlank-Zähler. Das Setzen des allgemeinen LCRNG-Zustands allein gleicht diesen Startwert deshalb nicht an.

Der Versuch belegt unterschiedliche Startbedingungen für die beiden Kämpfe. Ob sie die gesamte KP- und Rundendifferenz erklären, bleibt offen. Der ROM-Code blieb unverändert. `compare_battle_seeds.py BUILD/run.json REFERENZ/run.json` vergleicht die ersten beobachteten DTO-Samen aus entsprechend instrumentierten Läufen. Die VBlank-Stichprobe kann nach der Erzeugung des DTO liegen.

## Vollständiger Neubau aus Git-Quellstand (2026-12-16)

Der versionierte Stand `cb510fee3` wurde mit `git archive HEAD` in ein separates Verzeichnis entpackt. Die lokale Toolchain und Metroskrew wurden verknüpft. Die bereits vorhandenen Meson-Unterprojekte wurden in das neue Verzeichnis kopiert. Meson lief mit `--wrap-mode=nodownload`, Revision 0 und QEMU für die Metrowerks-Werkzeuge. Nach der Neuerzeugung der Quelldateilisten bestanden alle **14.018/14.018 Build-Schritte (100 %)**.

Die neue ROM unter `../renegade-rebuild-check/build-clean/pokeplatinum.us.nds` und der bisherige Build sind bytegleich. SHA-1 beider Dateien ist `5634ae9a503dd593e70f9e4a2f0727975f522ecb`. Damit ist der Neubau mit den vorhandenen Abhängigkeiten belegt. Eine neue Beschaffung sämtlicher Abhängigkeiten oder ein Hardwaretest wurde nicht durchgeführt. Die Gleichheit zur Renegade-Referenz ist dadurch nicht bewiesen.

## Ressourcen des sauberen Neubaus (2026-12-16)

Der Neubau wurde direkt mit der Renegade-Referenz verglichen. **214/214 NARC-Dateien und 53.301/53.301 gültige Mitglieder (100 %)** stimmen bytegenau überein. Alle übrigen NitroFS-Dateien außerhalb der Overlays stimmen ebenfalls überein. Dazu gehören `data/sound/pl_sound_data.sdat` und `data/sound/sound_data.sdat`. Die SHA-256-Werte stehen im JSON-Manifest.

ARM7 stimmt überein. ARM9 und 116/122 Overlay-Dateien unterscheiden sich weiterhin roh. Die Audioausgabe und die vollständige Engine-Semantik wurden durch diesen Ressourcenvergleich nicht geprüft.

## Galactic-Kampf mit gleichem Kampfsamen (2026-12-16)

Der Libretro-Runner kann bei einem ausdrücklich angeforderten Diagnoseversuch den Samen des ersten initialisierten US-Kampfs setzen. Dazu dienen `--battle-seed 0x12345678` und `--battle-application-pointer` mit der Adresse des Anwendungspointers der jeweiligen ROM. Der Runner protokolliert den Eingriff in `battle_seed_control`. Die Adressen hängen vom Linklayout ab.

Im erneuten Jubilife-Lauf wurde der Samen in beiden ROMs bei Frame 6627 gesetzt. **10/10 Spielstandkategorien (100 %)** stimmen überein. Beide vollständigen Spielstände sind bytegleich und haben SHA-256 `5686e7360fee10eb8d456c78922b93c4f10309bc6f5cc65d894f2b01a723d7cf`. Beide haben 24 KP und den Rundenwert 3. **8/8 Story- und Prüfsummenprüfungen** bestanden.

Der Versuch belegt Gleichheit für diesen kontrollierten Kampf. Die natürliche Zufallsverteilung und alle weiteren Kämpfe bleiben gesondert zu prüfen. Die Spiel-ROM blieb unverändert. **8/8 Runner-Werkzeugtests** bestanden.

## Kontrollierter Rivalenkampf auf Route 203 (2026-12-16)

Mit demselben Kampfsamen bestanden beide ROMs **8/8 Ereignisprüfungen**. **10/10 Spielstandkategorien (100 %)** stimmen überein. Beide Kämpfe verwendeten `0x12345678`. Die Seed-Kontrolle griff in Frame 607 beziehungsweise 608.

Die vollständigen Dateien unterscheiden sich in drei Bytes. Ein Byte liegt im gespeicherten Arbeitsbereich eines Kartenobjekts mit lokaler ID 12 und Bewegungstyp 3. Zwei Bytes gehören zur Prüfsumme des aktiven Normalblocks. Der Arbeitsbereich kann das Verhalten des Objekts beeinflussen. Die Bedeutung des einzelnen Bytes wurde noch nicht vollständig bestimmt.

`compare_save_bytes.py BUILD.sav REFERENZ.sav` meldet Rohunterschiede einschließlich bekannter Kartenobjektbereiche. Der Route-203-Prüfer gibt diese Angaben ebenfalls aus und verlangt ohne `--event-only` weiterhin bytegleiche Dateien. Die ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Bewegungszähler auf Route 203 (2026-12-16)

Das abweichende Byte im Kartenobjekt mit lokaler ID 12 ist das niedrige Byte des 16-Bit-Wartezählers der Bewegungsroutine `sub_02064690`. Die Routine wählt eine Dauer aus 16, 32, 48 oder 64 Updates und zählt sie pro Update herunter. Der Quellfeldname `waitTicks` benennt diesen Zustand jetzt ausdrücklich.

Die Routine mit 272 Bytes stimmt nach Anpassung eines Tabellenzeigers mit der Referenz überein. Alle 17 Aufrufziele stimmen ebenfalls überein. Die Referenzroutine entspricht der sauberen Platinum-ROM und die fünf Tabelleneinträge einschließlich Abschlusswert stimmen überein. **4/4 Routineprüfungen (100 %)** bestanden. Die unterschiedliche Zählerstellung kann durch unterschiedliche Zufalls- oder Update-Zeitpunkte entstehen. Der konkrete Zeitpunkt ihrer Entstehung wurde nicht gemessen.

`python3 tools/renegade/verify_npc_movement_timer.py SAUBERE_ROM REFERENZ_ROM BUILD_ROM BUILD_ELF` wiederholt den Vergleich. Der Build nach der Feldumbenennung ist mit SHA-1 `5634ae9a503dd593e70f9e4a2f0727975f522ecb` unverändert. Eine Gesamtquote für die Rekonstruktion ist weiterhin nicht belegt.

## Externe Aufrufziele der Overlays 61, 66 und 97 (2026-12-16)

Der Symbolvergleich prüft nun auch verschobene ARM9-Aufrufziele anhand der vollständigen Bytes des benannten Build-Symbols am beobachteten Ziel. Mehrdeutige Symbole und abweichende Bytes werden abgelehnt. Der Bericht listet die verwendeten Zuordnungen einzeln auf.

Damit stimmen **753/924 benannte Symbole (81,49 %)** nach den geprüften Relokationen überein. 168 bleiben ungeklärt, drei sind ausgeschlossen. Zuvor waren es 649. Der Lauf weist 53 externe ARM9-Zielpaare mit bytegleichen Symbolinhalten aus. Beispielsweise stimmen die 188 Bytes von `MI_CpuFill8` überein. Die Zuordnung setzt die im Build ermittelte Symbolgröße voraus. Sie beweist keine vollständige Laufzeitgleichheit der aufgerufenen Funktionen.

Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist weiterhin nicht belegt.

## Statische Graswege ab Route 202 (2026-12-16)

`audit_outdoor_grass_access.py BUILD --output BERICHT` verfolgt vom Punkt (180,826) aus begehbare Terrainfelder in der TownsAndRoutes-Matrix. Der Prüfer liest die Kollisionsbits und die Grasarten direkt aus den Landdaten. Andere Bewegungsarten und Übergänge bleiben ausgeschlossen.

Der Lauf erreicht 4.805 Felder. Für **4/37 Karten (10,81 %)** mit aktivierter Landbegegnung in dieser Matrix erreicht er mindestens ein Grasfeld. Es handelt sich um Route 201, 202, 203 und 204 Süd. Das ist eine begrenzte Wegprüfung ab Route 202. Höhen, NPCs, Storyflags, Warps und die tatsächliche Begegnungsauswahl bleiben ungeprüft. Insbesondere belegt das Ergebnis keine Erreichbarkeit aller 493 Arten.

Der ROM-Build blieb unverändert. Drei gezielte Werkzeugtests bestehen. Eine Gesamtquote für die Rekonstruktion ist weiterhin nicht belegt.

## OT-ID-Wiederholung im Thumb-Vergleich (2026-12-16)

Der ARM9-Prüfer führt die kurze Wiederholungsschleife aus `BoxPokemon_InitWith` in Build und Referenz mit vorgegebenen RNG-Werten aus. Er prüft die gespeicherte OT-ID und die Zahl verbrauchter Zufallswerte. Die Referenzmaske wird aus dem ROM-Literal gelesen. Die unterschiedlichen Register- und Stackbelegungen sind für die geprüfte Compilerfassung hinterlegt.

**18/18 Fälle (100 %)** stimmen überein. Die Fälle umfassen drei Persönlichkeitswerte, XOR-Grenzen 0, 7, 8, 127, 128 und 65535 sowie wiederholte Ziehungen. Die Prüfung deckt diese Schleife ab. Der vollständige Pokémon-Initialisierungspfad wird damit nicht ausgeführt. Die Spiel-ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Deklarierte Build-Eingaben (2026-12-16)

Der Ninja-Graph des aktuellen ROM-Ziels enthält **0/30.243 ROM- oder Patchdateien (0 %)** als Eingaben. Die Header-Vorlage wird aus der versionierten Rev.-0-Vorlage erzeugt. `make check-standalone BUILD=build` prüft den Graphen nach dem Build. Der Prüfer erkennt die angegebenen ROM- und Patch-Endungen sowie Referenzverzeichnisse.

Die Prüfung erfasst deklarierte Eingaben. Sie überwacht keine Dateizugriffe während der Meson-Konfiguration oder innerhalb von Werkzeugen. Der zuvor ausgeführte vollständige Neubau aus dem Git-Archiv liefert ergänzende Evidenz. Die Spiel-ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.

## Standardrevision des Builds (2026-12-16)

Make und Meson wählen für einen neuen Build jetzt standardmäßig US-Revision 0. Der Standalone-Prüfer verlangt diese Revision sowie aktivierte Renegade-Header und Archivlängen. Vorhandene Meson-Buildverzeichnisse behalten ihre gespeicherten Optionen.

Die Meson-Standardwerte stimmen in **3/3 geprüften Optionen (100 %)**. `make check-standalone BUILD=build-verify-final` bestand mit **30.243/30.243 geprüften Eingaben** und ohne ROM- oder Patchdateien. Drei Werkzeugtests bestanden. Der neue Build hat weiterhin SHA-1 `5634ae9a503dd593e70f9e4a2f0727975f522ecb`. Eine Gesamtquote für die Spielrekonstruktion ist nicht belegt.

## Reguläre Make-Prüfung (2026-12-16)

Die bisherigen Platinum-Prüfsummen meldeten beim Renegade-Build vier Fehler. Im Renegade-Modus prüft Meson nun den DS-Header, die Dateigrenzen und die NARC-Struktur ohne Referenz-ROM. Die ursprünglichen Prüfsummentests bleiben für den ursprünglichen Buildmodus erhalten.

`make check BUILD=build-verify-final MESON=.toolchain/bin/meson` bestand mit **1/1 Meson-Tests** und **21/21 Strukturprüfungen (100 %)**. Geprüft wurden 214 Archive und 53.301 Mitglieder. Der SHA-1 des Builds blieb `5634ae9a503dd593e70f9e4a2f0727975f522ecb`. Die Strukturprüfung belegt keine vollständige Spielgleichheit.

## Referenz-Prüfsummen der NitroFS-Ressourcen (2026-12-16)

Die reguläre ROM-Prüfung vergleicht jetzt **339/339 Nicht-Overlay-Dateien (100 %)** mit SHA-256-Fingerabdrücken der v1.3.0-Complete-Referenz. Dateipfade, IDs und Größen werden ebenfalls verglichen. Dazu gehören die 214 NARC-Archive und die Audiodateien. Die versionierte Liste enthält ausschließlich Metadaten und Prüfsummen.

`make check` bestand mit **23/23 Prüfungen**. Die Fingerabdrücke lassen sich mit `nitrofs_fingerprints.py REFERENZ_ROM NEUE_JSON` aus der lokal bereitgestellten, anhand ihres SHA-1 geprüften Referenz erzeugen. Das Werkzeug überschreibt keine vorhandene Datei. ARM9, ARM7 und Overlay-Inhalte bleiben gesondert zu prüfen. Die Spiel-ROM blieb unverändert. Eine globale Umsetzungsquote ist weiterhin nicht belegt.
