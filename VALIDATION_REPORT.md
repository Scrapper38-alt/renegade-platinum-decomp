## Build-Hilfe (2026-12-16)

`tools/renegade/build_reconstruction.sh build-portable-check` erstellte eine
frische Meson-Konfiguration und führte alle 14.018 Buildschritte aus.
Der SHA-1 der ROM blieb `5634ae9a503dd593e70f9e4a2f0727975f522ecb`.
Verwendet wurden die lokal bereitgestellten SDK-, QEMU- und Fedora-Werkzeuge.
Eine Installation der Voraussetzungen übernimmt das Skript nicht.

## Sandgem ab dem ersten Rivalen-Spielstand (2026-12-16)

melonDS DS 1.4.0 führte die mit `make_sandgem_lab_inputs.py` erzeugten Eingaben
in beiden ROMs aus. Je 42.810 Eingabeframes, fünf abgewehrte wilde Begegnungen
und **3/3 identische Bildmesspunkte**. Die physischen Framezahlen waren 48.362
und 48.361. Der Runner meldete keine RAM-Schreibzugriffe. Die Ausgangsstände
stammen aus den vorherigen Starter-Läufen. Der letzte Stand wurde nicht im
Spiel gespeichert. Die Bilder allein belegen keine vollständige Storyprüfung.

## PC-Einstellungen beim Spielstandwechsel (2026-12-16)

Der Vergleich liest zusätzlich die PC-Einstellungen aus `PCBoxes`.
Fachnamen werden bis zum Zeichenende verglichen. Die Fachauswahl, 18
Hintergründe und deren Freischaltungen werden ebenfalls verglichen.
Die vorhandenen beidseitigen Wechselstände bestehen erneut mit **10/10
Kategorien je Richtung** und gültigen Prüfsummen. Es handelt sich um
vorbereitete Teststände. 13 Werkzeugtests bestanden.

## Erfahrung und Level (2026-12-16)

`verify_level_growth.py BUILD REFERENZ LINKMAP` führt den kompilierten
Levelalgorithmus beider ROMs aus. **2.400/2.400 Fälle** stimmen mit der
Tabellenauswertung überein. Die acht Wachstumstabellen sind bytegleich.
Die beiden Aufrufziele werden auf vollständige Codegleichheit nach Prüfung
der Aufrufadressen geprüft. Artendatenabfrage und Tabellenladen werden
modelliert. Der Test umfasst Schwellen, Nachbarwerte und Zahlenbereichsgrenzen.

## Initialisierung nach Geschlecht und Wesen (2026-12-16)

Die beiden zuvor numerisch benannten Routinen zur Pokémon-Initialisierung
und Persönlichkeitswahl wurden umbenannt. Der vollständige ROM-Neubau gelang.
Sein SHA-1 blieb `5634ae9a503dd593e70f9e4a2f0727975f522ecb`. Damit ist die
Bytegleichheit zum vorherigen Build für diese Änderung belegt.

## Verschobene Thumb-Aufrufe in Overlays (2026-12-16)

Der Prüfer folgt abweichend kodierten Thumb-Aufrufen bis zu sechs Ebenen tief.
Die vollständigen benannten Routinen müssen bis auf geprüfte Aufrufverschiebungen
übereinstimmen. Andere Byteabweichungen werden abgelehnt. Der Vergleich liefert
**58 ARM9-Zielpaare**, darunter zusätzlich `PCBoxes_BufferBoxName` und
`Party_GetPokemonBySlotIndex`. Die Zahl zugeordneter Overlay-Funktionen
bleibt bei 761/924. Drei Werkzeugtests bestanden.

## Kraftreserve in der KI-Schadensberechnung (2026-12-16)

`verify_hidden_power_ai_damage.py BUILD REFERENZ LINKMAP` prüft den
Verzweigungseinstieg und führt den kompilierten Kraftreserve-Zweig beider
ROMs für **4.096/4.096 Fälle** aus. Die Fälle umfassen alle Kombinationen der
unteren zwei Bits der sechs IVs. IV-Zugriffe und Division sind modelliert.
Die weitere Schadensbewertung ist nicht Teil dieses Tests.

## Kraftreserve in der Trainer-KI (2026-12-16)

`verify_hidden_power_ai.py BUILD REFERENZ LINKMAP` führt den Einstieg und
Kraftreserve-Pfad von `TrainerAI_MoveType` für **16.384/16.384 Fälle** in beiden
ROMs aus. Die Fälle kombinieren alle unteren zwei IV-Bits mit vier Angreiferplätzen.
Der Divisionsaufruf wird geprüft und modelliert. Andere Attacken und die
Schadensbewertung der KI sind nicht Teil dieses Tests.

## Kraftreserve im Kampf (2026-12-16)

`verify_hidden_power_battle.py BUILD REFERENZ LINKMAP` führt die kompilierte
Kampfroutine in beiden ROMs für **16.384/16.384 Fälle** aus. Die Fälle umfassen
alle Kombinationen der unteren zwei Bits der sechs IVs für jeden der vier
Angreiferplätze. Der Prüfer modelliert den BattleContext, den Skriptiterator
und die Division. Er prüft die Aufrufziele. Die vollständige Kampfsteuerung
und die Trainer-KI werden dadurch nicht ausgeführt.

## Kraftreserve im Feld (2026-12-16)

`verify_hidden_power_field.py BUILD REFERENZ LINKMAP` führt die Feldroutine
beider ROMs für **16.384/16.384 Fälle** aus. Die Fälle umfassen alle unteren
zwei IV-Bits und beide optionalen Ausgabezeiger. Die Zieladressen der sechs
IV-Aufrufe und beider Divisionsstellen werden geprüft. Die aufgerufenen
Hilfsfunktionen sind modelliert. Kampf und Trainer-KI bleiben außerhalb dieses Tests.

## Skriptmakros für drei Karten (2026-12-16)

Die Skriptmitglieder 283, 130 und 113 entsprechen nach dem Neubau vollständig
der Referenz. Geprüft wurden 584, 467 und 94 Bytes. Der ROM-Hash blieb
unverändert. Die Änderung ersetzt rohe Befehlswerte durch vorhandene Makros.

## Kontrolllauf der Schleiede-Szene (2026-12-16)

Ein zweiter Lauf derselben Referenz-ROM mit identischem Spielstand und
Eingaben wich bei Frame 10.000 und 16.000 vom ersten Referenzlauf ab.
Bei Frame 23.000 und 28.000 waren beide Referenzläufe identisch. Die
Abweichungen betreffen auch im Kontrolllauf den oberen rechten Bildbereich.
Damit sind einzelne Bildabweichungen bei diesem Ablauf innerhalb derselben
ROM reproduziert. Die Ursache ist ungeklärt. Der Kontrolllauf belegt keine
vollständige Bildgleichheit des Builds. Die ROM wurde nicht verändert.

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

## Wildbegegnungen: getrennte Overlay- und ARM9-Aufrufziele (2026-12-16)

Der aktuelle Encounter-Aufrufgraph vergleicht **37/37 native Routinen** nach Normalisierung der Aufrufadressen; zusätzlich sind 47 externe ARM9-Routinen bytegleich. Die separate Overlay-6-Prüfung bestätigt **7/7 erreichbare Helfer**. Fünf dieser Overlay-Ziele waren zuvor fälschlich im ARM9-Zähler als offen enthalten.

Nach dieser Trennung sind **554/643 ARM9-Ziele (86,16 %)** abgeglichen; 89 bleiben ungeklärt, bei null widersprüchlichen Zuordnungen. Das belegt keine Laufzeitgleichheit: Die zuvor beobachtete Wildbegegnungs-Abweichung ist weiterhin offen. `test_verify_encounter_call_graph.py` prüft die Trennung im Berichtswerkzeug. Die Spiel-ROM blieb unverändert; eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Skriptarchive des aktuellen Builds (2026-12-16)

Im Skriptarchiv des aktuellen ROM-Builds stimmen **215/215 veränderte Skript-Mitglieder (100 % dieses Bestands)** bytegenau mit Renegade Platinum v1.3.0 überein. Der Vergleich umfasste alle gültigen Einträge; kein Zielindex fehlte und es gab keine ungültigen Mitglieder. SHA-1 des geprüften `scr_seq.narc`: `6e433f3845ffc164140b0ac96eff299a564119ab`.

`audit_script_members.py` wiederholt den Vergleich gegen die saubere ROM und die Renegade-Referenz. Bytegleichheit des Skriptarchivs belegt für sich allein keine vollständige Laufzeit- oder ROM-Äquivalenz. Die Spiel-ROM blieb unverändert; eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Wiederprüfung der Overlay-Diagnose (2026-12-16)

Die Neuprüfung vergleicht den Build, die saubere US-Rev.-0-ROM und die Renegade-Referenz. 117 Overlays sind zwischen sauberer ROM und Ziel unverändert. Drei davon, 61, 66 und 97, haben im Build andere Dateilängen. Overlay 97 enthält das Hauptmenü mit GBA-Migration. Seine Datei ist im Build um 1.280 Bytes kürzer. Die Prüfroutine kann diese Längendifferenz derzeit nicht auf einzelne Funktionen oder Datenbereiche zurückführen.

Für die 114 gleich langen Overlay-Dateien wurden 167.052 Bytes Thumb-Aufrufe mit identischen absoluten Zielen und 51.832 Bytes mögliche interne Zeigerverschiebungen gefunden. 34.564 Bytes Aufrufmuster sowie 10.892 weitere Bytes bleiben ungeklärt. Diese Musteranalyse ist eine Diagnose über gemischte Code- und Datenbereiche. Sie ersetzt keinen Funktionsvergleich. GBA-Save-Migration und die übrigen Funktionen der drei Overlays brauchen gezielte Prüfung.

Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Overlay-Adressen im Rohvergleich (2026-12-16)

Der Diagnosevergleich betrachtet die **117 Overlays**, die zwischen sauberem Platinum und der Referenz unverändert sind. Bei 114 davon sind die Dateilängen im Build und in der Referenz gleich. Die Overlays 61, 66 und 97 sind im Build 96, 32 beziehungsweise 1.280 Bytes kürzer als in beiden ROMs. Die Größenabweichungen gehören damit zum Platinum-Decomp-Build und nicht zu Renegade-spezifischen Änderungen. Die GBA-Migration in Overlay 97 ist semantisch noch nicht geprüft.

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

## Aktuelle Validierung (2026-12-15)

Der erneute Voll-ROM-Abgleich ordnet alle 16 abweichenden benannten Pfade NARC-Archiven zu. Von 214 gemeinsamen Archiven sind 198 byteidentisch. Bei den übrigen 16 findet der Membervergleich **0 abweichende gültige Zielmember**. Containeraufbau, Padding und ungültige Zieleinträge können abweichen. Die 32 ungültigen Zieleinträge bleiben ausgeschlossen. Beide ROM-Header haben Revision 1. ARM9 und Overlay-Verhalten sind weiterhin nicht vollständig gleichgeprüft.

Vollbuild erfolgreich, SHA-1 `e05812fceb2aa57a10454cbd7670fc2158b7f67e`. Die **6.492/6.492 (100 %)** vergleichbaren geänderten NARC-Member und **215/215 (100 %)** geänderten Script-Member sind byteidentisch. 32 ungültige Zielmember sind ausgeschlossen. Die ausgewählten Engine-Prüfungen bestehen zu **58/58 (100 %)**. ARM9 und Overlays bleiben verschieden. Eine Gesamtquote und vollständige Spielgleichheit sind nicht nachgewiesen.

## Historischer Stand (2026-12-14)

- Route 208 Gate (Member 111), Eterna City Condominiums 1F (Member 84) und Eterna City Pokécenter 1F (Member 75) stimmen bytegenau mit ihren Ziel-Script-Membern überein. Pokécenter-Entry-Offsets `[34, 46, 65, 95, 126, 382, 548, 579]` stimmen ebenfalls.
- Letzter Vollbuild erfolgreich; SHA-1 `06cc45b21011ba36ae87e2e0769499a94b880645`. Byteidentität: **6.442/6.492 (99,23 %) vergleichbarer geänderter NARC-Member** und **165/215 (76,74 %) geänderter Scripts**. Das sind keine Gesamtumsetzungsquote und keine Gesamt-ROM-Gleichheit.
- Noch 50 vergleichbare geänderte NARC-Member weichen ab. Gesamt-ROM-Abgleich: 20 benannte Pfade und 304 FAT-Einträge verschieden; ARM7 identisch, ARM9 und Overlays verschieden. Ziel Rev 1, Build Rev 0. Emulator-, Hardware- und Speicherstandtests sind offen.
- Aktuelle Pokécenter-Audits: `.toolchain/tmp/script-audit-pokecenter-movement-shared.json`, `.toolchain/tmp/narc-coverage-pokecenter-shared.json`, `.toolchain/tmp/current-vs-renegade-pokecenter-shared.json`.
## Distortion World B7F: Script-Member bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 388 stimmt **1.032/1.032 Byte** mit der Renegade-Referenz überein; alle Einstiegsoffsets `[26, 30, 68, 114, 153, 283]` stimmen. Die positionabhängigen Cyrus-/Cynthia-Pfade teilen jetzt korrekt die Zielbewegungsroutinen; der Endmarker ist im nativen Script exakt zweibyte-kodiert.
- Vollständiger US-Rev.-0-ROM-Build erfolgreich; SHA-1 `2d58676b5ca47dbda1a41f898bb48f9c16585220`. NARC-Byteidentität: **6.439/6.492 (99,18 %)**; Script-Member-Identität: **162/215 (75,35 %)**. Das sind geprüfte Member-Bytevergleiche, keine Gesamtumsetzungsquote und keine Gesamt-ROM-Gleichheit.
- Der ROM-Vergleich weist weiterhin 20 geänderte benannte Pfade und 304 geänderte FAT-Einträge aus; ARM7 stimmt, ARM9 und Overlays weichen ab. Ziel Rev 1, Build Rev 0. Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-b7f-endmarker.json`, `.toolchain/tmp/narc-coverage-b7f-endmarker.json`, `.toolchain/tmp/current-vs-renegade-b7f-endmarker.json`.

## Route 211 East: Script-Member bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 452 stimmt **1.192/1.192 Byte** mit dem Ziel überein; alle acht Einstiegsoffsets `[34, 141, 164, 185, 208, 284, 310, 423]` stimmen. Enthalten sind die Signpost-Daten, Honey-Tree-Artenauswahl, Entei-Portalpfade, vier positionsspezifische Collector-Szenen sowie die Zielbewegungsfolge.
- Vollständiger US-Rev.-0-ROM-Build erfolgreich; SHA-1 `0caf0b591e062bb01cd0efd05af6f9aee54c6d61`. Byteidentität: **6.438/6.492 vergleichbare geänderte NARC-Member (99,17 %)** und **161/215 geänderte Scripts (74,88 %)**. Diese Werte betreffen ausschließlich geprüfte Member-Byteidentität, nicht die Gesamtumsetzung oder ROM-Identität.
- ROM-Vergleich weiterhin 20 geänderte benannte Pfade/304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden. Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-after-route211-movement-order.json`, `.toolchain/tmp/narc-coverage-after-route211-movement-order.json` und `.toolchain/tmp/current-vs-renegade-after-route211-movement-order.json`.
## Current status

## Distortion World B7F: Cyrus-Kampfpfade und Cynthia-Interaktion erweitert (2026-12-14)

- Rekonstruiert sind Cynthias Spielernamen-Puffer und Blick zum Spieler, die Teamgrößen-Prüfung vor Cyrus' Kampf, der zusätzliche Trainerkampf, Heilung, Cyrus' Anschlussdialog sowie der Ein-Pokémon-Hinweis. Alle sechs Script-Einstiegsadressen stimmen mit dem Ziel überein. Member 388 ist noch nicht bytegenau: **896/1.032 Byte**, 474 abweichende Bytes, gemeinsamer Präfix 74 Byte. Zielbewegungen und restliche Script-Bytefolge bleiben offen.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `5d296dcfccbf36b6311145c14b8a4ed90ccb96b7`. Byteidentität: **6.437/6.492 geänderte NARC-Member (99,15 %)** und **160/215 geänderte Scripts (74,42 %)**. Das sind eng begrenzte Byteidentitätswerte und kein Maß für die Gesamtumsetzung.
- ROM-Vergleich weiterhin 20 geänderte benannte Pfade/304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden. Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-after-b7f-cynthia-dialog-layout.json`, `.toolchain/tmp/narc-coverage-after-b7f-cynthia-dialog-layout.json` und `.toolchain/tmp/current-vs-renegade-after-b7f-cynthia-dialog-layout.json`.
## Celestic Town: GS-Ball-Ereignis bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 1086 stimmt **1.068/1.068 Byte** mit dem Ziel überein; alle 13 Einstiegsoffsets stimmen. Das native Script bildet GS-Ball-/Seal-Bag-Geschenk, Ablehnungs- und Wiederholungswege, Ältesten-Dialoge sowie Zielbewegungen ab.
- Vollständiger US-Rev.-0-ROM-Build erfolgreich; SHA-1 `c33a2a8754323f57d551f3107210a27a885b83b6`. Vergleichbare geänderte NARC-Member: **6.437/6.492 (99,15 %)**; geänderte Script-Member: **160/215 (74,42 %)**. Das sind Byteidentitätswerte im geprüften NARC-Umfang, kein Gesamtfortschrittswert und keine Gesamt-ROM-Gleichheit.
- Der ROM-Vergleich weist weiterhin 20 geänderte benannte Pfade und 304 geänderte FAT-Einträge aus; ARM7 stimmt, ARM9 und Overlays weichen ab; Ziel ist Rev 1, Build Rev 0. Emulator-/Laufzeit- und Speicherstandtests sind offen. Audits: `.toolchain/tmp/script-diagnostics-after-celestic-gs-ball-movement.json`, `.toolchain/tmp/narc-coverage-after-celestic-gs-ball.json` und `.toolchain/tmp/current-vs-renegade-after-celestic-gs-ball.json`.

- Latest source batch: Distortion World B7F member 388 has all six entry offsets aligned; it remains 896/1,032 bytes with 474 differences. Celestic Town member 1086 remains byte-exact at 1,068/1,068 bytes.
- Fresh audit: **6,437/6,492 NARC members (99.15%)** and **160/215 changed scripts (74.42%)** byte-identical. These are scoped metrics, not overall implementation completion or whole-ROM identity.
- Full US Rev 0 ROM build succeeded; SHA-1 `5d296dcfccbf36b6311145c14b8a4ed90ccb96b7`. Whole-ROM comparison still shows 20 changed named paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ. Runtime and save-compatibility testing remain open. Audits: `.toolchain/tmp/script-diagnostics-after-b7f-cynthia-dialog-layout.json`, `.toolchain/tmp/narc-coverage-after-b7f-cynthia-dialog-layout.json`, and `.toolchain/tmp/current-vs-renegade-after-b7f-cynthia-dialog-layout.json`.

## Latest diagnostic tooling

The script-member audit resolves relative `ScriptEntry` pointers to member offsets alongside byte differences. Latest report: `.toolchain/tmp/script-diagnostics-after-victory-road-layout-v5.json`. Victory Road 1F Room 2 member 270, Oreburgh City South House member 70, Wayward Cave 1F member 318, Foreign Building member 122, Eterna City South House member 90, and Oreburgh Mine member 215 match all bytes; the changed script archive has 159/215 exact members (73.95%).

## Snowpoint City East House tutor and Super Rod event (exact member match)

Script member 181 matches all **757/757 target bytes**, including entry offsets `[14, 104, 147]`. Reconstructed the Expert Man trendy-saying dialogue, Hiker move-tutor and shard-payment paths, and the one-time Super Rod gift and repeat-visit dialogue. Current changed-NARC identity is **6,428/6,492 (99.01%)** and changed-script identity **151/215 (70.23%)**. These compare archive payloads only. Full ROM linking, runtime and save compatibility remain unverified. Audits: `.toolchain/tmp/script-diagnostics-after-snowpoint-east-house-exact.json` and `.toolchain/tmp/narc-coverage-after-snowpoint-east-house-exact.json`.

## Stark Mountain Room 1 Red Chain and Groudon event (exact member match)

Added the third script entry for the hidden Red Chain rift interaction, target Red Chain check, Groudon battle at level 70 and capture/escape/blackout outcomes. Member 284 matches all **808/808 target bytes**, including entry offsets `[14, 24, 342]`. Changed-NARC identity is **6,426/6,492 (98.98%)** and changed-script identity **149/215 (69.30%)**. These compare archive payloads only. Full ROM linking, runtime and save compatibility remain unverified. Audits: `.toolchain/tmp/script-diagnostics-after-stark-mountain-room1-exact.json` and `.toolchain/tmp/narc-coverage-after-stark-mountain-room1-exact.json`.

## Pastoria Great Marsh Safari event (exact member match)

Implemented both Safari-end party-form reversion paths, the PC storage route, Matchup Checker grant parameters, and the target movement data layout. Script member 129 matches all **898/898 target bytes**, with entry offsets `[32, 34, 106, 143, 182, 225, 30]`. Current changed-NARC identity is **6,428/6,492 (99.01%)** and changed-script identity **151/215 (70.23%)**. These compare archive payloads only. Full ROM linking, runtime and save compatibility remain unverified. Audits: `.toolchain/tmp/script-diagnostics-after-pastoria-safari-exact.json` and `.toolchain/tmp/narc-coverage-after-pastoria-safari-exact.json`.

## Route 209 Gate to Hearthome rival and maid event

Script member 112 matches all **804/804 target bytes**, including entry offsets `[14, 33, 179]`. Reconstructed the position-specific rival challenge and starter-dependent teams, post-battle maid scene, rival departure movement paths and route flags. Current changed-NARC identity is **6,426/6,492 (98.98%)** and changed-script identity is **149/215 (69.30%)**. These percentages describe comparable archive members only, not overall game completion or whole-ROM identity. The latest full ROM predates this source batch; linking remains blocked by missing 32-bit `mwccarm` libc. Emulator and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-route209-gate-exact.json` and `.toolchain/tmp/narc-coverage-after-route209-gate-exact.json`.

## Fullmoon Island Forest legendary events

Script member 282 matches all **712/712 target bytes**, including entry offsets `[14, 16, 153]`. Reconstructed Cresselia's level-68 capture event and Lunar Wing reward, the Soul Dew carving/menu, and the Latias/Latios level-68 encounters with target spawn, capture, escape and cleanup flows. Changed-NARC identity is **6,424/6,492 (98.95%)** and changed-script identity is **147/215 (68.37%)**; these measure comparable changed NARC payloads only. The latest full ROM predates this source change; linking remains blocked by missing 32-bit `mwccarm` libc. Emulator and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-fullmoon-island-exact.json` and `.toolchain/tmp/narc-coverage-after-fullmoon-island-exact.json`.

## Eterna Galactic Building 4F

Script member 82 now matches all **678/678 target bytes**, including all seven entry offsets. Reconstructed Jupiter's battle and direction-specific rescue movements, the two Pokémon cry handlers, the rescued Pokéfan and Porygon offer/decline/party-full/nickname flows. Changed-NARC identity is **6,423/6,492 (98.94%)** and changed-script identity is **146/215 (67.91%)**; these figures measure comparable changed NARC payloads only. The latest full ROM predates this source batch; linking remains blocked by missing 32-bit `mwccarm` libc. Emulator and save compatibility are untested. Audits: `.toolchain/tmp/script-diagnostics-after-eterna-galactic-4f-exact.json` and `.toolchain/tmp/narc-coverage-after-eterna-galactic-4f-exact.json`.

## Iron Island exterior Riley and Steel-type Master

Script member 324 now matches all **756/756 target bytes**, including the four entry offsets. The source preserves the duplicated unreferenced Riley and ship routines found in the target archive, target flow layout, Steel Master flag `0x08E6`, battle and Iron Plate reward. The script NARC build and per-member audit passed. Changed-NARC identity is **6,422/6,492 (98.92%)** and changed-script identity is **145/215 (67.44%)**; these measure byte identity in comparable changed NARC payloads only. The latest complete ROM is older than this source batch; the full link remains blocked on the missing 32-bit `mwccarm` runtime. Runtime and save compatibility are not tested. Audit reports: `.toolchain/tmp/script-diagnostics-after-iron-island-exact.json` and `.toolchain/tmp/narc-coverage-after-iron-island-exact.json`.


## Latest exact script batch: Old Chateau Dining Area

Script NARC member 333 matches all 468 target bytes. Restored the Old Man's transition and departure, the Ghost Maid and both Ghost Old Man handlers, their target movement sequences, and the Old Gateau gift path. Full US Rev 0 build SHA-1: `871573550ba0818955c95ffe247c2935f7413006`. Changed-NARC identity is 6,415/6,492 (**98.81%**); changed script archive identity is 138/215 (**64.19%**). These are scoped NARC payload metrics, not whole-ROM identity or total game completion. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-old-chateau-exact.json`, `.toolchain/tmp/script-diagnostics-old-chateau-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-old-chateau-exact.json`.


## Latest exact script batch: Vista Lighthouse

Script NARC member 171 matches all 684 target bytes. Reconstructed the target handler ordering, duplicate Volkner movement paths, Electric Master party gate, reward and repeat flow, and party-healing battle-loss path. Full US Rev 0 build SHA-1: `3aec3b4a5b6967c8189f683cef8d5f7d0e87e97e`. Changed-NARC identity is 6,416/6,492 (**98.83%**); changed script archive identity is 139/215 (**64.65%**). These are scoped NARC payload metrics, not whole-ROM identity or total game completion. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-vista-lighthouse-exact.json`, `.toolchain/tmp/script-diagnostics-vista-lighthouse-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-vista-lighthouse-exact.json`.

## Latest implementation audit

- Champion Room script member 196 matches all 424 target bytes, including random selection among Cynthia and three Renegade teams. Changed trainer data is already exact across 759 `trdata` and 852 `trpoke` target-changed entries. Build SHA-1: `a838f387ca195b04068ac5811cc81bd59206efcc`; changed-NARC identity: **6,374/6,492 (98.18%)**. Whole-ROM comparison remains 20 changed paths and 304 changed FAT entries. Runtime and save compatibility remain untested.

- Route 209 Lost Tower script member 442 matches all 349 target bytes, including the Scientist's Reaper Cloth gift and the Ghost Master's single-Ghost challenge, loss recovery, reward, and repeat flow. Build SHA-1: `c9be3c0a26b03c681eb4a19613b64ab5285af21b`; changed-NARC identity: **6,373/6,492 (98.17%)**. Whole-ROM comparison remains 20 changed paths and 304 changed FAT entries. Runtime and save compatibility remain untested.

- Route 218 script member 474 matches all 528 target bytes. The target Guitarist flag, honey-tree script alignment, and shared species-helper return offset match byte-for-byte. Build SHA-1: `6524c03ddf2cdf334b3ca194b30723b94d7ac422`; changed-NARC identity: **6,372/6,492 (98.15%)**. Whole-ROM comparison remains 20 changed paths and 304 changed FAT entries. Runtime and save compatibility remain untested.

- Route 226 script member 1121 matches all 423 target bytes. Wyver’s prompt, trainer flag `0x08CA`, post-battle badge sequence and Edmund’s party gate/reward/loss flow match the target script layout. Build SHA-1: `6a685e7b4b1e6ff550a27b0b1508f9b92926c8a6`; changed-NARC identity: **6,371/6,492 (98.14%)**. Whole-ROM comparison remains 20 changed paths and 304 changed FAT entries. Runtime and save compatibility remain untested.

- Route 217 script member 471 matches all 440 target bytes. The event grants the Ice Stone once using Renegade's repurposed item slot 457, shows the repeat boulder message, and restores Maylene's TM52 Focus Blast gift (99 copies) and movement. Full-ROM SHA-1: `0cdc16922c64ec5cacc99694eb442d1d545c7b56`; scoped NARC identity: 6,349/6,492 (**97.80%**), with 143 mismatches and 32 unavailable/invalid entries excluded. Whole-ROM comparison reports 20 changed named paths and 304 FAT entries. Runtime remains untested.

- Newmoon Island Forest script member 363 matches all 354 target bytes. Its access gates, Darkrai level 68 encounter, caught-state flow, blackout, and return-to-harbor sequence match the target script. Full-ROM SHA-1: `fe21a6988db7e1f2d8328c17f30fb4e2ff3a5442`; scoped NARC identity: 6,348/6,492 (**97.78%**), with 144 mismatches and 32 unavailable/invalid entries excluded. Whole-ROM comparison reports 20 changed named paths and 304 FAT entries. Runtime remains untested.

- Pastoria City North House script member 134 matches all 362 target bytes, including the Lapras gift flags, distinct decline/full-party responses, and naming flow. Full-ROM build succeeded; scoped NARC identity is 6,347/6,492 (97.77%). Runtime remains untested.

## Completed

- The clean US Rev 0 ROM supplied in the project folder hashes to `ce81046eda7d232513069519cb2085349896dec7`, matching the documented upstream base hash. It is not in Git.
- The unmodified upstream checkout built as both US Rev 1 and US Rev 0, with exact matches to documented hashes `0862ec35b24de5c7e2dcb88c9eea0873110d755c` and `ce81046eda7d232513069519cb2085349896dec7`, respectively. The build directory currently contains Rev 0.
- The official v1.3.0 Complete patch was applied to the supplied clean ROM. The generated reference remains outside Git and hashes to `d4ee068b7e0a19a848436369f145e3154afe13ca`.
- A reusable NitroFS inventory/diff script and NARC member comparison script are in `tools/renegade/`. Raw outputs are stored outside Git under `../reference-material/rom-diff/`.
- Initial clean-to-reference comparison found 30 named NitroFS paths changed; ARM9 differs and ARM7 is byte-identical. Both ROMs have 122 ARM9 overlay records.

## Latest implementation audit

- Iron Island B3F script member 330 now matches byte-for-byte (141/141 bytes). Its Iceberg/Iron Ruins warp gate checks for Relicanth, Wailord, and `FLAG_GALACTIC_LEFT_LAKE_VALOR`, while retaining the platform-lift initialization and Regi-ruins state reset.

- Route 225 Heather script member 486 now matches byte-for-byte (186/186 bytes). The optional challenge has the target yes/no prompt, victory fanfare, persistent flag, and decline/loss/post-battle paths.

- Route 230 Luna script member 1123 now matches byte-for-byte (205/205 bytes). The flow includes the target yes/no prompt, badge fanfare, reference flag `0x08CE`, and decline/loss/post-battle paths.

- Route 219 Water Master script member 477 now matches byte-for-byte (266/266 bytes). The reference prize is the Splash Plate, its persistent state uses flag `0x08E8`, and a lost challenge heals the party and displays the target dialogue.

- Route 204 North script member 431 now matches byte-for-byte (238/238 bytes), including the target TM78 gift and the target handler order.

- Solaceon Northeast House script member 1082 now matches byte-for-byte (404/404 bytes). Magmar, Slugma, and Magmortar follow the reference rejection dialogue; the other supported species take the wish sequence.

- Solaceon Ruins Room 1 Psychic Master script member 250 now matches byte-for-byte (271/271 bytes), including the Mind Plate, repeat flag `0x08EB`, and party healing after a loss.

- At earlier checkpoints the audit was 6,335/6,492 (97.58%), 6,336/6,492 (97.60%), 6,337/6,492 (97.61%), and 6,338/6,492 (97.63%); the current audit is documented above.

- Mt. Coronet 1F North Room 2 script member 233 now matches byte-for-byte (116/116 bytes). The dynamic Iceberg Ruins warp follows the target checks for Relicanth, Wailord, and `FLAG_GALACTIC_LEFT_LAKE_VALOR`; the Regi-ruins state reset remains. The fresh changed-NARC audit is 6,328/6,492 (**97.47%**), with 164 mismatches and 32 unavailable target entries excluded. This remains a NARC payload identity metric only. Map script archive rebuilt; full-ROM build and emulator validation remain outstanding. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-north-ruins-exact.json`.

- Route 218 Gate to Jubilife City script member 475 now matches byte-for-byte (214/214 bytes). The fisherman now gives the target Old Rod and ten Dive Balls, using the existing imported target dialogue and item IDs; script handlers follow target order. The fresh changed-NARC audit is 6,327/6,492 (**97.46%**), with 165 mismatches and 32 unavailable target entries excluded. This remains a NARC payload identity metric only. Map script archive rebuilt; full-ROM build and emulator validation remain outstanding. Audit: `.toolchain/tmp/narc-coverage-after-route218-diving-balls-exact.json`.

- Solaceon Ruins Room 2 script member 253 now matches byte-for-byte (216/216 bytes). The Hiker reward was corrected from Green Shard to Choice Scarf, matching the official v1.3.0 item-location documentation; the script blocks were reordered to match target offsets. The fresh changed-NARC audit is 6,326/6,492 (**97.44%**), with 166 mismatches and 32 unavailable target entries excluded. This is NARC payload identity only. Map script archive rebuilt; full-ROM build and emulator behavior are unverified. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-ruins-script-correction.json`.

- Canalave City Southeast House script member 45 now matches byte-for-byte (121/121 bytes). Moving the Lass handler before the Ace Trainer helper routines and removing the final three alignment bytes reproduced the target member. The fresh changed-NARC audit is 6,324/6,492 (**97.41%**), with 168 mismatches and 32 unavailable target entries excluded. This remains a NARC payload identity metric, not overall reconstruction or whole-ROM identity. Map script archive rebuilt; full-ROM build and emulator behavior are unverified. Audit: `.toolchain/tmp/narc-coverage-after-canalave-southeast-script-exact.json`.

- Route 206 Cycling Road South Gate script member 436 now matches byte-for-byte (264/264 bytes). Reordering `GoThroughMtCoronet`, the Force Biking helpers, and the two movement blocks aligned every entry and relative movement target. The fresh changed-NARC audit is 6,325/6,492 (**97.43%**), with 167 mismatches and 32 unavailable target entries excluded. This remains a NARC payload identity metric only. Map script NARC rebuilt successfully; full-ROM build and runtime are unverified. Audit: `.toolchain/tmp/narc-coverage-after-route206-script-exact.json`.

- Twinleaf Rival House 2F script member 1054 now matches byte-for-byte (184/184 bytes) after moving the Wii and PC handlers before the movement data. The fresh changed-NARC audit is 6,323/6,492 (**97.40%**), with 169 mismatches and 32 unavailable target entries excluded; all remaining mismatches are in `scr_seq.narc`. This is NARC payload identity only. Map archives rebuilt; full-ROM build and emulator behavior remain unverified. Audit: `.toolchain/tmp/narc-coverage-after-twinleaf-rival-house-script-order.json`.

- Reordered the seven movement blocks in the Mt. Coronet 1F South Cyrus scene to match target relative offsets. Script member 223 now matches byte-for-byte. The updated scoped changed-NARC audit is 6,322/6,492 (**97.38%**); 170 members differ and 32 unavailable target entries are excluded. The map/script NARC build succeeded; emulator behavior and a current full-ROM build remain unverified. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-1f-south-order.json`.

- Grand Lake Route 213 Lobby now includes the target Black Belt and Hiker, corrected the Ace Trainer's target location, and adds their imported Electivire/Magmortar dialogue. Event member 362 matches all 200 target bytes. Scoped changed-NARC identity is 6,321/6,492 (**97.37%**); 171 members differ and 32 unavailable target entries are excluded. Script member 462 is 212/312 bytes and remains different; runtime is untested. Map NARCs build successfully, while the full ROM build still stops at the MWCC compile of unchanged `src/string_template.c`. The ROM SHA-1 remains `7a931dd4ce0053c8188b652717e381ee87d3da57`. Audit: `.toolchain/tmp/narc-coverage-after-grand-lake-lobby.json`.

- Old Chateau Dining Room now contains its target Maid and two old-man ghost objects. Event member 285 matches all 240 target bytes. Scoped changed-NARC identity is 6,320/6,492 (**97.35%**); 172 members differ and 32 unavailable target entries are excluded. Script member 333 is still only 152/468 bytes; the added handlers are placeholders and runtime is untested. Map NARCs build successfully, but the full ROM build still stops at the MWCC compile of unchanged `src/string_template.c`; the ROM remains the previous successful SHA-1 `7a931dd4ce0053c8188b652717e381ee87d3da57`. Audit: `.toolchain/tmp/narc-coverage-after-old-chateau-dining.json`.

- Route 212 North now restores all 40 target object slots, the two missing coordinate triggers, target story visibility flags, and imported handlers for the Galactic grunts and TV crew. Event member 353 matches all 1,444 target bytes. Scoped changed-NARC identity is 6,319/6,492 (**97.34%**); 173 members differ and 32 unavailable target entries are excluded. Script member 453 remains partial (908 vs. 1,540 target bytes), so the scene flow is not fully reconstructed and runtime is untested. Map NARCs build successfully, but the full ROM build still stops at the MWCC compile of unchanged `src/string_template.c`. The ROM SHA-1 remains the last successful build `7a931dd4ce0053c8188b652717e381ee87d3da57`. Audit: `.toolchain/tmp/narc-coverage-after-route-212-north.json`.

- The Pokémon Mansion Maid Room source now has the four target NPCs and their imported dialogue/state flags. Event member 355 matches the target byte-for-byte. The updated changed-NARC audit finds 6,318/6,492 comparable members (**97.32%**), with 174 differing and 32 unavailable target entries excluded. The map/script NARC files were regenerated, but the full ROM build stops at the unchanged MWCC compile of `src/string_template.c`; `build/pokeplatinum.us.nds` therefore remains the previous successful ROM with SHA-1 `7a931dd4ce0053c8188b652717e381ee87d3da57`. Runtime behavior has not been tested. Audit: `.toolchain/tmp/narc-coverage-after-pokemon-mansion-room.json`.

- Latest full US Rev 0 build succeeds with SHA-1 `7a931dd4ce0053c8188b652717e381ee87d3da57`. Scoped changed-NARC byte identity is 6,317/6,492 (**97.30%**); 175 members differ and 32 unavailable target members are excluded. Wayward Cave 1F event member 273 matches all 1,112 target bytes after restoring Mira’s Crimson-Ribbon quest objects and coordinate events. Script reconstruction includes the level-25 Gabite triggers, Mira’s leave/return/found-item flow and TM85 reward. Map script member 318 is 924/960 bytes and remains different; runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-wayward-mira-gabite.json`.

- Latest full US Rev 0 build succeeds with SHA-1 `5f613fd2547dea9653285eece5951bb0b4c8758b`. Scoped changed-NARC identity is 6,316/6,492 (**97.29%**); 176 members differ and 32 unavailable target members are excluded. Fullmoon Island Forest event member 254 matches all 200 target bytes after adding the hidden mystery rock and two off-map event objects. Its source handler checks Soul Dew and opens the documented level-68 Latias/Latios choice; script member 282 remains incomplete (480 vs. 712 target bytes), and runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-fullmoon-latias-latios.json`.

- Latest full US Rev 0 build succeeds with SHA-1 `5e62ca97aa9f44f358d5eecec0565936f0d7a788`. Scoped changed-NARC identity is 6,315/6,492 (**97.27%**); 177 members differ and 32 unavailable target members are excluded. Victory Road 1F event member 238 matches all 728 target bytes after aligning the Collector and adding the second Collector, two healing Nurses, and coordinate trigger. The Nurses use the target healing text; script member 267 remains incomplete (208 vs. 412 target bytes), and runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-victory-road-1f-support.json`.

- Latest full US Rev 0 build succeeds with SHA-1 `a9f566a1fa71759acbde45abb832d7d4e3664fd9`. Scoped changed-NARC identity is 6,314/6,492 (**97.26%**); 178 members differ and 32 unavailable target members are excluded. Solaceon Ruins Room 7 event member 235 now matches all 312 target bytes after restoring the Jirachi sign, hidden character, and off-map Jigglypuff. Its native handler reconstructs the documented three-wish gate and level-40 Jirachi encounter, but script member 264 remains incomplete (353 vs. 608 target bytes) and runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-ruins-jirachi-final2.json`.

- Latest full US Rev 0 build succeeds with SHA-1 `6a32faf28579af27c03f9f81ab7a9614fd20dcca`. Scoped changed-NARC identity is 6,313/6,492 (**97.24%**); 179 members differ and 32 unavailable target members are excluded. This measures comparable NARC payload bytes, not complete game implementation or whole-ROM identity. Celestic Town event member 421 matches all 680 target bytes after adding the facing interaction at `(463,529)` in target order. It reuses the existing ruins dialogue; script member 1086 remains different and runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-celestic-ruins-inscription-final.json`.

- Latest full US Rev 0 build succeeds with SHA-1 `45f3ccc3f3a979cf7e2c6d17d7019641bb01ef22`. Scoped changed-NARC identity is 6,312/6,492 (**97.23%**); 180 members differ and 32 unavailable target members are excluded. This measures comparable NARC payload bytes, not complete game implementation or whole-ROM identity. Oreburgh Gate 1F event member 251 matches all 196 target bytes after removing eight extra Rock Smash objects, aligning the two trainers, and adding the hidden Ground-Type Master. Script member 279 is 424 bytes vs. 488 target bytes; the reconstructed challenge/reward flow is not emulator-tested. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-gate-type-master.json`.

- Latest full US Rev 0 build succeeds with SHA-1 `de6062871a246f7679521aa042694f121171c34e`. The scoped NARC audit matches 6,309/6,492 (**97.18%**) valid target-changed members; 183 mismatches and 32 unavailable target members remain. This is a byte-identity metric for changed NARC payloads, not an overall reconstruction or gameplay completion percentage. Audit: `.toolchain/tmp/narc-coverage-after-oldchateau-gengar-exact-final.json`. Route 224 event member 385 matches all 972 target bytes after adding the healing nurse and gender-dependent counterpart; script member 485 remains incomplete (1,976 built bytes vs. 2,900 target bytes). Seven Stars Restaurant event member 323 matches all 668 target bytes, including all 18 trainer object flags and the second waiter at `(8,12)`. The second waiter temporarily reuses the existing generic greeting; script member 417 remains different (8,532 built bytes vs. 7,884 target bytes). Route 216 event member 369 matches all 668 target bytes with both weather-roadblock workers; script member 469 remains different. Twinleaf Rival House event member 391 matches all 104 target bytes; script member 1053 remains different. Route 207 event member 339 matches all 1,140 target bytes; script member 438 remains different. Route 212 South event member 357 matches all 1,684 target bytes, while script member 457 remains shorter than target. Route 206 Cycling Road South Gate event member 337 matches all 376 target bytes; script member 436 remains different overall. Route 204 North event member 332 matches all 508 target bytes; script member 431 now matches all 238 target bytes. Route 216 event member 370 and script member 470 (504 bytes) match target byte-for-byte, including Gardenia’s movement and return-to-Gym sequence. Old Chateau script member 339 now matches the target byte-for-byte (240/240 bytes). Runtime behavior is unverified.
- Route 224 follow-up: the target script archive member has nine entry pointers, but event member 385 directly uses local script IDs 3–8. Entry 9 at `0x270` has no direct event reference and no relative branch/call target found in the member. Its purpose is unverified; this evidence does not establish an active missing event.
- Eterna Forest event member 201 matches the target byte-for-byte (1,276 bytes), including all 35 object records, five warps, and five coordinate events. Native scripts gate the new sequence on the GS Ball flag, run the eight Johto Gym Leader memories using trainers 1029–1036, then expose a repeatable level-40 Celebi encounter. Script member 219 differs from the target and the two additional coordinate script slots still have placeholder handlers. Emulator behavior remains untested.
- Snowpoint Temple B5F event member 272 matches the target byte-for-byte. The target's Maylene and Candice script slots are `End` handlers; extra NPC dialogue and the Candice HM08 retry handler have been removed. Script member 317 remains non-identical at 476 bytes vs. 568 target bytes. The coordinate-event choreography and movement data still differ. The source retains Regigigas encounter and reward logic, which is not yet emulator-tested or fully reconciled against the target.
- Solaceon Northeast House event member 417 matches the target byte-for-byte. Script member 1082 now matches all 404 target bytes after restoring the target species-specific acceptance and rejection paths. The interaction has not been emulator-tested.
- Eterna City Condominiums 4F script member 87 now matches the target byte-for-byte after correcting the TM04 quantity to one. This member is not included in the changed-NARC score because clean Platinum already contains the target payload.
- `scripts_init_new_game` now matches clean Platinum and Renegade byte-for-byte after restoring `FLAG_HIDE_IRON_ISLAND_HOUSE_BYRON` (flag 589). A previous note incorrectly named the restaurant flag. Member 412 is outside the target-changed member denominator.
- Route 218 Canalave Gate zone-event member 376 now matches the target byte-for-byte. Native code implements the Tea check/consumption and Pal Park Darach battle/reward. Route 218 script member 476 (648 bytes rebuilt vs. 708 target) and Pal Park Lobby script member 479 (2,936 bytes rebuilt vs. 4,048 target) remain different; no emulator validation has been run.
- Survival Area south house script member 1102 now matches byte-for-byte after removing the incorrect 99-copy TM42 gift and restoring the target Black Belt dialogue. This interaction has not been tested in an emulator.
- Route 225 house script member 487 now matches byte-for-byte; the resident provides the target free party-healing service with the imported Battle Zone dialogue instead of a Fresh Water gift. This interaction has not been tested in an emulator.

## Important limitations

- The latest Fairy batch closes the previous personal-record type-byte gap: all 508 records now match the target exactly. It also adds native Fairy behavior and Pokédex/Battle Hall presentation.
- The rebuilt `resource/eng/zukan/zukan.narc` contains all 130 target members; only members 88, 89, and 90 (Fairy icon, cell, and animation data) differ from the target archive. `git diff --check` passes.
- The rebuilt wild encounter archive contains all 183 target members. All 183 encounter values and payloads now match byte-for-byte; the Route 217 payload is emitted at the target’s 380-byte size.
- Current full US Rev 0 ROM build succeeds with the task-local Fedora toolchain and hashes to `5a3adba86980c414dbb179d7a029f924b4c7e7d4`.
- Focused checks: all 508 personal records match target and have zero hatch cycles; 508 learnsets, 508 evolution records, 471 move data records, 501 move effect scripts, 468 move names, 468 descriptions, and 501 animations match exactly. All 183 wild encounter records match byte-for-byte.
- All four NPC trade records (species, requested species, held item, IVs, personality) now match target byte-for-byte. The target nicknames Gaia, Macaw, Sting, and Foppa are in native trade text inputs; moved trade placement and obedience behavior remain unverified. All 1,066 trainer headers and active party payloads match target. The remaining 75 raw `trpoke` member differences are unused/trailing bytes and empty-party padding. Trainer nature is not represented in the native schema, and some target trainer message data remains empty.
- All 446 `pl_item_data.narc` records match target. All 20 changed members from ten replacement item icons (NCGR graphics and NCLR palettes) now match target byte-for-byte.
- All 547 members of the rebuilt `pl_poke_icon.narc` now match target byte-for-byte, following import of 539 native PNG assets. The importer verified exact NCGR round-trips for all 540 source entries. All 2,964 `pl_pokegra.narc` battle sprite/palette members and all 1,976 `height.narc` sprite offset members now match target byte-for-byte. The changed sprite imports comprised 1,250 native image/key/palette files; 369 offset values in 200 `sprite_data.json` files were updated.
- Title logo palette and tile payload match target; NCGR metadata differs only at offsets 8 and 20. The Fairy battle type icon image matches after decompression, with NCGR metadata differences at offsets 8, 20, and 24–27. Target battle archive member 342 has an invalid FAT range (`165960..166332` beyond a 166316-byte FIMG).
- Fresh full-ROM and NARC differentials for the current sprite-data build are stored in `.toolchain/tmp/target-vs-current-encounter.json`, `.toolchain/tmp/target-vs-current-encounter-narc.json`, and `.toolchain/tmp/narc-coverage-encounter.json`; extracted build NitroFS is `.toolchain/tmp/current-encounter-audit/`. The ROM report has 23 changed named paths and 305 changed FAT entries; ARM7 matches while ARM9 and overlays differ. The build is US Rev 0 and the target header reports revision 1. ROM SHA-1: `8a7b62e361c22e160eda52e3f125ea998fb8b06e`.
- The fresh target-to-build NARC report parses 22 changed archive paths; 15 contain raw member differences totaling 495. Thirty-two invalid target entries appear in the raw comparison across the battle-object, model, and move-effect archives; the scoped coverage calculation excludes them.
- At the sprite-data build, three-way scoped NARC coverage was 6,093/6,492 (93.85%). The latest build's coverage is 6,119/6,492 (94.25%); the 32 invalid/unavailable target entries remain excluded. Neither value is an overall implementation percentage.
- The rebuilt source now includes the Trainers' School random baby Egg and Hidden Power teller, Snowpoint evolution-item seller, Floaroma Item Fanatic, and the Cherubi-for-Skorupi trade in Floaroma. The Floaroma middle-house target event member 411 matches exactly; script member 1075 is 256 bytes versus 292 target bytes. The target script references the Aerial Ace gift and repeat dialog, not the Flying Club text IDs 9–18. Runtime behavior remains untested.
- The three remaining trade request scripts now ask for Ponyta, Snorunt, and Magikarp at Oreburgh, Eterna, and Route 226 respectively. Rebuilt `pl_msg.narc` members 74, 97, and 643 are byte-identical to the target members. This verifies text payloads, not runtime trade flow.
- The Pastoria Move Relearner script no longer checks for or removes Heart Scales. Its rebuilt `pl_msg.narc` member 140 is byte-identical to the target; runtime teaching flow remains untested.
- Route 212 now contains all three target tutor Hikers, with no shard-affordability check or payment. `zone_event.narc` member 358 and `pl_msg.narc` member 494 match the target byte-for-byte. Script member 458 is 804 built bytes versus 1,686 target bytes; runtime behavior remains untested.
- Route 208 event member 341 and message bank 479 match target byte-for-byte; the source shop handles all twelve berries at $10,000 each, and script member 440 is 2,568 built bytes versus 1,490 target bytes. Runtime is untested.
- Canalave East House dialogue bank member 62 and event member 41 (60 bytes) now match target byte-for-byte; the resident uses target graphics ID 15 (OBJ_EVENT_GFX_POKEFAN_M). Oreburgh City Middle House event member 57, text bank 78, and script member 64 now match target byte-for-byte (323 script bytes); runtime equivalence has not been validated. Oreburgh West House member 59 remains unchanged, so the prior map-name assumption was incorrect.

- The aggregate comparison is path/byte-level and does not normalize all embedded compression, script semantics, NARC ordering, or ARM relocation. Several individual archives remain semantically unaudited.
- NARC parsing reports malformed bounds for some patched archives, including the 154-byte declared-size tail anomaly in `fielddata/script/scr_seq.narc`. The parser reads its 1,124 members; the section discrepancy remains unresolved.
- The reference output's ROM header revision byte is 1 although the clean input hash is US Rev 0.
- The native species-data batch imports target stats, catch/experience values, EV yields, held items, friendship, abilities, TM/HM compatibility, types, and zero hatch cycles. The personal-record verifier reports no differing byte positions across all 508 target records.
- Direct Ninja ROM packaging succeeded. The `make` wrapper subsequently failed its two vanilla-only checksum checks, as expected after data changes. Its other three bundled checksum checks passed.
- No emulator executable was available in the container. No boot, playthrough, save migration, or hardware tests have been completed.
- No claim of semantic equivalence, playability, feature coverage, or reconstruction completion is made.

## Still required

Finish remaining item/NPC/event and availability changes; audit maps, gifts/trades, graphics/audio, ARM9 and overlays; test representative runtime progression; and evaluate save compatibility. Pokédex encounter data is now byte-exact.


## Route 211 East roadblock

The full US Rev 0 build succeeded with SHA-1 `bc03fe1342ca473300008762987c5c36444b6301`. Route 211 East event member 352 has the target object count and size. The collector record (local object 22), Entei portal record (local object 23), and coordinate event match target bytes exactly. The full event member is not byte-identical because other event fields and global script references still differ. The native roadblock scripts compile but have not been run in an emulator.


## Route 210 North rival trigger and roadblock release

The latest full US Rev 0 build succeeded with SHA-1 `cfd579756a745013dcece4b4532393760fb3f9b8`. In `zone_event.narc` member 349, Route 210 North's new Nurse (object 26), counterpart placeholder (object 27), and coordinate trigger records match target bytes exactly. The source script branches between Dawn and Lucas, selects target trainer IDs 963–968 by gender and starter, spawns the counterpart at (489, 530), and reproduces all five target approach and all five retreat movement payloads byte-for-byte. Both character branches use the target fade/heal/fanfare sequence (`SEQ_ASA`, ID 0x048E). After victory the counterpart returns along the position-specific target path before the script sets `VAR_UNUSED_0x40EC = 1`, `VAR_UNUSED_0x406D = 1`, and `FLAG_UNK_0x09F6`. The complete event member and script member still differ from target, and runtime behavior is unverified. Route 211's three new records remain exact. Honey-tree (20/20), hidden-item (257 records and 534 maps), and visible-item assignment (327) checks passed in the previous validation batch. The latest three-way NARC coverage remains 6,119/6,492 (94.25%), with 373 valid mismatches and 32 unavailable target indices excluded. This metric is not overall implementation completion.


## Solaceon Day Care

- The rebuilt text bank 578 is byte-identical to the target: 4,576 bytes.
- Event member 416 is 144 bytes in both ROMs and differs at three bytes; the object layout and scripts have not yet been runtime-checked.
- Script member 1081 is 1,160 bytes in the build versus 1,592 bytes in the target. Native logic now covers the berry purchase, item pack, training menus, battles, and progression gates, but no semantic script disassembly or emulator run has confirmed equivalence.
- ROM SHA-1 at the Day Care batch: `3b88d2fed57c89a579d1f6aa1000786ed73ee26b`.


## Oreburgh Move Deleter

- Target `zone_event.narc` member 57 and `pl_msg.narc` member 78 match byte-for-byte (60-byte event, 1,144-byte text bank).
- The target event contains one Old Man at (5, 5) in Oreburgh City Middle House.
- Native script member 64 now matches all 323 reference bytes, including target flags, party/move selection, cancellation, confirmation, and fanfare. The interaction has not been tested in an emulator.
- ROM SHA-1 at the Move Deleter batch: `3b88d2fed57c89a579d1f6aa1000786ed73ee26b`.


## Floaroma Middle House

- Target event member 411 matches byte-for-byte (92 bytes). Script member 1075 is 256 bytes in the build versus 292 bytes in the reference.
- The implemented Expert NPC flow checks target flag `0x08B6`, grants TM40 x99 on first interaction, and shows the imported Aerial Ace description; subsequent interactions show the old-age repeat line. The target's exact quantity and runtime flow have not been tested in an emulator.
- Text IDs 9–18 include Flying Club dialogue, but no references to those IDs or trainer-battle commands were found in this target script member.
- Current built ROM SHA-1: `b166f5e2b31d04d7a2069fd44ac6d3036d53f9bb`.


## Floaroma Pokémon Center Reporter

- Target event member 407 (308 bytes) and text bank member 571 (4,194 bytes) match byte-for-byte.
- Script member 1070 matches the target byte-for-byte (**706/706 bytes**). Flags `0x08C5`, `0x0901`, and `0x0902` mark interview completion, Chikorita delivery, and Cyndaquil delivery; they route later interactions to the next starter gift, ending with Totodile and NPC removal.
- Current ROM SHA-1: `0b1843f903d37459e5935d0121407317bb2cb163`. Runtime behavior has not been tested.

The Floaroma reporter nickname flow now increments `RECORD_POKEMON_NICKNAMED` when the naming screen reports a nickname, matching the target command sequence. Runtime behavior remains untested.


## Oreburgh Pokémon Center Reporter

The reporter quiz and Helen battle give Treecko, Torchic, and Mudkip at level 10 with Miracle Seed, Charcoal, and Mystic Water. Target event member 47 (404 bytes), text bank 68 (8,176 bytes), and script member 53 (1,054 bytes) match byte-for-byte. The script reproduces the interview quiz, battle, ordered gifts, party-capacity checks, and nickname flow. Target message IDs 43–44 contain unused migration wording and are not referenced by the target script or 11-object event roster. Full US Rev 0 ROM SHA-1: `e0351d9987de15475885ca8dafea735c61bf561a`. Runtime behavior remains untested.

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

- The TV interaction starts the target level-20 Rotom battle without caught, daily-battle, or nighttime locks. The native source removes those checks and no longer writes the daily/caught flags.
- `fielddata/script/scr_seq.narc` member 337 is 109 bytes in the target and 112 bytes in the build. Bytecode is not an exact match and behavior has not been run in an emulator.
- The rebuilt ROM succeeded with SHA-1 `bc2c32599731a683ae1ec17d80c8486ade2b6c60`. The fresh full-ROM diff reports 25 changed named paths, 306 FAT entries, ARM7 equal, ARM9/overlays unequal; 24 changed NARC archives parsed, 18 contain changes and 765 members differ.
- A scoped byte-exact measure finds 5,622 of the 6,491 NARC members changed from clean Platinum to the target reproduced exactly (86.61%, across 26 parsable archives). This excludes non-NARC files, ARM9/overlays, malformed or unavailable members, semantic equivalence, and runtime checks. It is not an overall Renegade Platinum completion percentage.


## Pokémon obedience rule

- Source `BattleControllerPlayer_CheckObedience` now always returns `OBEY_CHECK_SUCCESS`; the vanilla badge/level-based obedience failure and move-interruption paths are disabled for player Pokémon.
- The official v1.3.0 changelog states that traded Pokémon obey regardless of badges. This is implemented at the shared check, so the broader behavior also applies to every player Pokémon, as the release notes describe.
- The build succeeded with SHA-1 `cf9caf00199daae5c493670e2264fb93be23711e`. The ROM-level path/overlay summary is unchanged (25 named paths, 306 FAT entries; ARM7 equal, ARM9 and overlays differ); no emulator battle test has been run.
- The NARC-only byte-exact measure remains 5,622/6,491 target-changed members (86.61%); the engine change is not represented in that metric.


## Battleground object roster and challenges

- The nurse at (5, 3) gives the Mysterious Invitation once using flag `0x08D8` and `ITEM_STORAGE_KEY`; later visits offer native party healing. The Gym Guide at (6, 3) starts the Battle Marathon. Text member 593 is byte-exact at 33,748 bytes.
- All 18 target object records and the warp match the built 604-byte event member byte-for-byte, including local script-table indices.
- Added handlers for all 13 Gym Leader and partner rematches, Barry, and the Dawn/Lucas challenges with player gender/starter team selection.
- The Marathon follows the decoded target order and selects Dawn or Lucas by player gender and starter before Cyrus and the five League teams. Target `scr_seq.narc` member 1101 entry 19 resolves to offset `0x4D1`; its trainer IDs encode 16 fixed opponents, one of six rival teams, Cyrus, and five League opponents (23 actual battles). The reference dialogue says 24, so the target itself has a text/code inconsistency; the source correctly preserves the 23-battle behavior. It heals after wins 3, 6, 9, 12, 15, 18, and 21 and at completion, and awards one Master Ball. Barry is implemented separately with the survival-area rival teams. Script member 1101 is 6,536 bytes versus 2,432 target bytes. Runtime is untested.
- Current ROM SHA-1: `78cdfde6858d69829bee0c38387fb99ec4243569`. Fresh target comparison reports 25 changed named paths, 306 changed FAT entries, ARM7 equal, ARM9 and overlays different, and 763 changed NARC members across 18 archives. Scoped exact NARC coverage remains 5,579/6,216 (89.75%); it is not total project completion.


## Battleground local script index alignment

The Battleground `ScriptEntry` table now follows the target local IDs. Event member 433 matches all 604 target bytes. Script member 1101 remains 6,536 bytes in the build versus 2,432 target bytes. Full build SHA-1 `ca83cf208de07f4bc4e526a43b650ce82640e273`; fresh scoped audit is 6,211/6,492 (**95.67%**) exact NARC payloads, with 281 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-battleground-script-order.json`.


## Pal Park Lobby target NPC events

The target graphics, flags, positions, and local script IDs are aligned; event member 379 matches exactly. Three reserved local entries fill IDs 5–7 and remain semantically unknown. Full US Rev 0 build succeeded (SHA-1 `5b76259ee8555a135a3eed631a6be331614a3d0e`). Fresh audit: 6,212/6,492 (**95.69%**) exact NARC payloads; 280 valid mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-pal-park-lobby-events.json`.

## Pokédex encounter locations

- The native generator now reads `res/field/maps/zukan_encounter_overrides.json` and substitutes structured map-ID lists for 259 target-different members. The import tool is `tools/renegade/import_pokedex_encounter_overrides.py`.
- All 4,954 member payloads in `application/zukanlist/zkn_data/zukan_enc_platinum.narc` match the target byte-for-byte, and both containers are 71,592 bytes. The outer NARC container SHA-256 differs (`0929b579…` target, `25e550e1…` build).
- The complete ROM build succeeded with SHA-1 `9bff3ca98e260ef9c63f61733a29e5e4c0ab2868`. The fresh target diff still has 25 changed named paths and 306 changed FAT entries; 18 parsed NARC archives contain 765 differing members in total.
- Byte-exact coverage among target-changed NARC members is now 5,822/6,491 (89.69%), up from 5,622/6,491 (86.61%) before this batch. This metric excludes non-NARC and engine changes and is not an overall completion percentage.

## Eterna Pokémon Center Idol and save migration

The rebuilt ROM contains all 10 map objects. Target event member 68 and message member 89 match byte-for-byte (372 and 4,790 bytes). Script member 75 is 980 bytes compared with 1,152 bytes in the target. Native source covers the decoded Idol prompt, TM85 check and removal, Clefairy cutscene, completion flag, and v1.1.0 migration updates. The script archive is not byte-exact, and neither flow has been run in an emulator. ROM SHA-1: `32fa1ad45aa8bd761499643a57296f7b4691a7f1`.

## Latest scoped ROM data audit

The current ROM was re-extracted and compared against the reference. Across target-changed NARC payloads, 5,896 of 6,492 comparable members match byte-for-byte (90.82%); 32 of 6,524 target-changed member indices were unavailable or invalid and excluded. This is a NARC-only byte-identity metric, not an overall implementation percentage. It excludes engine binaries, overlays, non-NARC resources, semantic equivalence, and runtime behavior. Current ROM SHA-1: `be71eaf82f67ec8b4ac6e58d4e08d4986b45bf3f`.


## Target text bank batch

The new importer compared the clean and target `pl_msg.narc` archives and updated 95 changed banks with stable message counts while preserving existing source IDs. Seventy native JSON files changed. The built archive matches 103/224 target-changed members byte-for-byte, with 121 mismatches remaining. Build succeeded; ROM SHA-1 `be71eaf82f67ec8b4ac6e58d4e08d4986b45bf3f`. The scoped exact NARC member measure is 5,896/6,492 (90.82%), not an overall completion percentage. Runtime behavior remains untested.


## Generated species and trainer text reconciliation

The native generators were rebuilt for `pl_msg.narc`. Target members 393 (Silver Powder articles/name), 412 (species names), 413 (species names with articles), and 617 (trainer messages) match byte-for-byte. Target member 618 has the same 1,201 decoded English strings as the generated bank, including 135 trailing `{TRNAME}` placeholders, but raw member sizes differ (24,666 target bytes; 22,868 generated bytes). It is recorded as semantic text equality with an unresolved encoding/layout difference.

A complete ROM build could not be completed. Ninja's SDK subproject PCH step invokes host `gcc` with Metrowerks flags, which GCC rejects (`-wrap:sdk`, `-proc`, `-sym`, `-fp`). The existing ROM remains SHA-1 `ddb99a5889373b02a20226d3164157422ee44f88`; the 5,896/6,492 (90.82%) packaged-ROM NARC metric therefore has not yet been updated. Rebuilding the ROM is required before counting the four new exact members in that metric. No runtime test was run.


## Refreshed full ROM build and NARC audit

The full ROM target completed successfully. `build/pokeplatinum.us.nds` SHA-1 is `9a45d4e497326c37c783d199c608352bac8520f7`. The ROM was extracted afresh and all comparable NARC payloads were compared against the Renegade target. 6,016/6,492 target-changed, valid shared member indices match byte-for-byte (92.67%); 32 invalid or unavailable indices are excluded. This metric covers NARC payloads only and is not an overall reconstruction-completion percentage.

The generated text archive matches 223/224 target-changed banks byte-for-byte. The remaining bank 618 has 1,201 decoded English strings identical to the target, but raw member size differs (22,868 built bytes versus 24,666 target bytes). Runtime/emulator validation and save compatibility remain untested.


## Trainerparty-Restdaten

Bei den 75 abweichenden `trpoke.narc`-Mitgliedern war der aktive Bereich (Partygröße mal Party-Datensatzgröße) in jedem Fall bereits identisch zur Referenz. Abweichend waren nur nicht aktive Reserveeinträge und/oder Archiv-Ausrichtung. `tools/renegade/import_trainer_unused_party_data.py` bildet 73 Reserveeinträge als strukturierte `unused_party`-Daten ab und bewahrt die Zielausrichtung, ohne `TrainerHeader.partySize` zu verändern. Nach dem Build sind alle 1.066 Mitglieder byteidentisch zur Referenz.

Voll-ROM SHA-1: `42cedc6833f1e1d7490fc235894d17c25e670ceb`. Der frische bytegenaue NARC-Abgleich liegt bei 6.091/6.492 (93,82 %); 32 nicht verfügbare oder ungültige Einträge bleiben ausgeschlossen. Das deckt weder Engine-Code noch Laufzeitverhalten oder Save-Kompatibilität ab.


## Pokémon sprite animation and shadow data

`tools/renegade/import_pokemon_sprite_data.py` decoded the 494 fixed-size records in the target `pl_poke_data.narc` into native per-species `sprite_data.json` files. It updated 244 species files while preserving female/male sprite offsets sourced from the separate `height.narc`. Rebuilding `pl_poke_data.narc` produced a payload byte-identical to the target (one member, 43,966 bytes); a second importer run reported zero changed records/files. The full US Rev 0 ROM build succeeded with SHA-1 `f9c511b726b523f858eaea5d848a65ef665fc1c5`. The three-way NARC coverage audit reports 6,092/6,492 exact valid target-changed members (93.84%), with 32 unavailable/invalid target indices excluded. This remains a scoped archive metric; engine, semantic runtime, emulator, save and hardware validation remain open.


## Route 217 encounter payload length

The 380-byte target member 166 in `pl_enc_data.narc` matches the native 424-byte `WildEncounters` prefix exactly; the remaining 44 bytes were all zero padding. Added optional `archive_payload_size` support to `tools/dataproc/src/maps/encounterproc.c` and set Route 217's source value to 380. The processor rejects a requested truncation if it would omit nonzero data. Route 216 remains unchanged. All 183 members in `pl_enc_data.narc` now match the target byte-for-byte. Full US Rev 0 build succeeded (SHA-1 `8a7b62e361c22e160eda52e3f125ea998fb8b06e`). Three-way scoped NARC coverage is 6,093/6,492 (93.85%); 32 invalid target indices are excluded. Runtime remains untested.


## Eterna Galactic Building and Snowpoint Temple event positions

Full ROM build succeeded (SHA-1 `d046ad0b06a1d421d3614008f5739ec6f2daefd8`). Event members 71, 72, 73 and 271 match the reference byte-for-byte. NARC audit: 6,097/6,492 = 93.92% of valid target-changed members match, with 395 mismatches and 32 invalid/unavailable target indices excluded. No emulator verification was performed.


## Day Care and Route 217 house events

Event members 373 and 416 match target bytes after the full ROM build (SHA-1 `8f384cea77975373a7b69e0c1c0d80f5d4991445`). Three-way NARC comparison: 6,099/6,492 = 93.95%, 393 mismatches, 32 invalid or unavailable target indices excluded. No emulator verification.


## Trainer dialogue mapping

The full ROM build succeeded (SHA-1 `5cfb2e7c29868ca1e203f1d670989122c01a3ab5`). All 2,497 `trtbl.narc` rows and text bank 617 match target bytes. Generated trainer offsets resolve every contiguous target trainer block; the 1,066-entry offset member is longer than the target member (928 entries), and reference behavior beyond that boundary remains unverified. No emulator test was performed. Scoped NARC audit: 6,100/6,492 = 93.96%; 392 mismatches and 32 unavailable target indices excluded.


## Route 205 South honey tree

Target script entry 11 was decoded to verify Honey consumption, random distribution, species and level, battle command and flag clear. Both built trigger records match target fields. Full build succeeded (SHA-1 `f5126f16c931c8a5429f49798aea4bc7062bd86b`); no emulator test has been performed. Other honey trees remain incomplete. Scoped NARC audit: 6,100/6,492 = 93.96%.


## Honey tree map batch

Full ROM build succeeded (SHA-1 `633692e12a025565c7cb77de92072be29a435eee`). `python3 tools/renegade/verify_honey_trees.py ../reference-material/rom-diff/target-filesystem` verified species roll order, levels, dialogue IDs, target coordinates, and compiled trigger indices for 20/20 additional trees. Eight source maps use different script indices from the target because other scripts are not yet reconstructed. This does not verify full script behavior, battle flow or emulator runtime. Scoped NARC audit: 6,104/6,492 = 94.02%; 388 mismatches and 32 unavailable target indices excluded.


## Visible item assignments

The full ROM build succeeded (SHA-1 `ba898384511baab572345eaffed0515514341c31`). All 327 target visible-item assignments match the built assignments; the complete `scr_seq.narc` member 404 is byte-identical (8,396 bytes). The importer check reports zero residual source mismatches. This does not verify map placements, hidden items, other gifts or gameplay runtime. NARC audit: 6,105/6,492 = 94.04%, 387 mismatches and 32 invalid/unavailable indices excluded.


## Hidden-item table and map events

Full ROM build succeeded (SHA-1 `96f163f43c4ea73971d819e4e8000cee97b60301`). The hidden-item verifier found zero mismatches among 257 ARM9 records and hidden-item event multisets across 534 map members. Event ordering is ignored by the verifier. Non-hidden map events, practical reachability and runtime behavior are not established. Scoped NARC coverage: 6,106/6,492 = 94.05%, 386 mismatches and 32 unavailable target indices excluded.


## Visible item object positions

After a successful full ROM build (SHA-1 `62447fee953fc9f03041591cbda89a0cee213294`), comparison by map and visible-item script ID found eight differing objects, one missing and one extra target object across five maps. The comparison covers serialized objects, not event usability or map collision. Runtime was not tested. Scoped NARC coverage: 6,107/6,492 = 94.07%; 385 mismatches and 32 unavailable target indices excluded.


## Field obstacle positions

Full ROM build succeeded (SHA-1 `8f8dba1f3526b2640207a0c82847546b16f57a82`). The importer check finds no remaining position-only differences among same-index Cut, Rock Smash and Strength objects whose other fields already match the target. 202 positions across 31 maps were imported. Objects with other field or ID differences are excluded. Existing hidden-item and 20-tree data checks pass; movement, collisions, HMs and progression remain untested in emulator. Scoped NARC coverage: 6,115/6,492 = 94.19%, 377 mismatches, 32 unavailable target indices excluded.


## Ravaged Path and visible item objects

Full ROM build succeeded (SHA-1 `db16e0540e107d199a3be6a9554ae8363a155a9f`). Ravaged Path event member 247 is byte-identical to target. Serialized visible-item comparison finds one missing and one extra object; these are coupled to remaining NPC/script work. Hidden item, honey tree and item assignment data checks pass. No emulator tests. Scoped NARC audit: 6,116/6,492 = 94.21%; 376 mismatches, 32 unavailable target indices excluded.


## Mt. Coronet 1F tunnel room

Full ROM build succeeded (SHA-1 `3fee27878247f39a5965f50718bca97fa31e17d3`). Target and rebuilt event member 213 (800 bytes) and script member 232 (71 bytes) are byte-identical. Hidden-item, honey-tree and visible-item checks pass. The flag 0x0A10 lifecycle and runtime story behavior remain unverified. Scoped NARC audit: 6,118/6,492 = 94.24%; 374 mismatches and 32 unavailable target indices excluded.


## Victory Road Moltres portal

Full ROM build succeeded (SHA-1 `ef7eceaf94e119aa78c5a3501affeb5f33b2e377`). Target portal object fields match except for local script index 1 vs target shared script index 6. The target shared entry was decoded for dialogue, level, capture/retry branches and flag changes; new-game and Rowan flag transitions were located in reference scripts. Hidden item, honey tree and visible-item checks pass. Runtime, collision, non-capture/capture paths and compatibility with existing saves remain untested. Scoped NARC audit: 6,118/6,492 = 94.24%; 374 mismatches, 32 unavailable target indices excluded.


## Articuno and Zapdos portals

The full ROM build succeeded (SHA-1 `2339d387dd514cbafcd4f1fa11494bc8af520636`). Valley Windworks event member 198 is byte-identical to target. In Mt. Coronet north event member 207, the healer and portal objects match target fields except the local script indices (1, 2 rather than target shared indices 3, 5). Target shared/local script paths were decoded to implement dialogue, healing, level-60 encounters, capture/retry and flags. No emulator or existing-save tests have been performed. Scoped NARC coverage: 6,119/6,492 = 94.25%; 373 mismatches, 32 unavailable target indices excluded.


## Raikou, Entei and Suicune portals

Full ROM build succeeded (SHA-1 `a4d87d2cce5bd2ff4c1f9856bad05bfba33508f0`). Route 208 and 213 portal records match the target; Route 211 portal differs in local object and script indices because the target roadblock NPC is still missing. Source battle and flag flows were reconstructed from decoded target script commands; full runtime, roadblock, graphics and existing-save behavior remain unverified. Hidden-item, honey-tree and item-assignment checks pass. Scoped NARC coverage: 6,119/6,492 = 94.25%; 373 mismatches, 32 unavailable target indices excluded.


## Pokémon Mansion NPC and dialogue batch

The full ROM build now includes 19 target object slots in the Mansion, with the target graphics, positions, flags, and direct object scripts for the Grunts, four Galactic battles (Renegade trainer records 955–958), Barry, Clefairy, and Happiny. The 72-entry Mansion text bank remains byte-identical to the target; imported entries 36–71 now have descriptive native IDs. Object and warp data match the target, but the target coordinate event at (33, 3) is not yet implemented: the built event member is 920 bytes versus 936 target bytes. Script member 454 is 1,652 bytes versus 4,084 target bytes; the Happiny teleport sequence and full Saturn/Backlot/Rival invasion scene remain incomplete.

The full ROM build succeeded with SHA-1 `8bd2955f5fa472ba959cfcbc1b3cfbcff268bcb8`. Current scoped NARC coverage is 6,119/6,492 (94.25%); the 32 invalid/unavailable target indices are excluded. This remains a byte-level NARC metric, not overall implementation completion. No emulator or save migration validation has been performed.


## Pokémon Mansion invasion event

The full ROM build succeeded (SHA-1 `0df609b917b043e77f1feac3e899fc836640b0ba`). The new coordinate event and all object/warp data make `zone_event.narc` member 354 byte-identical to target (936 bytes). The native scene now includes starter-selected Barry tag-battle teams against Saturn and Backlot (Piplup/Turtwig/Chimchar team selected from the player starter), story flags, and post-battle dialogue. `scr_seq.narc` member 454 remains 2,092 bytes versus 4,084 target bytes; the built script now includes the Happiny/Clefairy teleport cutscene and Lucky Egg gift. Its movement choreography and full target control-flow equivalence remain unresolved. The 72-entry Mansion text member remains exact. No emulator or save compatibility test was performed. Fresh scoped NARC audit: 6,120/6,492 = 94.27%, with 32 unavailable target entries excluded; this is not total completion.


## Pokémon Mansion Happiny and Clefairy scene

Target script entry 16 was decoded and translated into native commands for the Clefairy gathering/Teleport sequence, the Grunt leaving the Trophy Garden entrance, the one-time Lucky Egg gift through the shared item script, and completion flags 0x09FC–0x0A00 and 0x0A05. The four Clefairy movement paths and some scene details are currently approximations; target script member 454 is 4,084 bytes and the built member is 3,048 bytes. The full ROM build succeeded (SHA-1 `d28ec389072998f6bc2d7d6d2aa008c296622474`); event member 354 remains byte-identical to target. The fresh scoped NARC audit remains 6,120/6,492 = 94.27%, excluding 32 unavailable target entries. Runtime and save compatibility were not tested.


## Pokémon Mansion movement refinement

The full ROM build succeeded (SHA-1 `d28ec389072998f6bc2d7d6d2aa008c296622474`). Target movement blocks for the Happiny/Clefairy cutscene and Barry/Saturn/Backlot arrival and departure were decoded and translated into native movement sequences. The scene script now builds to 3,048 bytes; target member 454 is 4,084 bytes. Event member 354 remains byte-identical (936 bytes). NARC coverage is unchanged at 6,120/6,492 = 94.27%; 32 unavailable target entries are excluded. Remaining control-flow/helper differences, emulator behavior, and save migration have not been verified.


## Item icon asset generation

The full build succeeds with the modified native nitrogfx generator. All 20 target-changed members in `item_icon.narc` now match byte-for-byte (10 NCGR and 10 NCLR members). The rebuilt ROM SHA-1 is `237b8e58b4ff9bff7d0e225a155e41a083fff0fc`. A fresh three-way NARC audit reports 6,140/6,492 = **94.58%**, with 352 valid member mismatches and 32 invalid/unavailable target indices excluded. No emulator or save migration validation was performed.


## Title logo NCGR metadata

The target English title logo NCGR member now matches byte-for-byte; the `titledemo.narc` archive has no remaining target-changed member mismatches. Rebuilt ROM SHA-1: `013609848ed12eaecf57d5176e08daf209ad2248`. Fresh scoped NARC coverage is 6,141/6,492 = **94.59%**, with 351 mismatches and 32 unavailable target indices excluded. No emulator or save migration validation was performed.


## Fairy effectiveness and Day-Care event flag audit

The official type-change notes add Fairy by replacing ??? but do not describe type-effectiveness changes. In target ARM9 battle overlay 16, the compact chart has 108 records and none uses type ID 9. Native source now has no Fairy matchup rows. This supports neutral effectiveness through the source lookup's default behavior, but the target's actual battle behavior was not runtime-tested and hard-coded exceptions were not exhaustively excluded.

Day-Care target script member 1081 checks and sets flag `0x08C3` around the one-time Power-item gift. The native source now uses that raw flag value. Target event member 416 and text member 578 are byte-identical; script member 1081 is 1,160 bytes versus target 1,592 bytes, so full script parity remains unresolved. Current full ROM SHA-1 is `5d805af203baa872a4baa57c110ceea80a1b45d4`; scoped NARC coverage remains 6,141/6,492 = **94.59%**.


## Route 209 story flags and Route 212 reporter visibility

Target map headers and event members identify script member 112 as the Route 209 gate, whose three rival battle branches use trainer IDs 471, 472, and 470. The target script sets `0x09F9`, `0x09FC–0x0A00`, and `0x0A07` in its post-rival sequence. Native source now sets this same flag group after the rival leaves; the earlier, incorrect setter in Pastoria City has been removed. Route 212 target event member 110 stores hidden flag `0x0A07` on both Reporter and Cameraman; rebuilt member 110 is byte-identical at 168 bytes. The target Route 209 script member is 804 bytes, while the rebuilt script remains non-identical; exact control-flow and runtime equivalence are unverified.

Previous full build SHA-1: `a92bd24973a3433133a5b0605a21d2184e49649c`. The NARC audit at that point matched 6,142/6,492 comparable target-changed members (**94.61%**); 350 valid members still differed and 32 invalid/unavailable target indices were excluded. This is NARC payload identity only, not overall reconstruction completion. Emulator runtime and save compatibility were not tested.


## Lake guardian cavern visibility flags

The target event records use hidden flags `0x0A30` for Mesprit, `0x0A31` for Azelf, and `0x0A2F` for Uxie. Native map data and supporting story scripts now set and clear those target flags; legacy hide flags remain where separate target scripts still use them. Event members 301, 304, and 307 match the target byte-for-byte. Full build SHA-1: `2f458017b339987b225e8e89166af3d5e8567adf`. Scoped NARC coverage is 6,145/6,492 = **94.65%**, with 347 valid mismatches and 32 unavailable target entries excluded. Remaining script differences, actual encounter behavior, and save compatibility are unverified.


## Maniac Tunnel script padding

The rebuilt script member 322 is now byte-identical to the 35-byte target after removing a terminal padding byte. Full ROM SHA-1: `dcbfeefbe24d18a19bc9cfce8fe1c2a34a2fdbd4`. NARC audit matches 6,146/6,492 comparable target-changed members (**94.67%**); 346 valid members differ and 32 invalid/unavailable target indices are excluded. No emulator or save test was performed.


## Remaining one-byte script padding

Removed terminal padding from script members 66 and 430. Target/build payloads are byte-identical at 83, 35, and 79 bytes for members 66, 322, and 430. Full ROM SHA-1: `19909ad313fffe63513e2b9593fefc2c85da093e`. NARC audit matches 6,148/6,492 comparable target-changed members (**94.70%**); 344 valid members still differ and 32 invalid/unavailable target indices are excluded. Runtime and save compatibility were not tested.


## Trainer-name text encoding

The native encoder now emits the target `{TRNAME}` bitstream terminator and zero padding. Trainer-name text bank 618 matches the target byte-for-byte at 24,666 bytes across all 1,201 strings. Full ROM SHA-1: `91a9f15eef816b0228266234e1334ea64f839501`. NARC audit matches 6,149/6,492 comparable target-changed members (**94.72%**); 343 valid members remain different and 32 invalid/unavailable target indices are excluded. No emulator or save test was performed.


## Spear Pillar Azure Flute

- Full US Rev 0 ROM build succeeded; SHA-1 `9dea35ce9e3106e56599de0c4223f5ae460e2136`.
- `zone_event.narc` member 217 matches the target byte-for-byte (268 bytes). The local script offers the Azure Flute, handles the No path and caught-Arceus response, plays the target cue/delay, fades white, warps to Hall of Origin, and shows the stairway message.
- `scr_seq.narc` member 236 remains 1,812 bytes in the build vs. 2,068 target bytes. It contains multiple local scripts, so this aggregate mismatch does not isolate the Azure Flute entry. Emulator behavior remains untested.
- Fresh scoped NARC coverage is 6,150/6,492 (**94.73%**); 342 valid target-changed members differ and 32 invalid/unavailable target indices are excluded. This is payload byte identity, not overall completion.


## Male player trainer graphics

- Added `tools/renegade/import_player_male_trainer_graphics.py`; it imports only target members 475–477 and validates their expected native sizes (3,248-byte NCGR, 552-byte NCLR, 151-byte NCER).
- The build uses these native resources directly, preserving target metadata that the generic PNG conversion changes. `trfgra.narc` members 475–477 now match exactly.
- Full US Rev 0 build succeeded; SHA-1 `6da8a8e3aae0f708889f0bdb2c964465a9b266b9`. Fresh scoped NARC coverage is 6,153/6,492 (**94.78%**); 339 valid target-changed members differ and 32 invalid/unavailable indices are excluded.


## Field sprite textures

- Added `tools/renegade/import_field_sprite_textures.py` to extract valid target members 86–88, 118, 130–132, 146, and 406–410 from `data/mmodel/mmodel.narc`. It validates each index and payload size while ignoring unrelated invalid FAT entries.
- Meson now copies the 13 target-native NSBTX resources into the archive instead of repacking the corresponding images. All 13 changed valid mmodel members match the target byte-for-byte; 14 invalid target indices in this archive remain uncomparable.
- Full US Rev 0 build succeeded; SHA-1 `1a692ef963841d4878ea3f410f4e470b7e47d707`. Fresh scoped coverage is 6,166/6,492 (**94.98%**); 326 valid members differ and 32 invalid/unavailable indices are excluded.


## Pokédex-Typ-Icons und Shadow Force

Importer und Build sind erfolgreich. `zukan.narc` Mitglieder 88–90 und `waza_particle.narc` Mitglied 484 sind byteidentisch zur Ziel-ROM. ROM-SHA-1: `f04cb00384026b06c6b24b9829dc556dce134c0a`. Frische NARC-Abdeckung: 6,170/6,492 (**95.04%**); 322 gültige Zielmitglieder unterscheiden sich, 32 ungültige oder nicht verfügbare Zielindizes sind ausgeschlossen. Dies ist NARC-Byte-Identität, kein Gesamtabschlussgrad.

## Fairy-Typicon im Kampf

`pl_batt_obj.narc` Mitglied 236 entspricht jetzt bytegenau dem Ziel; ROM-SHA-1 `78c1caddcb8533c1a246adb1e0fc3d116f449872`. Frische NARC-Abdeckung: 6,171/6,492 (**95.06%**); 321 gültige Zielmitglieder unterscheiden sich, 32 ungültige oder nicht verfügbare Zielindizes sind ausgeschlossen. Dies ist NARC-Byte-Identität, kein Gesamtabschlussgrad.

## Sechs Map-Skripte ohne Endpadding

Alle sechs gebauten Skriptmitglieder sind nach Entfernen der überflüssigen Endausrichtung zielidentisch. ROM-SHA-1 `180f8a3ae3a4c0f836bd6da73f149cd177ccfb91`. Frische NARC-Abdeckung: 6,177/6,492 (**95.15%**); 315 gültige Zielmitglieder unterscheiden sich, 32 ungültige oder nicht verfügbare Zielindizes sind ausgeschlossen. Dies ist NARC-Byte-Identität, kein Gesamtabschlussgrad.


## Jubilife TV Idol and Route 208 Aaron

The Jubilife TV Idol receives the one-time TM42 x99 reward, and Fantina's TM65 quantity is set to the target value of one. Ten dead-script/alignment mismatches in Ravaged Path and Turnback Cave now match the target.

Route 208 Gate zone-event member 108 is now byte-identical (184 bytes), including Aaron's hidden object slot, east-facing initial direction, one-time coordinate trigger, and the target offscreen positions for the other three objects. The native script implements healing, battle acceptance, trainer 946 Aaron, and TM81 x99. Script member 111 remains 308 bytes versus the 1,212-byte target; exact script flow and emulator behavior are unverified.

Full US Rev 0 build succeeded; ROM SHA-1 `1130c60393c9f6fdd345a7fc76092f15dc4665ea`. Fresh scoped NARC coverage is 6,189/6,492 (**95.33%**), with 303 valid target-changed members differing and 32 unavailable target indices excluded. This is payload byte identity, not overall completion. Runtime and save compatibility were not tested.


## Hearthome City Buneary object

The target Hearthome City event uses `OBJ_EVENT_GFX_HAPPINY` for the hidden Buneary-local-ID object. Event member 85 now matches all 1,444 target bytes. Full ROM build SHA-1: `38da03f9ec32de0ce4b2d2d14a70566e03c8a485`. Fresh scoped NARC coverage is 6,190/6,492 (**95.35%**); 302 valid target-changed members remain different and 32 unavailable target indices are excluded. This is NARC payload identity, not overall completion.


## Route 214 Maniac Tunnel entrance

Removed the two Unown-count-dependent Ruin Maniac Cave entrances from Route 214 and retained the target Maniac Tunnel warp. Route 214 event member 366 and Maniac Tunnel event member 489 now match target exactly. The old cave event records retain the target raw warp ID 4; mapproc now accepts numeric warp IDs for this target case. Full ROM build SHA-1: `43ae477c333559c08d47e0741b4569f95738da5d`. Scoped NARC coverage is 6,192/6,492 (**95.38%**), with 300 valid member differences remaining and 32 invalid/unavailable target indices excluded. Route 214 runtime script behavior remains untested.


## Route 214 NPC scripts

The full US Rev 0 ROM builds successfully (SHA-1 `42c8de0a6e159d542b3d6417df06e7a6c2d49819`). Fresh NARC audit: 6,193/6,492 valid changed members match (**95.39%**); 299 differ and 32 invalid/unavailable target indices are excluded. Route 214 event member 366 and Maniac Tunnel event member 489 match exactly. Script member 466 matches all 536 target bytes, including the native NPC handlers and shared Honey Tree selector. Emulator behavior remains unverified.


## Sunyshore City East House gift

The latest full US Rev 0 build succeeded (SHA-1 `43f5c6dc7bf878ef738966d2952de0e42102750c`). Target event member 162 now matches exactly. Target script member 170 remains a byte-level mismatch (372 bytes in reference and build); no emulator check has been performed. Audit file: `.toolchain/tmp/narc-coverage-after-sunyshore-hyperbeam.json`. The scoped NARC payload coverage is 6,194/6,492 (**95.41%**); 298 valid target-changed members differ, and 32 malformed/unavailable target entries are excluded. This is not an overall completion percentage.


## Sunyshore script-layout correction

After ordering the helper labels and handlers as in the target, script member 170 and event member 162 both match byte-for-byte. The full US Rev 0 build succeeded (SHA-1 `e394ba711edb1e727431b64bd5639caf5b457c6e`). Fresh audit: 6,195/6,492 (**95.43%**) exact NARC payloads; 297 valid differences remain and 32 unavailable target indices are excluded. ROM execution and save compatibility were not tested. Audit: `.toolchain/tmp/narc-coverage-after-sunyshore-script-order.json`.


## Floaroma reporter script exact match

Script member 1070 now matches all 706 target bytes after aligning the shared Long Way dialogue, branch layout, starter gift order, and nickname routine. Event member 407 and text member 571 also match exactly. Flags `0x08C5`, `0x0901`, and `0x0902` record interview completion, Chikorita received, and Cyndaquil received; the ordered checks select the next gift and finally Totodile. Build SHA-1 `c9f02fa2c3d9723d93a42a4ae8a9b1c13995ac47`. Fresh NARC audit: 6,196/6,492 (**95.44%**) exact changed payloads, with 296 valid differences remaining and 32 invalid/unavailable entries excluded. Emulator runtime and save compatibility were not tested. Audit: `.toolchain/tmp/narc-coverage-after-reporter-final.json`.


## Hearthome Gym Fantina item correction

Fantina now gives TM30 (Shadow Ball), the target reward recorded by the official item list; target raw item ID 357 also confirms this. Script member 98 is exact. Full US Rev 0 build SHA-1 `86a147eef1777a442a5aa186336ebe50e62705f7`. Fresh NARC audit: 6,197/6,492 (**95.46%**), with 295 valid mismatches and 32 unavailable indices excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-fantina-tm30.json`.


## Pokémon Center 2F common script

The Union Room entry now references target text ID 70, correcting the single script-byte mismatch. Script member 213 is byte-identical. Full build SHA-1 `cd9dfff1a225592016205116daf2076aa4cfaafe`. Fresh audit: 6,198/6,492 (**95.47%**) exact NARC payloads; 294 valid mismatches remain and 32 unavailable entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-union-room-message.json`.


## Old Chateau TV script

Script member 337 now matches the 109-byte target after aligning its handler order and removing terminal padding. Full build SHA-1 `1745fc0fcc79389ebfea60aa90c11361e3c8d245`. Fresh audit: 6,199/6,492 (**95.49%**) exact NARC payloads; 293 valid mismatches remain and 32 unavailable entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-old-chateau-tv-order.json`.


## Victory Road 2F portal script index

Five reserved local `End` entries place the Moltres portal at target local script ID 6. Zone-event member 239 now matches exactly. Full US Rev 0 build succeeded (SHA-1 `0adc59c9301300f7a09daaaef50126f3b1c82060`). Fresh audit: 6,200/6,492 (**95.50%**) exact NARC payloads; 292 valid mismatches remain and 32 unavailable target entries are excluded. The reserved entries are not referenced by current event data; the portal and reserved-entry runtime behavior remain untested. Audit: `.toolchain/tmp/narc-coverage-after-victory-road-2f-script-id.json`.


## Iron Island House Byron event

Byron now uses target flag `0x0A0D` for the hidden-object field and corresponding initial/transition state. One reserved `End` entry places his object handler at target local script ID 3. Event member 490 matches exactly. Full US Rev 0 build succeeded (SHA-1 `177d20c8d8ba58f6595ce034b2ed1ce656227a84`). Fresh audit: 6,201/6,492 (**95.52%**) exact NARC payloads; 291 valid mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-house-event.json`.


## Snowpoint Pokémon Center Maylene position

Maylene's coordinates now use target values `655,655`; event member 167 matches byte-for-byte. Full US Rev 0 build succeeded (SHA-1 `35c4cbd401421f770e7473529ac81da1ba6cc37c`). Fresh audit: 6,202/6,492 (**95.53%**) exact NARC payloads; 290 valid mismatches remain and 32 unavailable target entries are excluded. The coordinates are outside the walkable map area, so runtime remains unverified. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-center-maylene-coords.json`.


## Fight Area fisherman event position

The hidden Fisherman object uses target coordinates `0,0`; event member 187 is byte-identical. Full US Rev 0 build succeeded (SHA-1 `8da9af32c6918038fca2009d9ec55e56e114d3f5`). Fresh audit: 6,203/6,492 (**95.55%**) exact NARC payloads; 289 valid mismatches remain and 32 unavailable target entries are excluded. The off-map placement and gameplay behavior are untested. Audit: `.toolchain/tmp/narc-coverage-after-fight-area-fisherman-coords.json`.


## Route 208 Hiker Alexander event

Hiker Alexander now matches the target's stationary, south-facing state at `(420,713)`; Route 208 event member 340 is byte-identical. Full US Rev 0 build succeeded (SHA-1 `3fecc903a1de1d0b63c136afa72837e8d7f12f01`). Fresh audit: 6,204/6,492 (**95.56%**) exact NARC payloads; 288 valid mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route-208-hiker-npc.json`.


## Route 211 East trainer events

Katherine `(425,525)`, Nick `(432,521)`, and Harry's sight range 3 now match target event member 352 byte-for-byte. Full US Rev 0 build succeeded (SHA-1 `ddd30dee55d2502758784e63908cae1e928f12be`). Fresh audit: 6,205/6,492 (**95.58%**) exact NARC payloads; 287 valid mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route-211-east-trainers.json`.


## Oreburgh City Battle Girl event

The Battle Girl now uses the target Clown graphic, movement, flag `0x0A14`, and `(298,759,0)` position. Event member 44 matches exactly. Full US Rev 0 build succeeded (SHA-1 `c2e01c6a5c85d65314970a5dbb524c323f3f533f`). Fresh audit: 6,206/6,492 (**95.59%**) exact NARC payloads; 286 valid mismatches remain and 32 unavailable target entries are excluded. Flag sharing with the Reporter/Cameraman flow and runtime are untested. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-city-battle-girl.json`.


## Snowpoint East House events

The Expert's position, second NPC's Fisherman graphic and position, and handler ID now match the target; event member 170 is byte-identical. Full US Rev 0 build succeeded (SHA-1 `acdaa9cdc25dbe5a86f8fd436f573b14a9f92516`). Fresh audit: 6,207/6,492 (**95.61%**) exact NARC payloads; 285 valid mismatches remain and 32 unavailable target entries are excluded. The reserved local entry and runtime are untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-east-house-events.json`.


## Mt. Coronet 1F North Room 1 grunt positions

All three hidden Galactic Grunts use target coordinates `(0,0)`; event member 215 is byte-identical. Full US Rev 0 build succeeded (SHA-1 `1c2e30d45efdf539c0702f1cc26ed84237d72f47`). Fresh audit: 6,208/6,492 (**95.63%**) exact NARC payloads; 284 valid mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-coronet-north-room-grunt-coords.json`.


## Route 210 North Dragon Tamer event

Patrick's target coordinates `(501,541)`, stationary movement, north-facing direction, and sight range 1 now match event member 349 exactly. Full US Rev 0 build succeeded (SHA-1 `2236b659c01bd4a3dcbbf52c08b8da086055b654`). Fresh audit: 6,209/6,492 (**95.64%**) exact NARC payloads; 283 valid mismatches remain and 32 unavailable target entries are excluded. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route-210-north-dragon-tamer.json`.


## Route 205 South event positions and trigger

The Hiker, two Grunts, and Youngster event fields now match target; the Grunt coordinate trigger is at `(207,637)` with width 3. Event member 333 is byte-identical. Full US Rev 0 build succeeded (SHA-1 `a1faf97e60d2064c45d77c349278e95c395ed509`). Fresh audit: 6,210/6,492 (**95.66%**) exact NARC payloads; 282 valid mismatches remain and 32 unavailable target entries are excluded. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route-205-south-coord-trigger.json`.

## Pal Park Lobby and Mt. Coronet Outside North events

The Pal Park Lobby event record and the Mt. Coronet Outside North event record match target NARC members 379 and 207 byte-for-byte. The latter coordinate event uses target variable `0x4049` (`VAR_UNDERGROUND_TALK_COUNTER`) at `(49,36)`. The target `scr_seq.narc` member for the new coordinate handler is not available in the valid target payload, so only the event record—not handler semantics—is confirmed. Full US Rev 0 ROM build succeeded; SHA-1 `d43df98ee4b572ed01c1a1b75789c41f501b4508`. Exact changed-NARC payload coverage is 6,213/6,492 (**95.70%**), with 279 valid mismatches remaining and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-coronet-outside-north-fixed.json`.

## Pastoria Observatory Gate 2F scientist

Pastoria Observatory Gate 2F event member 125 is byte-identical to the target, including the male Scientist at `(8,3)`, hide flag `0x0A27`, and local handler slot 6. The target handler is `End`; script member 130 remains different in other handlers in the same map script package. Full US Rev 0 ROM build succeeded; SHA-1 `34467c62cbe8f0e2a81092aba13662f2ea39f3f8`. Exact changed-NARC payload coverage is 6,214/6,492 (**95.72%**), with 278 valid mismatches remaining and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-pastoria-observatory-scientist.json`.

## Route 209 Gate event placeholders

The Route 209 Gate event now includes the target's zeroed BG record and off-map Maid object at `(99,99)` using script ID 0; event member 109 is byte-identical. Full US Rev 0 ROM build succeeded; SHA-1 `30b59091e3ad74b1c5c0efb055b3a6846cd1af60`. Exact changed-NARC payload coverage is 6,215/6,492 (**95.73%**), with 277 valid mismatches remaining and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route209-maid-placeholders.json`.

## Canalave City Gym Guide

Canalave City event member 32 now matches the target, including the hidden Gym Guide at `(39,732)`, flag `0x0A0D`, and local handler slot 26. The Gym Guide handler is now `NPCMessage CanalaveCity_Text_Imported_044` followed by `End`; its 19 bytes match the target exactly. Script member 36 still differs in other routines. Full US Rev 0 ROM build succeeded; SHA-1 `3aa0776dc49c85daab12c43b78899133d73bd519`. Exact changed-NARC payload coverage is 6,216/6,492 (**95.75%**), with 276 valid mismatches remaining and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-canalave-gym-guide.json`.

## Eterna City Galactic Grunt event

Eterna City event member 64 now matches the target, including the hidden male Grunt at `(305,520)` with flag `0x0A28` and local ID 34, and Gardenia's target graphic and script slot. The target script slot 29 checks for the Forest Badge and has additional progression logic; the local handler is still an `End` placeholder. Full US Rev 0 ROM build succeeded; SHA-1 `7b0cea6bd65d4eee44acfb0b6561304f493eb736`. Exact changed-NARC payload coverage is 6,217/6,492 (**95.76%**), with 275 valid mismatches remaining and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-eterna-city-grunt-gardenia-slots.json`.

## Eterna City Galactic Grunt handler

Implemented slot 29's Forest Badge check, no-badge response, trainer 939 battle, loss exit, and post-victory text/removal/fade flow. The US Rev 0 ROM builds successfully with SHA-1 `657bb4246a29fc95972cb87325e1ec125bd89afc`. The target event member 64 remains exact; script member 71 is not byte-identical because the whole Eterna script archive payload still differs. Fresh scoped audit remains 6,217/6,492 (**95.76%**) exact NARC payloads, with 275 valid mismatches and 32 unavailable target entries excluded. Runtime and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-eterna-grunt-handler.json`.

## Turnback Cave pillar-room and Ruin Maniac events

All 18 Turnback Cave pillar-room event members (263–265, 494–508) now match the target after removing the source-only object events and retaining four target warps per map. Ruin Maniac Cave Short/Long return warp IDs are now 2/3; event members 275 and 488 match byte-for-byte. The US Rev 0 ROM builds successfully with SHA-1 `6858314f4250a80a31cb626b9693fd7a0039c9e2`. Scoped exact changed-NARC coverage is 6,235/6,492 (**96.04%**), with 257 valid mismatches and 32 unavailable target entries excluded. The two Ruin Maniac members are unchanged from clean Platinum and are outside the changed-member denominator. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-ruin-maniac-warps.json`.

## Snowpoint Temple 1F script entry

Reconstructed the third script entry and its `ScrCmd_29F 1` body. Script member 312 now matches all 47 target bytes; the corresponding map-event member was already exact. Full US Rev 0 ROM build succeeded (SHA-1 `d5579f2a73cc50f97eeeb0a19ad4c6124514755b`). Fresh scoped audit: 6,236/6,492 (**96.06%**) exact changed NARC payloads; 256 valid mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-temple-1f.json`.


## Route 230 Luna battle event

Luna is present at `(729,432)` with the target east-facing direction, `ACE_TRAINER_SNOW_F` graphics, and script slot. Event member 449 matches byte-for-byte. The new source handler uses imported Route 230 dialogue and Renegade trainer 1028, with win/loss and post-battle branches. Script member 1123 is still non-identical; runtime behavior and Moon Badge reward semantics are not verified. Full US Rev 0 build succeeded; SHA-1 `e8bce5390f2231517c5e5cb20d8fd1e39888e2b1`. Scoped exact changed-NARC coverage is 6,238/6,492 (**96.09%**), with 254 valid mismatches remaining and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route230-luna.json`.


## Route 229 Gene battle event

Added the target Gene NPC at `(827,438)` with `ACE_TRAINER_SNOW_M` graphics, south-facing direction, and script slot 3. Event member 389 matches byte-for-byte. The source handler uses imported Route 229 dialogue and trainer 1024 for a one-time battle with victory, loss, and post-battle branches. Script member 495 remains non-identical; runtime and badge-reward behavior are not verified. Full US Rev 0 ROM build succeeded; SHA-1 `2bce09cd66d1b5243773517b8fb2862a8a9822fa`. Scoped exact changed-NARC coverage is 6,239/6,492 (**96.10%**), with 253 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route229-gene.json`.


## Route 228 Shade battle event

Added the target Shade NPC at `(790,404)` with `ACE_TRAINER_SNOW_M` graphics, south-facing direction, and script slot 5. Event member 388 matches byte-for-byte. The source handler uses imported Route 228 dialogue and trainer 1026 for a battle with victory, loss, and post-battle branches. Script member 491 remains non-identical; runtime and badge-reward behavior are not verified. Full US Rev 0 ROM build succeeded; SHA-1 `6328dc826375b02e4ba549e1500755f954a34e7d`. Scoped exact changed-NARC coverage is 6,240/6,492 (**96.12%**), with 252 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route228-shade.json`.


## Route 227 Slythe battle event and Buck trigger

Added the target Slythe NPC at `(748,280)` with `ACE_TRAINER_SNOW_F` graphics, wander movement, and script slot 6. Matched Buck and Black Belt Griffin event fields, and moved Buck's trigger to `(758,258)` with width 1 and length 3. Event member 387 is byte-identical. The source handler uses imported Route 227 text and trainer 1025 for a battle with victory, loss, and post-battle branches. Script member 489 remains non-identical; runtime and badge-reward behavior are not verified. Full US Rev 0 ROM build succeeded; SHA-1 `4551186b2783d5521969ae2bd1ef570341cc32db`. Scoped exact changed-NARC coverage is 6,241/6,492 (**96.13%**), with 251 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route227-slythe.json`.


## Route 226 Wyver and Fire-type challenge

Added Wyver and the hidden Fire Master with target graphics, flags, positions, and script slots. Event member 448 is byte-identical. The source scripts add Wyver's battle against trainer 1024 and validate a single Fire-type party member before Edmund's trainer-1044 battle. At this earlier audit point, the Flame Plate reward was inferred from dialogue and script member 1121 was still non-identical. The later exact reconstruction is recorded in the Route 226 Wyver and Edmund batch below; runtime remains untested. Full US Rev 0 ROM build succeeded; SHA-1 `c4b9057dc1608198600a01667b198b2b1cdf8625`. Scoped exact changed-NARC coverage is 6,242/6,492 (**96.15%**), with 250 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route226-wyver-firemaster.json`.


## Route 225 Heather battle event

Added Heather with target position `(617,400)`, `ACE_TRAINER_SNOW_F` graphics, wander movement, and script slot 3. Event member 386 matches byte-for-byte. The source handler implements trainer 938's Wind Badge challenge and post-battle dialogue; the promised reward item/award flow is unresolved. Script member 486 remains non-identical and runtime behavior is unverified. Full US Rev 0 build succeeded; SHA-1 `4affd6cd2d40f7d45b26411ffe922ee109435b92`. Scoped exact changed-NARC coverage is 6,243/6,492 (**96.16%**), with 249 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route225-heather.json`.


## Buck's six-leader Battle Zone gate

Route 227 now checks all six custom leader trainer flags before Buck's challenge, displays the target missing-leader dialogue when needed, battles Renegade trainer 1023 after completion, heals the party after a win, and begins the Stark Mountain patrol story. Full US Rev 0 build succeeded; SHA-1 `28f87dbac12a981cf3f961e7c15e6841ecbd9fd8`. The whole route script member 489 remains non-identical and runtime behavior is untested. Scoped exact changed-NARC coverage remains 6,243/6,492 (**96.16%**), with 249 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route227-six-boss-gate.json`.


## Route 219 Water Master challenge and repeated Local ID support

Added the target Water Master at `(172,878)` using Local ID 3, which duplicates the existing Antidote's ID as in the target. Mapproc now accepts an optional `local_id` field. Event member 377 is byte-identical. The source handler checks for a one-Pokémon Water-type team and battles trainer 1045. The target script directly sets item ID `0x012B`, confirmed as `ITEM_SPLASH_PLATE`; the earlier Water Stone inference was incorrect, and the reward has been corrected. Script member 477 remains non-identical and runtime behavior is untested. Full US Rev 0 ROM build succeeded; SHA-1 `1029d83db77c4d07180633c35aa5932668984f9d`. Scoped exact changed-NARC coverage is 6,244/6,492 (**96.18%**), with 248 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route219-water-master.json`.


## Stark Mountain Room 3 off-map boulder record

Added the target Strength Boulder at `(999,999)` without a script; event member 258 is byte-identical. Full US Rev 0 build succeeded; SHA-1 `6976268d612a9265eff6617d7c7a3413c664499a`. Scoped exact changed-NARC coverage is 6,245/6,492 (**96.20%**), with 247 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-stark-mountain-room3-placeholder.json`.


## Hearthome save migration

The full US Rev 0 build succeeds at SHA-1 `fe91351a6cf5842bb05beadc773a23391c08f3b9`. Hearthome PokéCenter event member 100 is now byte-identical to the target. Three-way coverage is 6,246/6,492 (96.21%) of shared, valid target-changed NARC member indices; 246 valid differences remain and 32 unavailable target entries are excluded. Save migration is source-implemented but has not been validated with a Renegade save or emulator. Audit: `.toolchain/tmp/narc-coverage-after-hearthome-save-migration.json`.


## Hearthome Poffin House Collector

Full US Rev 0 build SHA-1: `a693e12f6494b5808d9607e703d3456d1f74911c`. Event member 115 matches target exactly after adding the Collector. Its local handler is `ReleaseAll; End`, matching target; the full script archive member 118 still differs due other entries/layout. The Burn Heal/TM55 text strings are unused by the target script. Scoped coverage is 6,247/6,492 (96.23%) among shared, valid target-changed NARC member indices; 245 mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-poffin-collector-reference.json`.


## Veilstone City Southwest House Black Belt event

Full US Rev 0 build SHA-1: `9ebc86787a767a4fd434620bcded0b9c1398c27b`. Zone-event member 147 exactly matches the target after adding the stationary south-facing Black Belt at `(8,4)`, hidden by flag `0x0A27`; the local handler is the target's no-op `ReleaseAll; End`. Script archive member remains non-identical. Scoped NARC coverage is 6,248/6,492 (96.24%); 244 valid mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-southwest-black-belt.json`.


## Route 217 West House additional target NPC

Full US Rev 0 build SHA-1: `ee1c573d7de4dc4cfd085d29280b62284d082522`. Event member 372 now matches the target byte-for-byte, including the added PokéCenter Nurse graphic at `(7,5)` and the target no-op local handler. Scoped NARC coverage is 6,249/6,492 (96.26%); 243 valid mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route217-west-house-nurse.json`.


## Vista Lighthouse hidden Guitarist event

Full US Rev 0 build SHA-1: `f5350db75b23a73bc27001a32a2cb28273165774`. Event member 163 exactly matches the target after adding the hidden Guitarist at `(4,3)` with flag `0x0A27`; the local handler is `ReleaseAll; End`. The overall script member remains non-identical. Scoped NARC coverage is 6,250/6,492 (96.27%); 242 valid mismatches remain and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-vista-lighthouse-guitarist.json`.


## Latest full ROM build and NARC audit

The full US Rev 0 build succeeds with SHA-1 `7928e7c9f319791a15345330b52cfc90f1cc3377`. The fresh three-way comparison against clean Platinum and Renegade Platinum reports 6,251 of 6,492 shared, valid target-changed NARC members byte-identical (**96.29%**); 241 valid members differ and 32 unavailable target entries are excluded. Route 217 West House event member 372 and script member 472 match exactly. The Nurse healing flow is source-reconstructed but has not been exercised in an emulator. This NARC-only byte-identity metric does not measure overall feature completion, non-NARC resources, engine changes, save compatibility, or runtime equivalence. Audit report: `.toolchain/tmp/narc-coverage-after-route217-fix2.json`.


## Vista Lighthouse Electric-type Master

The full US Rev 0 build succeeds at SHA-1 `3d7d5e2afdc319f339210bd6135dde57c4f3d0ef`. The previously empty Guitarist handler now implements the target Electric-type challenge for trainer 1047 and the Zap Plate reward. The target changed event member 163 matches; full script member 171 is still non-identical. Fresh three-way NARC audit: 6251/6492 (96.29%), 241 mismatches, 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-vista-electric-master-final.json`.

## Foreign Building postgame/type-master hub

The seven-object event member 118 matches the target byte-for-byte (252/252 bytes), including event order, graphic IDs, script slots, coordinates, directions, and Hearthome warp. The source Old Woman flow now reveals the Type Masters after game completion and checks all 16 Plates plus National Dex completion before awarding the Azure Flute. Script NARC member 122 is still non-identical; full script equivalence and emulator behavior have not been verified. Full US Rev 0 build succeeded; SHA-1 `8ae0fddc433d23a82ee0c26cc0d56058a4319445`. Scoped NARC byte identity: 6,252/6,492 (**96.30%**), 240 mismatches, 32 unavailable target indices excluded. Audit: `.toolchain/tmp/narc-coverage-after-foreign-building-script.json`.

## Grand Lake Valor Lakefront Dray battle

Dray's second object record at `(8,5)` and the complete local battle script now match target zone-event member 325 and script member 325 byte-for-byte. His Renegade trainer 1053 record is already present and independently matched in the trainer audit. Full US Rev 0 build succeeded; SHA-1 `28479c8380710541b90e499abe3fe3f54fc2db0c`. Scoped NARC byte identity: 6,253/6,492 (**96.32%**), 239 mismatches, and 32 unavailable target indices excluded. Emulator behavior remains untested. Audit: `.toolchain/tmp/narc-coverage-after-dray-house-fix.json`.

## Lost Tower 1F Ghost-type Master

Zone-event member 343 now matches all 168 target bytes, including both new NPC records, positions, graphics, hidden flag, and script IDs. The source adds a one-Ghost-Pokémon challenge against Renegade trainer 1037 Ross and awards the Spooky Plate after victory and sets the trainer flag only after successful delivery. Script member 442 remains non-identical; runtime behavior is untested. Full US Rev 0 build succeeded; SHA-1 `ebd5d524d6de1bcbf8a88471091a116f2107eb4b`. Scoped NARC byte identity: 6,254/6,492 (**96.33%**), 238 mismatches, and 32 unavailable target indices excluded. Audit: `.toolchain/tmp/narc-coverage-after-ghost-master-rewardfix.json`.

## Latest full ROM build: Lost Tower Ho-Oh portal

The full US Rev 0 build succeeds with SHA-1 `7ddc9d1d0b9deaeb87d21bf4be8bbe526c2337c9`. Fresh three-way NARC coverage is 6,255/6,492 (**96.35%**) byte-identical shared valid target-changed members; 237 valid mismatches remain and 32 unavailable target entries are excluded. Lost Tower 5F zone-event member 347 is byte-identical. Script member 446 remains different; its source flow gates on Hall of Fame, Rainbow Wing, and all three Legendary Beasts, consumes the Red Chain, and starts Ho-Oh at level 70. This reconstruction has not been exercised in an emulator. This scoped metric is not overall feature completion. Audit: `.toolchain/tmp/narc-coverage-after-hooh-bytefix.json`.

## Latest full ROM build: Veilstone Deoxys postgame encounter

Full US Rev 0 build succeeded with SHA-1 `0bc24221e744ee6045b086eafae072374c21ac17`. Veilstone zone-event member 131 matches all 1,432 target bytes, including the third coordinate trigger's raw state variable `0x4036`; the target-compatible alias is appended after existing enum values so it does not renumber them. Script member 136 is still non-identical, and no emulator behavior test has been run. Fresh scoped NARC coverage is 6,256/6,492 (**96.36%**), with 236 valid mismatches and 32 unavailable target indices excluded. This measures byte identity among comparable changed NARC payloads only, not overall implementation completion. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-final.json`.

## Latest full ROM build: Veilstone Pokémon Center Nils and Game Director

Full US Rev 0 build succeeded with SHA-1 `b3d02b0f94039bd947c5c1090beb48c038a0ce0f`. Event member 133 (276 bytes) and script member 138 (667 bytes) both match the target byte-for-byte. The script uses trainer 935 Nils, the target one-time flag `0x08C2`, `CommonScript_AddItemQuantity` for the Dragon Scale, and the same migration checks as the other target Game Directors. Runtime and real-save migration compatibility are untested. Fresh scoped NARC coverage is 6,258/6,492 (**96.40%**), with 234 valid mismatches and 32 unavailable target indices excluded. This measures NARC payload identity only, not overall completion. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-center-targeted.json`.

## Latest full ROM build: Veilstone Department Store Bertha gift

Full US Rev 0 build succeeded with SHA-1 `2dafe3d98257e26af67d533ad4c54178bfc95501`. Event member 140 (260 bytes) matches the target byte-for-byte. Bertha's own 76-byte handler also matches exactly, granting 99 TM26 Earthquake items via `CommonScript_AddItemQuantity` and removing her under flag `0x0A0A`. Whole script member 146 remains 744 bytes in the build versus 835 target bytes because other handlers differ; runtime is untested. Fresh scoped NARC coverage is 6,259/6,492 (**96.41%**), with 233 valid mismatches and 32 unavailable target indices excluded. This measures NARC payload identity only, not total completion. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-bertha.json`.


## Sendoff Spring Dark-type Master

The US Rev 0 ROM builds successfully with SHA-1 `64f76e64fac5203046d0d19f07edd92458013086`. Target event member 259 (116 bytes) and text bank member 265 match byte-for-byte after adding the hidden Ace Trainer at `(17,48)`, using flag `0x0A27`, and adding the target Dark-type Master dialogue. The source challenge enforces one Dark-type party member, battles trainer 1051 Kimberly, and grants the Dread Plate after victory. Script member 288 remains different. Fresh scoped NARC coverage is 6,260/6,492 (**96.43%**), with 232 valid mismatches and 32 unavailable target entries excluded; this is byte identity for changed valid NARC payloads only, not overall implementation completion. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-sendoff-dark-master.json`.


## Route 207 and Solaceon Ruins Type Masters

Full US Rev 0 build succeeds with SHA-1 `1b43acc99808943f58c89f97bf9c96283dfad1cf`. The Route 207 source now implements the documented Rock-type challenge and Stone Plate reward; event member 339 remains non-identical due other target NPC, coordinate, counterpart, and cyclist changes. The Solaceon Ruins Room 1 event member 221 is now byte-identical after adding the Psychic-type challenge and Mind Plate reward. The relevant target dialogue banks are byte-identical. The Solaceon script member 250 now matches all 271 target bytes; Route 207 script member remains different. Fresh scoped NARC coverage is 6,261/6,492 (**96.44%**), with 231 valid mismatches and 32 unavailable target entries excluded. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-psychic-master.json`.


## Celestic Town Dragon-type Master

Full US Rev 0 build succeeds with SHA-1 `8f1be882451a74c9e81f40fcb8f08d63f6b65225`. Zone-event member 428 matches the target byte-for-byte after adding the hidden Ace Trainer at `(9,11)`, the single-Dragon-type challenge against trainer 1052 Thea, and Draco Plate reward. The target dialogue bank is byte-identical. Full script member 429 remains different; runtime is untested. Fresh scoped NARC coverage is 6,262/6,492 (**96.46%**), with 230 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-celestic-dragon-master.json`.


## Floaroma Meadow Grass-type Master

Full US Rev 0 build succeeds with SHA-1 `0653d09d002c55ad1558a34e11446add39d1623c`. Zone-event member 249 and the target dialogue bank match byte-for-byte after adding the hidden Lass at `(47,41)`, the single-Grass-type challenge against trainer 1046 Sal, and Meadow Plate reward. The whole map script member remains non-identical; runtime is untested. Fresh scoped NARC coverage is 6,263/6,492 (**96.47%**), with 229 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-floaroma-grass-master.json`.

## Iron Island Steel-type Master

Added the hidden male Scientist at `(116,505)`, facing south under flag `0x0A27`. The encounter validates one Steel-type Pokémon, uses Renegade trainer 1043 Julian, and grants the Iron Plate after victory. Zone-event member 277 is byte-identical; the full script archive member remains different, and runtime is untested. Full US Rev 0 build SHA-1: `77f8d8d0125d0a431130b7a7747eee06b4bb6f81`. Scoped changed-NARC byte identity: 6,264/6,492 (**96.49%**), not an overall completion percentage; 228 valid mismatches and 32 unavailable target entries remain. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-steel-master.json`.

## Snowpoint City Ice-type Master

Added the hidden Ace Trainer at `(378,220)`, local ID 17 and script slot 17 under flag `0x0A27`. The source requires one Ice-type Pokémon, challenges trainer 1049 Hazel and awards the Icicle Plate. The complete Snowpoint event and script members remain different: the Palmer and temple sequence, additional objects and coordinate triggers are outstanding. The placeholder script slots are not implemented. Runtime is untested. Full US Rev 0 build succeeded; SHA-1 `0911c55696c7b467adbe0de4392f3cff39c96c1d`. Changed-NARC byte identity remains 6,264/6,492 (**96.49%**), with 228 mismatches and 32 unavailable target entries excluded; this is not overall completion. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-ice-final.json`.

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


## Eterna Forest Cheryl and Celebi progression update

- The source build succeeds after replacing coordinate-event placeholders with Cheryl's Chateau and trainer-battle/farewell handlers and correcting the central Celebi portal gate. ROM SHA-1: `959c1bf679f1b7b683977ac256308c1eab6c524e`.
- Latest NARC audit: 6,278/6,492 changed members byte-identical (**96.70%**); 214 valid changed members differ and 32 unavailable target entries are excluded. This measures changed-NARC payload identity only, not overall feature completion.
- Eterna Forest event member 201 remains byte-identical. Script member 219 remains non-identical; exact semantic equivalence is not established. The two Cheryl coordinate handlers omit some target dialogue/movement details, and neither those handlers nor the Celebi progression has been emulator-tested.
- Audit: `.toolchain/tmp/narc-coverage-after-eterna-cheryl-portals.json`.


## Route 209 Mew event object alignment

- Changed the Mew event object's graphics index to match target member 342; member 342 now matches all 1,420 bytes.
- Full US Rev 0 build SHA-1: `4ba628fed393b7a95b95d096bae5858956934bf1`. Changed-NARC audit: 6,279/6,492 members byte-identical (**96.72%**), with 213 valid mismatches and 32 unavailable entries excluded.
- The four associated Route 203, Route 209, Pastoria, and Route 201 script members remain non-identical. The Mew chain has not been emulator-tested. Audit: `.toolchain/tmp/narc-coverage-after-route209-skier.json`.


## Oreburgh Gate Mewtwo portal

- The US Rev 0 build succeeds with the added portal and Mewtwo handler. ROM SHA-1: `284ad5a835973cd53000e5102a04d4ca80568e2a`.
- Oreburgh Gate B1F event member 252 matches target byte-for-byte (604 bytes). The script member builds to 192 bytes versus 282 target bytes; script equivalence and behavior are not established.
- The NARC audit reports 6,280/6,492 changed members byte-identical (**96.73%**), with 212 valid mismatches and 32 unavailable target entries excluded. This is not a whole-game completion percentage. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-mewtwo-oreburgh-final.json`.


## Survival Area North House event alignment

- Full US Rev 0 ROM build succeeded; SHA-1: `b75c726dd525215aadf833849831d96ddc0cb597`.
- Zone-event member 435 matches target byte-for-byte (164 bytes), including Hiker/Psychic placement and the Psyduck event object.
- Script member 1103 is 635 bytes in both ROMs but differs in 460 bytes. NARC payload identity is 6,281/6,492 (**96.75%**), with 211 valid mismatches and 32 unavailable target entries excluded. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-survival-npcs.json`.


## Sunyshore City Dahlia challenge

- Full US Rev 0 ROM build succeeded; SHA-1: `02b005034fd4791c19ed4c7710521516701846e1`.
- Zone-event member 149 matches the 944-byte target exactly. The source checks all eight badges, offers the Dahlia battle, and hides the object after victory; battle flow/runtime is untested and script member remains non-identical.
- Changed-NARC identity is 6,282/6,492 (**96.77%**), with 210 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-dahlia.json`.

- The Route 203, Pastoria City, and Route 201 Mew event records now match target; Route 209 differs only on Skier F graphics ID. All four Mew-related script archive members still differ, and no emulator test has been run.


## Latest native build and NARC audit

Professor Oak's postgame legendary quest menu and the Route 220 Lugia portal compile in a full US Rev 0 build. ROM SHA-1: `f6b6607a83184ada0bfcda65207fd3b5149ce7bd`. The latest audit found 6,277 byte-identical members out of 6,492 comparable changed NARC members (96.69%); 215 valid changed members differ and 32 invalid or unavailable target indices were excluded. The Route 220 event member 446 matches exactly. Oak's script and Lugia script behavior have not been tested in an emulator; the new Lugia script member has no direct target index because the archive member counts differ. Audit: `.toolchain/tmp/narc-coverage-after-oak-quests.json`.


## Celestic GS Ball batch

The full US Rev 0 build succeeds with the postgame GS Ball pickup at Celestic Town Cave. Build SHA-1: `de24cc3bcfbc7d71df2f4fd673250005d502afaa`. Changed-NARC payload identity remains 6,277/6,492 (96.69%), excluding 32 invalid or unavailable target members; the script member remains different and no emulator behavior was checked. Audit: `.toolchain/tmp/narc-coverage-after-gs-ball.json`.


## Eterna Forest Outside Beedrill swarm

- Built `zone_event.narc` member 200 is byte-identical to the 536-byte target. The two new 19-byte script bodies (member 218 entries 5 and 6) also match their corresponding target bodies exactly.
- Full US Rev 0 ROM build succeeded; SHA-1 `638eeac604d9f979f7d250c1e44926d1b72c75c9`. Fresh extraction reports changed-NARC identity 6,283/6,492 (96.78%), excluding 32 unavailable target entries. This excludes non-NARC resources and is not overall completion. Audit: `.toolchain/tmp/narc-coverage-after-eterna-beedrill.json`.
- Existing Eterna Forest Outside script entry 4 (Breeder) and entry 7 (Honey Tree) remain non-identical to target. Runtime testing was not performed.


## New-game initializer flag reconciliation

- Restored the target and clean Platinum command at script member 412: set `FLAG_HIDE_IRON_ISLAND_HOUSE_BYRON` (589). The rebuilt 480-byte member matches the target exactly.
- Full US Rev 0 ROM build succeeded; SHA-1 `725cf4178f9914dcf8c407074c17edbdf28c58d6`. Fresh changed-NARC identity remains 6,283/6,492 (96.78%) because this member is unchanged between clean and target and excluded from the metric. Audit: `.toolchain/tmp/narc-coverage-after-new-game-flag-reversal.json`.


## Snowpoint City temple sequence

- Zone-event member 164 matches the 760-byte target exactly. The new event records include the target Gym Guide, Palmer placeholder, paired Ace Trainers, and all six target coordinate-event entries.
- Script entries 13–15 and 18–20 match their target bodies. Entries 16 and 21 differ; script semantics and runtime behavior are not fully verified.
- Full US Rev 0 build succeeded; SHA-1 `29d81a00ef8d79d4803fe2a7918a661ea4f6340d`. Fresh changed-NARC identity is 6,284/6,492 (96.80%), with 208 valid mismatches and 32 unavailable target entries excluded. This is only NARC payload identity. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-city-temple.json`.

## Mt. Coronet 2F event alignment

- Removed the non-target Strength Boulder object from `mt_coronet_2f/events.json`. Event archive member 205 now matches the complete 400-byte target member.
- Full US Rev 0 build succeeded; SHA-1 `326b788fdc5167b2412cb029ade42c6c1c0fad26`. Fresh changed-NARC identity is 6,285/6,492 (96.81%), with 207 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-2f.json`.
- The map was not tested in an emulator.

## Mt. Coronet B1F event restoration

- Restored target object local ID 24 with unused oven graphic, west/east wandering movement, flag `0x0A35`, script slot 9, and target coordinates `(22,36)`. Zone-event member 216 matches the complete 920-byte target member.
- Full US Rev 0 build succeeded; SHA-1 `f84a9a15ea54c75e68de13d425bdba12a8206c5f`. Fresh changed-NARC identity is 6,286/6,492 (96.83%), with 206 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-b1f.json`.
- Runtime behavior was not tested in an emulator.

## Iron Island B2F Left nurse object

- Restored the target Pokecenter Nurse record at local ID 17, coordinates `(31,2)`, and script ID 10. Zone-event member 282 matches the complete 740-byte target member.
- Full US Rev 0 build succeeded; SHA-1 `484a1c006ff4bdb656d6e70c5bd0bcd776b70a29`. Fresh changed-NARC identity is 6,287/6,492 (96.84%), with 205 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-nurse.json`.
- The script ID binding and emulator behavior have not been verified.

## Iron Island B2F Left healing nurse script

- Added the missing tenth native handler. Its 56-byte command body, including `HealParty` and the final `End`, matches target script ID 10 exactly. Script archive member 329 still differs elsewhere.
- Event member 282 remains byte-identical to target. Full US Rev 0 build succeeded; SHA-1 `060f1ae87306f0e27c0aac05e7392c600a79bc30`. Changed-NARC identity remains 6,287/6,492 (96.84%); the script member remains a mismatch, so the aggregate count did not change. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-healer.json`.
- Emulator behavior was not tested.

## Stark Mountain Room 1 object alignment

- Restored the target object at local ID 17, position `(6,6)`, with target graphic, movement, flag, and script ID. Zone-event member 256 matches the complete 636-byte target member.
- Full US Rev 0 build succeeded; SHA-1 `826ed8bd9614436969881639de6518d0c1e7c396`. Fresh changed-NARC identity is 6,288/6,492 (96.86%), with 204 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-stark-mountain-object.json`.
- Runtime behavior was not tested in an emulator.

## Route 221 Nurse and Honey Tree script order

- Added the Nurse object and 56-byte healing routine at target script ID 5; moved the Honey Tree handler to target ID 6. The 56-byte Nurse body matches target through `End`. Event member 378 matches all 768 target bytes. Script member 478 still differs elsewhere.
- Full US Rev 0 build succeeded; SHA-1 `93dac9c292e3fd783d3aadc1ac6e882ddeeca312`. Fresh changed-NARC identity is 6,289/6,492 (96.87%), with 203 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route-221-nurse.json`.
- Emulator behavior was not tested.

- Route 204 North object index 4 now matches the target's complete Youngster record at `(177,695)`. Member 332 remains different because the target has three additional object records; this coordinate-only correction did not change the aggregate. Latest build SHA-1 is `f9e8839f7c0872dd5d138e3f3af7357ffa87f3c9`; the scoped NARC metric remains 6,290/6,492 (96.89%). Audit: `.toolchain/tmp/narc-coverage-after-route-204-north-youngster.json`.

- Route 216 event member 370 matches all 196 target bytes. The native source now has the five-badge TM13 gift for 99 copies, repeat dialogue, and Gardenia return-to-gym dialogue/flag; Eterna City uses the target “Gardenia is away” guidance. Full script member 470 remains non-identical (372 vs. 504 bytes), and runtime has not been tested. Latest ROM SHA-1: `e76da93221bace003a37283e9975481790456d3b`; scoped NARC identity: 6,291/6,492 (96.90%), 201 mismatches, 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route-216-gardenia-gift.json`.

- Route 213 object local ID 35 at `(661,845)` has been added with an additional handler. Zone-event member 359 matches all 1,544 target bytes. The handler uses the existing hotel dialogue; its full equivalence to target script ID 11 is unverified. Latest ROM SHA-1: `cce4c6e7e7964327d361d6aa635f4e1fa7097b87`; scoped identity: 6,299/6,492 (97.03%), 193 mismatches, 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route213-fisherman.json`. Runtime was not tested.

- Hearthome Pokémon Center script member 102 now matches the target byte-for-byte after removing an extra alignment byte before the Game Director handler (552/552 bytes). Latest ROM SHA-1: `3435d986da82cbbe7767cc97427095f7075387b7`; scoped NARC identity: 6,300/6,492 (97.04%), 192 mismatches, 32 unavailable target entries excluded. Runtime was not tested. Audit: `.toolchain/tmp/narc-coverage-after-hearthome-pc-align.json`.

- Route 216 script member 469 now matches the target byte-for-byte (125/125) after removing three trailing alignment bytes. Latest ROM SHA-1: `8f1f3ce981c5445e2f66b046ea090043f94e54c3`; scoped NARC identity: 6,301/6,492 (97.06%), 191 mismatches, 32 unavailable target entries excluded. Runtime was not tested. Audit: `.toolchain/tmp/narc-coverage-after-route216-trim.json`.

- Lake Acuity script member 360 matches target byte-for-byte (572/572) after adding the player-name buffer to Jupiter's confrontation dialogue. Latest ROM SHA-1: `3584fc791d310765f53904d80ec92be5a12548e5`; scoped NARC identity: 6,302/6,492 (97.07%), 190 mismatches, 32 unavailable target entries excluded. Runtime was not tested. Audit: `.toolchain/tmp/narc-coverage-after-lake-acuity-name-buffer.json`.

- Eterna City Condominiums 2F script member 85 now matches the target byte-for-byte (142/142) after placing the two NPC handlers before the gift branches and removing trailing alignment bytes. Latest ROM SHA-1: `0e6fd7c048a661725df79c692d625ea01dcd41b7`; scoped NARC identity: 6,303/6,492 (97.09%), 189 mismatches, 32 unavailable target entries excluded. Runtime was not tested. Audit: `.toolchain/tmp/narc-coverage-after-eterna-condo-script.json`.

- Celestic Town Southwest House script member 1094 now matches all 100 target bytes after placing the Happiny cry/dialogue handler before the Analog/Digital branch. Latest ROM SHA-1: `2d11bf97a7d17a989856389bd53c829353a76442`; scoped NARC identity: 6,304/6,492 (97.10%), 188 mismatches, 32 unavailable target entries excluded. Runtime was not tested. Audit: `.toolchain/tmp/narc-coverage-after-celestic-southwest-script.json`.

- Route 226 Meister's House script member 1122 now matches the target byte-for-byte (248/248) after placing the sign handler after the terminating first-visit dialogue and before the trade branch. Latest ROM SHA-1: `1b448bf77a4c628d22d43bddbbd307f6beb80442`; scoped NARC identity: 6,305/6,492 (97.12%), 187 mismatches, 32 unavailable target entries excluded. Runtime was not tested. Audit: `.toolchain/tmp/narc-coverage-after-route226-sign-layout.json`.


- Old Chateau back middle east room: full build succeeded (ROM SHA-1 `dce186a94e0ccd4ec4e1d86c119b8f9f10397449`). The target BG event record at `(12,2)` matches all 20 bytes. The 36-byte ghost handler differs only in its conditional branch displacement; it targets a later shared path in the reference. Event member 291 remains 112/128 bytes and script member 339 remains 148/240 bytes because the coordinate event at `(13,7)` and fourth handler are not yet reconstructed. Scoped changed-NARC identity remains 6,305/6,492 (97.12%); audit: `.toolchain/tmp/narc-coverage-after-oldchateau-ghost-bgevent-final3.json`. Runtime is untested.


- Old Chateau one-time Gengar event: full build succeeded (ROM SHA-1 `83d647b88aed36e3a8bb0a58476b39a2fa96ce6c`). Zone-event member 291 matches all 128 target bytes, including the north-facing painting interaction and exit coordinate event. Native scripts implement the level-20 Gengar battle and one-time state update on win or blackout. Script member 339 remains 220/240 bytes; runtime is untested. Scoped changed-NARC identity is 6,306/6,492 (97.13%); audit: `.toolchain/tmp/narc-coverage-after-oldchateau-gengar-exact-event.json`.


- Old Chateau one-time Gengar event: full build succeeded (ROM SHA-1 `83d647b88aed36e3a8bb0a58476b39a2fa96ce6c`). Zone-event member 291 matches all 128 target bytes, including the north-facing painting interaction and exit coordinate event. Native scripts implement the level-20 Gengar battle and one-time state update on win or blackout. Script member 339 remains 220/240 bytes; runtime is untested. Scoped changed-NARC identity is 6,306/6,492 (97.13%); audit: `.toolchain/tmp/narc-coverage-after-oldchateau-gengar-exact-event.json`.


## Solaceon Town Lucian TM29 gift

The target event member 412 is byte-identical (880/880 bytes). The native script adds Lucian's arrival and exit movements, the imported target dialogue, and a TM29 gift using the target quantity and the existing common Add Item script. Script member 1076 remains different: 812 built bytes vs. 804 target bytes. Full US Rev 0 build SHA-1: `e8736fb496c0acc341a2a1ae64114e12f674e33f`. Scoped changed-NARC identity: 6,310/6,492 (97.20%); 182 comparable changed members differ and 32 unavailable target entries are excluded. This is archive payload identity, not full-ROM byte identity or overall reconstruction completion. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-lucian.json`.


## Celestic Town reserviertes Objekt

Der fehlende lokale Objektplatz 12 wurde mit Expert-M-Grafik, Standardbewegung und Position `(0,0)` ergänzt. Eventmitglied 421 wuchs von 628 auf 660 Bytes, bleibt aber gegenüber den 680 Zielbytes abweichend: Ein Ziel-BG-Ereignis mit Script-ID 13 ist noch nicht sicher zugeordnet. Vollständiger US Rev 0 Build SHA-1: `af3eaa950cbc4285c7baabcf55d7342b350c0b42`. Scoped NARC-Identität unverändert 6,310/6,492 (97.20%). Runtime ungeprüft. Audit: `.toolchain/tmp/narc-coverage-after-celestic-placeholder.json`.


## Survival Area Rival object removal

The extra Barry object was removed from the Survival Area event list, matching the target's 11 object records. Event member 429 now matches exactly (468/468 bytes). Full US Rev 0 build SHA-1: `88f47e5c947f9fad900871a2dbbc22a25346f9d4`. Scoped changed-NARC identity: 6,311/6,492 (97.21%), with 181 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-survival-area-no-rival.json`.


## Survival Area Rival script exact reconstruction

- Reordered the Survival Area handlers and Buck movement data to the target layout, and removed unreachable `End` commands after unconditional `GoTo` branches. Script NARC member 1096 now matches all 716 target bytes.
- Full US Rev 0 ROM build succeeded; SHA-1: `e28857aa0210997809a5056c2abd8a074ad4ff84`. Fresh changed-NARC identity is 6,350/6,492 (**97.81%**), with 142 valid mismatches and 32 invalid/unavailable target members excluded.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; reference is US Rev 1 while the rebuilt ROM is US Rev 0. ROM byte identity, emulator behavior, and save compatibility are not verified. Audit: `.toolchain/tmp/narc-coverage-after-survival-area.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-survival-area.json`.


## Route 214 Gate script reconstruction

- Restored the third local script entry, its interview-gated reporter visibility path, the imported reporter dialogue, south-facing movement, and the Ruin Maniac dialogue branch. Script NARC member 467 now matches the complete 200-byte target member.
- Full US Rev 0 ROM build succeeded; SHA-1: `be73d10e11f08850f16e7bfb9452119369fc41f0`. Fresh changed-NARC identity is 6,351/6,492 (**97.83%**), with 141 valid mismatches and 32 invalid/unavailable target members excluded.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; the reference is US Rev 1 and this build is US Rev 0. ROM byte identity, emulator behavior, and save compatibility remain unverified. Audit: `.toolchain/tmp/narc-coverage-after-route214-gate.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-route214-gate.json`.


## Team Galactic Eterna Building 1F script reconstruction

- Matched the Rotom-room wall script to the target: the Secret Key alone opens the passage, without distribution-event or post-Galactic flags. Moved the three Looker movement sequences into target order. Script NARC member 79 now matches all 400 target bytes.
- Full US Rev 0 ROM build succeeded; SHA-1: `e0b72cbe574e33801a7459f24aedc0329948f2ab`. Fresh changed-NARC identity is 6,352/6,492 (**97.84%**), with 140 valid mismatches and 32 invalid/unavailable target members excluded.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; the reference is US Rev 1 and this build is US Rev 0. ROM byte identity, emulator behavior, and save compatibility remain unverified. Audit: `.toolchain/tmp/narc-coverage-after-eterna-galactic-1f.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-eterna-galactic-1f.json`.


## Floaroma Town script reconstruction

- Restored the target's twelfth script entry for the Flying Club dialogue and matched all script entry and movement data. Reversed the target ARM9 command-table entry at opcode `0x031C`; the target instruction is `FindPartySlotWithFatefulEncounterSpecies`, which returns a fateful Shaymin's party slot or `0xFF`. Script member 1068 now matches all 460 target bytes.
- Full US Rev 0 ROM build succeeded; SHA-1: `0b462896ff3bc40a3f7e980140f79054f3f277f1`. Changed-NARC identity is 6,354/6,492 (**97.87%**), with 138 valid mismatches and 32 invalid/unavailable target members excluded.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; the reference is US Rev 1 and this build is US Rev 0. Emulator behavior and save compatibility remain unverified. Audit: `.toolchain/tmp/narc-coverage-after-floaroma-dispatch-fix.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-floaroma-dispatch-fix.json`.


## Veilstone City Southwest House

- Script NARC member 154 is byte-identical to the 563-byte target after reconstructing the duplicate dialogue helper, script-entry offsets, Fighting Master branches, and fade timing. Runtime behavior is untested.
- Full US Rev 0 build succeeded; ROM SHA-1: `2619a615779b98068c70e73e80166804cdf84093`. Changed-NARC identity is 6,353/6,492 (**97.86%**), with 139 mismatches and 32 unavailable target entries excluded.
- Target-vs-rebuilt whole-ROM comparison reports 20 changed named paths and 304 changed FAT entries. The reference is US Rev 1; the rebuilt ROM is US Rev 0. Emulator behavior and save compatibility are unverified. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-southwest-exact.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-veilstone-southwest-exact.json`.


## Oreburgh City North House 1F

- Reordered the trade script to match the target's three ScriptEntry offsets and duplicated Expert dialogue block. Script NARC member 60 is byte-identical to the target (251/251 bytes), including in the freshly extracted final ROM.
- Full US Rev 0 build succeeded; ROM SHA-1: `8638a075e14357d67d3e1b6ad0e0e6c6480b12b0`. Changed-NARC identity is 6,355/6,492 (**97.89%**), with 137 valid mismatches and 32 unavailable target members excluded.
- Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries. Reference is US Rev 1; rebuilt ROM is US Rev 0. Emulator and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-trade-final.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-oreburgh-trade-final.json`.


## Route 210 South script layout

- All eight ScriptEntry offsets match the target. Opcode `0x2BD` is `StartLegendaryBattle`; its target handler pointer `0x020422B9` is also present unchanged in clean Platinum. The native source uses the scripted encounter with species `VAR_0x8004` at level 29. Script-member byte differences remain in control-flow/layout; runtime equivalence is untested.
- Script member 447 remains 1,264 bytes in the target and 1,268 bytes in the build. Overall changed-NARC identity remains 6,357/6,492 (**97.92%**); runtime behavior is untested.

- Reordered the Jogger time-of-day flag handlers and split the opening Psyduck entry ahead of the other NPC handlers. All eight entry offsets now match the target. Script member 447 still differs: 1,264 target bytes versus 1,268 rebuilt bytes; 570 bytes are equal at identical positions. Runtime equivalence is unverified.
- Full US Rev 0 build succeeded; SHA-1: `ea4ef8876d00786ed5a991013f405a69981ba1c0`. Changed-NARC identity remains 6,355/6,492 (**97.89%**), with 137 valid mismatches and 32 invalid/unavailable target members excluded. This measures byte identity among comparable changed NARC members only.
- Whole-ROM comparison reports 20 changed named paths and 304 changed FAT entries; reference is US Rev 1, rebuilt ROM is US Rev 0. Emulator behavior and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-route210-entry-align.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-route210-entry-align.json`.


## Survival Area North House

- Script NARC member 1103 is byte-identical to the 635-byte target. The Psychic, Hiker, book, and Psyduck entry offsets and move-tutor handler order now match; Psyduck uses the target sound and cry sequence.
- Full US Rev 0 build succeeded; ROM SHA-1: `1e99d509431ffd222af9e1ce6fbd251bbe5a4a5b`. Changed-NARC identity is 6,356/6,492 (**97.91%**), with 136 valid mismatches and 32 invalid/unavailable target members excluded. This measures byte identity among comparable changed NARC members only.
- Whole-ROM comparison reports 20 changed named paths and 304 changed FAT entries; reference is US Rev 1, rebuilt ROM is US Rev 0. Emulator behavior and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-survival-north-house.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-survival-north-house.json`.


## Solaceon Town

- Script NARC member 1076 is byte-identical to the 804-byte target. Cowgirl and Ruin Maniac response offsets, Lucian and daycare helper destinations, and all movement references now match.
- Full US Rev 0 build succeeded; ROM SHA-1: `b1819bb178a8eb081c1a4b487a3618b88ff1c2db`. Changed-NARC identity is 6,357/6,492 (**97.92%**), with 135 valid mismatches and 32 invalid/unavailable target members excluded. This measures byte identity among comparable changed NARC members only.
- Whole-ROM comparison reports 20 changed named paths and 304 changed FAT entries; reference is US Rev 1, rebuilt ROM is US Rev 0. Emulator behavior and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-town.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-solaceon-town.json`.

## Route 217 Northeast House Lunar Wing event

- Reconstructed the target's sleeping-woman sequence in native script source: dream dialogue, Lunar Wing check, glow and wake messages, fanfare, startled movement, Member Card reward, and repeat dialogue. Script archive member 473 is 148 bytes, matching the target length and command layout. Four bytes differ: the target uses its flag ID `0x08D3`, while the source uses its existing one-time gift flag to avoid shifting the source flag table.
- The full US Rev 0 ROM build succeeded; SHA-1 is `0c244eec2e2d26f9916ef8613864436fce39d260`. A fresh extraction confirms the event script is present. Runtime behavior is untested.
- NARC coverage remains 6,357/6,492 (**97.92%**), with 135 mismatched members and 32 unavailable target entries excluded. The audit used a fresh extraction of the new full ROM. Audit: `.toolchain/tmp/narc-coverage-after-route217-darkrai-script.json`.

## Runtime validation availability

- The current environment has no `melonDS`, `DeSmuME`, `Mednafen`, or `RetroArch` executable in `PATH`. No emulator boot, gameplay, or save-load test has been executed. A successful ROM build and NARC audits do not establish runtime or save compatibility.
- The latest full build is US Rev 0 SHA-1 `0c244eec2e2d26f9916ef8613864436fce39d260`. The changed-NARC member audit is 6,357/6,492 (**97.92%**); all 135 valid mismatches are in `fielddata/script/scr_seq.narc`, while 32 unavailable target entries are excluded. This remains a resource-member metric, not total game completion or whole-ROM identity.


## Latest full-ROM validation: Route 217 flag / Route 210 Honey Tree

- Full US Rev 0 build succeeded. ROM size: 134,217,728 bytes; SHA-1: `554bf9794c36db073b6dd8368ce1c37240961583`.
- Fresh three-way NARC audit: 6,358/6,492 comparable target-changed members match byte-for-byte (**97.94%**); 134 valid members differ and 32 unavailable target indices are excluded. This percentage measures NARC payload identity only. It does not mean the whole ROM matches byte-for-byte or that 97.94% of gameplay is complete.
- Route 217 script member 473 matches all 148 bytes after adopting target flag `0x08D3`. Route 210 script member 447 remains 1,276 bytes vs. 1,264 target bytes; target opcode `0x2BD` is `StartLegendaryBattle`; its handler pointer `0x020422B9` matches clean Platinum. The native source uses the scripted encounter with species `VAR_0x8004` and level 29. Script layout/control-flow differences remain, and runtime behavior is untested.
- Whole-ROM diff: 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and the target is US Rev 1 while the rebuilt ROM is US Rev 0. Runtime and save compatibility remain untested.


## Latest full-ROM validation: Route 229 Gene event

- Full US Rev 0 build succeeded. ROM size: 134,217,728 bytes; SHA-1: `2fa05e5e6f8160b020128d00670233222477cb85`.
- Fresh three-way NARC audit: 6,360/6,492 comparable target-changed members match byte-for-byte (**97.97%**); 132 valid members differ and 32 unavailable target indices are excluded. This measures changed NARC payload identity only, not whole-ROM byte identity or gameplay completion.
- Route 229 script member 495 matches target. All 132 remaining comparable mismatches are in `fielddata/script/scr_seq.narc`. Runtime and save compatibility are untested.


## Route 218 Honey Tree helper follow-up

- Refactored the source's ten-outcome honey-tree selection into a `Call`/`Return` helper while retaining the target species distribution and level 39 encounter. The full US Rev 0 build succeeded; SHA-1: `8f5c143f3be2b985c56e45156980d7c9e1bfc5ab`.
- Fresh changed-NARC identity remains 6,360/6,492 (**97.97%**), with 132 mismatches and 32 unavailable target indices excluded. Route 218 script member 474 remains different (520 rebuilt bytes vs. 528 target bytes), so the source restructuring has not yet raised byte-identity coverage. Audit: `.toolchain/tmp/narc-coverage-after-route218.json`.


## Fuego Ironworks Outside Honey Tree helper follow-up

- Converted the fire-ironworks honey-tree species selection into a `Call`/`Return` helper while preserving the ten target outcomes and level 40 encounter. The full US Rev 0 build succeeded; SHA-1: `9554b93b37f4c77183f4453003132d5c025fe645`.
- Fresh changed-NARC identity remains 6,360/6,492 (**97.97%**), with 132 mismatches and 32 unavailable target indices excluded. Script member 220 is 352 bytes rebuilt vs. 356 target bytes and is still not byte-identical. Audit: `.toolchain/tmp/narc-coverage-after-fuego-helper.json`.


## Honey Tree blackout handler layout follow-up

- Moved the Route 218 and Fuego Ironworks blackout handlers after their species-helper `Return`, matching the target handler order. Full US Rev 0 build succeeded; SHA-1: `821180c3e8744c1b7400e326a038be624e23e572`.
- Fresh changed-NARC identity remains 6,360/6,492 (**97.97%**), with 132 mismatches and 32 unavailable target entries excluded. Route 218 member 474 remains 520/528 bytes and Fuego Ironworks member 220 remains 352/356 bytes; neither is an exact hit. Audit: `.toolchain/tmp/narc-coverage-after-honey-handler-order.json`.


## Honey Tree semantic and trigger validation

- Corrected the honey-tree verifier for Eterna Forest's fixed Beedrill encounter and Route 209's wrapper script entry. It now confirms **20/20** target species distributions, levels, dialogue references, and built background-event triggers.
- This check covers the listed honey-tree behavior and event triggers only. Latest byte-identity audit remains 6,360/6,492 (**97.97%**) comparable changed NARC members; it is not overall gameplay completion or whole-ROM identity.

## Latest full-ROM validation: global and map script follow-up

- Full US Rev 0 build succeeded. ROM size: 134,217,728 bytes; SHA-1: `afc2ab0fa6e49c928c646245db5473a23d86f567`.
- Fresh three-way NARC audit: 6,362/6,492 comparable target-changed members match byte-for-byte (**98.00%**); 130 valid members differ and 32 unavailable target indices are excluded. All 130 remaining comparable mismatches are in `fielddata/script/scr_seq.narc`.
- The global `everywhere` script member 401 (902 bytes) and Canalave City Gym member 38 (470 bytes) now match exactly. Acuity Cavern, Flower Paradise, and Route 209 received target-evidence script corrections, but their members still require further comparison. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-batch.json`.

## Latest full-ROM validation: Honey Tree script layout follow-up

- Full US Rev 0 build succeeded. ROM SHA-1: `dbe72b8347d6c43d3b64b56a13f8ff67d4b374b4`.
- Fresh changed-NARC identity remains **6,362/6,492 (98.00%)**: 130 valid members differ and 32 unavailable target entries are excluded. All mismatches are still in `fielddata/script/scr_seq.narc`.
- Route 218 member 474 is 524 vs. 528 target bytes; Fuego Ironworks Outside member 220 is 350 vs. 356 target bytes. Both layout edits are confirmed in the new build, but neither member is byte-identical. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-honey-fix.json`.

## Latest full-ROM validation: Snowpoint City Gym

- Full US Rev 0 build succeeded. ROM SHA-1: `f5e32aeb2da200796accf2556cae7ebe0cb5a4a3`.
- Fresh changed-NARC identity: **6,363/6,492 (98.01%)**; 129 valid members differ and 32 unavailable target entries are excluded. All remaining comparable mismatches are in `fielddata/script/scr_seq.narc`.
- Snowpoint City Gym script member 176 now matches all 431 target bytes. Runtime and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint.json`.

## Latest full-ROM validation: Route 209 mansion guard

- Full US Rev 0 build succeeded. ROM SHA-1: `6ea435df3fe8a498a0606007dc2033e7592ab6a6`.
- Fresh changed-NARC identity remains **6,363/6,492 (98.01%)**; 129 valid members differ and 32 unavailable target entries are excluded. All mismatches are in `fielddata/script/scr_seq.narc`.
- Route 209's guard handler now precedes the Honey Tree handler and closes its dialogue before applying player movement. Member 441 remains 1,272 bytes vs. 1,368 target bytes. Runtime and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-route209-guard.json`.

## Latest full-ROM validation: exact script batch and Honey Tree follow-ups

- Full US Rev 0 build succeeded. ROM SHA-1: `09c80617d267e03c4b4613b532013e63cb0f3258`.
- Fresh changed-NARC identity is **6,365/6,492 (98.04%)**; 127 valid members differ and 32 unavailable target entries are excluded. All remaining comparable mismatches are in `fielddata/script/scr_seq.narc`.
- Acuity Cavern member 361 now matches all 107 target bytes; Flower Paradise member 310 matches all 189. Route 218 (528/528), Fuego (356/356), and Route 221 (478/496) remain byte-different despite the Honey Tree layout corrections. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-script-batch-final.json`.

## Latest full-ROM validation: Route 205 North Honey Tree

- Full US Rev 0 build succeeded. ROM SHA-1: `069b617858ac0340461810a26c7af5dba864d1bb`.
- Fresh changed-NARC identity remains **6,365/6,492 (98.04%)**; 127 valid members differ and 32 unavailable target entries are excluded. All mismatches are in `fielddata/script/scr_seq.narc`.
- Route 205 North member 434 is now the target's 406-byte size after aligning the entry offset, NoHoney cleanup, randomizer helper, and trailing Return, but the bytes still differ. Runtime and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-route205.json`.

## Latest full-ROM validation: exact Honey Tree branch targets

- Full US Rev 0 build succeeded. ROM SHA-1: `976f8a2a10b7376a7176e38efc3310ac94f81b7b`.
- Fresh changed-NARC identity is **6,367/6,492 (98.07%)**; 125 valid members differ and 32 unavailable target entries are excluded. All remaining comparable mismatches are in `fielddata/script/scr_seq.narc`.
- Fuego Ironworks Outside member 220 now matches all 356 target bytes. Route 205 North member 434 matches all 406 target bytes; its branches target the second helper `Return`, skipping the intervening blackout handler as in the target. Runtime and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-route205-return-target.json`.

## Route 221 Honey Tree exact script

- Member 478 matches all 496 target bytes after matching the target's species helper, separate no-honey/cancel cleanup, and branch destinations.
- The full US Rev 0 build succeeded with SHA-1 `e72bb58075836a497958a636104e81fbbf063da2`; changed-NARC identity is 6,368/6,492 (**98.09%**), with 124 script member mismatches remaining and 32 invalid/unavailable target entries excluded.
- This audit measures comparable changed NARC payload bytes; it does not claim whole-ROM identity, runtime behavior, or save compatibility. Focused honey-tree verifier: 20/20.

## Grand Lake Route 213 Lobby gift scripts

- Script member 462 matches all 312 target bytes. It now contains both one-time evolution-item gifts and repeat-dialogue branches.
- Full US Rev 0 build SHA-1: `fea40d77da90311f282f10a3c859391571b18c38`. Changed-NARC identity: 6,369/6,492 (**98.11%**); 123 script member mismatches remain and 32 invalid/unavailable target entries are excluded.
- Whole-ROM identity, runtime behavior, and save compatibility remain unverified.

## Oreburgh Gate Mewtwo portal flow update

- The native source prompts first, fades the BGM, shows the Red Chain dialogue, waits and checks target item ID 463. After a successful check and the first portal fade, it shows the Odd Invitation reaction. Renegade Platinum renames the corresponding `ITEM_STORAGE_KEY` to Odd Invitation; the separate Red Chain check and consumption are absent.
- The native source also clears target flag `0x008E` immediately after starting the Mewtwo battle, as encoded in the target script.
- Full US Rev 0 ROM build succeeded with SHA-1 `f9de00eaaae29622418bad7965115b973a69b71a`. Fresh extraction and NARC audit report 6,369/6,492 (**98.11%**); member 280 is 200 bytes versus 282 target bytes, so exact script encoding is still open. Audit: `.toolchain/tmp/narc-coverage-after-mewtwo-clearflag.json`.
- The full-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; its header revision is US Rev 0 versus target US Rev 1. Runtime and save compatibility remain untested.
- Source command indices confirm `0x2BD` is `SCRCMD_STARTLEGENDARYBATTLE` and `0x2BC` is `SCRCMD_CHECKDIDNOTCAPTURE`. Runtime and save compatibility remain untested.

## Route 206 Honey Tree script exact reconstruction

- Route 206 script member 435 matches all 556 target bytes after aligning the entry/helper order, the Honey Tree species `Call`, split no-Honey/cancel cleanup, and the two return targets around the blackout handler.
- `verify_honey_trees.py` reports 20/20 checked trees match target species, levels, text references, and built triggers.
- Full US Rev 0 build SHA-1: `3bc331c70adbbb0a1c9f1168ed90ef116b4f72d6`. Fresh changed-NARC identity is 6,370/6,492 (**98.12%**), with 122 remaining script-member mismatches and 32 unavailable target entries excluded. This remains a NARC payload metric, not overall completion or whole-ROM identity. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-route206-final.json`.


## Route 208 honey-tree and Raikou scripts

- Script NARC member 439 matches all 695 target bytes after aligning the honey-tree species helper, Route 208 interaction handlers, Raikou encounter paths, and handler branch targets.
- Full US Rev 0 build SHA-1: `ba04c7d56955730df0eaff1b5dc43b8a3c18b0f3`. Fresh changed-NARC audit: 6,386/6,492 (**98.37%**) byte-identical comparable target-changed members; 106 differ and 32 unavailable target entries are excluded. This is a scoped archive metric, not overall implementation completion or whole-ROM identity.
- Full-ROM comparison reports 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and the target is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-route208-final.json` and `.toolchain/tmp/target-vs-current-fullrom-after-route208-current.json`.


## Latest full-ROM validation: Oreburgh Reporter exact script

- Full US Rev 0 build succeeded; SHA-1: `e0351d9987de15475885ca8dafea735c61bf561a`.
- Fresh changed-NARC identity: **6,387/6,492 (98.38%)**; 105 valid members differ and 32 unavailable target entries are excluded.
- Oreburgh Reporter script member 53 matches all 1,054 target bytes. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; runtime and save compatibility are untested.
- Audits: `.toolchain/tmp/narc-coverage-after-oreburgh-reporter-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-oreburgh-reporter-exact.json`.


## Latest full-ROM validation: Stark Mountain Room 2 exact script

- Full US Rev 0 build succeeded; SHA-1: `6c52573d0aaf40167ed1601b19499866418bf24b`.
- Fresh changed-NARC identity: **6,388/6,492 (98.40%)**; 104 valid members differ and 32 unavailable target entries are excluded.
- Stark Mountain Room 2 script member 285 matches all 548 target bytes, including all six entry pointers and movement data. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; runtime and save compatibility are untested.
- Audits: `.toolchain/tmp/narc-coverage-after-stark-mountain-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-stark-mountain-exact.json`.


## Latest full-ROM validation: Pokémon Mansion Maid’s Room exact script

- Full US Rev 0 build succeeded; SHA-1: `a0eeab37efd3c4784742bba394a97dc0f06d5bdb`.
- Fresh changed-NARC identity: **6,389/6,492 (98.41%)**; 103 valid members differ and 32 unavailable target entries are excluded.
- Pokémon Mansion Maid’s Room script member 455 matches all 361 target bytes. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; runtime and save compatibility are untested.
- Audits: `.toolchain/tmp/narc-coverage-after-maids-room-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-maids-room-exact.json`.


## Current working-tree build status (2026-12-14)

The latest full-ROM artifact remains US Rev 0 SHA-1 `7ebaa977be68bedf8c9b10a85369f778ea59d154`, built before the current Solaceon Ruins Jirachi cutscene edits. The current script archive build fails: `SolaceonRuinsRoom7_JirachiSleeping` is defined twice, and `SolaceonRuinsRoom7_JirachiSignHint` is referenced without a definition. Therefore no new ROM-level validation or current-source NARC percentage is available.

For the most recent assembled script archive, the changed-NARC audit is 6,417/6,492 (**98.84%**) and changed script archive identity is 140/215 (**65.12%**). The archive was assembled before the latest source reorder; member 264 is 596/608 bytes with entry offsets `[14, 32, 203]` versus target `[14, 32, 177]`. All 75 comparable NARC mismatches are in `scr_seq.narc`. Runtime playability and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-current-built-script-archive.json`, `.toolchain/tmp/script-diagnostics-current-built-archive.json`.

## Overlay comparison checkpoint

Comparing the latest assembled US Rev 0 ROM with clean US Rev 0 Platinum, 116/122 ARM9 overlay payload hashes differ; ARM7 matches. The target-vs-clean ROM diff identifies five target-modified overlays (11, 16, 21, 73, 94), but none of those five has the target hash in the assembled ROM. All five have native source groups and built artifacts in the current branch: overlay 11=`overlay11` (2 objects), 16=`battle` (16), 21=`pokedex` (30), 73=`rowan_intro` (2), 94=`gts_application` (13). Another 111 overlays that are unchanged by the target patch also differ from the build. Hash differences alone do not prove semantic mismatches, so these source groups and runtime behavior still need reconciliation. Audits: `.toolchain/tmp/clean-vs-current-fullrom-after-solaceon-jirachi-reveal.json`, `.toolchain/tmp/overlay-source-map-audit.json`.

## Focused data checks on the latest successful US Rev 0 build

The following existing verifiers passed against the last successful full ROM (`7ebaa977be68bedf8c9b10a85369f778ea59d154`) or its current build archive outputs:

- Species records: 508 compared; all bytes match outside the allowed type offsets 6 and 7. Hatch cycles: all 508 records have target value zero at byte 17.
- Learnsets and evolutions: 508/508 species each. Move records: 471/471; move-effect scripts and animations: 501/501 each; names and descriptions: 468/468 each.
- Wild encounter archive: 183/183 members byte-identical. Honey Tree maps/triggers: 20/20 match. Pokémon icon archive: 547 target members exact.
- Title logo palette and pixel payload match the target; no NCGR metadata offset normalization was needed.

These are focused data checks, not a full gameplay or source validation, and they do not include the current unbuilt Solaceon script source. No melonDS or DeSmuME command-line emulator was available on `PATH`; runtime and save compatibility remain untested.


## Pokémon Mansion Maid’s Room

Script NARC member 455 matches all 361 target bytes, including the eight entry pointers, duplicate freed-maid dialogue block, bed rest branch, target maid dialogue references, and Jigglypuff cry sequence. The event roster member 355 is unchanged and was already byte-identical. Runtime behavior remains untested. Latest ROM SHA-1: `a0eeab37efd3c4784742bba394a97dc0f06d5bdb`.

## Latest exact script batch: Route 218 Gate to Canalave City

Script NARC member 476 matches all 708 target bytes. Rebuilt the target scientist approach/departure and Pokédex upgrade scene, the guard's already-open/repeat branches, and the policeman's S.S. Ticket movement and dialogue flow. Full US Rev 0 build SHA-1: `44c0dd212c4084584d65681ead4df61ce7b0bda5`. Changed-NARC identity remains 6,416/6,492 (**98.83%**); the changed script archive rises to 140/215 (**65.12%**). Zone-event member 376 still differs in the object and coordinate script-number fields. These percentages cover NARC payload bytes only; whole-ROM identity is false. Full-ROM comparison reports 21 changed named paths and 305 changed FAT entries, with ARM9/overlays differing and target Rev 1 vs. build Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route218-gate-exact.json`, `.toolchain/tmp/script-diagnostics-route218-gate-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-route218-gate-exact.json`.


## Latest Route 218 Canalave gate event alignment

Zone-event member 376 now matches all 88 target bytes after aligning the policeman script ID; script member 476 remains exact at 708/708 bytes. Full US Rev 0 build SHA-1: `0b66f3582f4c1b4127ed8601801ae3b718f99833`. Changed-NARC identity is 6,417/6,492 (**98.84%**) and changed script archive identity is 140/215 (**65.12%**). These are NARC payload measures only. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries, with ARM9 and overlays differing and target Rev 1 vs. build Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-route218-event-exact.json`, `.toolchain/tmp/script-diagnostics-after-route218-event-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-route218-event-exact.json`.


## Solaceon Ruins Jirachi activation update

Rebuilt the Jirachi sign flow to gate the reveal on flags `0x08DA`–`0x08DC`, clear the object's hidden flag, add Jirachi, and set the sign-complete flag after the reveal. Moved `0x08DE` from before battle to the capture-success path so the sign does not mark the event complete after a failed attempt. Script member 264 is still non-identical (424 rebuilt bytes vs. 608 target bytes); the broader interaction choreography remains to reconstruct. Full US Rev 0 build SHA-1: `7ebaa977be68bedf8c9b10a85369f778ea59d154`. Changed-NARC identity remains 6,417/6,492 (**98.84%**), and script archive identity is 140/215 (**65.12%**). Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-solaceon-jirachi-reveal.json`, `.toolchain/tmp/script-diagnostics-after-solaceon-jirachi-reveal.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-solaceon-jirachi-reveal.json`.


## Solaceon Ruins Jirachi flow update (2026-12-14)

The current `scr_seq.narc` builds. Script member 264 is 592 bytes vs. 608 target bytes, with 168 differing bytes; its three entry pointers now match the target `[14, 32, 177]`. The revised flow uses activation flag `0x08D9`, supplies the no-op sign hint path, routes the active Jirachi to its encounter, and cleans up the decline path. Battle-tail semantics remain unresolved.

Changed-NARC payload identity is 6,417/6,492 (**98.84%**), and changed script archive identity is 140/215 (**65.12%**). The aggregate match count is unchanged. For the aggregate audit, the new script archive was overlaid onto the prior extracted build filesystem; this does not represent a new full ROM build. A full build attempt failed when GNU GCC rejected configured Nintendo CodeWarrior flags (`-wrap:sdk`, `-proc`, `-sym`, `-fp`) while compiling NitroSDK headers. The existing ROM artifact remains SHA-1 `7ebaa977be68bedf8c9b10a85369f778ea59d154`, predating these script changes. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/script-diagnostics-after-solaceon-flow.json`, `.toolchain/tmp/narc-coverage-after-solaceon-flow.json`.


## Solaceon Ruins Room 7 Jirachi event exact match (2026-12-14)

Script NARC member 264 matches the reference exactly: **608/608 bytes**, entry offsets `[14, 32, 177]`. The built flow includes the target's flag `0x008E` clear and capture-success object removal. The direct full-ROM target build succeeded; SHA-1 `4a6824a0babd6d03541d922c1b1e7da2cc235a61`. Fresh changed-NARC identity is 6,418/6,492 (**98.86%**) and changed script archive identity is 141/215 (**65.58%**). 74 changed members still differ; 32 invalid/unavailable target indices are excluded. Whole-ROM target comparison is not byte-identical (20 named paths/304 FAT entries; target Rev 1 vs. build Rev 0; ARM9/overlays differ, ARM7 matches). Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-solaceon-flag-match.json`, `.toolchain/tmp/narc-coverage-after-solaceon-flag-match.json`, `.toolchain/tmp/target-vs-current-fullrom-after-exact-solaceon.json`.


## Distortion World Giratina room layout validation (2026-12-14)

After relocating two native helper blocks, the full US Rev 0 ROM target builds successfully (SHA-1 `e74312de6013d71744e157a3fc49431f15d34737`). The first five event entry offsets in script member 389 match the reference (`34, 38, 51, 83, 121`); its final three remain at `447, 466, 487` instead of `262, 281, 302`. The member remains 656 bytes vs. 716 target bytes with 456 differing bytes. Aggregate changed-NARC identity is 6,418/6,492 (98.86%) and did not increase; this is a scoped byte identity metric. Whole-ROM comparison still reports 20 changed named paths and 304 FAT entries, with ARM7 equal, ARM9/overlays different, and Rev 0 build vs. Rev 1 target. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-layout.json`, `.toolchain/tmp/narc-coverage-after-distortion-layout.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-layout.json`.

## Giratina event entry layout alignment (2026-12-14)

After relocating the battle-result and aftermath scripts and adding unreachable padding after the initial battle branch, all eight entry offsets in script member 389 match the reference (`34, 38, 51, 83, 121, 262, 281, 302`). The rebuilt member is 660 bytes vs. 716 target bytes and still has 356 differing bytes; the common prefix is 144 bytes. Full US Rev 0 ROM build succeeded (SHA-1 `4abda50a6c2b23aff91ad0295bd1a0fd77647323`). Aggregate changed-NARC identity remains 6,418/6,492 (98.86%), with 74 mismatches and 32 unavailable target entries excluded. Whole-ROM comparison remains 20 changed named paths/304 FAT entries; ARM7 equal, ARM9/overlays differ, build Rev 0 vs. target Rev 1. Runtime/save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-entry-align.json`, `.toolchain/tmp/narc-coverage-after-distortion-entry-align.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-entry-align.json`.

## Giratina reference battle level and setup (2026-12-14)

Compared script member 389 around the encounter: the target buffers the player name and launches Origin Giratina at level 70. Added `BufferPlayerName 0` and changed the native battle level from 47 to 70. All eight entry offsets still match the target. Member 389 is 660/716 bytes, with 262 differing bytes and a 174-byte common prefix. Full US Rev 0 build succeeded (SHA-1 `25eea7c946ecfd87701442848ed6fbc28191b4b3`). Aggregate changed-NARC identity remains 6,418/6,492 (98.86%); whole-ROM comparison remains 20 named paths/304 FAT entries, ARM7 equal, ARM9/overlays different, Rev 0 build vs. Rev 1 target. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-battlelevel.json`, `.toolchain/tmp/narc-coverage-after-distortion-battlelevel.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-battlelevel.json`.

## Giratina battle outcome handler ordering (2026-12-14)

Moved the blackout handler ahead of the escape and capture handlers, matching the target branch layout more closely. All eight entry offsets still match; member 389 is 660/716 bytes, with 189 differing bytes and a 242-byte common prefix. Full US Rev 0 build succeeded (SHA-1 `dcdd67557625204dec12ece164ea811054e4c6a1`). Aggregate changed-NARC identity remains 6,418/6,492 (98.86%), with 74 mismatches and 32 unavailable target entries excluded. Whole-ROM comparison remains 20 named paths/304 FAT entries; ARM7 equal, ARM9/overlays differ, build Rev 0 vs. target Rev 1. Runtime/save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-blackout-order.json`, `.toolchain/tmp/narc-coverage-after-distortion-blackout-order.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-blackout-order.json`.

## Giratina aftermath Red Chain scene (2026-12-14)

Reconstructed the target reward and scene sequence after Cyrus’ speech: item 441 (Red Chain), fade, Dialga and Palkia cries, message 15 (“DIALGA and PALKIA fled...”), and the target wait/dialogue order. All eight entry offsets still match. Script member 389 is 732 bytes vs. 716 target bytes, with 168 differing bytes. Full US Rev 0 ROM build succeeded (SHA-1 `d4d1cdd29516c6a2d9af42f78be59f8bb341df71`). Aggregate changed-NARC identity remains 6,418/6,492 (98.86%); whole-ROM comparison remains 20 named paths/304 FAT entries, ARM7 equal, ARM9/overlays differ, build Rev 0 vs. target Rev 1. Runtime/save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-redchain.json`, `.toolchain/tmp/narc-coverage-after-distortion-redchain.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-redchain.json`.

## Giratina aftermath Red Chain scene (2026-12-14)

Reconstructed the target reward and scene sequence after Cyrus speech: item 441 (Red Chain), fade, Dialga and Palkia cries, message 15 (“DIALGA and PALKIA fled...”), and the target wait/dialogue order. All eight entry offsets still match. Script member 389 is 732 bytes vs. 716 target bytes, with 168 differing bytes. Full US Rev 0 ROM build succeeded (SHA-1 `d4d1cdd29516c6a2d9af42f78be59f8bb341df71`). Aggregate changed-NARC identity remains 6,418/6,492 (98.86%); whole-ROM comparison remains 20 named paths/304 FAT entries, ARM7 equal, ARM9/overlays differ, build Rev 0 vs. target Rev 1. Runtime/save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-redchain.json`, `.toolchain/tmp/narc-coverage-after-distortion-redchain.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-redchain.json.

## Giratina movement table layout (2026-12-14)

Reordered the eight movement routines to match the reference and emitted compact two-byte movement terminators for this event. Script member 389 is now the same size as target (716 bytes), with 125 differing bytes and a 65-byte common suffix. All eight entry offsets still match. Full US Rev 0 build succeeded (SHA-1 `c0723ac2d28d8f738194b0ccfa2d5856038295ce`). Aggregate changed-NARC identity remains 6,418/6,492 (98.86%); whole-ROM comparison remains 20 named paths/304 FAT entries, ARM7 equal, ARM9/overlays differ, build Rev 0 vs. target Rev 1. Runtime/save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-compact-movement.json`, `.toolchain/tmp/narc-coverage-after-distortion-compact-movement.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-compact-movement.json`.

## Giratina movement table layout (2026-12-14)

Reordered the eight movement routines to match the reference and emitted compact two-byte movement terminators for this event. Script member 389 is now the same size as target (716 bytes), with 125 differing bytes and a 65-byte common suffix. All eight entry offsets still match. Full US Rev 0 build succeeded (SHA-1 `c0723ac2d28d8f738194b0ccfa2d5856038295ce`). Aggregate changed-NARC identity remains 6,418/6,492 (98.86%); whole-ROM comparison remains 20 named paths/304 FAT entries, ARM7 equal, ARM9/overlays differ, build Rev 0 vs. target Rev 1. Runtime/save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-compact-movement.json`, `.toolchain/tmp/narc-coverage-after-distortion-compact-movement.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-compact-movement.json`.

## Distortion World Giratina script exact reconstruction (2026-12-14)

Script NARC member 389 now matches all **716/716 target bytes**, including all eight entry offsets. Added the target jump from the capture dialogue to the shared aftermath and removed the extra southward movement before Cynthia jumps north. Full US Rev 0 build succeeded (SHA-1 `0ec74599dd36b0170a0da87a633ec7ac1b8f88dc`). Fresh changed-NARC identity is **6,419/6,492 (98.88%)**, with 73 mismatches and 32 unavailable target entries excluded; changed script archive identity is 142/215 (66.05%). This is scoped archive byte identity, not overall implementation completion or whole-ROM identity. Whole-ROM comparison remains 20 named paths and 304 FAT entries; ARM7 matches, ARM9/overlays differ, and target Rev 1 differs from build Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-distortion-cynthia-walk-removed.json`, `.toolchain/tmp/narc-coverage-after-distortion-cynthia-walk-removed.json`, `.toolchain/tmp/target-vs-current-fullrom-after-distortion-cynthia-exact.json`.


## Route 209 Lost Tower 5F flag-path update (2026-12-14)

The second NPC now uses target flag `0x0116` for the Cleanse Tag repeat path and no longer gates the gift on Defog. Script member 446 improved to 435 bytes with 429 differing bytes, down from 446 bytes and 475 differing bytes. The third script entry is still at offset 136 instead of target 322, so the member remains non-identical. Full US Rev 0 build succeeded (SHA-1 `6a7dc3d1b749b35a10fdb16aa96ceaa80bd17c74`). Changed-NARC identity remains 6,419/6,492 (98.88%); changed script archive identity remains 142/215 (66.05%). This is scoped archive identity only. Whole-ROM comparison remains 20 named paths and 304 FAT entries; ARM7 matches, ARM9/overlays differ, target Rev 1/build Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-route209-flag-fix.json`, `.toolchain/tmp/narc-coverage-after-route209-flag-fix.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route209-flag-fix.json`.


## Route 209 Lost Tower 5F Ho-Oh flow revision (2026-12-14)

The portal now checks the Rainbow Wing after the player accepts, does not consume it, and returns after a non-capture so Ho-Oh can be challenged again, matching the release documentation. Full US Rev 0 build succeeded (SHA-1 `fbe15f6c13ab2d28e5f724d5ece5dae963264438`). Member 446 remains non-identical at 387/596 bytes with 463 differing bytes; its third entry is at offset 134 rather than target 322. Changed-NARC identity is unchanged at 6,419/6,492 (98.88%) and script archive identity at 142/215 (66.05%). This is scoped byte identity only. Whole-ROM comparison remains 20 named paths and 304 FAT entries; ARM7 matches, ARM9/overlays differ, and target Rev 1 differs from build Rev 0. Runtime/save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-route209-hooh-flow.json`, `.toolchain/tmp/narc-coverage-after-route209-hooh-flow.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route209-hooh-flow.json`.


## Script entry audit source improvement (2026-12-14)

Updated `audit_script_members.py` to read each member’s own `ScriptEntryEnd` marker and relative-pointer table, so target and rebuilt entry counts/offsets are measured independently of the current source declaration count. On the current build, the audit reports the same aggregate script identity (142/215, 66.05%); member 389 is exact, while Route 209 Lost Tower 5F member 446 remains 387/596 bytes with third entry offset 134 vs. 322. The ROM was not rebuilt because only the audit tool changed. Evidence: `.toolchain/tmp/script-diagnostics-after-script-entry-parser.json`.


## Route 209 Lost Tower 5F: Ziel-Member bytegenau erreicht (2026-12-14)

Script-Member 446 stimmt jetzt vollständig mit dem Renegade-Ziel überein: 596/596 Byte, Einstiegsoffsets `[14, 33, 322]`; die im Ziel vorhandene unreferenzierte Scriptkopie und die gemeinsamen End-/Fehlerpfade sind in der nativen Scriptquelle abgebildet. Das Script-Archiv hat damit 143/215 byteidentische geänderte Member (**66,51 %**). Die gesamte vergleichbare geänderte NARC-Abdeckung beträgt 6.420/6.492 (**98,89 %**), 72 Member bleiben abweichend; 32 unvollständige Ziel-Einträge sind weiterhin ausgeschlossen. Diese Quoten beschreiben ausschließlich Byte-Identität geänderter Archiv-Member.

Das Script-NARC wurde aus der geänderten Quelle neu assembliert und auditiert. Der anschließende vollständige ROM-Build ist an `mwccarm` (Exitcode 287) gestoppt: das 32-Bit-Metrowerks-Programm kann in der aktuellen Umgebung seine 32-Bit-libc nicht laden. Daher sind für diesen neuen Quellstand kein vollständiger ROM-Build, keine neue ROM-Prüfsumme und keine Whole-ROM-Auswertung bestätigt. Der letzte vollständige ROM-Build bleibt SHA-1 `fbe15f6c13ab2d28e5f724d5ece5dae963264438`. Laufzeit- und Speicherstandtests bleiben offen. Audits: `.toolchain/tmp/script-diagnostics-after-route209-layout-reconstruction.json`, `.toolchain/tmp/narc-coverage-after-route209-layout-reconstruction.json`.


## Floaroma Town Item Fanatic script (2026-12-14)

Script-NARC member 1074 now matches all 568 target bytes; its three entry offsets `[14, 48, 67]` also match. The source preserves the target intro/repeat flow, the seven species checks, target item IDs and ordering, raw flags `0x08BB–0x08C1`, and the third script entry. Changed script-member identity is now 144/215 (**66.98%**), and comparable changed-NARC identity is 6,421/6,492 (**98.91%**), with 71 mismatches and 32 unavailable target entries excluded. These figures measure archive byte identity only.

The field-script NARC build and byte audit succeeded. Full-ROM linking is still blocked at the 32-bit Metrowerks compiler because the current container lacks its 32-bit libc; no new ROM checksum or whole-ROM audit is claimed. Last full-ROM SHA-1 remains `fbe15f6c13ab2d28e5f724d5ece5dae963264438`. Runtime/save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-floaroma-item-fanatic-reconstruction-v2.json`, `.toolchain/tmp/narc-coverage-after-floaroma-item-fanatic-reconstruction.json`.


## Route 212 South Crasher Wake scene (2026-12-14)

Rebuilt the Wake scene as native scripts and movement data using the target event sequence: initial notice, four player-X-dependent movement callbacks for X=458–461, dialogue, exit movement, object removal, and target flag/variable updates. Moved the ten Honey Tree rolls into the target-shaped called helper and matched its cleanup flow. Script member 457 matches **828/828 bytes**, and all ten ScriptEntry offsets match, including Wake at 256 and the Honey Tree at 370. Changed-script identity is **152/215 (70.70%)** and comparable changed-NARC identity **6,429/6,492 (99.03%)**. These metrics measure changed archive members only. Audits: `.toolchain/tmp/script-diagnostics-after-route212-exact.json`, `.toolchain/tmp/narc-coverage-after-route212-exact.json`. Full-ROM build, runtime, and save compatibility remain unverified.

## Direct full-ROM build and current byte-identity audit (2026-12-14)

The current source builds successfully into `build/pokeplatinum.us.nds` (all 2,231 selected Ninja steps); SHA-1: `90633e0ddf8d3e34836d4dccc7c01a069e9a1e27`. Fresh NitroFS extraction and member audits report **6,429/6,492 (99.03%)** exact comparable changed-NARC members and **153/215 (71.16%)** exact changed field-script members. The remaining comparable NARC mismatches are 62 field scripts and zone-event member 170; 32 invalid/unavailable target NARC entries are excluded. These scoped percentages do not establish overall implementation completion or whole-ROM identity.

The US Rev 0 build differs from the Renegade US Rev 1 reference in 21 named NitroFS paths and 305 FAT entries; ARM7 is byte-identical, while ARM9 and overlays differ. Compared with clean US Rev 0 Platinum, 29 named paths and 145 FAT entries differ. Runtime and save compatibility have not been tested. Evidence: `.toolchain/tmp/script-diagnostics-after-direct-rom-build.json`, `.toolchain/tmp/narc-coverage-after-direct-rom-build.json`, `.toolchain/tmp/target-vs-current-fullrom-after-direct-build.json`, `.toolchain/tmp/clean-vs-current-fullrom-after-direct-build.json`.

## Snowpoint City East House event pointer (2026-12-14)

Corrected the Hiker object's script pointer to the Super Rod gift handler. Zone-event member 170 is now byte-identical to the target. A successful incremental full-ROM build has SHA-1 `f6e7ce8d86cfaa1347286753b823d9fa0a3b7ccb`. Fresh coverage is **6,430/6,492 (99.04%)** for comparable changed-NARC members and **153/215 (71.16%)** for changed script members; 32 unavailable target NARC entries are excluded. These archive-byte percentages do not imply whole-ROM identity or total game completion. The ROM differs from the target in 20 named NitroFS paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ, and the US Rev 0 build is compared to a US Rev 1 target. Runtime and save compatibility remain untested. Evidence: `.toolchain/tmp/narc-coverage-after-snowpoint-east-event.json`, `.toolchain/tmp/script-diagnostics-after-snowpoint-east-event.json`, `.toolchain/tmp/target-vs-current-fullrom-after-snowpoint-east-event.json`.


## Route 203 Mew/Shroomish and rival event (exact member match, 2026-12-14)

Reconstructed the target's Shroomish cry waits, hunger dialogue before the Oran Berry check, facing movement, player movement and fade sequence for Mew's reveal, and the rival's post-battle Exp. Share dialogue/gift. Matched the target handler order, shared movement blocks, rival retreat paths and branch layout. Script member 429 now matches **1,036/1,036 bytes**, including all seven entry offsets `[30, 49, 72, 95, 116, 137, 213]`. Changed-script identity is **153/215 (71.16%)** and changed-NARC identity **6,430/6,492 (99.04%)**. These metrics count byte-identical changed archive members only. Audits: `.toolchain/tmp/script-diagnostics-after-route203-exact.json` and `.toolchain/tmp/narc-coverage-after-route203-exact.json`. Runtime behavior is untested.

## Route 208 Gate Aaron prompt-flow correction (2026-12-14)

- Added the missing player-name buffer and matched the target's two-stage no/confirm loop. Runtime behavior remains untested.
- Full US Rev 0 build succeeded; SHA-1 `678cef5107dec012168fff3a41efe79f3ea1b570`. Script member 111 is 752 bytes vs. the 1,212-byte target; 925 bytes differ and all four entry offsets match.
- Fresh audit: **6,439/6,492 (99.18%)** exact comparable changed NARC payloads and **162/215 (75.35%)** exact changed scripts. The whole ROM is not byte-identical: 20 named paths and 304 FAT entries differ; ARM7 matches while ARM9 and overlays differ. Target is US Rev 1; build is US Rev 0. Runtime and save compatibility are untested.
- Audit evidence: `.toolchain/tmp/script-audit-route208-prompt-loop.json`, `.toolchain/tmp/narc-coverage-route208-prompt-loop.json`, `.toolchain/tmp/current-vs-renegade-route208-prompt-loop.json`.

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

## Eterna City Pokécenter 1F (2026-12-14)

A native script-layout pass restored the retired Idol flow and reordered its branch handlers. Member 75 now has the target length (1,152 bytes), with the first six entry offsets matching; the last two remain 6 and 10 bytes early and 538 bytes differ. Changed-NARC byte identity remains **6,440/6,492 (99.20%)**; changed-script byte identity remains **163/215 (75.81%)**. These are scoped exact-member metrics, not overall completion or whole-ROM identity. Full US Rev 0 build succeeded (SHA-1 `4b0ae49ab23709cdc19bbd6fe45649c1a1a0bdbe`). Runtime and save compatibility are untested. Audits: `.toolchain/tmp/script-audit-eterna-pc-legacy.json`, `.toolchain/tmp/narc-coverage-eterna-pc-legacy.json`, `.toolchain/tmp/current-vs-renegade-eterna-pc-legacy.json`.

## Eterna City Condominiums 1F (2026-12-14)

Script member 84 now matches all **1,063/1,063 bytes**, including entry offsets `[14, 262, 476]`. Historical copies and active NPC paths are represented with native script macros. Full US Rev 0 build succeeded (SHA-1 `70106d1764d859931157671c39cc44c270f9d31a`). Fresh exact-member coverage is **6,441/6,492 (99.21%)** for comparable target-changed NARC members and **164/215 (76.28%)** for changed scripts. 51 NARC member mismatches remain; this is not whole-ROM identity or total completion. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/script-audit-condo-reordered-v2.json`, `.toolchain/tmp/narc-coverage-condo-exact.json`, `.toolchain/tmp/current-vs-renegade-condo-exact.json`.

## Eterna City Pokécenter 1F (2026-12-14)

The native Idol/Clefairy script now matches all eight target entry offsets and the reference wait, fade, text-ID, and cry timing. Member 75 still differs by 11 byte values and is 8 bytes longer (1,160 vs. 1,152 target bytes); the legacy movement pointer and terminal movement data remain mismatched. Full US Rev 0 build succeeded (SHA-1 `274105f4479ad6b2de4e82424f27415cac8cf524`). Exact coverage remains **6,441/6,492 (99.21%)** for comparable target-changed NARC members and **164/215 (76.28%)** for changed scripts. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/script-audit-eterna-pc-current5.json`, `.toolchain/tmp/narc-coverage-pc-current5.json`, `.toolchain/tmp/current-vs-renegade-pc-current5.json`.

## Eterna City Pokécenter 1F (2026-12-14)

Script member 75 now matches all **1,152/1,152 bytes**, including all eight entry offsets `[34, 46, 65, 95, 126, 382, 548, 579]`. Both Idol paths share the target's hop-in-place movement. Full US Rev 0 build succeeded (SHA-1 `06cc45b21011ba36ae87e2e0769499a94b880645`). Exact coverage is **6,442/6,492 (99.23%)** among comparable target-changed NARC members and **165/215 (76.74%)** among changed scripts. Fifty NARC member mismatches remain; this is not whole-ROM identity or total completion. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/script-audit-pokecenter-movement-shared.json`, `.toolchain/tmp/narc-coverage-pokecenter-shared.json`, `.toolchain/tmp/current-vs-renegade-pokecenter-shared.json`.

## Route 205 South grunt position choreography

The coordinate handler matches the target's position checks at X=`0xCF`, `0xD0`, and `0xD1`, position-specific grunt movements, and dummy flag `0x007F`. Honey Tree probabilities match the target: Combee 3/10, Wurmple 2/10, Burmy 2/10, Pineco 2/10, Heracross 1/10. Script NARC member 432 now matches all **1,220/1,220 bytes**, including all eleven entry offsets. Full US Rev 0 build succeeded (SHA-1 `c3dcdd994f51cd0b16a5448181f0e846a1ea6c75`). Runtime remains untested.

Fresh changed-NARC coverage is **6,443/6,492 (99.25%)** exact, with 49 comparable member mismatches and 32 invalid target members excluded. Changed-script coverage is **166/215 (77.21%)** exact. These rates measure byte identity of audited archive entries, not overall implementation completion. Whole-ROM comparison still shows 20 changed named paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ, and the build is US Rev 0 while the target is Rev 1. Save compatibility is untested. Audits: `.toolchain/tmp/script-audit-route205-exact.json`, `.toolchain/tmp/narc-coverage-route205-exact.json`, `.toolchain/tmp/current-vs-renegade-route205-exact.json`.


## Route 210 North: exaktes Script-Member (2026-12-14)

Script-NARC-Member 449 ist **1.324/1.324 Byte** identisch mit der Referenz; Entry-Offsets `[26, 45, 68, 91, 147, 333]` stimmen. Der vollständige US-Rev.-0-Build gelang mit SHA-1 `bc86ee7b18699db65bf49804da13adeb146d1736`. Die Krankenschwester blendet vor dem Heilen aus und nach der Partyheilung wieder ein. Das Rivalen-Event wählt Dawn/Lucas und das Team anhand des Starter-Pokémon, nutzt die Ziel-Bewegungen für fünf Spielerpositionen und setzt nach dem Sieg die Zielvariablen und Flag. Der Honigbaum nutzt die Zielverteilung 3× Staravia, 2× Pidgeotto, 2× Noctowl, 2× Swellow und 1× Farfetch'd.

Frische geänderte-NARC-Abdeckung: **6.444/6.492 (99,26 %)**; Script-Abdeckung: **167/215 (77,67 %)**. Das sind Byteidentitätswerte für vergleichbare geänderte Archivmember, keine Gesamtumsetzungsquote. 48 Member bleiben abweichend, 32 ungültige Referenzmember sind ausgeschlossen. ROM-Abgleich: 20 benannte Pfade und 304 FAT-Einträge weichen ab; ARM7 stimmt, ARM9/Overlays weichen ab; Ziel Rev 1 gegen Build Rev 0. Runtime und Speicherstandkompatibilität sind nicht getestet. Audits: `.toolchain/tmp/script-audit-route210-exact.json`, `.toolchain/tmp/narc-coverage-route210-exact.json`, `.toolchain/tmp/current-vs-renegade-route210-exact.json`.


## Route 207 script reconstruction (2026-12-14)

Script NARC member 438 matches the target byte-for-byte: **1,316/1,316 bytes**, with all eleven entry offsets and movement sequences aligned. The native source implements the starter-dependent rival battle and reward, Psychic events, Honey Tree encounter distribution, and Rock Master challenge/reward flow. Full US Rev 0 build succeeded (SHA-1 `05cb90413416387eb2cf8fb696bfb19be85c5964`); runtime behavior remains untested.

Fresh comparable changed-NARC identity is **6,445/6,492 (99.28%)**; exact changed-script identity is **168/215 (78.14%)**. These measure byte identity of comparable changed NARC payloads only, not total feature completion or ROM identity. Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ, and the build is US Rev 0 versus target US Rev 1. Save compatibility is untested. Audits: `.toolchain/tmp/script-audit-route207-final.json`, `.toolchain/tmp/narc-coverage-route207-final.json`, `.toolchain/tmp/current-vs-renegade-route207-final.json`.


## Valley Windworks outside script reconstruction (2026-12-14)

Script NARC member 216 matches all **1,348/1,348 target bytes**, including the ten entry offsets, state helpers, Honey Tree species selection, Looker scene, and movement sequences. Full US Rev 0 build succeeded (SHA-1 `8f3aa0dd0300f8fdc5ce21d39bc89e46bcb38a3f`). Runtime behavior remains untested.

Fresh comparable changed-NARC identity is **6,446/6,492 (99.29%)**; exact changed-script identity is **169/215 (78.60%)**. These are byte-identity metrics only. Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ, and the build is US Rev 0 versus target US Rev 1. Save compatibility is untested. Audits: `.toolchain/tmp/script-audit-windworks-final.json`, `.toolchain/tmp/narc-coverage-windworks-final.json`, `.toolchain/tmp/current-vs-renegade-windworks-final.json`.

## Sandgem Town opening and Rowan gift flow (2026-12-14)

The Sandgem Town script layout now matches all twelve target entry offsets. Rowan's gift flow now grants Poké Radar ×1 and Repel ×10 and uses the target farewell text. Member 1059 remains different: **2,288 rebuilt bytes versus 2,284 target bytes**, with **1,019 differing bytes**. This batch therefore does not increase exact-member coverage. Full US Rev 0 build succeeded (SHA-1 `a01418f79eb97860bd87f2efeaf06a4f02518efe`); runtime behavior remains untested.

Fresh comparable changed-NARC identity remains **6,446/6,492 (99.29%)** and exact changed-script identity remains **169/215 (78.60%)**. Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ, and the build is US Rev 0 versus target US Rev 1. Save compatibility is untested. Audits: `.toolchain/tmp/script-audit-sandgem-final.json`, `.toolchain/tmp/narc-coverage-sandgem-final.json`, `.toolchain/tmp/current-vs-renegade-sandgem-final.json`.

## Iron Island B2F left room and Snowpoint City West House (2026-12-14)

Iron Island member 329 was reordered and its Riley egg-gift and nurse-heal blocks were aligned to the target flow. Nine of ten entry offsets match; the nurse entry is at 678 versus target 676. The member remains different: **1,480 rebuilt bytes versus 1,352 target bytes**, with **610 differing bytes**. Snowpoint member 180 now has a second source entry and `End` stub, but the rebuilt offsets `[12, 10]` still differ from target `[10, 29]`; its shop payload is also substantially different (**1,380 versus 473 bytes**). Full build succeeded (SHA-1 `63e7e73459f44b0be90085496c96b55292c5dce9`); runtime behavior remains untested.

Fresh comparable changed-NARC identity remains **6,446/6,492 (99.29%)** and exact changed-script identity remains **169/215 (78.60%)**. Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ, and the build is US Rev 0 versus target US Rev 1. Save compatibility is untested. Audits: `.toolchain/tmp/script-audit-iron-snowpoint-v2.json`, `.toolchain/tmp/narc-coverage-iron-snowpoint-v2.json`, `.toolchain/tmp/current-vs-renegade-iron-snowpoint-v2.json`.

## Iron Island B2F left room byte-exact follow-up (2026-12-14)

Script NARC member 329 now matches the target byte-for-byte (**1,352/1,352 bytes**) with all ten entry offsets aligned. Full US Rev 0 build succeeded (SHA-1 `756856528284f866f25cc33ae0dee535d31600f9`); runtime and save behavior remain untested.

Fresh comparable changed-NARC identity is **6,447/6,492 (99.31%)**; exact changed-script identity is **170/215 (79.07%)**. Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ, and build revision is US Rev 0 versus target US Rev 1. Audits: `.toolchain/tmp/script-audit-iron-v5.json`, `.toolchain/tmp/narc-coverage-iron-exact.json`, `.toolchain/tmp/current-vs-renegade-iron-exact.json`.

## Sandgem Town: Script-Member exakt (2026-12-15)

Member 1059 ist **2.284/2.284 Byte** identisch, einschließlich aller zwölf Entry-Offsets. Der vollständige Build `build/pokeplatinum.us.nds` wurde erstellt (SHA-1 `05ba54ac86a2f14a52ecf6dbbc3286a112630c78`). Der Audit zählt **171/215 (79,53 %) Scripts** und **6.447/6.492 (99,31 %) vergleichbare geänderte NARC-Member** byteidentisch. Die ROM selbst ist nicht byteidentisch: Ziel Rev 1, Build Rev 0; 20 benannte Pfade/304 FAT-Einträge abweichend, ARM7 identisch, ARM9/Overlays abweichend. Laufzeit und Saves nicht getestet. Berichte: `.toolchain/tmp/script-audit-sandgem-v6.json`, `.toolchain/tmp/narc-coverage-sandgem-exact.json`, `.toolchain/tmp/current-vs-renegade-sandgem-exact.json`.

## Pokémon Mansion Office: Script-Member exakt (2026-12-15)

Member 456 ist **660/660 Byte** identisch, einschließlich aller acht Entry-Offsets. Der vollständige Build `build/pokeplatinum.us.nds` wurde erstellt (SHA-1 `3c9474b542af1cc0716b1e91cce0cd9c1c3a4c32`). Der Audit zählt **172/215 (80,00 %) Scripts** und **6.448/6.492 (99,32 %) vergleichbare geänderte NARC-Member** byteidentisch. Die ROM selbst ist nicht byteidentisch: Ziel Rev 1, Build Rev 0; 20 benannte Pfade/304 FAT-Einträge abweichend, ARM7 identisch, ARM9/Overlays abweichend. Laufzeit und Saves nicht getestet. Berichte: `.toolchain/tmp/script-audit-office-v5.json`, `.toolchain/tmp/narc-coverage-office-exact.json`, `.toolchain/tmp/current-vs-renegade-office-exact.json`.

## Twinleaf Town Player House 2F: Script-Member exakt (2026-12-15)

Member 1056 ist **1.556/1.556 Byte** identisch, einschließlich aller zehn Entry-Offsets. Der vollständige Build `build/pokeplatinum.us.nds` wurde erstellt (SHA-1 `18959c41ac01fbb5e2ae74e331d78bf37074844a`). Der Audit zählt **173/215 (80,47 %) Scripts** und **6.449/6.492 (99,34 %) vergleichbare geänderte NARC-Member** byteidentisch. Die ROM selbst ist nicht byteidentisch: Ziel Rev 1, Build Rev 0; 20 benannte Pfade/304 FAT-Einträge abweichend, ARM7 identisch, ARM9/Overlays abweichend. Laufzeit und Saves nicht getestet. Berichte: `.toolchain/tmp/script-audit-twinleaf2f-v3.json`, `.toolchain/tmp/narc-coverage-twinleaf2f-exact.json`, `.toolchain/tmp/current-vs-renegade-twinleaf2f-exact.json`.

## Route 209: Spiritomb-Kampf aktualisiert, Member noch teilweise abweichend (2026-12-15)

Spiritomb nutzt jetzt `StartWildBattle SPECIES_SPIRITOMB, 30`; die Level-27-`StartLegendaryBattle`-Begegnung gehört zum Honigbaum, nicht zu Spiritomb. Member 441 hat alle 13 Ziel-Einstiegsoffsets, ist aber noch verschieden (1.504 Buildbytes/1.368 Zielbytes, 650 Differenzen). Vollbuild SHA-1 `0baf826bac9f63bb134cd4afb2730d5ff5f40020`; **173/215 Scripts (80,47 %)** und **6.450/6.492 vergleichbare NARC-Member (99,35 %)** sind byteidentisch. Gesamt-ROM nicht byteidentisch; Laufzeit- und Speicherstandtests offen. Audit `.toolchain/tmp/script-audit-route209-final.json`.

## Route 209: NPC-, Honigbaum-, Mew- und Spiritomb-Abläufe (2026-12-15)

Der Mansion-Blockadepolizist zeigt die Zielmeldung aus Textbankeintrag 21. Der Honigbaum nutzt seinen eigenen BG-Event-Einstieg, die Zielverteilung auf Level 27 und die lokale Flaglöschung. Spiritomb startet als normaler Level-30-Wildkampf. Die Buneary/Mew-Sequenz enthält jetzt Ziel-Cry-Wartepunkte, Bewegungen, Objekt-Neupositionierung und weiße Fades.

Member 441 hat alle 13 Ziel-Einstiegsoffsets, bleibt aber noch verschieden (1.504 Buildbytes/1.368 Zielbytes, 650 Differenzen). Zone-Event-Member 342 stimmt bytegenau. Vollbuild SHA-1 `0baf826bac9f63bb134cd4afb2730d5ff5f40020`. Der Honey-Tree-Validator meldet **20/20**; geänderte Scripts **173/215 (80,47 %)**, vergleichbare geänderte NARC-Member **6.450/6.492 (99,35 %)**. Gesamt-ROM nicht byteidentisch; Laufzeit- und Speicherstandtests offen. Berichte: `.toolchain/tmp/script-audit-route209-final.json`, `.toolchain/tmp/narc-coverage-route209-mew-complete.json`, `.toolchain/tmp/current-vs-renegade-route209-mew-complete.json`.

## Regi Ruins statue requirements (2026-12-15)

Target and rebuilt script disassembly for Iron Ruins member 392 confirms that the statue path does not check `FLAG_GAME_COMPLETED` or require a fateful-encounter Regigigas. The same source-level correction was applied to Iceberg Ruins and Rock Peak Ruins (members 394 and 396). The three members remain non-identical: target 1,255 bytes each, rebuilt 524 bytes each, with 1,157 differing bytes each. Full US Rev 0 build succeeded (SHA-1 `7f68da6031dc1bc6db4901a538f758df9d61b2b0`). Exact changed-script coverage remains **173/215 (80.47%)**; comparable changed-NARC identity is **6,450/6,492 (99.35%)**. These metrics measure byte identity, not overall implementation completion. Whole ROM remains different (20 named paths, 304 FAT entries; ARM7 matches, ARM9 and overlays differ; build Rev 0 vs target Rev 1). Runtime and save compatibility are untested. Evidence: `.toolchain/tmp/iron-target-regi-gates.txt`, `.toolchain/tmp/iron-built-regi-gates.txt`, `.toolchain/tmp/script-audit-regi-gates.json`, `.toolchain/tmp/narc-coverage-regi-gates.json`, and `.toolchain/tmp/current-vs-renegade-regi-gates.json`.

## Snowpoint City West House evolution-item shop (2026-12-15)

Script NARC member 180 is byte-identical to the target (**473/473 bytes**), with both entry offsets `[10, 29]` aligned. The source matches the two-page shop menu, page switching, no-thanks informational message, item choices, purchase prompt, payment flow, and common-script item handoff. Full US Rev 0 build succeeded (SHA-1 `12d1f8434893d6fa08a864b92bde88fdced76cee`). Exact changed-script coverage is **174/215 (80.93%)**; comparable changed-NARC identity is **6,451/6,492 (99.37%)**. These are byte-identity metrics, not overall implementation completion. Whole ROM remains different (20 named paths, 304 FAT entries; ARM7 matches, ARM9 and overlays differ; build Rev 0 vs target Rev 1). Runtime and save compatibility are untested. Evidence: `.toolchain/tmp/script-audit-snowpoint-shop-final.json`, `.toolchain/tmp/narc-coverage-snowpoint-shop.json`, and `.toolchain/tmp/current-vs-renegade-snowpoint-shop.json`.


## Floaroma Meadow one-Pokémon branch (2026-12-15)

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


## Floaroma Meadow target flows reconstructed further (2026-12-15)

- Correction to the initial battle interpretation: the target bytecode starts a double battle against Trainers `0x0128` and `0x0129`, then calls `FloaromaMeadow_DefeatedGrunts`. Honey Tree species selection is a separate return routine. Grass Master state uses flag `0x08E9` and victory jumps to the repeat dialogue.
- Member 277 is 1,456 bytes versus 1,424 target bytes, with 75 differing bytes and all entry offsets matching. Exact changed-script coverage remains **175/215 (81.40%)** and comparable changed-NARC identity remains **6,452/6,492 (99.38%)**. These are scoped byte matches only. The script archive builds; a full build currently stops because bundled `mwccarm` receives SIGSYS. Last successful full ROM SHA-1 before the current source update: `6e9669d5e0d5b13b85d46feae40a1431c70597d7`.
- Whole ROM comparison remains 20 named paths and 304 FAT entries; runtime and save compatibility are untested. Honey Tree verification remains 20/20.
- Evidence: `.toolchain/tmp/script-audit-floaroma-grassmaster.json`, `.toolchain/tmp/narc-coverage-floaroma-grassmaster.json`, and `.toolchain/tmp/current-vs-renegade-floaroma-grassmaster.json`.


## Floaroma Meadow control-flow alignment update (2026-12-15)

- Target bytecode starts a double battle with Trainer IDs `0x0128` and `0x0129`. The Grass Master reads/writes target flag `0x08E9`; this differs from the Floaroma Grunts progress flag. The Honey Tree species-selection routine returns the selected species separately.
- Script member 277 now measures 1,456 bytes against 1,424 target bytes, with 75 differing bytes and all nine entry offsets matching. Changed-script exact identity remains **175/215 (81.40%)**; comparable changed-NARC identity remains **6,452/6,492 (99.38%)**. These are scoped byte matches, not overall implementation percentages.
- The script NARC build succeeded. The full ROM rebuild did not complete: bundled `mwccarm` exits with `Bad system call` (SIGSYS) during C compilation; running `mwccarm -version` reproduces it. The last successful full ROM SHA-1 remains `6e9669d5e0d5b13b85d46feae40a1431c70597d7` from before this source update.
- Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/script-audit-floaroma-after-goto-alt.json`.


## Lake Verity initial entry alignment (2026-12-15)

Moving setup helper scripts after the entry scripts made target entry offsets 30, 97, and 99 match exactly. Script member 352 remains incomplete: target 1,392 bytes, rebuilt 800 bytes, and 1,122 differing bytes (down from 1,148). Four later entry offsets and repeated trainer scenes remain unresolved. Exact changed-script coverage remains **175/215 (81.40%)** and comparable changed-NARC identity remains **6,452/6,492 (99.38%)**. The script archive built; full ROM rebuild remains blocked by `mwccarm` terminating with SIGSYS. Evidence: `.toolchain/tmp/script-audit-lake-verity-order1.json`.


## Lake Verity event and trainer data verification (2026-12-15)

The target and rebuilt Lake Verity event archive member 312 match byte-for-byte (592/592 bytes). Mars trainer record 405 and the four Grunts (508–511) also match exactly in both `trdata.narc` and `trpoke.narc`. The remaining Lake Verity discrepancy is the map script member 352: 1,392 target bytes, 800 rebuilt bytes, and 1,122 differing bytes; its first three entry offsets match. Overall scoped byte identity remains **175/215 changed scripts (81.40%)** and **6,452/6,492 comparable changed NARC members (99.38%)**. Evidence was read directly from the target filesystem extraction and built NARCs.

## Lake Verity script member 352 (2026-12-15)

The rebuilt script member is byte-identical to the Renegade Platinum target (**1,392/1,392 bytes**) and all seven entry offsets match: `[30, 97, 99, 406, 658, 868, 1043]`. The preserved duplicate scene fragments are emitted from named native assembler macros; the target's additional `FLAG_UNK_0x0A0E` write is represented symbolically. The script NARC rebuilt successfully. Exact changed-script coverage is now **176/215 (81.86%)**, and comparable changed-NARC identity is **6,453/6,492 (99.40%)**. These scoped metrics do not mean the whole ROM is byte-identical or fully reconstructed. No full ROM build was attempted after this script-only batch because the documented `mwccarm` SIGSYS prevents it; runtime and save compatibility remain untested. Evidence: `.toolchain/tmp/script-audit-lake-verity-order3.json`.

## Floaroma Meadow script member 277 (2026-12-15)

The rebuilt script member is byte-identical to the target (**1,424/1,424 bytes**) with all nine entry offsets aligned. Referenced movement routines now follow target order; unreferenced movement fragments were omitted. The script NARC built successfully. Exact changed-script coverage is **177/215 (82.33%)**; comparable changed-NARC identity is **6,454/6,492 (99.41%)**. These scoped metrics do not mean the whole ROM is byte-identical or fully reconstructed. No full ROM build was run after this script-only batch because the documented `mwccarm` SIGSYS prevents it; runtime and save compatibility remain untested. Evidence: `.toolchain/tmp/script-audit-floaroma-movement-order.json`.

## Regi Ruins dot-completion gate correction (2026-12-15)

A second pass found a remaining `FLAG_GAME_COMPLETED` check in each `ActivateStatue` helper. The target bytecode branches directly from completed dot activation to the statue sequence, so the extra gate was removed from Iron, Iceberg, and Rock Peak Ruins. The script NARC rebuilt successfully. Members 392, 394, and 396 remain structurally different (1,255 target bytes vs 516 rebuilt bytes; 1,157 differing bytes each). Overall scoped byte matches remain **177/215 changed scripts (82.33%)** and **6,454/6,492 comparable changed NARC payloads (99.41%)**. No full ROM build, runtime test, or save test was performed after this source-only batch. Evidence: `.toolchain/tmp/script-audit-regi-gates-final.json`.

## Iron, Iceberg, and Rock Peak Ruins script members (2026-12-15)

Script members 392, 394, and 396 are each byte-identical to their 1,255-byte target, with all nine entry offsets matching `[38, 53, 319, 502, 660, 793, 901, 984, 1042]`. Native assembler macros reproduce the repeated per-dot sequences and target order. Once all dots are active, statue activation has no `FLAG_GAME_COMPLETED` gate; each static Regi battle is level 60. The script NARC built successfully. Exact changed-script coverage is **180/215 (83.72%)** and comparable changed-NARC identity is **6,457/6,492 (99.46%)**. These scoped metrics do not imply whole-ROM identity or complete reconstruction. The full ROM build again stopped at `mwccarm` error 287/SIGSYS while compiling `src_rtc.c` and `src_string_template.c`; runtime and save compatibility remain untested. Evidence: `.toolchain/tmp/script-audit-regi-expanded.json`, `.toolchain/tmp/narc-coverage-regi-expanded.json`, and `.toolchain/tmp/full-build-after-regi-expanded.log`.

## Contest Hall Lobby, Scriptmember 119

Der Script-NARC-Build gelingt. Alle elf Entry-Offsets stimmen mit dem Renegade-Referenzmember überein. Das native Intro-Script enthält den Shiny Stone, das zusätzliche Accessory sowie die Outfit-, Rich-Boy- und Fantina-Pfade. Bytevergleich: Ziel **1.684 Byte**, Build **1.716 Byte**, **189 abweichende Bytes**. Die Member-Abweichung liegt überwiegend in der Reihenfolge und Länge der Bewegungsdaten. Gesamtquoten bleiben bei **180/215 (83,72 %) byteidentischen geänderten Scripts** und **6.457/6.492 (99,46 %) vergleichbaren geänderten NARC-Payloads**; das sind keine Gesamtumsetzungsprozente. Ein Voll-ROM-Build, Laufzeit- oder Save-Kompatibilitätstest wurde in diesem Batch nicht ausgeführt. Audit: `.toolchain/tmp/script-audit-contest.json`.

## Contest Hall Lobby, Scriptmember 119, abschließender Audit

Member 119 stimmt **1.684/1.684 Byte** mit der Referenz überein; alle elf Entry-Offsets matchen. Das native Script bildet die Shiny-Stone- und Accessory-Geschenke, geschlechtsspezifischen Outfit-Dialoge sowie Rich-Boy- und Fantina-Pfade ab. Der Script-NARC-Build gelingt. Byteidentität der geprüften Bereiche: **181/215 geänderte Scripts (84,19 %)** und **6.458/6.492 vergleichbare geänderte NARC-Payloads (99,48 %)**. Diese Werte messen keine Gesamtumsetzung oder ROM-Gleichheit. Voll-ROM-, Laufzeit- und Save-Kompatibilität wurden in diesem Batch nicht geprüft. Audits: `.toolchain/tmp/script-audit-contest-final.json` und `.toolchain/tmp/narc-coverage-contest-final.json`.


## Snowpoint City: laufende Script-Rekonstruktion

- In `scripts_snowpoint_city` (Member 174) sind jetzt die Flag-Dialoge der fünf Snowpoint-NPCs in nativer Form ergänzt. Direkte `CallIf`-Bedingungen vermeiden je NPC die zwei überflüssigen Vergleichsbefehle; die physischen Einstiegsoffsets 0–15 stimmen mit der Referenz überein.
- Script-NARC-Build erfolgreich. Der Member ist noch **1.736 statt 1.640 Byte** groß und weist 961 abweichende Bytes auf. Die Ice-Master- und folgenden Palmer-Einstiege liegen noch falsch; die Temple- und Ice-Master-Abläufe müssen weiter an die Referenz angepasst werden.
- Byteidentität bleibt **181/215 Scripts = 84,19 %** und **6.458/6.492 vergleichbare NARC-Payloads = 99,48 %**. Beide Werte sind ausschließlich Bytevergleichsquoten, keine Gesamtumsetzungsquote. Kein vollständiger ROM-Build und kein Laufzeittest in diesem Schritt. Audit: `.toolchain/tmp/script-audit-snowpoint.json`.


## Snowpoint City: Temple- und Ice-Master-Script, Layoutstand

- Der Temple-Challenge-Ablauf enthält nun die Ziel-Partyprüfung, Fade-Sequenzen, Trainerflag- und Objektfolgen. Der Ice-Master-Handler nutzt den Ziel-Flag `0x08EC`, die Einzel-Pokémon-/Eistyp-Prüfung, Hazel-Kampf, Icicle-Plate-Belohnung und Referenzpfade für Wiederholung und Niederlage.
- Die Script-NARC wurde erfolgreich gebaut. Alle **21/21 Einstiegsoffsets** von Member 174 stimmen jetzt mit dem Ziel überein. Der Member selbst ist noch **1.780 statt 1.640 Byte** groß und weist 816 abweichende Bytes auf; besonders Palmers Entry-Inhalt und die nachgelagerten Handler brauchen weitere bytegenaue Anpassung.
- Die aggregierten Bytequoten bleiben **181/215 Scripts = 84,19 %** und **6.458/6.492 vergleichbare NARC-Payloads = 99,48 %**. Das sind keine Gesamtumsetzungsquoten. Kein vollständiger ROM-Build und kein Laufzeittest in diesem Schritt. Audit: `.toolchain/tmp/script-audit-snowpoint-v2.json`.


## Snowpoint City: Palmer-Trigger an Referenz angepasst

Der zuvor rekonstruierte Palmer-Kampfhandler gehörte nicht zum Ziel-Scriptmember und wurde entfernt. Der Map-Trigger führt jetzt den Zielablauf aus: `ScrCmd_29F 1`, `VAR_WIFI_FRONTIER_CLEARED = 5`, Freigabe und Ende. Der Script-NARC-Build ist erfolgreich. Alle 21 Einstiegsoffsets stimmen; Member 174 liegt bei 1.644 statt 1.640 Byte und hat 668 unterschiedliche Bytes. Die vollständige Script-Byteidentität bleibt ausstehend. Die Gesamt-Audits bleiben bei **181/215 Scripts = 84,19 %** und **6.458/6.492 NARC-Payloads = 99,48 %**; dies sind keine Gesamtumsetzungsquoten. Kein vollständiger ROM-Build und kein Laufzeittest. Audit: `.toolchain/tmp/script-audit-snowpoint-v3.json`.


## Snowpoint City-Scripts: vollständiger Member auf Zielgröße gebracht

- Der Ziel-Text für den männlichen NPC ist jetzt korrekt zugeordnet; der unnötige Alt-Handler wurde entfernt. Die Ice-Master-Wiederholungs- und Niederlagetexte sowie die National-Dex-Verzweigungen entsprechen den Referenzdialogen. Die Hilfsroutinen stehen nun in Referenzreihenfolge.
- Script-NARC-Build erfolgreich. Member 174 hat exakt **1.640 Byte**, alle **21/21 Einstiegsoffsets** stimmen; im Bytevergleich bleiben **95 abweichende Bytes** (gemeinsamer Präfix 107 Byte, gemeinsamer Suffix 3 Byte). Der Member ist also noch nicht byteidentisch.
- Gesamt-Byteidentität unverändert: **181/215 Scripts = 84,19 %** sowie **6.458/6.492 vergleichbare NARC-Payloads = 99,48 %**. Das sind keine Gesamtumsetzungsquoten. Kein vollständiger ROM-Build und kein Laufzeittest in diesem Schritt. Audit: `.toolchain/tmp/script-audit-snowpoint-v9.json`.

## Snowpoint City: Scriptmember bytegenau rekonstruiert (2026-12-15)

Member 174 stimmt **1.640/1.640 Byte** mit dem Ziel überein, und alle 21 Einstiegsoffsets stimmen. Der Script-NARC-Build war erfolgreich. Der aktuelle Audit zählt **182/215 geänderte Scripts (84,65 %)** sowie **6.459/6.492 vergleichbare geänderte NARC-Payloads (99,49 %)** als byteidentisch. Diese Kennzahlen beschreiben nur die geprüften Payloads, nicht die Gesamtumsetzung oder ROM-Gleichheit. Voll-ROM-Build, Laufzeit- und Save-Kompatibilität wurden in diesem Batch nicht ausgeführt. Audits: `.toolchain/tmp/script-audit-snowpoint-v11.json` und `.toolchain/tmp/narc-coverage-snowpoint-v11.json`.

## Route 213 und Vollbuild (2026-12-15)

Scriptmember 459 stimmt **1.684/1.684 Byte** mit dem Ziel überein. Alle zehn Einstiegsoffsets stimmen. Der Script-Konverter erzeugte beim Rückbau denselben Member. Der Vollbuild mit dem Metrowerks-SDK unter QEMU war erfolgreich. ROM-SHA-1 `a208d38870305683c0a3cb8943ac9859c5c7e558`.

Der Audit der gebauten ROM zählt **183/215 geänderte Scripts (85,12 %)** und **6.460/6.492 vergleichbare geänderte NARC-Payloads (99,51 %)**. 32 ungültige Zielindizes sind ausgeschlossen. Der ROM-Vergleich meldet 20 geänderte benannte Pfade und 304 geänderte FAT-Einträge. ARM7 stimmt überein, ARM9 und Overlays weichen ab. Laufzeit- und Speicherstandtests fehlen.

Audits liegen unter `.toolchain/tmp/script-audit-route213-final.json`, `.toolchain/tmp/narc-coverage-route213-fullrom.json` und `.toolchain/tmp/target-vs-current-fullrom-route213.json`.

## 20 weitere Karten-Scripts (2026-12-15)

Der Script-NARC-Build und der Voll-ROM-Build unter QEMU gelangen. Alle 20 im JSON unter `latest_bulk_script_batch.members` aufgeführten Scriptmember stimmen bytegenau überein. ROM-SHA-1 `4531b162d059f838fed7289b49dffdbee92db104`.

Der Audit der gebauten ROM zählt **203/215 geänderte Scripts (94,42 %)** und **6.480/6.492 vergleichbare geänderte NARC-Payloads (99,82 %)**. 32 ungültige Zielindizes sind ausgeschlossen. Der ROM-Vergleich meldet 20 geänderte benannte Pfade und 304 geänderte FAT-Einträge. ARM7 stimmt überein, ARM9 und Overlays weichen ab. Laufzeit- und Speicherstandtests fehlen.

Audits liegen unter `.toolchain/tmp/script-audit-bulk.json`, `.toolchain/tmp/narc-coverage-bulk.json` und `.toolchain/tmp/target-vs-current-fullrom-bulk.json`.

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

## Vollständiger Vergleich gültiger NARC-Member und erste Laufzeittests

`audit_all_narcs.py` verglich 53.269 gültige Zielmember in 214 gemeinsamen Archiven. Alle 53.269 stimmten bytegenau überein. 32 ungültige Zielindizes wurden separat erfasst. Kein Zielarchiv fehlte. Die Prüfung umfasst die gültigen Member, einschließlich unveränderter Daten. Sie erfasst weder sämtliche ROM-Bytes noch die Ausführung des Engine-Codes.

`verify_type_matchups.py` bestätigt 330/330 Einträge der nativen Typentabelle gegen Overlay 21. Der Headervergleich bestätigt 596/596 Kartenheader. Der Vollbuild hat SHA-1 `c89a346879ec110709f78cc4b86f9d69aba19cea`. ARM7 ist bytegleich zur Referenz. ARM9 und Overlays unterscheiden sich weiterhin durch Quellimplementierung und Linklayout. Der ROM-Header meldet wie die Referenz Revision 1.

Mit dem frei verfügbaren melonDS-DS-Libretro-Kern 1.4.0 und dessen FreeBIOS wurden Titel, Einleitung und Spielerzimmer ausgeführt. Die Titelbilder an acht Messpunkten bis Frame 4.800 waren identisch. Bei der Einleitung stimmten fünf von sieben Messpunkten überein. Die Frames 9.500 und 11.000 zeigten Farbabweichungen im Evoli-Sprite. Die Ursache ist noch ungeklärt.

Im Spielerzimmer wurde in beiden ROMs gespeichert. Der Referenzspielstand wurde im Build geladen und der Build-Spielstand in der Referenz. Ab Frame 5.600 stimmten sechs geprüfte Bilder überein. Diese Prüfung umfasst den frühen Spielstand und die sichtbare Position. Team, PC, Pokédex, spätere Story-Flags, vollständige Prüfsummenprüfung aller Speicherblöcke und Hardware wurden noch nicht geprüft.

Die Testeingaben sind in `tools/renegade/intro_smoke_inputs.json`, `early_save_inputs.json` und `continue_smoke_inputs.json` enthalten. `run_libretro.py` benötigt einen lokal installierten Libretro-Kern. Beispiel für den Build mit `--frames 16000 --inputs tools/renegade/intro_smoke_inputs.json --output <testverzeichnis>`. Die Option `--save` lädt einen rohen 524288-Byte-Spielstand. Ausgabedateien sind Bildaufnahmen, ein JSON-Bericht und der rohe Cartridge-Speicher.

## Engine-Patches und erster Rivalenkampf

Der Vergleich mit der sauberen US-ROM findet rohe Unterschiede in den Overlays 11, 16, 21, 73 und 94. Overlay 94 gehört zur GTS-Anwendung. Für diese Anwendung wurde bereits das Fenster für die Levelanzeige angepasst. Die übrigen Binärunterschiede dieses Overlays sind noch nicht vollständig semantisch eingeordnet.

`audit_engine_patches.py CLEAN_ROM TARGET_ROM` prüft die Gehorsamsinstruktion, zehn Verweise auf die Typentabelle und zwei Evoli-Literale in der Referenz. Alle drei Prüfgruppen bestanden. Die Prüfung der Referenzstellen belegt für sich allein keine Gleichheit des gebauten Engine-Codes.

Im Build wurden über die regulären Eingaben die Rivalenszene in Zweiblattdorf, die Rückkehr zur Mutter, die Szene im Rivalenhaus, die Starterauswahl und der erste Rivalenkampf ausgeführt. Turtwig wurde gewählt. Nach dem Kampf wurde im Haus gespeichert. Die Referenz konnte diesen Build-Spielstand laden und zeigte Turtwig auf Level 6 mit 22/22 KP im Team an. Ein anschließendes Speichern in der Referenz und erneutes Laden im Build wurde für diesen Spielstand noch nicht bestätigt.

`run_libretro.py` unterstützt mit `--watch name=0xadresse,offset,...` das Lesen von 32-Bit-Werten über Zeigerketten im DS-Hauptspeicher. Die Werte hängen vom jeweiligen Build ab. `--state-in` und `--state-out` ermöglichen kurze Testabschnitte mit demselben ROM und Libretro-Kern. Solche Emulatorzustände ersetzen keine portablen Spielstände.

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

## Route 202: einzelner wilder Kampf (2026-12-15)

Die archivierten Build- und Referenzaufnahmen zeigen bei Frame 15.000 denselben wilden Burmy auf Level 7. Die Vollbild-SHA-256-Werte stimmen an allen acht gespeicherten Prüfpunkten von Frame 15.000 bis 30.000 überein. Die Protokolle enthalten jedoch weder den gestarteten ROM-Hash noch den Pfad eines geladenen Emulatorzustands. Die ausgegebenen Batteriespielstände stimmen mit dem lokalen Kandidaten `route202-level30-fixture.sav` überein; das beweist nicht, dass er der Startzustand war.

Zur Prüfung mit dem aktuellen ROM-Build (`6d42e4f7c67bbefc4b364e22d0142fe16113211c`) wurden derselbe Eingabepfad und der vorhandene Zustand `route202-start.state` (SHA-256 `5c5c8aabd0c49a44552d204431e055a6d8881973e4267078ee1d1ef9ae4f26f9`) mit fester Emulatorzeit in Build und Referenz geladen. Nur 2/10 Vollbilder stimmten überein (Frame 6000 und 7000); ab Frame 8000 unterschieden sich die Feldaufnahmen. Bis Frame 18.000 erschien in diesem Replay kein wilder Kampf. Die Herkunft des Zustands ist nicht protokolliert; ein Emulatorzustand ist nicht als ROM-übergreifend portabel verifiziert. Die Bildabweichung lässt sich daher nicht sicher dem Spielcode zuordnen und reproduziert den archivierten Burmy-Lauf nicht. Die frühere Zufallsbegegnungsabweichung auf Route 201 bleibt ungelöst. ROM-Code wurde nicht geändert. Laufdaten liegen unter `.toolchain/tmp/route202-complete-{built,target}/` und `.toolchain/tmp/route202-state-{build,target}/`.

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

## Erwerbswege aus Quelldaten

Der Lauf von `python3 tools/renegade/audit_species_availability.py --output tools/renegade/species_availability.json` findet für 493/493 Arten mindestens einen möglichen Weg. Der Bericht weist Quellen und Voraussetzungen aus. Dies ist eine statische Kandidatenprüfung. Skript-Erreichbarkeit, Itemzugang und Fortschrittspunkte wurden damit nicht nachgewiesen. Der Build hat weiterhin SHA-1 `e05812fceb2aa57a10454cbd7670fc2158b7f67e`.

## Shiny-Erkennung auf Thumb-Instruktionsebene

`tools/renegade/verify_shiny_thumb.py` führt die kleinen Shiny-Prädikate aus Build und US-Referenz mit einem begrenzten Thumb-Interpreter aus. Für **65.536/65.536 XOR-Werte (100 %)** stimmen beide Ergebnisse mit der Grenze 128 überein. Pro XOR-Wert wird eine deterministisch erzeugte Kombination aus Trainer-ID und Persönlichkeit verwendet. Bei gleichverteiltem 16-Bit-XOR entsprechen 128 Treffer einer Wahrscheinlichkeit von 1/512.

Der Test erfasst alle XOR-Werte mit jeweils einer Eingabekombination. Er prüft die tatsächliche Zufallsverteilung der erzeugten Pokémon und andere Erzeugungspfade nicht. Der Interpreter unterstützt nur die hier benötigten Instruktionen. Die ROM blieb unverändert.

Die zusätzliche Prüfung des Generators für erzwungene Shiny-Persönlichkeiten bestätigt die Instruktionen nach Normalisierung relativer Aufrufe sowie **9/9 direkte Aufrufziele (100 %)**. Die beiden Hilfsroutinen für Zufallszahlen und Bitmasken werden gesondert verglichen. Dies misst keine zufällige Shiny-Quote beim natürlichen Fang.

## GTS-Funktionen im Build

`audit_gts_build.py` vergleicht die 409 im Linker-Map als GTS-Funktionen ausgewiesenen Bereiche mit Overlay 94 der US-Referenz. **409/409 (100 %)** stimmen nach Normalisierung relativer Thumb-Aufrufe und bekannter verschobener Adressen überein. Für **644/644 interne Aufrufe (100 %)** stimmen auch die Zieloffsets. Die 1.473 externen Aufrufe ergeben 296 eindeutige Zielpaare ohne widersprüchliche Zuordnung. Die vollständige Funktion der externen Ziele wurde dabei nicht bewiesen.

Der Aufruf benötigt ROMs, ELF und die Linker-Map desselben Builds. Die Normalisierung behandelt auch Daten in den Funktionsbereichen. Sie liefert keinen vollständigen semantischen Beweis für alle GTS-Pfade.

Die erweiterte Prüfung untersucht **269 externe ARM9-Zielpaare** aus GTS-Aufrufen. Bei 200 stimmen die symbolgroßen Bereiche nach Normalisierung der Thumb-Aufrufe überein. Bei weiteren 24 lassen sich unterschiedliche Zeiger über bis zu acht Ebenen zu passenden Symbolbereichen verfolgen. 45 ARM9-Zielpaare bleiben ungeklärt, 27 weitere Paare liegen außerhalb des ARM9-Bereichs. Die Zuordnung prüft keine verschachtelten Aufrufziele. Mit `--details` zeigt das Werkzeug die offenen Adressen und verfügbaren Symbolnamen.

Die verbleibenden 27 Zielpaare außerhalb von ARM9 werden nun gegen die Netzwerk-Overlays 4 und 60 geprüft. **27/27 (100 %)** stimmen nach ARM- oder Thumb-Aufrufnormalisierung und bekannten Adressverschiebungen überein. Sechs ARM9-Zielpaare gehören zu den FP-Bibliotheksabschnitten und lassen sich über die Abschnittsgrenzen der Linker-Map zuordnen. Damit sind bei den 269 ARM9-Paaren 200 direkt, 6 über ARM-Code und 24 über referenzierte Symbole zugeordnet. 39 bleiben offen. Die Aufrufziele innerhalb dieser Routinen sind weiterhin nicht vollständig geprüft.

Für die 32 bisher offenen ARM9-Zielpaare liefert ein zweiter Durchlauf **32/32 plausible Layoutzuordnungen**. Er nimmt für BSS-Symbole eine einheitliche Verschiebung entsprechend dem verifizierten `gSystem`-Anker an. Datenbereiche werden zusätzlich auf gleichen Inhalt am vermuteten Ziel geprüft. ARM-Einstiege stammen aus der Linker-Map. Die Zuordnungen bleiben Hypothesen, da keine vollständige Symboltabelle der Referenz vorliegt. Die strengere Prüfung ohne diese Annahme weist die 32 Paare weiterhin als ungeklärt aus.

Der GTS-Audit vergleicht eine weitere Aufrufebene. Aus 269 ARM9-Zielpaaren werden 792 ARM-/Thumb-Aufrufmuster mit passenden Positionen in beiden ROMs erfasst. Sie ergeben 392 unterschiedliche Zielpaare. Für 331 stimmen symbolbezogene Bereiche nach Normalisierung und geprüften Zeigerbezügen überein. Weitere 61 passen unter den beschriebenen Annahmen zum Speicherlayout. Kein Zielpaar bleibt in diesem zweiten Durchlauf ohne Kandidaten. Tiefere Aufrufziele und die vollständige Semantik bleiben ungeprüft. Die Erkennung arbeitet mit Instruktionsmustern in den Symbolbereichen und kann auch eingebettete Daten erfassen.

## Cynthia, frameweiser Vergleich des Kampfgenerators (2026-12-15)

Mit identischem Testspielstand, Eingaben und fester Emulator-Uhrzeit wurden beide ROMs bis Frame 52.000 ausgeführt. Der Vergleich der Runden- und Zufallszustände liefert **89/90 gleiche geordnete Stichproben (98,89 %)**. Die Zwischenwerte `0xc6f8d991` und `0xa1653130` liegen auf derselben LCG-Folge zwischen gemeinsamen Zuständen. Die Abweichung ist mit unterschiedlicher Ausführung innerhalb eines Frames vereinbar. Beide Läufe erreichen im erfassten Bereich Runde 6. Eine vollständige Gleichheit der Kampflogik und die Ursache der früher gemessenen AP-Differenz sind damit nicht bewiesen.

`run_libretro.py` unterstützt nun `--watch-interval`, `--watch-if` und `--watch-changes`. Die Speicherketten wurden für den lokalen US-Build anhand der Compiler-Offsets geprüft. Für diesen Build beginnt der Zeiger auf die Anwendung bei `0x02101a0c`, für die Referenz bei `0x02101d2c`. Bei einem anderen Linklayout müssen die Adressen erneut bestimmt werden. Die Ketten für Overlay, Runde und Seed hängen an die jeweilige Basis `,0x1c,0,4,0xc`, `,0x1c,0,4,0x1c,0x30,0x150` und `,0x1c,0,4,0x1c,0x2448` an. Nur bei `overlay=16` erfassen. Der Vergleich erfolgt mit `python3 tools/renegade/compare_battle_traces.py build-run/run.json reference-run/run.json`. Als Stichprobenkandidaten klassifizierte Abschnitte bleiben Hinweise zur weiteren Prüfung.

## Cynthia mit fester Uhrzeit und gespeichertem Ergebnis (2026-12-15)

Mit Ice Beam, identischem vorbereiteten Spielstand und fester Emulator-Uhrzeit 2004-01-01 wurden beide Kämpfe abgeschlossen und gespeichert. **9/9 Kategorien (100 %)** stimmen überein. Beide ausgegebenen SRAM-Dateien sind über alle 524.288 Byte identisch und unterscheiden sich vom Eingangsspielstand. SHA-256 beider Ausgaben ist `9b60e614beaa33b35758c3c8ac43b921f93812034ff8e57255f2f14a32539767`. Beide enthalten das Besiegt-Flag. Dies belegt die Gleichheit dieses Testfalls. Die frühere Messung mit anderen Eingaben bleibt ein eigener Versuch.

Für die Eingaben unterstützt `make_league_test_fixture.py` die Option `--cynthia-fixed-clock`. Die Testkopie wurde mit der Standardattacke für Cynthia erzeugt. Beim Runner sind `--option melonds_start_time_mode=absolute --option melonds_start_time_absolute_year=2004` zu setzen. Die Ausgaben lassen sich mit `python3 tools/renegade/verify_league_saves.py cynthia build.sav reference.sav` und `cmp build.sav reference.sav` prüfen. Die ROM blieb unverändert.

## Kartenverbindungen für Erwerbskandidaten (2026-12-15)

`audit_map_connectivity.py` verbindet benachbarte Karten aus der gebauten Matrix, Warp-Ereignisse, ausdrücklich angegebene Script- und Fährziele sowie die internen Stockwerksverbindungen der Zerrwelt. Leere Matrixfelder werden ausgeschlossen. Der Startpunkt ist das Spielerhaus in Twinleaf Town. Der Graph berücksichtigt keine Kollisionen, Storyflags oder Bedingungen innerhalb von Scripts.

`audit_species_map_connectivity.py --build build-verify-final --output tools/renegade/species_map_connectivity.json` ordnet **364/493 Arten (73,83 %)** einen direkten Kartenpfad-Kandidaten zu. Weitere 122 Arten haben bedingte Entwicklungs- oder Zuchtwege. Für sieben Fossilarten sind die Abbaugewichte und die Karten für Forscher und Untergrund-Item erfasst. Vier Fossiltypen sowie Alter Bernstein haben in der Abbau-Tabelle vor dem Nationaldex Gewicht null. Schädelfossil und Panzerfossil hängen zusätzlich von der Trainer-ID-Parität ab. Die Prüfung belegt keine tatsächliche Fundwahrscheinlichkeit oder lückenlose Story-Erreichbarkeit.

Die Giratina-Quelle wurde um den speziellen Ursprungsform-Kampf in der Zerrwelt ergänzt. Die Quelldaten und die ROM blieben unverändert. Die Prozentzahl beschreibt Kartenpfad-Kandidaten und keine Gesamtumsetzungsquote.

## Fossil-Wiederbelebung im Bergbaumuseum (2026-12-15)

Für alle sieben Fossilien wurden vorbereitete Spielstände im Build und in der Referenz ausgeführt. **7/7 Wiederbelebungen (100 %)** lieferten das erwartete Pokémon auf Level 20, verbrauchten das Fossil und registrierten die Art im Pokédex. Die gespeicherten Kategorien stimmen in **62/63 Fällen (98,41 %)** überein. Beim Wurzelfossil unterscheidet sich die Persönlichkeit des erzeugten Lileep. Beide Ergebnisse erfüllen die geprüften Wiederbelebungsbedingungen. Die unterirdische Gewinnung und Freischaltung des Nationaldex sind in diesem Test vorbereitet beziehungsweise umgangen.

`make_fossil_test_fixture.py quelle.sav test.sav inputs.json --fossil amber` erzeugt eine Testkopie. Der Ausgangsstand braucht einen freien Teamplatz und keine Fossilien im Beutel. Der Runner führt die Eingaben bis Frame 22.000 aus. `verify_fossil_saves.py test.sav build.sav reference.sav --fossil amber` prüft die gespeicherten Ergebnisse. Die Optionen umfassen alle sieben Fossilien. Die ROM blieb unverändert.

## Inkrementeller Build in Verzeichnissen mit Leerzeichen

Die gemeinsamen Dataproc-Werkzeuge schreiben Pfade in Abhängigkeitsdateien nun mit der für Ninja erforderlichen Maskierung. Zuvor zerlegte Ninja den Projektpfad in mehrere nicht vorhandene Eingaben und wiederholte große Teile des Builds.

Der vollständige Build und ein anschließender inkrementeller Build waren erfolgreich. Ein weiterer Ninja-Aufruf meldete keine Arbeit. Der neue Test prüft außerdem Pfade mit Leerzeichen, `#` und `$` sowie die erneute Ausführung nach einer Eingabeänderung. Die ROM-Prüfsumme blieb unverändert. **72/72 Werkzeugtests (100 %)** bestanden. Die Gesamtumsetzungsquote bleibt unbekannt.

## Bedingungen ausgewählter Entwicklungen

`audit_evolution_dependencies.py` liest für 121 Arten die 135 Entwicklungsvarianten der ausgewählten Elternarten aus den nativen Daten. Bei 48 Varianten mit Itemparameter gibt es für 41 einen sichtbaren Item-Kartenkandidaten und für **48/48 (100 %)** einen sichtbaren oder geskripteten Kandidaten. Dazu zählt ITEM_LOOT_SACK als Prism Scale.

Der Skriptvergleich verfolgt lokale Sprünge und bekannte Itemvariablen bis zur Itemvergabe. Er wertet Bedingungen und Unterprogrammwirkungen nicht vollständig aus. Die Kandidaten beweisen weder die Erreichbarkeit auf Kachelebene noch die Verfügbarkeit zum richtigen Storyzeitpunkt. Tausch- und Zuchtbedingungen bleiben separat zu prüfen. Der Bericht steht in `tools/renegade/evolution_dependencies.json`. **75/75 Werkzeugtests (100 %)** bestehen. Der Build ist unverändert. Die Gesamtquote bleibt unbekannt.

## Prismenschuppe und Milotic im Emulator

Ein vorbereiteter Barschwa-Spielstand auf Level 19 wurde in beiden ROMs mit der Prismenschuppe entwickelt. Beide Ergebnisse enthalten Milotic, die Schuppe wurde verbraucht und Milotic im Pokédex registriert. **9/9 gespeicherte Kategorien (100 %)** stimmen überein. Die vollständigen SRAM-Dateien unterscheiden sich an acht Byte. Die Ursache dieser acht Byte wurde nicht abschließend bestimmt.

`make_prism_scale_fixture.py quelle.sav test.sav eingaben.json` erzeugt eine Testkopie. Mit `--prepared` kann eine bereits für den Feuerstein-Test vorbereitete Evoli-Datei als Quelle dienen. Das Werkzeug setzt Level und Erfahrung passend zur erratischen Wachstumstabelle. Die Eingaben wurden mit 24.000 Frames ausgeführt. Bei früheren Versuchen blieb die Entwicklung wegen zusätzlicher Lernabfragen im Menü oder der Spielstand war noch nicht geschrieben. `verify_prism_scale_saves.py test.sav build.sav referenz.sav` prüft die gespeicherten Ergebnisse. Die ROM blieb unverändert. Eine Gesamtquote ist weiterhin unbekannt.

## Wiederholung des Prismenschuppen-Vergleichs

Ein zweiter Lauf desselben Builds mit Standard-Emulatoruhr unterschied sich vom ersten Lauf an sieben Byte. Diese sieben Positionen liegen auch unter den acht zuvor gefundenen Unterschieden zur Referenz. Die ersten beiden Positionen bei `0x40028` und `0x4002C` gehören laut `SystemData` und `GameTime` zur RTC-Minute und -Sekunde. Die übrigen Positionen sind noch nicht vollständig erklärt. Die zusätzliche Position `0x42B0A` änderte sich in dieser Wiederholung nicht.

Der Versuch mit fest eingestellter Emulatoruhr erreichte mit derselben Eingabefolge in beiden ROMs keinen neuen Spielstand. Er liefert daher keinen Nachweis für byteidentische Spielstände. Der erfolgreiche Test mit Standarduhr bleibt bei **9/9 Kategorien (100 %)**. Die Gesamtquote bleibt unbekannt.

## Kadabras Level-Alternative zum Tausch

Ein vorbereitetes Kadabra erreichte im Kampf gegen Logan Level 36 und entwickelte sich in beiden ROMs zu Simsala. **9/9 gespeicherte Kategorien (100 %)** stimmen überein. Die gesamten ausgegebenen SRAM-Dateien sind byteidentisch. Beide enthalten den Pokédex-Fangeintrag für Simsala. Der Test prüft den Level-Weg ohne Tausch.

`make_kadabra_evolution_fixture.py quelle.sav test.sav eingaben.json` benötigt ein Ausgangssave mit Chelast und Absorber. Die Testkopie setzt Kadabra auf einen Erfahrungspunkt unter Level 36. Die Eingaben wurden bis Frame 36.000 ausgeführt. `verify_kadabra_evolution_saves.py test.sav build.sav referenz.sav` prüft die Ergebnisse. Der Build blieb unverändert. **75/75 Werkzeugtests (100 %)** bestehen. Die Gesamtquote ist weiterhin unbekannt.

## Drei weitere Tausch-Alternativen mit Entwicklungsitems

Magmar mit Magmarisierer, Elektek mit Stromisierer und Zwirrklop mit Düsterumhang entwickelten sich durch Benutzung des Items in beiden ROMs. **3/3 geprüfte Wege (100 %)** waren erfolgreich. Je Test stimmen **9/9 gespeicherte Kategorien (100 %)** überein. Jede SRAM-Paarung unterscheidet sich an drei Byte. Die vollständige Bytegleichheit ist damit nicht belegt.

`make_trade_item_evolution_fixture.py quelle.sav test.sav eingaben.json magmar` erstellt eine Testkopie. Weitere Fälle sind `electabuzz` und `dusclops`. Mit `--prepared` kann eine vorbereitete Evoli-Datei mit Feuerstein als Quelle dienen. Das Werkzeug verwendet Level 18, um zusätzliche Lernabfragen zu vermeiden. Die Eingaben wurden bis Frame 30.000 ausgeführt. `verify_trade_item_evolution_saves.py test.sav build.sav referenz.sav magmar` prüft die gespeicherten Ergebnisse. Die ROM blieb unverändert. **75/75 Werkzeugtests** bestehen. Die Gesamtquote bleibt unbekannt.

## Alle definierten Item-Alternativen zu Item-Tauschentwicklungen

Die Quelldaten enthalten 13 Kombinationen aus `EVO_TRADE_WITH_HELD_ITEM` und einer alternativen `EVO_USE_ITEM`-Methode zum selben Ziel. **13/13 Kombinationen (100 %)** wurden mit vorbereiteten Spielständen in beiden ROMs durch Itembenutzung geprüft. Dazu zählen Perlu zu Aalabyss und Saganabyss, Onix, Quaputzi, Porygon, Porygon2, Rihorn, Sichlor, Seemon und Flegmon sowie die drei zuvor geprüften Fälle. Alle Items wurden verbraucht und alle Zielarten registriert.

Je Fall stimmen **9/9 gespeicherte Kategorien (100 %)** überein. Bei den zehn neuen Fällen unterscheiden sich die vollständigen SRAM-Dateien jeweils an drei Byte. Die tatsächliche Link-Tauschfunktion wurde damit nicht geprüft. Ein zusätzlicher Werkzeugtest gleicht die 13 Testfälle mit den nativen Entwicklungstabellen ab und prüft die gewählte Teststufe auf zusätzliche Lernabfragen. **76/76 Werkzeugtests (100 %)** bestehen. Der Build blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist weiterhin unbekannt.

## Direkte Item-Entwicklungen im Emulator

22 weitere direkte Item-Entwicklungen wurden mit vorbereiteten Spielständen in beiden ROMs ausgeführt. **22/22 (100 %)** lieferten das erwartete Ziel, verbrauchten das Item und registrierten die Art im Pokédex. Jeweils stimmen **9/9 gespeicherte Kategorien (100 %)** überein. Bei 21 Fällen unterscheiden sich die gesamten SRAM-Dateien an drei Byte, bei einem Fall an vier Byte.

Zusammen mit den früheren Tests für 13 Tausch-Alternativen, sieben Evoli-Wege, Barschwa mit Prismenschuppe und den beiden geschlechtsabhängigen Zielarten sind **45/45 native Item-Entwicklungsvarianten (100 %)** durch erfolgreiche positive Testfälle abgedeckt. Diese Zahl umfasst keine vollständige Prüfung aller Ablehnungsbedingungen, Link-Tausche oder Storywege. Die Gesamtquote der Renegade-Rekonstruktion bleibt unbekannt.

`make_direct_item_evolution_fixture.py quelle.sav test.sav eingaben.json clefairy_to_clefable` erzeugt einen Teststand aus einer vorbereiteten Evoli-Datei mit Feuerstein. Das Werkzeug wählt anhand der Zieldaten eine Stufe ohne zusätzliche Lernabfrage. `verify_direct_item_evolution_saves.py test.sav build.sav referenz.sav clefairy_to_clefable` prüft die gespeicherten Ergebnisse. Ein Werkzeugtest prüft die Aufteilung aller nativen Item-Methoden auf die Testgruppen. **77/77 Werkzeugtests (100 %)** bestehen. Der Build blieb unverändert.

## Nincada, Ninjask und Ninjatom

Mit einem freien Teamplatz und einem Pokéball entstanden in beiden ROMs Ninjask und Ninjatom. Ohne Pokéball entstand nur Ninjask. Die 2/2 geprüften Bedingungen (100 %) lieferten die erwarteten Ergebnisse. In beiden Fällen stimmen **9/9 gespeicherte Kategorien (100 %)** und die vollständigen SRAM-Dateien byteweise überein.

Die Testkopien verwenden ein vorbereitetes Nincada kurz vor Level 21 und ein Sonderbonbon. `make_nincada_evolution_fixture.py quelle.sav test.sav eingaben.json` erstellt den Fall mit Pokéball. `--without-ball` erstellt den zweiten Fall. `verify_nincada_evolution_saves.py test.sav build.sav referenz.sav` prüft die Ergebnisse. Beim zweiten Fall ist auch dort `--without-ball` anzugeben. Die Eingaben wurden bis Frame 30.000 ausgeführt. Die Bedingung eines vollen Teams wurde noch nicht getestet. Der Build blieb unverändert. **77/77 Werkzeugtests (100 %)** bestehen. Die Gesamtquote bleibt unbekannt.

## Nincada mit vollem Team

Mit sechs Team-Pokémon und einem Pokéball entwickelten sich beide Teststände zu Ninjask. Ninjatom wurde nicht hinzugefügt und der Pokéball blieb erhalten. **9/9 gespeicherte Kategorien (100 %)** sowie die vollständigen SRAM-Dateien stimmen überein. Zusammen mit den vorherigen Fällen sind **3/3 geprüfte Platz- und Ballbedingungen (100 %)** erfolgreich.

Die Testkopie lässt sich mit `make_nincada_evolution_fixture.py quelle.sav test.sav eingaben.json --full-party` erzeugen und mit `verify_nincada_evolution_saves.py test.sav build.sav referenz.sav --full-party` prüfen. Der Test benötigt genau ein Pokémon im Ausgangsstand. Die übrigen fünf Plätze werden mit Kopien dieses Pokémon gefüllt. Die ROM blieb unverändert. **77/77 Werkzeugtests (100 %)** bestehen. Die Gesamtquote bleibt unbekannt.

## Rowan-Startergeschenke im Emulator

Alle drei Starterwahlen wurden mit einem, fünf und sechs belegten Teamplätzen in beiden ROMs geprüft. **9/9 Fälle (100 %)** lieferten die erwarteten Geschenke und Flags. Je Fall stimmen **9/9 ausgewertete Kategorien (100 %)** überein. Zufällige Persönlichkeitswerte und abhängige Hashes neuer Geschenke sind ausgeschlossen. **4/9** vollständige SRAM-Paare sind byteidentisch. Die Voraussetzungen wurden in Testkopien gesetzt, der natürliche Storyweg wurde nicht durchgespielt.

Die Testkopie erzeugt `make_starter_gift_fixture.py quelle.sav test.sav eingaben.json --starter turtwig --party-count 5`. Weitere Starter sind `chimchar` und `piplup`. Die Quelle muss genau ein Team-Pokémon enthalten. Die Eingaben wurden bis Frame 30.000 ausgeführt. `verify_starter_gift_saves.py test.sav build.sav referenz.sav turtwig` prüft die Ergebnisse. **80/80 Werkzeugtests (100 %)** bestehen.

## Zufallszustand beim Spielstart

Die Speicheradressen wurden aus dem tatsächlich gebauten ARM9-Code und der Referenzroutine `LCRNG_SetSeed` abgeleitet. Der Store-Offset gehört zur Adresse. `compare_startup_rng.py addresses ROM.nds` gibt die Adressen für `rng` und `vblank` aus.

Mit melonDS DS und fester Startzeit 01.01.2004, 00:00:00 wurden beide ROMs jeweils 5.500 Frames ohne Eingaben und 9.000 Frames mit `intro_smoke_inputs.json` ausgeführt. Die RAM-Beobachtungen wurden pro Frame erfasst und anhand des VBlank-Zählers verglichen. Ohne Eingaben stimmen im Intervall 364–5.294 **198/198 Zustände (100 %)** überein. Mit Eingaben stimmen im Intervall 364–8.756 **199/199 Zustände (100 %)** überein. Die erste Stichprobe ist jeweils mitgezählt. Alle VBlank-Werte in diesen Intervallen sind in beiden Aufzeichnungen vorhanden.

Der frühere Unterschied bei Frame 5.200 ließ sich mit den neu aus den Instruktionen abgeleiteten Adressen nicht reproduzieren. Die frühere Messadresse ist in diesem Bericht nicht belegt. Die Ursache der unterschiedlichen wilden Begegnungen in späteren Tests bleibt offen.

`compare_startup_rng.py compare build/run.json referenz/run.json --first-vblank 364 --last-vblank 8756` vergleicht die beobachteten Zustände. Die Aufzeichnung benötigt `run_libretro.py` mit `--watch rng=ADRESSE`, `--watch vblank=ADRESSE`, `--watch-interval 1` und `--watch-changes`. Die ROM blieb unverändert. **83/83 Werkzeugtests (100 %)** bestehen mit aktivierter Build-Toolchain.

## Zufallsabweichung beim Laden des Verity-Spielstands

Im vorbereiteten Rückweg-Test erscheint der neue Startwert im Build bei VBlank 4.937 als `0x1c00134d`, in der Referenz bei VBlank 4.935 als `0x1c00134b`. Nach Abzug des jeweils beobachteten VBlank-Zählers ergibt sich in beiden Fällen `0x1c000004`. Das passt zur Addition von `gSystem.vblankCounter` in `InitRNG`. Die beobachteten Ladezeitpunkte unterscheiden sich um zwei VBlanks.

Ein zusätzlicher Diagnose-Lauf setzte den Zufallszustand in beiden Emulatoren bei Frame 5.200 auf denselben Wert. Danach stimmen zunächst 184 aufeinanderfolgende beobachtete Zustandswerte überein, wenn die Zeitpunkte außer Betracht bleiben. Später unterscheiden sich die beobachteten Übergänge weiterhin. Einzelne Zwischenwerte können zwischen zwei Frame-Aufnahmen liegen. Eine vollständige Gleichheit der Begegnungen ist damit unbewiesen. Die RAM-Schreibzugriffe wurden ausschließlich im Diagnose-Emulator verwendet. Die ROM enthält sie nicht.

`compare_startup_rng.py seed-event lauf/run.json --value 0x1c00134d --first-vblank 4900 --last-vblank 5000` zeigt den ersten beobachteten Zeitpunkt und den um VBlank verminderten Wert. Für die Referenz ist im Beispiel `0x1c00134b` zu verwenden. Die ROM blieb unverändert. **84/84 Werkzeugtests (100 %)** bestehen mit aktivierter Build-Toolchain.

## Vergleich der beobachteten LCG-Schritte

`compare_startup_rng.py draws build/run.json referenz/run.json --first-vblank 4957 --last-vblank 24400` zählt die zwischen den Frame-Stichproben nachvollziehbaren LCG-Schritte. Die Auswertung setzt denselben Anfangszustand voraus und meldet nicht zuordenbare Zustandswechsel. Bis zu 256 Schritte zwischen zwei Stichproben werden standardmäßig gesucht.

Im Diagnose-Lauf mit gleichem Startwert wurden bis VBlank 24.400 in beiden ROMs jeweils 640 Schritte beobachtet. An 455 VBlanks lag der kumulierte Stand auseinander, maximal um fünf Schritte. Eine um zwei Frames verzögerte Eingabefolge in der Referenz ergab 301 abweichende VBlanks und maximal vier Schritte Abstand. Mehrere Aufrufe innerhalb eines Frames bleiben nur über den resultierenden Zustandswechsel erschließbar. Dies belegt die zeitliche Abweichung im Test, die Gleichheit aller Begegnungen bleibt offen. Die Eingabeverschiebung und RAM-Schreibzugriffe wurden nur im Emulator verwendet.

**85/85 Werkzeugtests (100 %)** bestehen mit aktivierter Build-Toolchain. Die ROM blieb unverändert.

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


## Encounter-Aufrufgraph am aktuellen ROM festgeschrieben (2026-12-16)

Der transitive Prüfer wurde direkt mit Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c` und Renegade-Referenz `d4ee068b7e0a19a848436369f145e3154afe13ca` ausgeführt. Sechs Encounter-Wurzeln ergeben 648 Zielpaare; davon wurden fünf Overlay-6-Ziele separat geprüft. Im ARM9-Anteil stimmen 554/643 Ziele (**86,16 %**) zu, 89 bleiben offen; es gibt keine Zuordnungskonflikte. Das ist Aufrufgraph-Abdeckung, kein Laufzeit- oder Gesamt-Rekonstruktionsprozentsatz.

Ein älterer Manifest-Eintrag mit 1.260 Zielen hatte keinen Build-Hash und enthält eine abweichende Build-Adresse für `ReplaceGreatMarshDailyEncounters` (`0x2242c54` statt aktuell `0x2242c14`). Er ist als ungepinnter Altstand markiert. Der aktuelle Prüfauszug samt SHA-256 liegt unter `.toolchain/tmp/encounter-callgraph-current-build-6d42e4f7.json`. ROM-Code blieb unverändert.


## ARM9-Patchinventar am aktuellen Build verifiziert (2026-12-16)

`verify_arm9_changed_data.py` lief erneut mit der aktuellen Build-ROM `6d42e4f7c67bbefc4b364e22d0142fe16113211c` und der Renegade-Referenz. Alle **94/94 bekannten ARM9-Patchgruppen** sind zugeordnet, ohne offene Gruppe. Sechs Datenbereiche mit zusammen **15.078 Byte** stimmen exakt. Der Audit bestätigt 65.536 Shiny-XOR-Fälle, den OTID-Wiederholgrenzwert 8 und 41/41 Aufrufpaare der Pokémon-Erzeugung.

Das pinnt die bekannten Patchgruppen an den aktuellen ROM-Hash; es beweist keine Gleichheit aller ARM9-Routinen oder Overlays. Bericht `.toolchain/tmp/arm9-changed-current-build-6d42e4f7.json` (SHA-256 `880ae5768fd670c4c7177c480f7e843765c21da1ba9fc429c3aca744c2704d64`). ROM-Code blieb unverändert.


## Move-Damage-Aufrufgraph bis zu den Blättern geprüft (2026-12-16)

Die aktuelle Prüfung vergleicht die 3.128-Byte-Schadensroutine, ihre Tabellen und **26/26 erfasste Helferkörper (100 % dieses Aufrufgraphen)**. Nach den bisherigen 12 direkten, 9 verschachtelten und 3 tieferen Helfern wurden auch `LoadMoveEntry` und `MoveTable_Get` zugeordnet. Beide besitzen in Build und Referenz keine weiteren Aufrufe. Insgesamt sind 4.576 Helferbytes, 122 Tabellenbytes und 28 Zielzuordnungen erfasst.

Der Prüfer lief gegen Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c` und Referenz `d4ee068b7e0a19a848436369f145e3154afe13ca`. Bericht: `.toolchain/tmp/move-damage-current-build-6d42e4f7.json` (SHA-256 `4096ea6b2e29d881b36f76274131c879901fbc73003f1d971085558d2c81aaef). Das belegt den untersuchten Codepfad und seine Tabellen, nicht alle Kampfregeln oder Emulator-Kampfergebnisse. Die ROM blieb unverändert.


## Abgrenzung unveränderter Kampf-Helfer (2026-12-16)

Im ausgewählten Kampf-Aufrufgraphen bleiben nach 37 Hauptroutinen, 32 direkten externen Helfern und 22 verschachtelten Helfern 62 Zielpaare. **62/62 Restziele (100 %)** stimmen byteweise mit der sauberen Platinum-ROM an den Referenz-Offsets überein. Somit ist für diese Ziele keine Renegade-spezifische Änderung vorhanden. `_u32_div_f` ist im ELF ohne Größe; verglichen wurden die 8 Byte bis zum nächsten Symbol.

Das beweist keine Gleichheit des aus der Decompilation gebauten Codes an allen 62 Stellen. 22 Build-Referenz-Körper unterscheiden sich nach Aufrufnormalisierung; ihre Verhaltensgleichheit ist nicht festgestellt. Laufzeit-Kampfergebnisse wurden nicht geprüft. Bericht `.toolchain/tmp/battle-routine-inventory-corrected.json` (SHA-256 `0cc495d6c0bf970b6d402faa81d36438d04f2c155f1a60da0373e22806efa036`), Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c`, Clean-ROM `ce81046eda7d232513069519cb2085349896dec7`, Renegade `d4ee068b7e0a19a848436369f145e3154afe13ca`.

Die beiden Helfer im Kampf-Overlay werden nun ausdrücklich aus Overlay 16 gelesen. DS-Overlays teilen sich Ladeadressen. Die frühere Auswahl konnte deshalb `BattleIO_EnqueueVal` aus Overlay 9 lesen. Der korrigierte Vergleich ergibt 27 bytegleiche, 13 nach Aufrufnormalisierung gleiche und 22 weiterhin unterschiedliche Körper. Die Zielbytes aller 62 Helfer stimmen mit der sauberen ROM überein.


## Kritischer-Treffer-Pfad am aktuellen Build (2026-12-16)

Der aktuelle Build wurde gegen die Renegade-Referenz geprüft. **268/268 Instruktionsbytes** der 272-Byte-Routine stimmen nach Normalisierung der Aufrufadressen überein; die 5-Werte-Tabelle für kritische Treffer stimmt exakt. Der Prüfer umfasst fünf direkte Overlay-Helfer mit sieben Aufrufstellen, 1.008 Byte Division und vier Item-Helfer samt 3.744 Byte Item-Archiv-ID-Tabelle. Laufzeit-Ausgänge kritischer Treffer wurden nicht geprüft.

Bericht `.toolchain/tmp/critical-hit-current-build-6d42e4f7.json` (SHA-256 `312ed982641d6702309663a3dedf87bd896dba1c849944bcd603e3d84f95df15`), Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c`, Referenz `d4ee068b7e0a19a848436369f145e3154afe13ca`. ROM-Code blieb unverändert.


## Cynthia-Kampfprobe am aktuellen Build (2026-12-16)

Build `6d42e4f7c67bbefc4b364369f145e3154afe13ca` und Renegade-Referenz `d4ee068b7e0a19a848436369f145e3154afe13ca` liefen in melonDS DS 1.4.0 jeweils 60.000 Frames mit demselben vorbereiteten Spielstand und denselben Eingaben. Beide Kämpfe wählten Dazzling Gleam. Im Build wurde Roserade als „not very effective“ angezeigt; bis Frame 60.000 war der Build-Kampf beendet, während die Referenz gerade Garchomp eingewechselt hatte. **0/14** Screenshot-Messpunkte waren bytegleich, und die Kampfverläufe liefen auseinander. Damit ist der Fairy-Multiplikator gegen Garchomp in diesem Versuch weder bestätigt noch widerlegt. Beide Ausgabespielstände blieben unverändert.

Der reproduzierbare Eingabeablauf liegt unter `.toolchain/tmp/fairy-cynthia-extended.json` (SHA-256 `92f4e0a4510c8e66dd361aaf550cf27ccb583b25c8eb5bad1530913da55be562`). `BattleMoveControl` tippt den Fight-Befehl jetzt mittig auf die Schaltfläche; **4/4 gezielte Werkzeugtests** bestanden. Das ist eine Korrektur der Teststeuerung, keine Änderung an der Spiel-ROM. Laufprotokolle und Hashes stehen unter `current_validation.fairy_cynthia_attack_attempt_current_build` im JSON-Manifest.


## Fairy-Typberechnung am aktuellen Build exakt abgeglichen (2026-12-16)

Der gezielte Overlay-Audit wurde gegen den aktuellen Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c`, die saubere ROM und Renegade Platinum v1.3.0 ausgeführt. Er bestätigt die Fairy-Palette (32 Byte), die Typentabelle **990/990 Byte**, **10/10 Zeigerstellen**, die Multiplikatorroutine **76/76 Byte nach Aufrufnormalisierung**, die Division (**1.008 Byte**), die Chart-Anwendung (**812 Byte**) und **9/9 Helferroutinen** (1.950 Byte; 21 Aufrufstellen). Damit sind **100 % des identifizierten Fairy-Typberechnungspfads** im statischen Build-gegen-Referenz-Abgleich abgedeckt.

Das belegt den geprüften Code- und Tabellenpfad, aber keine separaten Laufzeit-Schadenswerte gegen jede Pokémon-Kombination. Die vorangegangene Cynthia-Kampfprobe bleibt wegen divergierender Timelines unentschieden. Prüfergebnis: `.toolchain/tmp/overlay-patch-current-build-6d42e4f7.json` (SHA-256 `cfac7c509306bf134e7a5c697f287d07e7d14b581bc92a6863629138907d0533`). Keine Spiel-ROM-Datei geändert.


## Verfügbarkeit über Entwicklungswege geprüft

Der Verfügbarkeitsprüfer verfolgt Fang- und Geschenkbefehle ab lokalen Skripteinstiegen. Unbenutzte Abschnitte zählen dadurch nicht mehr als Quelle. Der Kartenbericht verfolgt die ausgewählten Abhängigkeiten bis zu einer Karten- oder Fossilquelle und prüft Entwicklungskanten gegen die nativen Daten. Für **493/493 Arten (100 % der Kandidatenketten)** wurde eine solche Quelle gefunden. 121 Kanten führen über Entwicklungen, eine über die Zucht von Phione. Die ausgewählten Artenzuordnungen blieben beim erneuten Lauf unverändert.

Kollisionen, Storyflags, Itemzugang und tatsächliche Auswahl im Spiel bleiben zu prüfen. Die 100 % beschreiben die strukturellen Kandidatenketten. Eine Gesamtquote für die Spielrekonstruktion lässt sich daraus nicht berechnen. Die Spiel-ROM blieb unverändert. Zehn gezielte Werkzeugtests bestanden.


## Eindeutige Einträge im JSON-Manifest

Ein doppelter Schlüssel im früheren Manifest hat einen älteren Trainerflaggen-Nachweis beim Lesen verdeckt. Der ältere Eintrag ist jetzt als `historical_trainer_flag_audit` erhalten. `tools/renegade/verify_reconstruction_manifest.py` erkennt doppelte Schlüssel und prüft die erforderlichen Hauptfelder sowie eindeutige Kategorie-IDs. Das aktuelle Manifest besteht die Prüfung mit neun Kategorien. Eine absichtlich doppelte verschachtelte Angabe wurde zurückgewiesen. Die Spiel-ROM blieb unverändert.

## Jubilife-Migration mit vorbereitetem Spielstand (2026-12-16)

Build und Renegade-Referenz liefen jeweils 20.000 Frames in melonDS DS 1.4.0. Der vorbereitete Spielstand startet vor dem Pokémon-Center in Jubilife. Der Kartenwechsel erzeugt den Game Director regulär. Die Eingaben lösen seine Migration aus und speichern danach im Spiel.

**19/19 erwartete Variablen (100 %)** und das Ausblend-Flag wurden in beiden Ergebnissen bestätigt. **9/9 ausgelesene Speicherkategorien** stimmen überein. Beide aktiven Speicherblöcke haben gültige Prüfsummen. Die vollständigen Dateien unterscheiden sich in vier Bytes. Zwei Unterschiede liegen im gespeicherten internen Zustand von Kartenobjekten bei 0x28DA und 0x297A. Die beiden übrigen Bytes gehören zur Prüfsumme bei 0xCF2A–0xCF2B. Die genaue Bedeutung der internen Zustandsbytes wurde nicht ermittelt.

Der Spielstand ist künstlich vorbereitet. Echte Spielstände älterer Renegade-Versionen und weitere Migrations-NPCs bleiben ungeprüft. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

Mit `python3 tools/renegade/legacy_migration.py prepare QUELL_SAV TEST_SAV EINGABEN_JSON` lassen sich Testdateien aus einem Spielstand auf der Jubilife-Stadtkarte erzeugen. Die Quelle muss vor der Migration liegen und darf die Items 356, 408 und 456 nicht enthalten. `verify TEST_SAV BUILD_SAV REFERENZ_SAV` prüft die Ergebnisse.

## Kopierhelfer im Kampf-Aufrufgraphen (2026-12-16)

Die beiden Wrapper `Mail_Copy` und `BallCapsule_Copy` besitzen jeweils **8/8 gleiche Instruktionsbytes**. Ihre verschobenen Zeiger führen in Build und Referenz zu einem jeweils **384/384 bytegleichen** `MI_CpuCopy8`-Körper. Auch die saubere ROM stimmt für diese Körper überein. Damit sind zwei der 22 nach Aufrufnormalisierung unterschiedlichen Routinen durch die Zeigerverschiebung erklärt. 20 bleiben in diesem Vergleich offen.

`verify_copy_trampolines.py BUILD REFERENZ CLEAN BUILD_XMAP` prüft die Instruktionen, Zeiger und Helfer. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Thumb-Literale der Kampf-Helfer (2026-12-16)

Der Literalvergleich erklärt bei **14/22** zunächst unterschiedlichen Helfern die Abweichungen durch verschobene PC-relative Literale und normalisierte Aufrufe. Die Build-Zeiger treffen Symbole der Linker-Map. Die Referenzliterale stimmen mit denen der sauberen ROM an den jeweiligen Referenzadressen überein. Für die übrigen **8/22** Helfer bleibt die Erklärung offen.

Bei BSS-Zeigern ist die Zuordnung eine begründete Annahme aus Build-Symbol und unverändertem Referenzliteral. Die tatsächlichen BSS-Inhalte und das Laufzeitverhalten sind damit ungeprüft. Der Vergleich liest auch eingebettete Daten als mögliche Thumb-Instruktionen und verlangt anschließend Gleichheit aller normalisierten Körperbytes.

`audit_battle_literals.py BUILD REFERENZ CLEAN BUILD_XMAP INVENTAR_JSON` erstellt den Bericht aus dem Kampf-Inventar. Bericht `.toolchain/tmp/battle-literals.json`. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Erweiterter Literalvergleich der Kampf-Helfer (2026-12-16)

Der Prüfer berücksichtigt jetzt Zeiger innerhalb von Linker-Symbolen sowie fünf ARM-Routinen mit eigenen Regeln für PC-relative Ladevorgänge und Verzweigungen. Damit sind **21/22** zunächst unterschiedlichen Helfer auf diese Weise erklärt. Bei `OS_GetInitArenaLo` bleibt ein Literal außerhalb der Linker-Symbole offen. Es enthält im Build `0x02270B00` und in der Referenz `0x02270BC0`. Die übrigen erklärten Literale dieser Routine betreffen `OSi_Initialized`.

Der Vergleich belegt die geprüften Instruktionen und die Herkunft der Referenzliterale aus der sauberen ROM. Die BSS-Zuordnung bleibt eine Annahme aus der Build-Map. Die Bedeutung des offenen Literals und das Laufzeitverhalten sind ungeprüft. Die Spiel-ROM blieb unverändert.

## Ende des Kampf-Overlays als Arena-Grenze (2026-12-16)

Das letzte offene Literal in `OS_GetInitArenaLo` entspricht dem Ende von Overlay 16. Der Build meldet `0x02270B00`, Referenz und saubere ROM melden `0x02270BC0`. Der Prüfer berechnet die Grenze aus Ladeadresse, Größe und BSS-Größe der jeweiligen ROM.

Damit sind **22/22 (100 %)** der zunächst nach Aufrufnormalisierung unterschiedlichen Helfer durch die geprüften Adressverschiebungen erklärbar. Die BSS-Symbolzuordnung im Referenz-Build bleibt eine Annahme. Der Vergleich prüft keine vollständige Kampflaufzeit. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Erzeugung von Trainer-Pokémon (2026-12-16)

`TrainerData_BuildParty` stimmt auf **1.040/1.040 Bytes nach Aufrufnormalisierung** mit der Renegade-Referenz überein. Die Referenzroutine ist bytegleich mit sauberem Platinum. Ihre 41 Aufrufstellen führen zu 15 direkten Helfern, deren Referenzkörper ebenfalls mit sauberem Platinum übereinstimmen. Im Build stimmen acht Helfer nach Aufrufnormalisierung überein, bei sieben erklären verschobene Literale die Unterschiede.

Die native Routine erzeugt die Persönlichkeit deterministisch aus Trainer-ID, Art, Level, IV-Skalierung und Trainerklasse. Für eine zusätzliche frei gespeicherte Natur pro Trainer-Pokémon ergab dieser Vergleich keinen Hinweis. Die vollständige Laufzeit aller Trainerteams und die tieferen Aufrufziele der Helfer wurden hier nicht geprüft.

`verify_trainer_party_engine.py BUILD REFERENZ CLEAN BUILD_XMAP` reproduziert den Vergleich. Bericht `.toolchain/tmp/trainer-party-engine.json`. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Auswahl der Landbegegnungen (2026-12-16)

Für **248/248 (100 %)** ausgewählte Landbegegnungs-Kandidaten existiert ein Slot mit positivem Auswahlgewicht. Der Prüfer berücksichtigt die Ersetzung der Slots 2 und 3 bei Tag und Nacht sowie der Slots 4, 5, 10 und 11 beim kräftigen Radar-Gras. Die Auswahlgewichte der 26 Radar-Kandidaten betragen dort 11 bis 22 %. Die Werte gelten nach Auslösen einer Begegnung und ohne weitere Ersetzungen oder Fähigkeits-Effekte.

Der Poké-Radar wird im Sandgem-Skript `SandgemTown_OnFrame_ExitLab` vergeben. Kartenkollisionen, die tatsächliche Auslösung dieses Skripts, weitere Sondertabellen und Story-Freigaben wurden hier nicht vollständig geprüft. Der Befund belegt die Slot-Auswahl für die ausgewählten Quellen. Die Spiel-ROM blieb unverändert.

`audit_land_encounter_slots.py PROJEKTWURZEL tools/renegade/species_map_connectivity.json --details` gibt die Gewichte je Art aus. Drei gezielte Werkzeugtests bestanden.

## Wasser- und Angelbegegnungen (2026-12-16)

Für **55/55 (100 %)** ausgewählte Wasser-Kandidaten existiert ein Slot mit positivem Auswahlgewicht. Die Prüfung umfasst 17 Surf-, eine Angel-, 19 Profiangel- und 18 Superangel-Quellen. Die Gewichte stammen aus `GetWaterEncounterSlot` und `GetRodEncounterSlot`.

Die Werte gelten nach Auswahl einer Begegnung. Bissraten, besondere Feebas-Felder, Itemzugang und Story-Freigaben bleiben gesondert zu prüfen. Die Angeln werden in den Skripten für Route 218, Route 209 und Snowpoint City vergeben. Ihre vollständige Erreichbarkeit wurde hier nicht nachgespielt.

`audit_water_encounter_slots.py PROJEKTWURZEL tools/renegade/species_map_connectivity.json --details` gibt die Gewichte je Art aus. Zwei gezielte Werkzeugtests bestanden. Die Spiel-ROM blieb unverändert.

## Evolutionsroutine und direkte Helfer (2026-12-16)

`Pokemon_GetEvolutionTargetSpecies` stimmt auf **1.008/1.008 Bytes nach Aufrufnormalisierung** mit der Renegade-Referenz überein. Die Referenzroutine ist bytegleich mit sauberem Platinum. Die 27 Aufrufstellen führen zu neun direkten Helfern, deren Referenzkörper ebenfalls sauberem Platinum entsprechen. Im Build stimmen sieben Helfer nach Aufrufnormalisierung überein. Bei den beiden Heap-Helfern erklären verschobene Literale die Unterschiede.

Die Änderung der Evolutionsbedingungen liegt damit für diese Routine in den separat geprüften Evolutionsdaten. Die vollständige Laufzeit aller Bedingungen und tieferen Helfer wurde hier nicht geprüft. Die Spiel-ROM blieb unverändert.

`verify_native_routine.py BUILD REFERENZ CLEAN BUILD_XMAP --routine Pokemon_GetEvolutionTargetSpecies` reproduziert den Vergleich. Bericht `.toolchain/tmp/evolution-engine.json`.

## Fähigkeitsprüfungen im Kampf (2026-12-16)

Fünf Routinen für Fähigkeitsabfragen und Treffer-Auslöser stimmen mit der Referenz auf **2.118/2.118 Bytes nach Aufrufnormalisierung** überein. Die zwölf direkten Helfer wurden zusätzlich über **3034 Bytes** verglichen. Elf Körper stimmen nach Aufrufnormalisierung überein, die SDK-Division bytegleich. Die 15 Aufrufe innerhalb der fünf ausgewählten Routinen sind anhand ihrer Zieladressen zugeordnet.

Der Vergleich umfasst die 54 Aufrufstellen der fünf Routinen und prüft wiederholte Zielzuordnungen. Tiefer verschachtelte Helferkörper und konkrete Kampfverläufe wurden hier nicht vollständig geprüft. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

`verify_ability_routines.py BUILD REFERENZ BUILD_XMAP` reproduziert den Bericht.

## Neuaufbau des aktuellen Quellstands (2026-12-16)

Ein frischer lokaler Clone von `5729bca4d` wurde mit bereitgestelltem Metroskrew-SDK, lokalen Meson-Subprojekten, QEMU und Fedora-Host-Toolchain gebaut. Nach Korrektur des Host-Sysroots und des Bison-Datenpfads liefen alle 8.094 verbleibenden Ninja-Schritte erfolgreich. Der direkte Bytevergleich mit dem bisherigen Build ergibt Gleichheit. SHA-1 `6d42e4f7c67bbefc4b364e22d0142fe16113211c`.

Die Eingabeabhängigkeiten wurden lokal bereitgestellt. Ein frischer Clone allein enthält sie nicht. Die zusätzlichen Host-Umgebungsvariablen stehen jetzt in der README. Die Referenz-ROM wurde beim Build nicht angewendet. Vollständige Spielgleichheit bleibt ungeprüft.

## Spielstände in beide Richtungen geladen (2026-12-16)

Ein vom Referenz-ROM gespeicherter Stand wurde im Build geladen und erneut gespeichert. Der umgekehrte Weg bestand ebenfalls. Mit einem vorbereiteten Pokémon in PC-Fach 18, Platz 30 stimmen **9/9 ausgelesene Kategorien je Richtung (100 %)** mit dem jeweiligen Eingang überein. Beide aktiven Normal- und PC-Blöcke haben gültige Prüfsummen. Die Speicherzähler bestätigen das erneute Speichern.

Die Eingaben stehen in `tools/renegade/cross_save_inputs.json`. `verify_cross_save.py ZIEL_QUELLE BUILD_ERGEBNIS BUILD_QUELLE ZIEL_ERGEBNIS --require-box` vergleicht die Kategorien. Die Ausgangsstände stammen aus dem Jubilife-Test und enthalten eine künstlich ergänzte PC-Kopie. Weitere Speicherformate, echte ältere Renegade-Spielstände und alle Einstellungen wurden hier nicht einzeln geprüft. Die Spiel-ROM blieb unverändert.

## Giratina in Turnback Cave

Ein vorbereiteter Spielstand löste in beiden ROMs die Begegnung und den Fang mit dem Meisterball aus. **1/1 geprüfte Fangabläufe (100 %)** bestanden. Giratina befindet sich im Team und im Pokédex. Fang- und Ausblendflag sind gesetzt, das temporäre Flag ist gelöscht und der Meisterball verbraucht. **9/9 ausgelesene Speicherkategorien (100 %)** stimmen überein.

Der Zugang zur Höhle und andere Kampfausgänge wurden nicht nachgespielt. Die ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist weiterhin nicht belegt.

`make_giratina_test_fixture.py QUELLSAVE TESTSAVE EINGABEN` erzeugt die Testdaten. `verify_giratina_saves.py BUILD_SAVE REFERENZ_SAVE` prüft die Ergebnisse und gültige Speicherblöcke.

## Referenzlängen der drei NARC-Container

Der direkte NitroFS-Vergleich bestätigt **3/3 bytegleiche Archive (100 %)** für Kampfsprites, Feldmodelle und Kampfanimationsskripte. Die Referenz enthält nach der angegebenen GMIF-Länge noch 16, 512 beziehungsweise 1.104 Byte innerhalb der Datei. Die bisher 32 ausgeschlossenen Member sind dadurch vollständig lesbar. Insgesamt stimmen 53.301/53.301 Member innerhalb der Dateigrenzen überein. Die frühere Auswertung mit ausschließlich deklarierter Abschnittslänge schloss diese 32 aus.

`verify_archive_headers.py BUILD REFERENZ` reproduziert den Containervergleich. Zwei gezielte Tests des Packers bestanden. Der ROM-Build lief erfolgreich. Laufzeitprüfungen wurden für diesen Metadatenwechsel nicht wiederholt.

## Feen-Typwirkung gegen Giratina

Mit `make_fairy_matchup_fixture.py QUELLSAVE TESTSAVE EINGABEN` wird ein Teststand mit Dazzling Gleam vorbereitet. `run_libretro.py` wurde für Build und Referenz mit `--battle-command-fight --battle-move-slot 0`, absoluter Uhr und deaktiviertem Thread-Renderer ausgeführt. Bild 15.800 zeigt in beiden ROMs „It's super effective!“. Die PPM-Dateien stimmen vollständig überein, SHA-256 `6cf3f0c2531215c0e0a9007e62dc1701b4c4c30de0e1b787a9a9443b3cfd2556`.

Geprüft wurde eine Typkombination mit einem künstlichen Testteam. Die Meldung bestätigt Überlegenheit, der genaue Faktor 2× stammt aus dem separaten Tabellenvergleich. Weitere Kampfausgänge wurden hier nicht verglichen.

## Feen-Typwirkung gegen Ho-Oh und Dialga

`make_fairy_matchup_fixture.py QUELLSAVE TESTSAVE EINGABEN --matchup hooh` beziehungsweise `dialga` erzeugt die Teststände. Die Läufe nutzen `--battle-command-fight --battle-move-slot 0` und die zuvor dokumentierten Uhr- und Rendereroptionen.

Bei Ho-Oh stimmen die vollständigen Bilder 16.580 mit der Meldung „It's not very effective…“ überein. Bei Dialga stimmen die Bilder 16.000 nach dem Treffer überein. Die späteren Bilder können zeitlich abweichen. Die statische Typentabelle belegt die Faktoren ½ und 1. Die neutrale Wirkung hat keine eigene Meldung. Es wurden künstliche Testwerte verwendet.

## Trainer-KI mit geprüfter Overlay-Zuordnung

Der frühere Vergleich der beiden KI-Routinen verwendete Overlay 18. Die Link-Map weist sie Overlay 14 zu. Der Engine-Prüfer kontrolliert nun die Symbolzugehörigkeit über die Link-Map und vergleicht die richtigen Thumb-Routinen.

`verify_trainer_ai.py BUILD REFERENZ CLEAN BUILD_XMAP` bestätigt 136 Routinen, 42.428 bytegleiche Skriptbytes und vier Tabellen. Aufrufziele wurden auf konsistente Zuordnung geprüft. Die 62 unterschiedlichen Zielpaare wurden nicht alle rekursiv untersucht. Die zwei Tests der Zuordnungswerkzeuge und 59 Engine-Kontrollen bestanden.

`verify_engine_reconstruction.py` liest standardmäßig `ELF.xMAP`. Mit `--map` kann eine andere Link-Map angegeben werden.

## Nachprüfung der Overlay-Zuordnung

Der Schadensprüfer verwendete für TrainerAI_CalcDamage zuvor Overlay 13. Der neue Vergleich liest Overlay 14 und bestätigt die 1.016 Bytes nach Aufruf- und Zeigerzuordnung. Die Link-Map prüft die Symbolzugehörigkeit jetzt auch in den Vergleichern für Fähigkeiten, kritische Treffer, Kampfparameter, Kampfroutinen und geänderte Overlays.

Alle sieben betroffenen Vergleichswerkzeuge liefen erfolgreich. Die Auswahl der externen Kampfhelfer schließt gleichadressige Symbole anderer Overlays aus. Die Prüfungen wurden mit dem Build 1401dfc2af59755074c2b91eea1ac0afd77cf857 ausgeführt. Die Laufzeit wurde nicht erneut geprüft.

## GBA-Migration, ausgewählte Tabellen

`python3 tools/renegade/verify_gba_migration_tables.py BUILD REFERENZ CLEAN BUILD_XMAP` bestätigt **8/8 Tabellen mit 2.208 bytegleichen Datenbytes**. Die Link-Map begrenzt die Suche im Build auf Overlay 97. Jeder Tabelleninhalt kommt genau einmal in der Referenz vor. Das Referenz-Overlay stimmt mit dem sauberen Platinum-Overlay überein. Drei Werkzeugtests bestanden.

Zeigerhaltige Tabellen, Migrationsroutinen und die tatsächliche Übertragung von GBA-Pokémon bleiben durch diese Prüfung unbewertet. Die ROM wurde nicht verändert.

Derselbe Prüfer vergleicht zusätzlich vier Routinen mit zusammen 226 Bytes anhand eindeutiger exakter Treffer. Aufrufziele und Laufzeitverhalten sind damit noch nicht separat nachgewiesen.

## Aufrufkette der GBA-Pokémon-Konvertierung

`python3 tools/renegade/verify_gba_migration_calls.py BUILD REFERENZ BUILD_XMAP` verfolgt die Aufrufe ab `GBABoxPokemon_GetLevel`. Der Vergleich bestätigt 7 Routinen mit 2.422 Bytes nach Aufrufzuordnung und Prüfung der zwei Tabellenzeiger. Die 16 Aufrufstellen führen konsistent zu den verglichenen Zielen. Die beiden externen Routinen stimmen auf 518 Bytes exakt überein. Drei Werkzeugtests bestehen. Eine tatsächliche GBA-Übertragung wurde nicht getestet.

## Legacy-Migration in Eterna, Hearthome und Veilstone

Je 20.000 Frames in melonDS DS 1.4.0 mit Build `1401dfc2af59755074c2b91eea1ac0afd77cf857` und Referenz `d4ee068b7e0a19a848436369f145e3154afe13ca`. Alle drei vorbereiteten Spielstände setzten die 19 erwarteten Variablen und das Ausblend-Flag. Jeweils 9/9 Speicherkategorien stimmen überein. In Eterna unterscheiden sich vier Bytes, in Hearthome und Veilstone sind die gesamten Speicherdateien identisch.

Mit dem früheren Jubilife-Test sind 4/4 Orte abgedeckt. Die Eingaben beginnen vor dem regulären Kartenwechsel ins Center. Echte Spielstände der alten Versionen wurden nicht verwendet. Zwei Werkzeugtests prüfen die Karten- und Eingangsdaten sowie ungültige Ortsnamen.

Die vier Differenzbytes des Eterna-Speicherstands liegen bei 0x28DA und 0x292A in `MapObjectSave.unk_30[2]` zweier Kartenobjekte und bei 0xCF2A–0xCF2B in der Blockprüfsumme. Die abschließenden Emulatorbilder bei Frame 20.000 haben denselben SHA-256-Wert. Diese Prüfung erklärt die Differenz im vorbereiteten Lauf, aber nicht die Bedeutung des internen Objektzustands.

## Frischer Gesamt-ROM-Audit des Builds 1401dfc2

Vergleich des US-Rev.-0-Quellbuilds 1401dfc2af59755074c2b91eea1ac0afd77cf857 mit der Referenz d4ee068b7e0a19a848436369f145e3154afe13ca. Alle **53.301/53.301 gültigen NARC-Member (100 %)** stimmen bytegenau überein, einschließlich 32 Member außerhalb der deklarierten GMIF-Länge, die noch innerhalb ihrer NitroFS-Dateien liegen. Es gibt keine fehlenden FAT-IDs, zusätzlichen FAT-IDs, Pfadabweichungen oder abweichenden Nicht-NARC-Dateien. ARM7 stimmt bytegenau überein.

ARM9 und **116/122 Overlays** unterscheiden sich byteweise. Deshalb belegt die vollständige NARC-Übereinstimmung keine vollständige Spiel- oder Codegleichheit. Der Gesamt-ROM-Audit steht in .toolchain/tmp/current-fullrom-audit-1401dfc2.json. Eine Gesamtquote für die Umsetzung ist nicht bestimmt.

## Vier NARC-Wurzeleinträge angleichen

Verglichen wurden die neu erzeugten Archive `trdata.narc`, `trpoke.narc`, `wotbl.narc` und `zukan_enc_platinum.narc` mit den gleichnamigen Dateien aus `reference-material/rom-diff/target-filesystem`. **4/4 vollständige NARC-Dateien stimmen bytegenau überein.** Dies schließt vier der 13 zuvor roh abweichenden Container. Der Fix ändert ausschließlich den unbenannten BTNF/FNTB-Wurzeleintrag; der Datenprozessor und der Pokédex-Generator kontrollieren vor dem Schreiben den erwarteten Ausgangswert. Die vorhandenen Payload-Ergebnisse bleiben davon unberührt.

Der Datenprozessor wurde kompiliert und der Generator hat das Pokédex-Archiv erzeugt. Der anschließende ROM-Link-/Packschritt wurde nicht abgeschlossen. Die ROM-SHA-1 `1401dfc2af59755074c2b91eea1ac0afd77cf857` und der zugehörige Voll-ROM-Audit beschreiben daher weiterhin den vor diesem Header-Fix gebauten ROM-Stand. Es wurden weder Laufzeit- noch Emulatorprüfungen ausgeführt. Die ausgewählten Archivresultate belegen keine globale Umsetzungsquote.

## Gesamt-ROM nach NARC-Header-Fix

Der Vollbuild wurde abgeschlossen: ROM-SHA-1 `463578f3ae2b18ec9ef6674201c61e871f4da5e1`. Der erneute Audit bestätigt 53.301/53.301 NARC-Payloads, null Pfadabweichungen, null Nicht-NARC-Dateiabweichungen und identisches ARM7. **205/214 NARC-Container (95,79 %) sind roh bytegleich**; neun Container bleiben roh abweichend, jeweils ohne abweichende oder fehlende Member-Payloads. ARM9 und 116/122 Overlays weichen weiter ab. Die Zahl 95,79 % beschreibt nur rohe Archivdateien, nicht die Gesamtumsetzung. Audit: `.toolchain/tmp/current-fullrom-audit-463578f3.json`.

## Drei Archive ohne unreferenzierte Endauffüllung

`map_matrix.narc`, `land_data.narc` und `pl_msg.narc` stimmen nach dem gezielten Entfernen unreferenzierter Bytes am Ende des GMIF-Abschnitts jeweils bytegenau mit der Referenz überein (**3/3**). Die Nitroarc-Option prüft BTAF/FIMG-Strukturen und kürzt ausschließlich hinter dem größten Member-Endoffset. Der Datenprozessor schaltet die gleiche Regel nur für `map_matrix.narc` ein.

Der Vollbuild gelang mit SHA-1 `1771392879db52f58d545a7136b35d716d0dfe94`. Der Gesamt-Audit meldet **208/214 bytegleiche Roharchive**, 53.301/53.301 bytegleiche Nutzdaten, keine Pfad- oder Nicht-NARC-Abweichungen und identisches ARM7. Sechs Archive sowie ARM9 und 116/122 Overlays unterscheiden sich weiter. Audit: `.toolchain/tmp/current-fullrom-audit-padding-trim.json`. Es wurde kein Emulatorlauf ausgeführt; eine globale Umsetzungsquote ist nicht belegt.

## `area_build.narc`-Aliasarchiv

Das in NitroFS als `area_build.narc` geführte Archiv stammt aus dem Buildziel `prop_model_sets.narc`. Der gezielte Trim entfernt zwei Bytes hinter dem letzten BTAF-Member. Das resultierende Archiv stimmt bytegenau mit der Referenz überein. Der Voll-ROM-Audit nach dieser Änderung meldet **209/214 Roharchive bytegleich**, 53.301/53.301 identische Payloads und weiterhin fünf rohe Containerdifferenzen. ARM9 und 116/122 Overlays unterscheiden sich. Build-SHA-1 `e5d71f9d3927af8ea93b9459d02e4a11336a5348`. Audit: `.toolchain/tmp/current-fullrom-audit-area-build-trim.json`.

## Enge Member-Packung und letzte NARC-Rohdifferenz

`titledemo.narc`, `item_icon.narc`, `trfgra.narc` und `zukan.narc` sind mit aufeinanderfolgenden Membern neu gepackt und stimmen jeweils bytegenau (**4/4**) mit der Referenz überein. Die Funktion ist opt-in; andere Archive behalten ihre bisherige Memberausrichtung.

`scr_seq.narc` hat ebenfalls alle **1.124/1.124 bytegleichen Member**. Die einzigen Rohunterschiede sind die NARC-Dateigröße und GMIF-Größe: Der Ziel-FAT-Eintrag enthält 363.165 Bytes, während der NARC-Header 363.319 Bytes und der GMIF-Header 354.283 Bytes deklarieren. Der tatsächlich vorhandene GMIF endet bei 354.129 Bytes. Der Neubau deklariert die tatsächlichen Größen, daher bleibt das Archiv als drei Headerbytes unterschiedlich.

Vollbuild-SHA-1 `c7f630043a430bb0d24ea22e8b5f935e1f783d78`. Gesamt-Audit: **213/214 rohe NARC-Dateien bytegleich**, 53.301/53.301 Payloads bytegleich, keine Pfad- oder Nicht-NARC-Differenzen, ARM7 identisch. ARM9 und 116/122 Overlays unterscheiden sich weiter. Audit: `.toolchain/tmp/current-fullrom-audit-tight-pack.json`. Die Archivquote ist keine Gesamtquote.

## Vollständige NARC-Gleichheit

Der Nitroarc-Build von `scr_seq.narc` schreibt auf Wunsch die Zielwerte in die NARC- und GMIF-Größenfelder, ohne Dateibytes anzuhängen. Das reproduziert die 154-Byte-Überdeklaration des Zielarchivs. Damit stimmen **214/214 NARC-Container roh bytegenau** und **53.301/53.301 gültige NARC-Member** überein.

Vollbuild-SHA-1 `5634ae9a503dd593e70f9e4a2f0727975f522ecb`. Der Gesamt-Audit meldet null Pfadabweichungen, null Nicht-NARC-Dateiabweichungen und identisches ARM7. ARM9 sowie 116/122 Overlays unterscheiden sich roh. Die NARC-Gleichheit belegt keine vollständige ROM-Gleichheit oder globale Umsetzungsquote. Audit: `.toolchain/tmp/current-fullrom-audit-narcs-all-exact.json`.

## Aktuelle Engine- und Overlay-Patchprüfungen

Für Build `5634ae9a503dd593e70f9e4a2f0727975f522ecb` ordnet der ARM9-Audit **94/94 Clean-zu-Ziel-Patchgruppen** zu. 93 Datengruppen mit insgesamt **15.078 Bytes** stimmen an den vollständigen nativen Symbolen überein; eine weitere Gruppe ist der separate Shiny-Schwellenpatch. **0/94 Gruppen** bleiben unzugeordnet. Der Engine-Prüfer besteht **59/59 ausgewählte Kontrollen**.

Die fünf Overlay-Patches sind Palette (Overlay 11), Gehorsam und Typentabellenzeiger (16), Fairy-Typanimation und Typentabelle (21), Einführungsarten (73) sowie GTS-Layoutänderungen (94). Die überprüften GTS-Layoutdaten haben null ungeklärte Bytes. Diese Ergebnisse betreffen ausgewählte native Routinen und Patchbereiche, nicht jede Routine im Spiel. Die rohe Relokationsdiagnose hat 10.892 Bytes Differenz in Overlays, die zwischen sauberer ROM und Renegade unverändert sind; ihre Gleichheit ist nicht belegt.

## Intro-Smoke nach Archivangleichung

Der aktuelle Build (`5634ae9a503dd593e70f9e4a2f0727975f522ecb`) und die Referenz liefen je 16.000 Frames mit melonDS DS 1.4.0, identischen Intro-Eingaben, absoluter Startzeit und deaktiviertem Threaded Renderer. Beide Läufe endeten ohne Emulatorabsturz. **7/8 gespeicherte Bildstichproben sind bytegleich**. Die Abweichung bei Frame 600 betrifft das animierte Sternenbild (387 Pixel im Bereich x=60–181, y=188–271). Die Stichproben bei Frame 1200, 2400 und 16.000 stimmen wieder exakt. Die Ursache des Zwischenbilds ist ungeklärt; ein kompletter Story-Durchlauf wurde nicht ausgeführt.

Berichte: `.toolchain/tmp/final-intro-build/run.json`, `.toolchain/tmp/final-intro-target/run.json`. Framevergleich: `.toolchain/tmp/final-intro-frame-comparison.json`.

## Symbolvergleich der Overlay-Relokationen (2026-12-16)

Der neue Prüfer ordnet von 10.892 zuvor ungeklärten Bytes **3.416** über gleiche vollständige Zielsymbolbytes und **158** über intern verglichene SDK-Relokationen zu. Weitere **5.078** sind anhand der lokalen Symbolkarte und unveränderter Clean/Referenz-Wörter als BSS-Verweise erschlossen. **2.240** Bytes bleiben offen. Die BSS-Zuordnung ist kein Nachweis der Zielsymbolidentität. Untersucht wurden gleich lange Overlays, die zwischen Clean und Renegade unverändert sind. Der ROM-Build blieb unverändert. Anleitung: `docs/renegade_overlay_relocations.md`.

## Frischer Vollbuild (2026-12-16)

Eine neue abgetrennte Arbeitskopie von `b6c71712f` wurde mit leerem Buildverzeichnis und lokal bereitgestellten SDK- und Meson-Abhängigkeiten gebaut. Der Build gelang ohne Downloads und erzeugte SHA-1 `5634ae9a503dd593e70f9e4a2f0727975f522ecb`, identisch zum bisherigen Build. Dies belegt die Reproduzierbarkeit in dieser Toolchain. Die ROM ist weiterhin nicht bytegleich mit der Referenz.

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


## Shadow Force palette source

The generated SPL resource matches the previous target member in all 6,204
bytes. The only change from the upstream particle is texture 3, palette entry 9,
from RGB555 0x77bd to 0x00bd. The full ROM build and `make check` passed.
The ROM SHA-1 remains `5634ae9a503dd593e70f9e4a2f0727975f522ecb`.


## Field path with wild escape

The runner now pauses field-path input while the wild escape controller is
active. A Route 202 test completed its path and escaped one wild encounter
without RAM writes. The attempted journey to Jubilife still ended in a
blackout after trainer battles, including after a visit to the Pokécenter.
No game ROM changes were made.

## Route 202 reference replay

Both ROMs completed the tutorial from the same build-generated parcel save.
Each passed six progression and checksum checks. Six selected fields match,
including location and the starter's species, identity, level and moves.
Training differed between runs. The build contained ten additional Potions.
Three variables (0x403a, 0x404a, 0x404d), flag 108, HP, experience and
friendship differed. Their full causes remain unverified. No RAM writes were
used. The laboratory-to-parcel segment was not compared in the reference.
`compare_parcel_route202_saves.py BUILD_SAVE REFERENCE_SAVE` reports these
differences. The reference training used eight steps and move slot zero.

## Route 202 after the parcel detour

The build returned from the saved parcel scene to Route 202, trained the
starter in grass to level 8, and won the tutorial battle using Razor Leaf.
The in-game save passed six checks, including route state 1, 30 Poké Balls
and valid checksums. No RAM writes were used. The field controller now
handles wild battles and repeated path coordinates. The individual stages
were run in melonDS DS 1.4.0. `replay_parcel_route202.py CORE ROM BUILD_DIR
PARCEL_SAVE OUTPUT_SAVE` collects those stages into a replay. The ROM was unchanged.

## Sandgem parcel replay

The build replay returned from the saved laboratory scene to the player's
house and received the parcel through dialogue. All five save checks passed,
including the parcel item and block checksums. No RAM writes were used.
`replay_sandgem_parcel.py CORE ROM LAB_SAVE OUTPUT_SAVE` reproduces this route
with the documented melonDS settings and build-specific field pointer. The
starting save is required. The return to Route 202 and the reference replay
remain unverified. The ROM was unchanged.

## Type multiplier execution

`verify_type_multiplier_execution.py` executes the compiled multiplier in both
ROMs for all 5,832 attacking/defending type combinations. Results match the
reference chart calculation in every case. The signed division helper is
modeled. This does not cover other battle rules or full battles.

## Trainer graphics archive

All 525 members of the rebuilt `trfgra.narc` match the reference byte for
byte. `tools/renegade/verify_trainer_graphics.py` compares members and reports
their generated names on mismatch. This covers archive data, including the
editable male player front sprite, palette and cell data. It does not test
rendering. The ROM was unchanged.

## Wireless distribution state transitions

The Thumb interpreter compared 66,564 argument/state pairs in the compiled
and reference routines, including the conditional transition from state 42.
The reference BSS address is inferred from adjacent anchors. This does not
exercise wireless communication or the complete distribution application.


The wireless cleanup routine also matches after normalizing its inferred BSS
pointer. Both versions call WirelessDriver_Shutdown, Heap_Free and
NetworkIcon_Destroy in that order. The called routines were not executed.


## Steven postgame battle

Both ROMs reached Steven's battle in Oreburgh and saved afterward from the
same prepared postgame fixture. Eight of ten decoded save categories matched.
The first move consumed nine PP in the build and eight in the reference.
Three variables differed, covering the daily level, last battle turn count
and resort visitor. All inspected block checksums were valid. Natural
unlock progression and complete battle equivalence remain unverified.

A second prepared Steven run with the default emulator clock produced
byte-identical cartridge saves and 5/5 matching sampled frames. All 10
decoded categories matched and both parties used eight PP. No seed injection
occurred. This result covers one battle and does not establish natural
unlock progression or equivalence for all battle outcomes.

## GTS level lookup

The Thumb interpreter compared both overlay 94 lookup routines against the
matching table entries for all 20,402 combinations of levels 0–100 and the
two menu modes. All matched. The 200 table bytes also match. Network
communication and rendering were not executed.

## GTS level selection

Both ROMs wrote the same two level bounds for all 23 selectable entries.
The inverse lookup returned the original index in every case. Adjacent bytes
were unchanged. Cancel and invalid-index assertion paths were not executed.

## Oreburgh Gate Mewtwo capture

Both ROMs captured level 70 Mewtwo using a prepared save and identical
scripted inputs. All six event checks passed per ROM and both saves have
valid checksums. Eight of ten decoded categories matched. Mewtwo's
personality and HP differ. Natural access and the no-invitation branch were
not tested.

The no-invitation Mewtwo branch also ran in both ROMs. Six save checks per
ROM passed and all six sampled frames matched. The visible dialogue and
retained portal were checked using the prepared fixture.

The standalone input audit now checks declared input contents for DS ROM and
patch signatures and resolves symbolic links. Two unchanged upstream
download data files are allowed by SHA-256. All 32,218 declared inputs passed.
This audit does not monitor undeclared file accesses inside build tools.

## Editable male player trainer graphics

The front sprite's NCGR, NCLR and NCER are generated from PNG, palette and
cell JSON. All three match their previous target bytes. The cell encoder
preserves the original out-of-block UCAT offset explicitly. The full ROM
build and make check passed, with unchanged ROM SHA-1
5634ae9a503dd593e70f9e4a2f0727975f522ecb.

## Route 202 mit gespeicherter Startposition

Beide ROMs erreichten aus vorbereiteten Spielständen das Ende desselben
19 Positionen langen Pfads. Das eine verglichene Schlussbild war bytegleich.
Es trat kein wilder Kampf auf. Der Wegplaner akzeptiert jetzt `--start X Z`.
Zwei Werkzeugtests bestanden. Die Spiel-ROM blieb unverändert.

## Fossilgeschenke in Eterna

Für 7/7 Fossilarten wurde die erste Geschenkroutine mit der
Fossilzuordnung abgeglichen. Der Bericht erfasst jetzt die Mengen und die
Entdecker-Kit-Bedingung des Museums. Sieben Werkzeugtests bestanden.
Die Prüfung belegt den Skriptinhalt, keinen natürlichen Spielverlauf.
Die Spiel-ROM blieb unverändert.

## Freundschaft beim Gehen

`verify_friendship_code.py BUILD REFERENZ LINKMAP` vergleicht die drei
Laufroutinen, ihre 17 Aufrufstellen, die Änderungstabelle und die drei
Zufallsroutinen. Die geprüften Instruktionen stimmen unter Berücksichtigung
der Adressverschiebungen überein. Zwei Werkzeugtests bestanden. Der
Zufallszustand des früheren Jubilife-Laufs ist unbekannt. Die Prüfung
beweist daher die konkrete Ursache der damaligen Differenz nicht.
Weitere aufgerufene Hilfsfunktionen werden dabei nicht ausgeführt.

## Fossilgeschenk im Emulator

Beide ROMs betraten das Haus über den Kartenübergang und erhielten das
Geschenk der Wissenschaftlerin. **7/7 Fossilarten (100 %)** wurden mit den
erwarteten Mengen gespeichert. Das Abschlussflag und die Prüfsummen stimmen.
**9/10 Speicherkategorien (90 %)** sind gleich. Drei Variablen für Tageszufall
und Resort-Besucher unterscheiden sich. Der Startstand wurde vor das Haus
in Eterna versetzt. Der natürliche Weg bis Eterna wurde hier nicht geprüft.

`replay_eterna_fossil_gift.py prepare QUELLE SPIELSTAND EINGABEN` erzeugt die
Testkopie aus einem Eterna-Stadt-Spielstand. Mit `verify TESTSTAND BUILD REFERENZ`
werden die gespeicherten Ergebnisse geprüft. Die Spiel-ROM blieb unverändert.
Eine Gesamtquote für die Spielgleichheit ist weiterhin nicht belegt.
## Sichere ROM-Prüfsumme (2026-12-16)

Der QEMU-Build erzeugte die eigenständige ROM mit SHA-1
`7e5e334475a1bacd8811ae4b6e21c664147639a0`. Die sichere Prüfsumme beträgt
`60eb`, in der Referenz `f8b8`. Beide Werte entsprechen der Berechnung für
den jeweiligen entschlüsselten Bereich mit unverändertem Verschlüsselungsanfang.
Der Header wurde neu geprüft. **31/31 Startprüfungen (100 %)**,
**23/23 Strukturprüfungen (100 %)** und **7/7 Werkzeugtests (100 %)** bestanden.
Zwischen gepackter und fertiger ROM änderten sich nur vier Headerbytes.
Die Prüfung belegt keine vollständige Spielgleichheit oder Hardwarekompatibilität.

Der fertige Build, die gepackte Zwischendatei und die Referenz liefen mit denselben Eingaben jeweils 16.000 Frames in melonDS DS 1.4.0. **5/5 Bildmesspunkte (100 %)** stimmten zwischen allen drei ROMs überein. Es gab keine RAM-Schreibzugriffe. Dies gilt für die ausgewählten Bilder der Einleitung.
