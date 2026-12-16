## Feldweg mit Flucht vor wilden Kämpfen (2026-12-16)

Der Emulator-Runner unterstützt nun `--field-path` zusammen mit
`--auto-escape-wild`. Während der Flucht bleibt der Feldpfad angehalten.
Der gezielte Lauf bestand den Feldweg und eine wilde Begegnung erfolgreich
**1/1 (100 %)**. Es gab keine RAM-Schreibzugriffe. Der Versuch bis Jubelstadt
scheiterte nach Trainerkämpfen trotz zwischenzeitlicher Heilung. Der vollständige
Weg bleibt offen. Die Spiel-ROM blieb unverändert. Eine globale Quote ist
nicht belegt.

## Route 202 im Referenzvergleich (2026-12-16)

Beide ROMs absolvierten vom selben Paket-Spielstand aus die Vorführung.
Je **6/6 Prüfungen (100 %)** bestanden. Position, Trainer, Optionen,
registrierter Gegenstand, PC und Pokémon-Identität samt Level und Attacken
stimmen überein. Das Training verwendete in der Referenz acht Pendelpaare
mit Tackle, im Build 25 mit Absorber. Der Build hatte zusätzlich zehn Tränke.
Drei Variablen und Flag 108 wichen ab. KP, Erfahrung und Freundschaft
unterschieden sich ebenfalls. Die Ursachen aller Abweichungen sind offen.
Es gab keine RAM-Schreibzugriffe. Der Weg vom Labor bis zum Paket wurde
für diesen Vergleich nicht in der Referenz wiederholt.

`compare_parcel_route202_saves.py BUILD_SAVE REFERENZ_SAVE` zeigt die
Unterschiede. Der Referenzlauf nutzt beim Replay `--training-steps 8
--training-frames 12000 --training-move-slot 0` und den passenden Feldzeiger.
Die ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## Fangvorführung nach Paket und Training (2026-12-16)

Der Build erreichte nach dem Paketgespräch Route 202. Training im Gras hob
Chelast auf Level 8 und lehrte es Laubklinge. Danach wurde die
Vorführung gewonnen und im Spiel gespeichert. **6/6 Prüfungen (100 %)**
bestätigen Karte, Paket, Pokédex, Routenzustand, 30 Pokébälle und Prüfsummen.
Es gab keine RAM-Schreibzugriffe. Der Ablauf wurde in einzelnen Etappen mit
`replay_parcel_route202.py` zusammengefasst. Die Referenz wurde für diesen
gesamten Weg noch nicht geprüft. Die Spiel-ROM blieb unverändert.
Eine globale Spielquote ist nicht belegt.

## Paket vom Labor aus erspielt (2026-12-16)

Der Build lief vom gespeicherten Laborabschnitt zurück nach Zweiblattdorf.
Das Gespräch mit der Mutter vergab das Paket. **5/5 Prüfungen (100 %)**
bestätigen Paketflag, Paket im Beutel, Pokédex, unveränderten Routenzustand und
gültige Prüfsummen. Es gab keine RAM-Schreibzugriffe. Der Ablauf wurde mit
`replay_sandgem_parcel.py` erneut erfolgreich ausgeführt. Er beginnt mit einem
Labor-Spielstand. Der Rückweg zu Route 202 und derselbe Ablauf in der Referenz
bleiben offen. Die Spiel-ROM blieb unverändert. Eine globale Quote ist unbelegt.

## Typenmultiplikator im kompilierten Kampfcode (2026-12-16)

**5.832/5.832 Kombinationen (100 %)** stimmen in beiden ROMs mit der
Berechnung aus der Referenztabelle überein. Geprüft wurden alle 18 Angriffs- und
beide Verteidigungstypen, einschließlich gleicher Verteidigungstypen.
Der Prüfer führt die Thumb-Routine aus und modelliert die Division durch zehn.
Andere Kampfregeln sind davon nicht erfasst. Die ROM blieb unverändert.
Eine globale Spielquote ist nicht belegt.

## Trainer-Grafikarchiv (2026-12-16)

**525/525 Mitglieder (100 %)** von `trfgra.narc` stimmen bytegenau mit der
Referenz überein. Ein neuer Prüfer meldet Abweichungen mit den generierten
Quellnamen. Drei Werkzeugtests bestanden. Es wurden keine weiteren Grafiken
geändert. Eine globale Spielquote ist nicht belegt.

## Native Build-Auswahl korrigiert (2026-12-16)

`--native` wählt jetzt die Metrowerks-Cross-Datei für Linux. Die Hilfe prüft
zuvor, ob der native Compiler ausführbar ist. In dieser Umgebung wurde die
Ausführung durch SIGSYS verhindert. Der QEMU-Build war zuvor mit
**14.018/14.018 Schritten (100 %)** erfolgreich. Die Spiel-ROM blieb unverändert.
Eine globale Spielquote ist nicht belegt.

## Build-Hilfe und frischer Build (2026-12-16)

Die Build-Hilfe richtet Meson mit lokalen oder installierten Werkzeugen ein.
**14.018/14.018 Buildschritte (100 %)** bestanden in einem neuen Verzeichnis.
Die ROM ist bytegleich zum bisherigen Build. Die Hilfe benötigt weiterhin
die installierten SDK- und Build-Abhängigkeiten. Eine globale Spielquote ist
nicht belegt.

## Sandgem ab dem ersten Rivalen-Spielstand (2026-12-16)

Build und Referenz liefen mit ihren zuvor erspielten Starter-Spielständen
je 42.810 Eingabeframes. Die Fluchthilfe bewältigte je fünf wilde Begegnungen.
**3/3 Bildmesspunkte (100 %)** stimmen exakt überein. Die Aufnahmen zeigen
See-Handlung, Spitznamen-Eingabe und anschließend den Bereich vor dem
Professor. Es gab keine RAM-Schreibzugriffe. Der Lauf speicherte keinen neuen
Spielstand. Vollständiger Fortschritt und der weitere Weg bleiben ungeprüft.

Eingaben erzeugt `make_sandgem_lab_inputs.py AUSGABE.json`. Der Runner nutzt
`--auto-escape-wild`, absolute Uhrzeit mit Jahr 2004 und deaktivierten
Thread-Renderer. Messpunkte liegen bei 18.000, 30.000 und 42.810 Frames.
Die Spiel-ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## PC-Einstellungen beim Spielstandwechsel (2026-12-16)

Der Spielstandvergleich erfasst jetzt auch das ausgewählte PC-Fach, alle 18
Fachnamen, Hintergrundbilder und die freigeschalteten Hintergründe.
Beim erneuten Vergleich der vorhandenen Wechselstände stimmen **10/10
Kategorien je Richtung (100 %)** überein. Beide Speicherblöcke sind gültig.
Die Stände sind vorbereitete Teststände. 13 Werkzeugtests bestanden.
Die Spiel-ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## Erfahrung und Level (2026-12-16)

Die kompilierte Levelberechnung wurde für **2.400/2.400 Grenzfälle (100 %)** mit
beiden ROMs ausgeführt. Alle acht Wachstumstabellen stimmen überein. Geprüft
wurden die Schwellen und ihre Nachbarwerte sowie die Grenzen des Zahlenbereichs.
Die beiden aufgerufenen Routinen stimmen nach Aufrufadressprüfung überein.
Ihre Ausführung wird im Test modelliert. Zwei Werkzeugtests bestanden.
Die Spiel-ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## Initialisierung nach Geschlecht und Wesen (2026-12-16)

**2/2 untersuchte Routinen (100 %)** haben jetzt sprechende Namen und Parameter.
Die Initialisierung berücksichtigt weiterhin den optionalen Icognito-Buchstaben.
Alle Aufrufer wurden angepasst. Der ROM-Neubau gelang mit unverändertem
SHA-1 `5634ae9a503dd593e70f9e4a2f0727975f522ecb`. Die Änderung betrifft die
Wartbarkeit des Quellcodes. Eine globale Spielquote ist nicht belegt.

## Verschobene Thumb-Aufrufe in Overlays (2026-12-16)

Der Overlay-Prüfer vergleicht bei verschobenen Thumb-Aufrufen nun auch die
vollständigen benannten ARM9-Zielroutinen und ihre verschobenen Aufrufe.
**2 zusätzliche Zielpaare** sind so belegt, insgesamt 58 statt 56.
Die Zahl direkt zugeordneter Overlay-Funktionen bleibt bei 761/924.
Drei Werkzeugtests bestanden. Die Spiel-ROM blieb unverändert. Eine globale
Spielquote ist weiterhin nicht belegt.

## Kraftreserve in der KI-Schadensberechnung (2026-12-16)

Der Kraftreserve-Zweig von `TrainerAI_CalcDamage` liefert in beiden ROMs
für **4.096/4.096 Fälle (100 %)** die erwartete Stärke und den erwarteten Typ.
Geprüft sind alle Kombinationen der unteren zwei Bits der sechs IVs.
Der Prüfer führt den kompilierten Zweig aus und modelliert IV-Zugriffe und
Division. Die anschließende Schadensbewertung bleibt ungeprüft.
Die Spiel-ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## Kraftreserve in der Trainer-KI (2026-12-16)

Der Kraftreserve-Pfad von `TrainerAI_MoveType` stimmt in beiden ROMs für
**16.384/16.384 Fälle (100 %)** mit dem erwarteten Typ überein. Alle unteren
zwei IV-Bits und vier Angreiferplätze wurden kombiniert. Der Prüfer führt den
kompilierten Einstieg samt Verzweigung aus und modelliert die Division.
Die übrige KI und ihre Schadensbewertung bleiben außerhalb dieses Tests.
Vier Werkzeugtests bestanden. Die Spiel-ROM blieb unverändert.

## Kraftreserve im Kampf (2026-12-16)

Die kompilierte Kampfroutine beider ROMs stimmt für **16.384/16.384 Fälle
(100 %)** mit der erwarteten Berechnung überein. Geprüft wurden alle unteren
zwei IV-Bits und alle vier Angreiferpositionen. Die übrigen Kampfmon-Daten
wurden im Modell so gesetzt, dass ein falscher Angreifer auffällt.
Skriptiterator und Division sind modelliert. Zwei Werkzeugtests bestanden.
Die ROM blieb unverändert. Trainer-KI und vollständiger Kampf bleiben offen.

## Kraftreserve im Feld (2026-12-16)

Die kompilierte Feldroutine wurde aus beiden ROMs mit allen 4.096 Kombinationen
der unteren zwei Bits der sechs IVs ausgeführt. Mit vier Kombinationen der
optionalen Ausgaben stimmen **16.384/16.384 Fälle (100 %)** mit der erwarteten
Berechnung überein. IV-Leseaufrufe und Division sind im Prüfer modelliert.
Zwei Werkzeugtests bestanden. Die Kampf- und KI-Routinen wurden dabei nicht
ausgeführt. Die Spiel-ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## Lesbare Kartenskripte (2026-12-16)

In Vollmondinsel-Wald, Pastoria-Beobachtungstor und Route-209-Tor wurden
numerische Befehle und Bewegungen durch vorhandene Skriptmakros ersetzt.
Kurze Bewegungsabschlüsse behalten ihre ursprüngliche Länge.
**3/3 geprüfte Skriptmitglieder (100 %)** stimmen bytegenau mit der Referenz
überein. Der Vollbuild gelang und hat weiterhin SHA-1
`5634ae9a503dd593e70f9e4a2f0727975f522ecb`. Die Änderung verbessert die
Bearbeitbarkeit. Eine globale Spielquote ist nicht belegt.

## Kontrolllauf der Schleiede-Szene (2026-12-16)

Bei identischer Referenz-ROM, Eingabe und Speicherdatei waren **2/4**
Bildstichproben exakt gleich. Die beiden übrigen Stichproben wichen im oberen
rechten Bildbereich um 931 beziehungsweise 691 Pixel ab. Dies zeigt eine
Bildvariation innerhalb der Referenzläufe. Die Ursache bleibt offen.
Die Spiel-ROM ist unverändert. Eine globale Spielquote ist nicht belegt.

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

Die Neuprüfung vergleicht den Build, die saubere US-Rev.-0-ROM und die Renegade-Referenz. 117 Overlays sind zwischen sauberer ROM und Ziel unverändert. Drei davon, 61, 66 und 97, sind im Build 96, 32 beziehungsweise 1.280 Bytes kürzer. Der direkte Vergleich bestätigt, dass auch Overlay 97 der Renegade-Referenz bytegleich mit sauberem Platinum ist. Diese Größenabweichung liegt daher bereits im Platinum-Decomp-Build und belegt keinen fehlenden Renegade-Patch.

Für die 114 gleich langen Overlay-Dateien wurden 167.052 Bytes Thumb-Aufrufe mit identischen absoluten Zielen und 51.832 Bytes mögliche interne Zeigerverschiebungen gefunden. 34.564 Bytes Aufrufmuster sowie 10.892 weitere Bytes bleiben ungeklärt. Diese Musteranalyse ist eine Diagnose über gemischte Code- und Datenbereiche. Sie ersetzt keinen Funktionsvergleich. GBA-Save-Migration und die übrigen Funktionen der drei Overlays brauchen gezielte Prüfung.

Die GBA-Migration wurde durch diesen Größenvergleich nicht semantisch geprüft. Die Spiel-ROM blieb unverändert. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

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

Der erneute Voll-ROM-Abgleich ordnet alle 16 abweichenden benannten Pfade NARC-Archiven zu. Von 214 gemeinsamen Archiven sind 198 byteidentisch. Bei den übrigen 16 findet der Membervergleich **0 abweichende gültige Zielmember**. Containeraufbau, Padding und ungültige Zieleinträge können abweichen. Die 32 ungültigen Zieleinträge bleiben ausgeschlossen. Beide ROM-Header haben Revision 1. ARM9 und Overlay-Verhalten sind weiterhin nicht vollständig gleichgeprüft.

Vollbuild erfolgreich, SHA-1 `e05812fceb2aa57a10454cbd7670fc2158b7f67e`. **6.492/6.492 (100 %)** vergleichbare geänderte NARC-Member und **215/215 (100 %)** geänderte Script-Member sind byteidentisch. **58/58 (100 %)** ausgewählte Engine-Prüfungen bestehen. 32 ungültige Zielmember sind ausgeschlossen. ARM9 und Overlays weichen weiterhin ab. Eine Gesamtquote ist nicht belegt.

## Historischer Zwischenstand vor dem erfolgreichen Vollbuild (2026-12-15)

Floaroma verwendet jetzt den Zieldoppelkampf gegen beide Grunts. Lake-Verity-Eventmember 312 und die Trainerdatensätze für Mars sowie vier Grunts sind byteidentisch. Im Scriptmember stimmen die ersten drei Entry-Offsets; spätere Szenenblöcke sind noch offen. Script-Archiv-Build gelingt, der Vollbuild ist durch SIGSYS beim gebündelten CodeWarrior-Compiler blockiert.

- Letzter erfolgreicher Vollbuild vor dem aktuellen Source-Stand: SHA-1 `6e9669d5e0d5b13b85d46feae40a1431c70597d7`. Der Script-Archiv-Build gelingt; der aktuelle Vollbuild bricht ab, weil `mwccarm` mit `Bad system call` (SIGSYS) beendet wird.
- Geänderte Script-Member byteidentisch: **175/215 (81,40 %)**. Vergleichbare geänderte NARC-Member byteidentisch: **6.452/6.492 (99,38 %)**. Das sind Payload-Bytequoten, keine Gesamtumsetzungsquote.
- Noch 40 geänderte Script-Member sind byteverschieden. Floaroma-Wiesen-Member 277 ist 1.456 statt 1.424 Byte lang und weicht an 75 Bytes ab; alle neun Entry-Offsets stimmen. Bewegungsdaten und ein angehängter Scriptbereich weichen noch ab. Zusätzlich 32 ungültige/nicht verfügbare Zielmember ausgeschlossen.
- Der letzte erfolgreiche ROM-Vergleich (vor dem aktuellen Floaroma-Source-Stand) zeigte 20 abweichende benannte Pfade und 304 FAT-Einträge; ARM7 war identisch, ARM9 und Overlays wichen ab; Ziel Rev 1, Build Rev 0. Ein aktueller Voll-ROM-Vergleich ist wegen des Compiler-SIGSYS noch offen. Laufzeit-, Hardware- und Save-Tests sind ebenfalls offen.
- Honigbaumprüfung: 20/20. Audits: `.toolchain/tmp/script-audit-floaroma-grassmaster.json`, `.toolchain/tmp/narc-coverage-floaroma-grassmaster.json`, `.toolchain/tmp/current-vs-renegade-floaroma-grassmaster.json`.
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

## Victory Road 1F Raum 2: Marley-Ereignis bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 270 stimmt **1.108/1.108 Byte** mit dem Ziel überein; alle vier Entry-Offsets `[31, 132, 257, 18]` stimmen. Enthalten sind Marleys Erstkampf, Partnerbeitritt, Leave-/Return-Szenen, Positionsbewegungen und Kampfpfade.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `738a7f8e88faeea0766462eef2eef7b0c6f78cf5`. Vergleichbare geänderte NARC-Member: **6.436/6.492 (99,14 %)**; geänderte Script-Member: **159/215 (73,95 %)**. Das sind Byteidentitätswerte für NARC-Member, keine Gesamtfortschrittsquote oder ROM-Gleichheit.
- ROM-Vergleich weiterhin 20 geänderte benannte Pfade und 304 FAT-Einträge; ARM7 stimmt, ARM9 und Overlays weichen ab; Ziel ist US Rev 1, Build US Rev 0. Emulator- und Speicherstandtests sind offen.
- Audits: `.toolchain/tmp/script-diagnostics-after-victory-road-layout-v5.json`, `.toolchain/tmp/narc-coverage-after-victory-road-exact.json` und `.toolchain/tmp/current-vs-renegade-after-victory-road-exact.json`.


## Oreburgh City South House: Steven, Beldum und Legendär-Quests bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 70 stimmt **936/936 Byte** mit dem Ziel überein. Abgebildet sind Beldum-Geschenk und Nickname-Pfad, Menüs und Dialoge, Magma-Stein/Soul-Dew-Quest, Latias/Latios- und Regis-Prüfungen sowie Kampfangebot und Bewegungsdaten.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `bd3a248f7b0738c5cb1aa5b5214b9ec114c07904`. Vergleichbare geänderte NARC-Member: **6.435/6.492 (99,12 %)**; geänderte Script-Member: **158/215 (73,49 %)**. Das sind Byteidentitätswerte für NARC-Member, keine Gesamtfortschrittsquote oder ROM-Gleichheit.
- ROM-Vergleich weiterhin 20 geänderte benannte Pfade und 304 FAT-Einträge; ARM7 stimmt, ARM9 und Overlays weichen ab; Ziel ist US Rev 1, Build US Rev 0. Emulator- und Speicherstandtests sind offen.
- Audits: `.toolchain/tmp/script-diagnostics-after-oreburgh-city-south-house.json`, `.toolchain/tmp/narc-coverage-after-oreburgh-city-south-house.json` und `.toolchain/tmp/current-vs-renegade-after-oreburgh-city-south-house.json`.

## Wayward Cave 1F: Mira- und Gabite-Ereignisse bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 318 stimmt **960/960 Byte** mit dem Ziel überein; alle acht Entry-Offsets `[34, 51, 155, 157, 267, 341, 404, 475]` stimmen. Enthalten sind Miras Trainerkampf und Gefährtenpfade, beide Gabite-Trigger, die Trennung am Höhlenausgang, die Crimson-Ribbon-Szene und die TM85-Belohnung.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `2281047b4f16c10ce866fba8e93d91246feb9920`. Vergleichbare geänderte NARC-Member: **6.434/6.492 (99,11 %)**; geänderte Script-Member: **157/215 (73,02 %)**. Das sind Byteidentitätswerte für NARC-Member, keine Gesamtfortschrittsquote oder ROM-Gleichheit.
- Zielvergleich weiterhin 20 geänderte benannte Pfade und 304 FAT-Einträge; ARM7 stimmt, ARM9 und Overlays weichen ab; Ziel ist US Rev 1, Build US Rev 0. Emulator- und Speicherstandtests sind offen.
- Audits: `.toolchain/tmp/script-diagnostics-after-wayward-cave-script.json`, `.toolchain/tmp/narc-coverage-after-wayward.json` und `.toolchain/tmp/current-vs-renegade-after-wayward.json`.

## Foreign Building: Arceus-Schrein und Type-Master-Dialoge bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 122 stimmt jetzt **868/868 Byte** mit dem Ziel überein. Rekonstruiert sind die Flag-Zweige der alten Frau, die Prüfung aller 16 Platten, die Nationaldex-/Azure-Flöte-Pfade, der Bewegungsablauf sowie die übrigen NPC- und TM-Geschenk-Dialoge.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `9914f2b717ad45daf75c11378ec358b836f3f64b`. Vergleichbare geänderte NARC-Member: **6.433/6.492 (99,09 %)**; geänderte Script-Member: **156/215 (72,56 %)**. Das sind Byteidentitätswerte für NARC-Member, keine Gesamtfortschrittsquote oder ROM-Gleichheit.
- Zielvergleich weiterhin 20 geänderte benannte Pfade und 304 FAT-Einträge; ARM7 stimmt, ARM9 und Overlays weichen ab; Ziel ist US Rev 1, Build US Rev 0. Emulator- und Speicherstandtests sind offen.
- Audits: `.toolchain/tmp/script-diagnostics-after-foreign-building.json`, `.toolchain/tmp/narc-coverage-after-foreign-building.json` und `.toolchain/tmp/current-vs-renegade-after-foreign-building.json`.

## Eterna City South House: Oak-Menüs und Legendär-Quests bytegenau rekonstruiert (2026-12-14)

- Das native Skript entspricht nun dem Zielablauf: vier ScriptEntry-Punkte, Oak’s Letter, die Menüpfade, beide Dreiergruppen legendärer Pokémon, die Einmalbelohnungen und Oak’s Bewegung. Script-NARC-Member 90 stimmt **676/676 Byte** überein; Entry-Offsets `[18, 59, 61, 63]` stimmen.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `7855dc901b919ae99b182ea9fffe535e42f8f681`. Vergleichbare geänderte NARC-Member: **6.432/6.492 (99,08 %)**; geänderte Script-Member: **155/215 (72,09 %)**. Das sind Byteidentitätswerte für NARC-Member, keine Gesamtfortschrittsquote oder ROM-Gleichheit.
- Zielvergleich weiterhin 20 geänderte benannte Pfade und 304 FAT-Einträge; ARM7 stimmt, ARM9 und Overlays weichen ab; Ziel ist US Rev 1, Build US Rev 0. Emulator- und Speicherstandtests sind offen.
- Audits: `.toolchain/tmp/script-diagnostics-after-eterna-final.json`, `.toolchain/tmp/narc-coverage-after-eterna.json` und `.toolchain/tmp/target-vs-current-fullrom-after-eterna.json`.

## Oreburgh Mine B2F: Roark-Rock-Smash-Quiz bytegenau rekonstruiert (2026-12-14)

- Das vollständige Ereignis stimmt jetzt mit dem Ziel überein: Machop-Rufe und Text, Roarks Reaktion auf Rock Smash, Wartepfad, Evolutionsstein-Menü, Zufallsauswahl, Geschenk und Abgang. Die Zufallsauswahl und die X-Menüausrichtung folgen den Referenzbefehlen.
- Script-NARC-Member 215 stimmt **800/800 Byte** überein, einschließlich Entry-Offsets `[22, 67, 98, 129, 160]`.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `433f2c47a1a56af71fe301e369144abe7506435d`. Vergleichbare geänderte NARC-Member: **6.431/6.492 (99,06 %)**; geänderte Script-Member: **154/215 (71,63 %)**. Das sind ausschließlich Byteidentitätswerte für NARC-Member, keine Gesamtfortschrittsquote und keine bytegenaue ROM.
- Zielvergleich bleibt bei 20 geänderten benannten Pfaden und 304 FAT-Einträgen; ARM7 stimmt, ARM9 und Overlays weichen ab; Ziel ist US Rev 1, Build US Rev 0. Emulator- und Speicherstandtests sind offen.
- Audits: `.toolchain/tmp/script-diagnostics-after-oreburgh-quiz-v3.json`, `.toolchain/tmp/narc-coverage-after-oreburgh-quiz-v3.json` und `.toolchain/tmp/target-vs-current-fullrom-after-oreburgh-quiz-final.json`.

## Route 208 Gate: Aaron-Begegnung ergänzt

- Aarons fünf positionsabhängige Ankunfts- und Abgangswege, die Einblendung per `AddObject`, die Namenspufferung am Szenenanfang und die Wiederherstellung des Teams nach einer Niederlage sind jetzt am Referenzscript ausgerichtet. Trainerkampf, TM81-Belohnung und Triggerflags bleiben enthalten.
- Vollständiger Build der US-Rev.-0-ROM erfolgreich; SHA-1: `4df47eccee4b4060a6063e4f156dddc8918dfb64`. Script-Member 111 ist noch nicht bytegenau (**768 Byte erzeugt, 903 Byte weichen vom Ziel ab**); die Einstiegsoffsets `[18, 37, 56, 87]` stimmen. Laufzeit- und Speicherstandtests sind offen.
- Aktuelle Messung: **6.430/6.492 vergleichbare geänderte NARC-Member (99,04 %)** und **153/215 geänderte Script-Member (71,16 %)**. Das sind Byteidentitätswerte für Archiv-Member, keine Gesamtquote für die Umsetzung und keine bytegenaue ROM.
- Frische Audits: `.toolchain/tmp/script-diagnostics-after-route208-aaron-command-align.json`, `.toolchain/tmp/narc-coverage-after-route208-aaron-command-align.json` und `.toolchain/tmp/target-vs-current-fullrom-after-route208-aaron-command-align.json`.

## Route 203: Mew/Shroomish-Szene und Rivalen-Geschenk bytegenau rekonstruiert

- Route-203-Script um die Zielabläufe erweitert: auf beide Shroomish-Rufe warten, hungrigen Dialog vor der Oranbeeren-Prüfung anzeigen, richtungsabhängige Shroomish-Bewegung, Spielerbewegungen und Fade-Sequenzen beim Mew-Auftritt sowie das Entfernen und Wiedereinblenden der Objekte.
- Nach dem Rivalenkampf werden der Ziel-Dialog und der EP-Teiler (ITEM_EXP_SHARE) vergeben. Die Abgangsbewegung bei Spieler-Z=757 ist auf den Zielpfad korrigiert.
- Script-NARC-Member 429 stimmt jetzt vollständig: **1.036/1.036 Byte**, alle Entry-Offsets `[30, 49, 72, 95, 116, 137, 213]` stimmen. Laufzeitverhalten ist noch nicht im Emulator geprüft.
- Archiv-Byteidentität bleibt **6.430/6.492 vergleichbare geänderte NARC-Member (99,04 %)** und **153/215 geänderte Script-Member (71,16 %)**. Diese Werte sind keine Fertigstellungsquote des Spiels und keine Whole-ROM-Identität.
- Script-NARC-Build erfolgreich. Audits: `.toolchain/tmp/script-diagnostics-after-route203-exact.json` und `.toolchain/tmp/narc-coverage-after-route203-exact.json`. Ein aktueller vollständiger ROM-Build ist nicht bestätigt.

## Route 212 Süd: Crasher-Wake-Szene bytegenau rekonstruiert

- Script-NARC-Member 457 stimmt vollständig: **828/828 Byte**, alle zehn Entry-Offsets `[113, 132, 151, 170, 193, 237, 42, 216, 256, 370]` entsprechen dem Ziel.
- Die Rekonstruktion umfasst Wakes Hinweis, die vier positionsabhängigen Bewegungen, Dialog und Abgang sowie Honey-Tree-Entscheidung und Cleanup.
- Audits: `.toolchain/tmp/script-diagnostics-after-route212-exact.json`, `.toolchain/tmp/narc-coverage-after-route212-exact.json`.

## Pastoria Great Marsh: Safari-Ereignis bytegenau rekonstruiert

- Member 129 des Script-NARC stimmt vollständig: **898/898 Byte**, mit den Ziel-Entry-Offets `[32, 34, 106, 143, 182, 225, 30]`. Enthalten sind beide Formrücksetzungs-Pfade, PC-Box-Prüfung, Matchup-Checker-Vergabe und die originalen Bewegungsdaten.
- Aktuelle Byteidentität: **6.427/6.492 vergleichbare geänderte NARC-Member (99,00 %)** und **150/215 geänderte Script-Member (69,77 %)**. Das sind vollständige Member-Treffer, keine Gesamtquote für die Umsetzung oder ROM-Gleichheit.
- Script-NARC-Build und Member-Audits erfolgreich. Vollständiger ROM-Build weiter wegen fehlender 32-Bit-libc für `mwccarm` blockiert.
- Audits: `.toolchain/tmp/script-diagnostics-after-pastoria-safari-exact.json`, `.toolchain/tmp/narc-coverage-after-pastoria-safari-exact.json`.

## Stark Mountain Raum 1: Red Chain und Groudon bytegenau rekonstruiert

- Das dritte Script-Ereignis prüft die Red Chain und startet Groudon auf Level 70. Fang-, Flucht-, fehlender-Item- und Blackout-Pfade sowie Bewegungsdaten stimmen mit dem Ziel überein.
- Script-NARC-Member 284 ist jetzt **808/808 Byte identisch**, mit Entry-Offets `[14, 24, 342]`.
- Gemessene Byteidentität: **6.426/6.492 vergleichbare geänderte NARC-Member (98,98 %)** und **149/215 geänderte Script-Member (69,30 %)**. Das sind Trefferquoten vollständiger Archiv-Member, keine Gesamtquote für die Umsetzung und keine bytegenaue Gesamt-ROM.
- Script-NARC-Build und beide Member-Audits erfolgreich. Vollständiger ROM-Build bleibt wegen fehlender 32-Bit-libc für `mwccarm` blockiert.
- Audits: `.toolchain/tmp/script-diagnostics-after-stark-mountain-room1-exact.json`, `.toolchain/tmp/narc-coverage-after-stark-mountain-room1-exact.json`.

## Pastoria Great Marsh: Safari-Abbruch und Pokétch-Belohnung rekonstruiert, Byteabgleich läuft

- Im 1F-Script sind jetzt die Formrücksetzung beider Safari-Endpfade, ein eigener Kaufpfad bei freiem Platz im PC und die Zielparameter für den Matchup Checker ergänzt. Alle sieben Entry-Offets stimmen mit dem Ziel überein.
- Das Script-NARC-Member 129 ist noch **nicht** bytegenau: **940 statt 898 Byte**, **209 Byte-Differenzen**. Gesamtwerte: **6.425/6.492 vergleichbare geänderte NARC-Member (98,97 %)** sowie **148/215 Script-Member (68,84 %)**. Die Quote zählt Member erst bei vollständiger Übereinstimmung; sie ist weder Gesamtfortschritt noch ROM-Gleichheit.
- Script-NARC-Build erfolgreich. Audits: `.toolchain/tmp/script-diagnostics-after-pastoria-safari-wip.json`, `.toolchain/tmp/narc-coverage-after-pastoria-safari-wip.json`. Vollständiger ROM-Build weiter wegen fehlender 32-Bit-libc für `mwccarm` blockiert.

## Route 209 Gate nach Herzhofen: Rivalen- und Maid-Szene bytegenau rekonstruiert

- Script-NARC-Member 112 stimmt exakt mit dem Ziel überein: **804/804 Byte**, Entry-Offets `[14, 33, 179]`. Enthalten sind die positionsabhängige Rivalen-Herausforderung mit Starter-Teamzweigen, die Maid-Zwischenszene und die verschiedenen Abgangspfade samt gesetzten Routenflags.
- Gemessene Byteidentität: **6.425/6.492 vergleichbare geänderte NARC-Member (98,97 %)** sowie **148/215 geänderte Script-Member (68,84 %)**. Das sind Archiv-Payload-Vergleiche, keine Gesamtquote für die Umsetzung und keine bytegenaue Gesamt-ROM.
- Script-NARC-Build und Member-Audit erfolgreich. Die Werte kombinieren das neu gebaute Script-NARC mit den übrigen Dateien aus der letzten erfolgreichen ROM-Extraktion. Der vollständige ROM-Build ist weiterhin durch die fehlende 32-Bit-libc für `mwccarm` blockiert; Emulator- und Speicherstandtests sind offen.
- Audits: `.toolchain/tmp/script-diagnostics-after-route209-gate-exact.json`, `.toolchain/tmp/narc-coverage-after-route209-gate-exact.json`.

## Fullmoon Island Forest: Cresselia, Lunar Wing, Latias und Latios bytegenau rekonstruiert

- Script-NARC-Member 282 ist exakt: **712/712 Byte**, Entry-Offets `[14, 16, 153]`. Der Cresselia-Kampf auf Level 68, Fang-/Fluchtpfade, Lunar-Wing-Vergabe und Freischaltung des Soul-Dew-Felsens sowie die Latias-/Latios-Begegnungen entsprechen jetzt dem Zielscript. Beide Roaming-Kämpfe, Spawnbewegungen und Rücksetzpfade sind enthalten.
- Byteidentität: **6.424/6.492 vergleichbare geänderte NARC-Member (98,95 %)** und **147/215 Script-Member (68,37 %)**. Diese Werte messen nur die betreffenden Archiv-Payloads, nicht den Gesamtfortschritt oder ROM-Gleichheit.
- Script-NARC-Build und Member-Audit erfolgreich. Ein neuer vollständiger ROM-Build bleibt durch die fehlende 32-Bit-libc für `mwccarm` blockiert. Die letzte vollständige ROM-Prüfsumme `fbe15f6c13ab2d28e5f724d5ece5dae963264438` ist älter und enthält diese Änderung nicht. Emulator- und Speicherstandtests sind offen.
- Audits: `.toolchain/tmp/script-diagnostics-after-fullmoon-island-exact.json`, `.toolchain/tmp/narc-coverage-after-fullmoon-island-exact.json`.

## Eterna-Galaktik-Gebäude 4F bytegenau rekonstruiert

- Script-NARC-Member 82 entspricht dem Ziel exakt: **678/678 Byte**, alle sieben Einstiegsoffsets `[30, 34, 167, 198, 229, 259, 276]` stimmen. Enthalten sind Jupiter samt Richtungsbewegungen und Verlassensablauf, die Clefairy-/Buneary-Dialoge, der gerettete Pokéfan und das Porygon-Geschenk mit Ablehnung, vollem Team und Spitznamenpfad.
- Die gemessene Byteidentität liegt jetzt bei **6.423/6.492 vergleichbaren geänderten NARC-Membern (98,94 %)** und **146/215 Script-Membern (67,91 %)**. Die Zähler messen Member-Byteidentität, keine Gesamtquote für die Umsetzung oder die ROM.
- Script-NARC-Build erfolgreich. Ein aktueller vollständiger ROM-Build ist wegen der fehlenden 32-Bit-libc für `mwccarm` weiterhin blockiert. Die letzte vollständige ROM-Prüfsumme `fbe15f6c13ab2d28e5f724d5ece5dae963264438` ist älter und enthält diese Quellenänderung nicht. Emulator- und Speicherstandtests sind offen.
- Audits: `.toolchain/tmp/script-diagnostics-after-eterna-galactic-4f-exact.json`, `.toolchain/tmp/narc-coverage-after-eterna-galactic-4f-exact.json`.

## Iron Island exterior: Riley und Stahlmeister bytegenau rekonstruiert

- Script-NARC-Member 324 stimmt vollständig mit dem Ziel überein: **756/756 Byte**; alle vier Einstiegsoffsets `[18, 24, 173, 280]` stimmen. Die Quelle erhält die zwei nicht referenzierten Scriptkopien, die Schiffs-Hilfsroutinen, Rileys Kampf-/Heilungsablauf und die Stahlmeister-Prüfung samt Ziel-Flag `0x08E6` und Plate-Belohnung.
- Nach dieser Änderung sind **6.422/6.492 vergleichbare geänderte NARC-Member (98,92 %)** und **145/215 geänderte Script-Member (67,44 %)** byteidentisch. Das sind eng abgegrenzte Archiv-Bytequoten, keine Gesamtfortschritts- oder Whole-ROM-Identitätsquote.
- Das Script-NARC wurde neu gebaut. Der vollständige ROM-Build ist weiterhin durch die fehlende 32-Bit-libc für `mwccarm` blockiert. Die letzte vollständige ROM-Prüfsumme bleibt `fbe15f6c13ab2d28e5f724d5ece5dae963264438`; sie enthält diese aktuelle Änderung nicht. Laufzeit- und Speicherstandtests sind offen.
- Audits: `.toolchain/tmp/script-diagnostics-after-iron-island-exact.json`, `.toolchain/tmp/narc-coverage-after-iron-island-exact.json`.

## Floaroma Town: Item-Fanatiker-Script bytegenau rekonstruiert

- Script-NARC-Member 1074 stimmt jetzt vollständig mit dem Ziel überein: **568/568 Byte**; alle drei Einstiegsoffsets `[14, 48, 67]` stimmen. Der Item-Fanatiker nutzt den Ziel-Flag `0x08BB`, prüft die unterstützten Pokémon, vergibt die korrekten Items und verwendet die Ziel-Flags `0x08BC–0x08C1` für Wiederholungen. Die dritte, im Eventobjekt nicht referenzierte ScriptEntry bleibt erhalten.
- Die gemessene Byteidentität liegt jetzt bei **6.421/6.492 vergleichbaren geänderten NARC-Membern (98,91 %)** und **144/215 Script-Membern (66,98 %)**. Das sind Archiv-Bytevergleiche, keine Gesamtfortschrittsquote für Renegade Platinum.
- Das Script-NARC wurde neu gebaut und geprüft. Ein neuer vollständiger ROM-Build ist weiterhin durch die fehlende 32-Bit-libc für `mwccarm` blockiert; daher bleibt die letzte vollständige ROM-Prüfsumme `fbe15f6c13ab2d28e5f724d5ece5dae963264438`.
- Audits: `.toolchain/tmp/script-diagnostics-after-floaroma-item-fanatic-reconstruction-v2.json`, `.toolchain/tmp/narc-coverage-after-floaroma-item-fanatic-reconstruction.json`.

## Route 209 Lost Tower 5F: Script-Member bytegenau rekonstruiert

- Member 446 stimmt nun vollständig mit dem Ziel überein: **596/596 Byte**, alle drei Einstiegsoffsets `[14, 33, 322]`. Die native Quelle bildet auch die im Ziel vorhandene, nicht in der Einstiegstabelle gelistete Ho-Oh-Scriptkopie und die gemeinsam genutzten Wiederholungs-/Fehlerpfade nach.
- Nach dieser Änderung sind **6.420/6.492 vergleichbare geänderte NARC-Member bytegleich (98,89 %)**; im geänderten Script-Archiv **143/215 (66,51 %)**. Das sind gezählte Byte-Identitäten in den betreffenden Archiven, keine Gesamtfortschrittsquote für Renegade Platinum.
- Das Script-NARC wurde neu gebaut und geprüft. Der vollständige ROM-Build stoppte an `mwccarm` (Exitcode 287); der 32-Bit-Compiler kann in diesem Container seine fehlende 32-Bit-libc nicht laden. Deshalb gibt es für diese Änderung noch keine neue ROM-Prüfsumme oder Whole-ROM-Auswertung. Letzter erfolgreicher ROM-Build: `fbe15f6c13ab2d28e5f724d5ece5dae963264438`.
- Audits: `.toolchain/tmp/script-diagnostics-after-route209-layout-reconstruction.json`, `.toolchain/tmp/narc-coverage-after-route209-layout-reconstruction.json`.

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

## Latest exact batch: Solaceon Ruins Room 7 Jirachi event

- Reconstructed the sign activation and Jigglypuff cutscene, Jirachi reveal and level-40 encounter, target flag changes, capture removal, escape/no-op path, sleeping/decline/loss handlers, and target script handler ordering.
- Script NARC member 264 now matches all **608/608 bytes** and its entry offsets `[14, 32, 177]` match. The script archive has **141/215 (65.58%)** changed members exact.
- The US Rev 0 ROM target built successfully with `PATH="$PWD/.toolchain/bin:$PATH" ninja -C build pokeplatinum.us.nds`; SHA-1: `4a6824a0babd6d03541d922c1b1e7da2cc235a61`. Fresh changed-NARC identity is **6,418/6,492 (98.86%)**, with 74 mismatches and 32 unavailable target entries excluded. This is byte identity among comparable changed NARC members, not overall implementation completion.
- Whole-ROM comparison still reports 20 changed named paths and 304 FAT entries; target is US Rev 1 while the build is US Rev 0, ARM9 and overlays differ, and ARM7 matches. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-solaceon-flag-match.json`, `.toolchain/tmp/narc-coverage-after-solaceon-flag-match.json`, `.toolchain/tmp/target-vs-current-fullrom-after-exact-solaceon.json`.

## Latest game-content batch: Solaceon Ruins Jirachi flow alignment

- Fixed the duplicate Jirachi sleeping handler, supplied the target's no-op hint path, used target activation flag `0x08D9`, routed an already activated Jirachi directly to the encounter, and aligned the declined-dialog cleanup.
- The script archive builds successfully. Target member 264 is 592 bytes vs. 608 target bytes, with 168 differing bytes; all three entry pointers now match (`[14, 32, 177]`).
- Changed-NARC identity remains **6,417/6,492 (98.84%)**; changed script archive identity remains **140/215 (65.12%)**. These are byte-identity measures for comparable NARC members, not overall implementation completion. Member 264 still differs, so this batch did not increase the aggregate match count.
- A full ROM build was attempted but is blocked because the configured compiler invocation uses GNU GCC with Nintendo CodeWarrior flags (`-wrap:sdk`, `-proc`, `-sym`, `-fp`), which GCC rejects. The existing full ROM remains SHA-1 `7ebaa977be68bedf8c9b10a85369f778ea59d154`; it predates the current script source. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-solaceon-flow.json` and `.toolchain/tmp/narc-coverage-after-solaceon-flow.json`.

## Latest game-content batch: Solaceon Ruins Jirachi activation

- Restored the sign's three-condition gate for flags `0x08DA`–`0x08DC`, the reveal sequence that clears the hidden-object flag and adds Jirachi, and the post-capture `0x08DE` completion flag. The Jirachi event remains incomplete against target member 264 (**424/608 bytes**); the changed script archive is still 140/215 (**65.12%**).
- Full US Rev 0 build succeeded; SHA-1: `7ebaa977be68bedf8c9b10a85369f778ea59d154`. Fresh changed-NARC identity remains **6,417/6,492 (98.84%)**, with 75 valid mismatches and 32 unavailable target entries excluded.
- These percentages measure only byte identity among comparable changed NARC payloads; they are not overall game implementation progress or whole-ROM identity. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-solaceon-jirachi-reveal.json`, `.toolchain/tmp/script-diagnostics-after-solaceon-jirachi-reveal.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-solaceon-jirachi-reveal.json`.

## Latest game-content batch: Route 218 gate event alignment

- Corrected the Route 218 gate event's policeman script ID to match the Renegade map event. Zone-event member 376 now matches **88/88 bytes**; script member 476 remains exact at **708/708 bytes**. The changed script archive is **140/215 (65.12%)**.
- Full US Rev 0 build succeeded; SHA-1: `0b66f3582f4c1b4127ed8601801ae3b718f99833`. Fresh changed-NARC identity is **6,417/6,492 (98.84%)**, with 75 valid mismatches and 32 unavailable target entries excluded.
- This percentage measures only byte identity among comparable changed NARC payloads; it is not overall game implementation progress or whole-ROM identity. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-route218-event-exact.json`, `.toolchain/tmp/script-diagnostics-after-route218-event-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-route218-event-exact.json`.

## Latest game-content batch: Old Chateau Dining Area ghosts

- Restored the Old Man transition/departure and the Ghost Maid and two Ghost Old Men dialogue/movement handlers. The Maid checks for Old Gateau and gives one when the player has none. Script member 333 matches **468/468 target bytes**.
- Full US Rev 0 build succeeded; SHA-1: `871573550ba0818955c95ffe247c2935f7413006`. Changed-NARC payload identity is **6,415/6,492 (98.81%)**; 77 valid members differ and 32 unavailable target entries are excluded. Changed script archive identity is **138/215 (64.19%)**.
- These percentages measure only byte identity among comparable changed NARC payloads; they are not overall game implementation progress or whole-ROM identity. The ROM comparison still shows 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-old-chateau-exact.json`, `.toolchain/tmp/script-diagnostics-old-chateau-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-old-chateau-exact.json`.

## Latest game-content batch: Pastoria Observatory Poison-type Master

- Added the target challenge to the Observatory Scientist: one party Pokémon, Poison type required, trainer 1040 Donnie, Toxic Plate reward, persistent repeat flag `0x08E3`, target decline/reward/repeat/loss recovery, and the retained binocular routine layout. Script member 130 now matches **467/467 target bytes**.
- Full US Rev 0 build succeeded; SHA-1: `9314eb35c0011d153b3fbfe57bdbe27f6523facb`. Changed-NARC payload identity is **6,414/6,492 (98.80%)**; 78 valid members differ and 32 unavailable target entries are excluded. Changed script archive identity is **137/215 (63.72%)**.
- The percentage measures only byte identity among comparable changed NARC payloads; it is not overall game implementation progress or whole-ROM identity. The ROM comparison still shows 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-pastoria-poison-master-exact.json`, `.toolchain/tmp/script-diagnostics-after-pastoria-poison-master-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-pastoria-poison-master-exact.json`.

## Latest game-content batch: Route 228 Rock Peak Ruins gate and Shade challenge

- Reconstructed Route 228's target Relicanth/Wailord/Lake Valor warp gate and the retained script layout. Shade now uses the target yes/no prompt, battle, victory fanfare and messages, decline/loss/repeat branches, and save-compatible completion flag `0x0908`. Script member 491 matches the target byte-for-byte (**446/446 bytes**).
- Full US Rev 0 build succeeded; SHA-1: `2c0aed5b8b13e4274fc7dcae3f014a2445432589`. Changed-NARC payload identity is **6,413/6,492 (98.78%)**; 79 valid members differ and 32 unavailable target entries are excluded. Changed script archive identity is **136/215 (63.26%)**.
- The percentage measures only byte identity among comparable changed NARC payloads; it is not overall game implementation progress or whole-ROM identity. The ROM comparison still shows 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-route228-exact.json`, `.toolchain/tmp/script-diagnostics-after-route228-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-route228-exact.json`.

## Latest game-content batch: Oreburgh Gate 1F Hiker and Ground-Type Master

- Reconstructed the Hiker's single Ground-type starter challenge, invalid-party and repeat flows, coordinate-event reward handler, and target routine layout. Script member 279 now matches the target byte-for-byte (**488/488 bytes**).
- Full US Rev 0 build succeeded; SHA-1: `67c3756a9b4836b5fcca2f824f75412937bc6d87`. Changed-NARC payload identity is **6,412/6,492 (98.77%)**; 80 valid members differ and 32 unavailable target entries are excluded. Changed script archive identity is **135/215 (62.79%)**.
- The percentage measures only byte identity among comparable changed NARC payloads; it is not overall game implementation progress or whole-ROM identity. The ROM comparison still shows 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-oreburgh-gate-exact.json`, `.toolchain/tmp/script-diagnostics-after-oreburgh-gate-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-oreburgh-gate-exact.json`.

## Latest game-content batch: Sendoff Spring Dark Master script reconstruction

- Reconstructed the target's party preflight block, shared ClearFlag helper, Cynthia dialogue branch, battle acceptance/reward flow, loss recovery, and movement-routine ordering. Script member 288 now matches the target byte-for-byte (**520/520 bytes**).
- Full US Rev 0 build succeeded; SHA-1: `99ebc3f6c33fad67cec65441fbe3574e5314b074`. Changed-NARC identity is **6,411/6,492 (98.75%)**; 81 valid members differ and 32 unavailable target entries are excluded. Changed script archive identity is 134/215 (**62.33%**).
- This percentage measures byte identity among comparable changed NARC payloads only. Whole-ROM identity is false: comparison remains 20 changed named paths and 304 FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while the build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-sendoff-exact.json`, `.toolchain/tmp/script-diagnostics-after-sendoff-exact.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-sendoff-exact.json`.

## Latest game-content batch: Iron Island House Byron progression

- Byron now gives the target Roark introduction, asks the player to explore Iron Island, and leaves for Canalave Gym after Riley’s completion flag. The separate Metal Coat slot and transition hide/show behavior remain in the map script.
- Script member 331 now matches the target **396/396 bytes**; zone-event member 490 and all 163 changed zone-event entries match. Full US Rev 0 build succeeded; SHA-1: `548a76fc579a3ddf2351a41cfc2f2e48d32aac1f`. Changed-NARC identity is **6,410/6,492 (98.74%)**; script archive identity is 133/215 (**61.86%**).
- This is byte identity among comparable changed NARC payloads only, not whole-ROM identity or game completion. Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 and build Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-iron-island-house-byron.json`, `.toolchain/tmp/script-diagnostics-after-iron-island-house-byron-final.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-iron-island-house-byron.json`.

## Latest game-content batch: Sendoff Spring Dark Master loss handling

- Replaced the immediate blackout after losing the Dark-type challenge with the target recovery flow: return to field, fade in, heal the party, and show the loss dialogue.
- Full US Rev 0 build succeeded; SHA-1: `50877ff56d0330a9370e3c701b87df1512d7b8ba`. Script member 288 is now 504/520 bytes and remains non-identical. Changed-NARC identity remains **6,409/6,492 (98.72%)**; script archive identity is 132/215 (**61.40%**).
- This is byte identity among comparable changed NARC payloads only, not whole-ROM identity or game completion. The full-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 and build Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-sendoff-loss-path.json`, `.toolchain/tmp/script-diagnostics-after-sendoff-loss-path.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-sendoff-loss-path.json`.

## Latest game-content batch: Victory Road 1F Route 224 coordinator

- Script member 267 now matches the target **412/412 bytes**. Restored the X-coordinate-dependent collector reactions, both target dialogue messages, player/collector movement and target branch layout.
- Full US Rev 0 build succeeded; SHA-1: `f93ed42db0ebcc8a21a7c6c8efb6dd14b1452429`. Changed-NARC identity is **6,409/6,492 (98.72%)**; 83 valid members differ and 32 unavailable target entries are excluded. Script archive identity is 132/215 (61.40%).
- This is byte identity among comparable changed NARC payloads only, not whole-ROM identity or game completion. Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 and build Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-victory-road-224-final.json`, `.toolchain/tmp/script-diagnostics-after-victory-road-224-final.json`, and `.toolchain/tmp/target-vs-current-fullrom-after-victory-road-224-final.json.

## Latest audit-tool batch: script entry offsets

- Extended `tools/renegade/audit_script_members.py` to include target and rebuilt `ScriptEntry` offsets for mismatched map scripts. The script archive remains 131/215 exact (**60.93%**); the overall changed-NARC payload metric remains **6,408/6,492 (98.71%)**. This changed diagnostics only; no ROM content changed.
- The report confirms Victory Road 1F member 267 is still 412 target bytes vs. 208 rebuilt bytes, with resolved entry offsets `[0x16, 0x3D, 0x6C, 0x7F, 0xE7]` vs. `[0x16, 0x3D, 0x6E, 0x81, 0x98]`. Its coordinate-trigger movement flow is not yet reconstructed. Offsets resolve the relative values written by `ScriptEntry`. Report: `.toolchain/tmp/script-diagnostics-entry-offsets.json`.

## Latest game-content batch: Veilstone Store elevator

- Script member 147 now matches all **1,032/1,032 target bytes**. The six floor handlers and arrival helpers use the target order; the target player-name buffer command and two-byte tail-padding removal are preserved.
- Full US Rev 0 build succeeded; SHA-1: `aab850d655c4f613e9a28c6aa55845bbe94a2418`. Overall changed-NARC identity is **6,408/6,492 (98.71%)**; 84 mismatches and 32 unavailable target entries remain excluded. Changed script archive identity is 131/215 (60.93%).
- This is byte identity among comparable changed NARC payloads only, not whole-ROM identity or game completion. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9 and overlays differ, ARM7 matches, target is Rev 1 and build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-elevator-exact.json`, `.toolchain/tmp/script-diagnostics-after-elevator-exact.json`, `.toolchain/tmp/target-vs-current-fullrom-after-elevator-exact.json`.

## Latest game-content batch: Celestic Town Northwest House glasses

- Script member 1092 now matches all **181/181 target bytes**. The Gym Guide gives Wise Glasses, Choice Specs, and Black Glasses together once; target repeat dialogue and flag `0x090E` are preserved.
- Full US Rev 0 build succeeded; SHA-1: `c36bc684145c44a27d28e3f81a0d52aab0e7e71a`. Overall changed-NARC identity is **6,407/6,492 (98.69%)**; 85 mismatches and 32 unavailable target entries remain excluded. The changed script archive has 130/215 members exact (60.47%).
- This is byte identity among comparable changed NARC payloads only, not overall game completion or whole-ROM identity. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9 and overlays differ, ARM7 matches, target is Rev 1 and build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-celestic-glasses.json`, `.toolchain/tmp/script-diagnostics-after-celestic-glasses.json`, `.toolchain/tmp/target-vs-current-fullrom-after-celestic-glasses.json`.

## Latest game-content batch: Veilstone City Northeast House

- Script member 153 now matches all **178/178 target bytes**. The Porygon gift flow is replaced by the target one-time Dubious Disc gift; target offer, repeat, acceptance and decline text and the existing receipt flags match the reference.
- Full US Rev 0 build succeeded; SHA-1: `8cd5cb520d80e20026ecb7dd5d6bf4ea6ab55373`. Overall changed-NARC identity is **6,406/6,492 (98.68%)**; 86 mismatches and 32 unavailable target entries remain excluded. Within the changed script archive, 129/215 members match (60.00%).
- This percentage measures only byte identity among comparable changed NARC payloads, not whole-ROM identity or game completion. The full-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9 and overlays differ, ARM7 matches, target is Rev 1 and build is Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-veilstone-disc.json`, `.toolchain/tmp/script-diagnostics-after-veilstone-disc.json`, `.toolchain/tmp/target-vs-current-fullrom-after-veilstone-disc.json`.

## Latest script coverage diagnostic

- Added `tools/renegade/audit_script_members.py` to map every target-changed script member to its source map and report differing byte counts plus common byte prefix/suffix. Its fresh script-archive report confirms 128/215 changed members exact (**59.53%** within the script archive) and 87 mismatches.
- Overall changed-NARC identity remains **6,405/6,492 (98.66%)**. That is a scoped byte identity metric, not total game completion or whole-ROM identity. The diagnostic ran against the clean, target, and rebuilt archives; Python compilation and `git diff --check` passed. No ROM rebuild was needed for this audit-tool-only change. Report: `.toolchain/tmp/script-member-diagnostics.json`.

## Latest game-content batch: Sandgem Town Counterpart House

- Script member 1065 now matches all 147 target bytes. The expert branches on National Dex ownership, the counterpart twin uses gender-specific dialogue, and absent swarm-repeat dialogue was removed.
- Latest full US Rev 0 build SHA-1: `c247b22a758d8b03aa766df59266a705c332bd08`; overall changed-NARC identity: **6,405/6,492 (98.66%)**, with 87 mismatches and 32 unavailable target entries excluded. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; runtime and save compatibility are untested.

## Latest batch before Sandgem: Snowpoint Temple B5F NPC script correction

- The target's Maylene and Candice script entries each contain only `End`; removed the extra dialogue and HM08 retry interaction from those NPC handlers. The target's coordinate-event scene and movement choreography are still not reconstructed.
- Full US Rev 0 ROM build succeeded; SHA-1: `fe6ac3c087ad4e90aabb074037c7a05e2345432c`. Fresh changed-NARC identity remains **6,403/6,492 (98.63%)**: 89 valid mismatches, with 32 unavailable target entries excluded. This percentage is byte identity among comparable changed NARC payloads only.
- Script member 317 is 476 bytes vs. 568 target bytes; its entry pointers are `[0x12, 0x29, 0x149, 0x147, 0x145]` vs. `[0x12, 0x1B, 0x70, 0x6E, 0x6C]`. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-snowpoint-silent-npcs.json` and `.toolchain/tmp/target-vs-current-fullrom-after-snowpoint-silent-npcs.json`.

## Latest batch: Sendoff Spring Dark Master repeat flow

- Corrected the defeated-state check to target flag `0x08EE` and routed repeat interactions to the target thank-you message (message 11). The target bytecode checks the flag once; using `GoToIfSet` would have emitted a duplicate check, so the script uses the explicit conditional command.
- Full US Rev 0 ROM build succeeded; SHA-1: `c3633c06d763dd4bda7431bc477673dace855f02`. Fresh changed-NARC identity remains **6,403/6,492 (98.63%)**: 89 valid mismatches, with 32 unavailable target entries excluded. This percentage is byte identity among comparable changed NARC payloads only.
- Sendoff Spring script member 288 is now 480 bytes versus 520 target bytes and remains non-identical; its first three entry pointers match, while the Dark Master pointer is `0xB6` built vs. `0xD4` target. Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-sendoff-darkmaster-flag-final.json` and `.toolchain/tmp/target-vs-current-fullrom-after-sendoff-darkmaster-flag-final.json`.

## Latest batch: Grand Lake Valor Lakefront Dray battle exact reconstruction

- Rebuilt both target Dray handler layouts, the game-completed gate, repeat-battle flag `0x08FC`, invitation prompt, trainer battle, and post-victory flag timing. Script NARC member 419 now matches all **411/411 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1: `deaf4f5920f43928bdaf0d9699b69d4f785778dd`. Fresh changed-NARC identity is **6,402/6,492 (98.61%)**: 90 valid mismatches remain and 32 unavailable target entries are excluded.
- This percentage measures only byte identity among comparable changed NARC payloads. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-dray.json` and `.toolchain/tmp/target-vs-current-fullrom-after-dray.json`.

## Latest batch: Twinleaf Rival's House event exact reconstruction

- Rebuilt the Rival's mother dialogue flow to match the target's status checks, target flag identities, message order, and Palmer dialogue entry. Script NARC member 1053 now matches all **197/197 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1: `c7f829a3add59f750918b047f84058f6bcce90ad`. Fresh changed-NARC identity is **6,401/6,492 (98.60%)**: 91 valid mismatches remain and 32 unavailable target entries are excluded.
- This percentage measures only byte identity among comparable changed NARC payloads. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-twinleaf.json` and `.toolchain/tmp/target-vs-current-fullrom-after-twinleaf.json`.

## Latest batch: Verity Cavern Mesprit event exact reconstruction

- Replaced the vanilla roaming-Mesprit/Rowan scene with the target’s stationary level-60 Mesprit encounter, including cry dialogue, win/loss and capture branches, removal after capture, and target flag `0x0A30`. Script NARC member 353 matches all **111/111 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1 and fresh changed-NARC audit are recorded in the validation report. Byte identity increased to **6,400/6,492 (98.58%)**, with 92 valid mismatches and 32 unavailable target entries excluded.
- Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-verity.json`.

## Latest batch: Hearthome Bebe Up-Grade event exact reconstruction

- Replaced Bebe’s Eevee gift with the target Up-Grade item flow. The script checks the target gift flag `0x08A7`, calls the common item-quantity script for one Up-Grade, sets Bebe’s target flags, and uses the target already-received dialogue. Counterpart dialogue now checks the same target flag. Script NARC member 117 matches all **74/74 bytes**.
- Added a source-level flag alias and an explicit script-tail-padding marker. The script builder removes only the two assembler alignment bytes for this marked script; other script members retain their existing padding.
- Full US Rev 0 ROM build succeeded; SHA-1: `816d8f9135f4e110f08a5357b0cd61ce085caa12`. Fresh changed-NARC identity is **6,399/6,492 (98.57%)**: 93 valid mismatches, with 32 unavailable target entries excluded.
- This percentage measures only byte identity among comparable changed NARC payloads. Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches while ARM9/overlays differ. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-bebe-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-bebe-exact.json`.

## Latest batch: Hall of Origin Arceus exact script reconstruction

- Matched script NARC member 238 byte-for-byte (404/404 bytes). The target has a separate Hide Arceus handler, a Remove Arceus handler, and a distinct script ordering; the three unreachable `End` commands were removed from the walking branches.
- Full US Rev 0 ROM build succeeded; SHA-1: `dfc93a39e6da1e95ae24854c70cd568dd266e6c6`. Fresh changed-NARC identity is **6,398/6,492 (98.55%)**: 94 valid mismatches, with 32 unavailable target entries excluded.
- The percentage measures only byte identity among comparable changed NARC payloads. Whole-ROM comparison still reports 20 changed named paths and 304 FAT entries; ARM7 matches while ARM9/overlays differ. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-hall-origin-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-hall-origin-exact.json`.

## Previous exact batch: Route 222 Honey Tree reconstruction

- Moved the policeman time-state handlers to the target offsets, kept the target’s duplicated Fisherman dialogue block, split the no-Honey and cancel cleanup paths, and changed the ten-species roll to the target Call/Return helper. Route 222 script member 481 matches all **691/691 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1: `b144d1b5d20eccd155db8d70e2badb891864fe6f`. The Honey Tree verifier passes **20/20** maps. Fresh changed-NARC identity is **6,397/6,492 (98.54%)**; 95 valid members differ and 32 unavailable target entries are excluded. This percentage is byte identity among comparable changed NARC payloads only.
- Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches, ARM9/overlays differ, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route222-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-route222-exact.json`.

## Latest batch: Oreburgh Gate Mewtwo event exact reconstruction

- Rebuilt the target’s invitation flow, white portal fades, level-70 Mewtwo battle, post-battle win/capture checks, portal removal, and blackout/exit handlers in native script source. Oreburgh Gate B1F script member 280 matches all **282/282 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1: `c3e6f5628345a9859c45f6f4ce8e564312206a87`. Fresh changed-NARC identity is **6,396/6,492 (98.52%)**; 96 valid members differ and 32 unavailable target entries are excluded. This percentage covers comparable changed NARC payloads only.
- Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches, ARM9/overlays differ, and the target header is Rev 1 while this build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-mewtwo-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-mewtwo-exact.json`.

## Latest batch: Veilstone Store Elevator script cleanup

- Removed unreachable `End` commands after unconditional jumps in the current-floor and arrival handlers. The rebuilt script member is now 1,032 bytes, matching target size, but branch offsets and floor references still differ, so it is not byte-identical.
- Full US Rev 0 ROM SHA-1: `d75e1dd233ed522430e70c342f45d9ddd614ede3`. Fresh changed-NARC identity remains **6,395/6,492 (98.51%)**; 97 valid members differ and 32 unavailable target entries are excluded.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 and build Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-veilstone-elevator-layout.json` and `.toolchain/tmp/target-vs-current-fullrom-after-veilstone-elevator-layout.json`.

## Latest batch: Veilstone Store 5F exact script reconstruction

- Matched the duplicate Collector 2 and Bertha script blocks, moved the Sticky Barb repeat/bag helpers, and reordered the vending-machine menu, money checks, and dispense handlers. Script NARC member 146 matches all **835/835 bytes**.
- Full US Rev 0 ROM SHA-1: `56fdf08d670cac53ff02a52d8c4bff26ab159bcd`. Fresh changed-NARC identity is **6,395/6,492 (98.51%)**; 97 valid members differ and 32 unavailable target entries are excluded. This measures comparable changed NARC payload identity only.
- Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 and build Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-veilstone-store-5f-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-veilstone-store-5f-exact.json`.

## Latest batch: Veilstone Store 2F exact scripts

- Matched the attendant's duplicated personalized recommendation routine and response layout, relocated the Pokétch vendor's repeat/decline handlers, and removed the unused helper. Script NARC member 143 matches all **549/549 bytes**.
- Full US Rev 0 ROM SHA-1: `ed6ec8996b3d76d61ff604965e8a1f4b3fe95e45`. Fresh changed-NARC identity is **6,394/6,492 (98.49%)**; 98 valid members differ and 32 unavailable target entries are excluded. This measures comparable changed NARC payload identity only.
- Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 and build Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-veilstone-store-2f-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-veilstone-store-2f-exact.json`.

## Latest batch: Veilstone Store 4F exact script reconstruction

- Matched the attendant and personalized recommendation script layout, including the target's duplicated personalized routine and response block order. Script NARC member 145 matches all **455/455 bytes**.
- Full US Rev 0 ROM output SHA-1: `a2f86eb4469b0cd9659227295a4e3c60d48da062`. Fresh changed-NARC identity is **6,393/6,492 (98.48%)**; 99 valid members differ and 32 unavailable target entries are excluded. This percentage measures comparable changed NARC payload identity only.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while the build is Rev 0. ROM generation completed, while upstream vanilla checksum checks fail as expected for a modified ROM. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-veilstone-store-4f-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-veilstone-store-4f-exact.json`.

## Latest batch: Valor Cavern Azelf event exact reconstruction

- Matched the Azelf/Saturn encounter handlers, level-60 Azelf battle, capture cleanup, shared loss handler, and event helper layout. Script NARC member 357 matches all **316/316 bytes**.
- Full US Rev 0 ROM output SHA-1: `b62e1dbbe8231aeeab38d42102aa73ca89059832`. Fresh changed-NARC identity is **6,392/6,492 (98.46%)**; 100 valid members differ and 32 unavailable target entries are excluded. This percentage measures comparable changed NARC payload identity only.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while the build is Rev 0. ROM generation completed, while upstream vanilla checksum checks fail as expected for a modified ROM. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-valor-cavern-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-valor-cavern-exact.json`.

## Latest batch: Floaroma Town Middle House exact script reconstruction

- Added the six target script entry stubs, matched the expert and trade handler layout, and changed the TM gift to the target `CommonScript_AddItemQuantity` helper. Script NARC member 1075 matches all **292/292 bytes**.
- Fresh US Rev 0 ROM SHA-1: `85d6ecdd8cd9b0149acd7fb1e04fa81165e04980`. The changed-NARC audit is **6,391/6,492 (98.44%)**; 101 valid members differ and 32 unavailable target entries are excluded. Member 144 at Veilstone Store 3F remains exact. This metric covers comparable changed NARC payloads only.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and target header is Rev 1 while build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-floaroma-middle-house-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-floaroma-middle-house-exact.json`.

## Latest batch: Veilstone Store 3F exact script reconstruction

- Reordered the attendant handlers and duplicated the personalized recommendation body to match the target layout. Script NARC member 144 matches all **455/455 bytes**.
- Fresh US Rev 0 ROM SHA-1: `f238e417bad4c031852091ea1f96ca2e609574fe`. The changed-NARC audit is **6,390/6,492 (98.43%)**; 102 valid members differ and 32 unavailable target entries are excluded. This measures only comparable changed NARC payloads, not whole-ROM identity or total implementation completion.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-veilstone-store-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-veilstone-store-exact.json`.

## Latest batch: Pokémon Mansion Maid’s Room exact script reconstruction

- Matched the eight entry pointers and script member 455 to the target, including the duplicated freed-maid dialogue, target dialogue IDs, bed helpers, bag-full helper, and Jigglypuff sound sequence. Member 455 matches all **361/361 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1: `a0eeab37efd3c4784742bba394a97dc0f06d5bdb`. Fresh changed-NARC identity is **6,389/6,492 (98.41%)**; 103 valid members differ and 32 unavailable target entries are excluded. This measures comparable target-changed NARC payloads only, not whole-ROM identity or total game completion.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is US Rev 1 and build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-maids-room-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-maids-room-exact.json`.

## Latest batch: Stark Mountain Room 2 exact script reconstruction

- Reordered Buck's event handlers and movement routines, removed unused movement blocks and unreachable terminators, and matched all six entry pointers to target offsets. Script NARC member 285 now matches all **548/548 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1: `6c52573d0aaf40167ed1601b19499866418bf24b`. Fresh changed-NARC identity is **6,388/6,492 (98.40%)**; 104 valid members differ and 32 unavailable target entries are excluded. This measures comparable target-changed NARC payloads only, not whole-ROM identity or total game completion.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is US Rev 1 and build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-stark-mountain-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-stark-mountain-exact.json`.

## Latest batch: Oreburgh City Pokémon Center Reporter exact reconstruction

- Rebuilt the interviewer, quiz, Helen battle, starter gift sequence, and nickname helper to match target script NARC member 53 byte-for-byte (**1054/1054 bytes**).
- Full US Rev 0 ROM build succeeded; SHA-1: `e0351d9987de15475885ca8dafea735c61bf561a`. Fresh changed-NARC identity is **6,387/6,492 (98.38%)**; 105 valid members differ and 32 unavailable target entries are excluded. This percentage covers comparable target-changed NARC payloads only, not whole-ROM identity or total game completion.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is US Rev 1 and build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-oreburgh-reporter-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-oreburgh-reporter-exact.json`.

## Latest batch: Route 208 honey and Raikou scripts byte-exact

- Reordered the Route 208 script handlers to the target, moved the honey-tree species roll into the target helper layout, and aligned its branch destinations and duplicate cleanup blocks. Script NARC member 439 now matches all **695/695 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1 `ba04c7d56955730df0eaff1b5dc43b8a3c18b0f3`. Scoped changed-NARC identity is **6,386/6,492 (98.37%)**; 106 valid members differ and 32 unavailable target entries are excluded. This metric is limited to comparable target-changed NARC payloads, not total game completion or whole-ROM identity.
- The full-ROM byte comparison reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, and the target header is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route208-final.json` and `.toolchain/tmp/target-vs-current-fullrom-after-route208-current.json`.

## Latest batch: Jubilife City Pokémon Center starter reporter and save migration exact reconstruction

- Reordered the script entry layout to the target, matched the Squirtle/Charmander/Bulbasaur reporter quiz and gift paths, corrected party-count and nickname variables, and aligned the legacy save migration handler. Script NARC member 5 matches the target byte-for-byte (**1196/1196 bytes**).
- Full US Rev 0 build succeeded; SHA-1 `0b1843f903d37459e5935d0121407317bb2cb163`. Changed-NARC identity is **6,384/6,492 (98.34%)**; 108 comparable members differ and 32 unavailable target entries are excluded. This is only comparable changed NARC payload identity, not overall implementation completion or whole-ROM identity. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target header is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-jubilife-pokecenter-starters-migration-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-jubilife-pokecenter-starters-migration-exact.json`.

## Latest batch: Oreburgh City Pokémon Center Reporter decline flow

- Matched the target's direct rejection path: after declining the interview, the reporter closes the dialogue and releases control without jumping through a shared helper. Script member 53 remains non-identical at 1,084 rebuilt bytes versus 1,054 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `ac32bb76d35c44fdf024fc5ec9b1b947906458d4`. Changed-NARC identity remains **6,384/6,492 (98.34%)**; 108 comparable members differ and 32 unavailable target entries are excluded. This is a scoped NARC payload metric, not overall completion or whole-ROM identity. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-oreburgh-reporter-decline-path.json` and `.toolchain/tmp/target-vs-current-fullrom-after-oreburgh-reporter-decline-path.json`.

## Latest batch: Oreburgh City Pokémon Center Reporter sound sequence

- Added the target confirmation sound and `WaitSE` after the third correct interview answer and before the winning fanfare. The script entry is still not byte-identical: target member 53 is 1,054 bytes, rebuilt member is 1,084 bytes.
- Full US Rev 0 build succeeded; SHA-1 `e5591c54a2b6be707c98a116d2ace14606683ee7`. Changed-NARC identity remains **6,384/6,492 (98.34%)**; 108 comparable members differ and 32 unavailable target entries are excluded. This remains a scoped changed-NARC payload metric, not overall completion or whole-ROM identity. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-oreburgh-reporter-third-answer-sound.json` and `.toolchain/tmp/target-vs-current-fullrom-after-oreburgh-reporter-third-answer-sound.json`.

## Latest batch: Jubilife TV 1F lottery and Facade scripts exact reconstruction

- Reordered Jubilife TV’s native script handlers to the target entry layout, retained the target’s duplicate records NPC message block, removed the target-absent bag-capacity check from the Facade gift, matched the gift flag timing and corrected the lottery no-match branch. Script NARC member 11 now matches **778/778 bytes**.
- Full US Rev 0 build succeeded; SHA-1 `3ab0b92dfe747b0abd14941fed64ba5c8f5e5819`. Changed-NARC identity is **6,383/6,492 (98.32%)**; 109 comparable members differ and 32 malformed/unavailable target entries are excluded. This percentage covers only comparable changed NARC payloads, not total game completion or whole-ROM identity. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ and ARM7 matches. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-jubilife-tv1f-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-jubilife-tv1f-exact.json`.

## Latest batch: Jubilife TV Facade gift flag timing

- Moved the Idol’s gift flag to after the TM42 explanation dialog is confirmed and closed, matching the target bytecode. The previous batch also removed the non-target bag-capacity rejection.
- Full US Rev 0 build succeeded; SHA-1 `f098cfabfa17c81c3bba1d4124944bb088e57287`. Changed-NARC identity remains **6,382/6,492 (98.31%)**; 110 comparable members differ and 32 malformed/unavailable target entries are excluded. Script NARC member 11 remains **768 rebuilt bytes vs 778 target bytes**. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-jubilife-tv1f-flag-order.json` and `.toolchain/tmp/target-vs-current-fullrom-after-jubilife-tv1f-flag-order.json`.

## Latest batch: Jubilife TV Facade gift behavior

- Removed the bag-capacity rejection path from the Jubilife TV 1F Idol’s TM42 gift. The target gives the reward directly; the extra full-bag dialogue and branch were vanilla behavior absent from the target.
- Full US Rev 0 build succeeded; SHA-1 `5a5cac791219aae183c88ca8e73a5feb1cc3a1ee`. Changed-NARC identity remains **6,382/6,492 (98.31%)**; 110 comparable members differ and 32 malformed/unavailable target entries are excluded. Script NARC member 11 is still not byte-identical (**768 rebuilt bytes vs 778 target bytes**), so this is a behavioral correction, not a complete script reconstruction. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-jubilife-tv1f-facade-gift.json` and `.toolchain/tmp/target-vs-current-fullrom-after-jubilife-tv1f-facade-gift.json`.

## Latest batch: Elite Four Lucian random teams and Solaceon intro exact reconstruction

- Reconstructed Lucian’s conditional introduction using `VAR_UNUSED_0x406F`, which the Solaceon Town meeting already sets, plus the four-way standard battle selection (base Lucian or Renegade trainers 0990–0992). The rematch, room-entry, journal, helper, and movement layout match the target. Script NARC member 194 matches the target byte-for-byte (**340/340 bytes**).
- Full US Rev 0 build succeeded; SHA-1 `ed739a1b7c68222a28712768a29745692228d40b`. Changed-NARC identity is **6,382/6,492 (98.31%)**; 110 comparable members differ and 32 malformed/unavailable target entries are excluded. This percentage covers only comparable changed NARC payloads, not total game completion or whole-ROM identity. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target header Rev 1 vs rebuilt Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-lucian-random-teams-solaceon.json` and `.toolchain/tmp/target-vs-current-fullrom-after-lucian-random-teams-solaceon.json`.

## Latest batch: Elite Four Aaron randomized teams exact reconstruction

- Reconstructed Aaron’s target player-name intro and four-way standard battle selection (base team plus Renegade trainers 0981–0983), while preserving the Charon rematch path and matching the room-entry, journal, helper, and movement layout. Script NARC member 188 matches the target byte-for-byte (**308/308 bytes**).
- Full US Rev 0 build succeeded; SHA-1 `0146ecee9ce6b89c16724fbe9e73af8192e23d6a`. Changed-NARC identity is **6,381/6,492 (98.29%)**; 111 comparable members differ and 32 malformed/unavailable target entries are excluded. This percentage covers only comparable changed NARC payloads, not total game completion or whole-ROM identity. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target header Rev 1 vs rebuilt Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-aaron-random-teams-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-aaron-random-teams-exact.json`.

## Latest batch: Elite Four Bertha randomized teams exact reconstruction

- Reconstructed Bertha’s four-way standard battle selection (base team plus Renegade trainers 0984–0986), the post-game alternate introduction, rematch path, room-entry handler order, and supporting dialogue/journal helpers. Script NARC member 190 matches the target byte-for-byte (**336/336 bytes**).
- Full US Rev 0 build succeeded; SHA-1 `45af9adc55cf664044653b383e6ad866b5bf890c`. Changed-NARC identity is **6,380/6,492 (98.27%)**; 112 comparable members differ and 32 malformed/unavailable target entries are excluded. This percentage covers only comparable changed NARC payloads, not total game completion or whole-ROM identity. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ, ARM7 matches, target header Rev 1 vs rebuilt Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-bertha-random-teams.json` and `.toolchain/tmp/target-vs-current-fullrom-after-bertha-random-teams.json`.

## Latest batch: Elite Four Flint randomized teams exact reconstruction

- Added the target four-way team selection for Flint: standard Flint or Renegade trainers 0987–0989. The post-Charon rematch remains the target rematch trainer. Reordered the room-entry script, battle helpers, journal handlers, dialogue and movement data to the reference layout. Script NARC member 192 matches **432/432 bytes**.
- Full US Rev 0 build succeeded; SHA-1 `9ac5b49aed89b94bc711968a98f95f2acbaf75ba`. Changed-NARC identity is **6,379/6,492 (98.26%)**; 113 comparable members differ and 32 invalid/unavailable target indices are excluded. This percentage covers only comparable changed NARC payloads, not total game completion or whole-ROM identity. Whole-ROM comparison reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-flint-random-teams.json` and `.toolchain/tmp/target-vs-current-fullrom-after-flint-random-teams.json`.

## Latest batch: Pokémon League Rift and Flying Master exact scripts

- Reconstructed the Rayquaza rift interaction: item gate, target white-screen transitions, level-70 battle, capture/result branches and event flags. Rebuilt the Flying Master flow with the target one-Pokémon Flying-type requirement, Thea battle, Sky Plate reward, repeat flag and loss recovery. Script NARC member 182 matches **566/566 bytes**.
- Full US Rev 0 build succeeded; SHA-1 `0970d6ae4411d6fa2b75cfe4d4df58cdf20c2892`. Changed-NARC identity is **6,378/6,492 (98.24%)**; 114 comparable members differ and 32 invalid/unavailable target indices are excluded. This percentage covers only comparable changed NARC payloads, not total game completion or whole-ROM identity. Whole-ROM comparison reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-pokemon-league-script-layout.json` and `.toolchain/tmp/target-vs-current-fullrom-after-pokemon-league-script-layout.json`.

## Latest batch: Canalave Harbor Inn Darkrai script exact reconstruction

- Matched the target flow after the Member Card check: the script now proceeds directly to the awakened-boy flag, without the extra distribution-event gate. Script NARC member 47 matches all **404/404 bytes**.
- Full US Rev 0 build succeeded; SHA-1 `0514f4a85207bec4e8e1117bd44c38fa9b8ccd01`. Changed-NARC identity is **6,377/6,492 (98.23%)**; 115 comparable members differ and 32 invalid/unavailable target indices are excluded. This percentage covers only comparable changed NARC payloads, not total game completion or whole-ROM identity. Whole-ROM comparison reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-canalave-inn-target-flow.json` and `.toolchain/tmp/target-vs-current-fullrom-after-canalave-inn-target-flow.json`.

## Latest batch: Turnback Cave Giratina exact script reconstruction

- Rebuilt the special Reaper Cloth/Rare Bone reward helper and target control-flow order. Script NARC member 291 now matches all **430/430 bytes**; the level-70 Giratina encounter and six entry pointers already matched.
- Full US Rev 0 build succeeded; SHA-1 `bb95c1edab83704dfb7c17e63388f58d72f29c54`. Changed-NARC identity is **6,376/6,492 (98.21%)**; 116 comparable members differ and 32 invalid/unavailable target indices are excluded. This percentage covers only comparable changed NARC payloads, not total game completion or whole-ROM identity. Whole-ROM comparison reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-giratina-helper-final.json` and `.toolchain/tmp/target-vs-current-fullrom-after-giratina-helper-final.json`.

## Latest batch: Champion Cynthia random team selection

- Added the target random selection for Cynthia's first Champion battle: standard Cynthia (`0x010B`) or one of Renegade teams 993–995 (`0x03E1`–`0x03E3`). Script NARC member 196 matches all **424/424 bytes**. The target-changed trainer-data members also match: 759/759 `trdata` and 852/852 `trpoke` entries.
- Full US Rev 0 build SHA-1: `a838f387ca195b04068ac5811cc81bd59206efcc`. Changed-NARC identity is **6,374/6,492 (98.18%)**, with 118 mismatches and 32 unavailable target entries excluded. This remains a scoped NARC payload metric, not overall completion or whole-ROM identity. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-champion-randomizer.json`, `.toolchain/tmp/target-vs-current-fullrom-after-champion-randomizer.json`.

## Latest batch: Lost Tower 1F Ghost Master exact script

- Matched script NARC member 442 byte-for-byte (349/349). The Scientist gives one Reaper Cloth, then uses flag `0x08BA` for her repeat dialogue. The Ghost Master requires exactly one Ghost-type Pokémon, uses flag `0x08DF`, awards the Spooky Plate after victory, and follows the target loss recovery sequence.
- Full US Rev 0 build SHA-1: `c9be3c0a26b03c681eb4a19613b64ab5285af21b`. Changed-NARC identity is **6,373/6,492 (98.17%)**, with 119 mismatches and 32 unavailable target entries excluded. This remains a scoped NARC payload metric, not overall completion or whole-ROM identity. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-route209-final-exact.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route209-final-exact.json`.

## Latest batch: Route 218 Guitarist flag and Honey Tree script

- Added the target `0x2532` flag to the Guitarist dialogue, aligned the Route 218 Honey Tree entry to its target byte position, and corrected the species-helper return destination. Script NARC member 474 now matches **528/528 bytes**.
- Full US Rev 0 build SHA-1: `6524c03ddf2cdf334b3ca194b30723b94d7ac422`. Fresh changed-NARC identity is **6,372/6,492 (98.15%)**, with 120 mismatches and 32 invalid/unavailable target entries excluded. This remains a scoped NARC payload metric, not overall completion or whole-ROM identity. Whole-ROM comparison reports 20 changed paths and 304 changed FAT entries; runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-route218-final.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route218-final.json`.

## Latest batch: Route 226 Wyver and Edmund scripts

- Rebuilt both trainer encounters from the reference command flow: Wyver’s invitation, Fang Badge dialogue/fanfare and flag handling; Edmund’s Fire-type party gate, Flame Plate reward, repeat dialogue and loss recovery. Script NARC member 1121 matches all **423/423 bytes**.
- Full US Rev 0 build SHA-1: `6a685e7b4b1e6ff550a27b0b1508f9b92926c8a6`. Fresh changed-NARC identity is **6,371/6,492 (98.14%)**, with 121 mismatches and 32 invalid/unavailable target entries excluded. This remains a scoped NARC payload metric, not whole-ROM identity or total game completion. Whole-ROM comparison reports 20 changed paths and 304 changed FAT entries; runtime and save compatibility are untested. Audits: `.toolchain/tmp/narc-coverage-after-route226-final.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route226-final.json`.

## Latest batch: Route 217 Ice Stone and Maylene script exact reconstruction

- Script NARC member 471 now matches **440/440 bytes**. The Ice Rock gives the target Ice Stone once, then shows the target repeat message; Maylene's scene includes the target movement and grants 99 TM52 Focus Blast. `ITEM_ICE_STONE` names the Renegade-repurposed ID 457 slot whose data already identifies it as Ice Stone.
- Full US Rev 0 ROM build succeeded; SHA-1 `0cdc16922c64ec5cacc99694eb442d1d545c7b56`. Fresh changed-NARC identity is **6,349/6,492 (97.80%)**, with 143 valid mismatches and 32 unavailable/invalid target entries excluded. This remains a scoped NARC payload metric, not overall completion or whole-ROM identity. Whole-ROM comparison remains non-identical: 20 changed named paths and 304 FAT entries. Runtime remains untested. Audits: `.toolchain/tmp/narc-coverage-after-route217-maylene.json` and `.toolchain/tmp/target-vs-current-fullrom-after-route217-maylene.json`.

## Latest batch: Newmoon Island Forest Darkrai script exact reconstruction

- Matched script NARC member 363 (**354/354 bytes**). The event now follows the reference National Dex and Member Card gates, starts Darkrai at level 68, and reproduces the hide/remove, blackout, capture, and Canalave Harbor Inn return paths.
- Full US Rev 0 ROM build succeeded; SHA-1 `fe21a6988db7e1f2d8328c17f30fb4e2ff3a5442`. Fresh changed-NARC identity is **6,348/6,492 (97.78%)**, with 144 valid mismatches and 32 unavailable/invalid target entries excluded. This remains a scoped NARC payload metric, not overall completion or whole-ROM identity. Whole-ROM comparison remains non-identical: 20 changed named paths and 304 FAT entries. Runtime remains untested. Audits: `.toolchain/tmp/narc-coverage-after-newmoon-darkrai.json` and `.toolchain/tmp/target-vs-current-fullrom-after-newmoon-darkrai.json`.

## Latest batch: Pastoria City North House Lapras event exact script reconstruction

- Matched script NARC member 134 (**362/362 bytes**), including the Lapras gift flags, separate decline/full-party response paths, target gift parameters, and party naming slot variable.
- Full US Rev 0 ROM build succeeded; SHA-1 `34211364299d11fa3488db039cdc72452c105139`. Fresh changed-NARC identity is **6,347/6,492 (97.77%)**, with 145 valid mismatches and 32 unavailable/invalid target entries excluded. This remains a scoped NARC payload metric, not overall completion or whole-ROM identity. Whole-ROM diff remains 20 named paths and 304 FAT entries. Runtime remains untested. Audits: `.toolchain/tmp/narc-coverage-after-pastoria-north-house.json` and `.toolchain/tmp/target-vs-current-fullrom-after-pastoria-north-house.json`.

## Latest batch: Pastoria City East House Move Maniac script exact reconstruction

- Matched script NARC member 133 (**281/281 bytes**), including the Heart Scale name buffer, repeated NPC message bodies, Move Maniac branch layout, player-name buffer, and target order of Egg/no-moves responses.
- Full US Rev 0 ROM build succeeded; SHA-1 `0f91bfcc19d8fba36d4ac9023aead3fab4cb4bac`. Fresh changed-NARC identity is **6,346/6,492 (97.75%)**, with 146 valid mismatches and 32 unavailable/invalid target entries excluded. This remains a scoped NARC payload metric, not overall completion or whole-ROM identity. Whole-ROM diff remains 20 named paths and 304 FAT entries. Runtime remains untested. Audits: `.toolchain/tmp/narc-coverage-after-pastoria-east-house.json` and `.toolchain/tmp/target-vs-current-fullrom-after-pastoria-east-house.json`.

## Latest batch: Fullmoon Island sailor script exact reconstruction

- Added the target `0x012C` check and shared sail-back menu path. Reproduced all five movement stream terminators in the target's two-byte encoding. Script NARC member 281 now matches **338/338 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1 `c6cfd86d4a84da8c9f5841a17a49175bf9762b0c`. Fresh changed-NARC identity is **6,345/6,492 (97.74%)**, with 147 valid mismatches and 32 unavailable/invalid target entries excluded. This remains a scoped NARC payload metric, not overall completion or whole-ROM identity. Whole-ROM diff remains 20 named paths and 304 FAT entries. Runtime remains untested. Audits: `.toolchain/tmp/narc-coverage-after-fullmoon-island.json` and `.toolchain/tmp/target-vs-current-fullrom-after-fullmoon-island.json`.

## Eterna Forest Outside script exact reconstruction

- Matched all seven entry offsets and handler bodies in script NARC member 218 (**312/312 bytes**), including the shared repeat accessory dialogue, direct Beedrill battle setup, and separate no-Honey exit.
- Scoped changed-NARC identity after the Eterna Forest fix was 6,344/6,492 (97.72%). Runtime remains untested.

## Latest batch: Route 206 North Gate reward and script

- Matched the target helper layout and bicycle gate flow. The scientist now requires 150 seen Pokémon and awards 99 TM54 (False Swipe); the movement and script control flow also match. Script NARC member 88 matches **368/368 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1 `2f490ae7bc65ae96971a4212d60ccfe0792f415b`. Fresh changed-NARC identity is **6,343/6,492 (97.70%)**, with 149 valid mismatches and 32 unavailable/invalid target entries excluded. This remains scoped NARC payload identity, not overall completion or whole-ROM identity. Whole-ROM diff remains 20 changed named paths and 304 FAT entries; runtime remains untested. Audits: `.toolchain/tmp/narc-coverage-after-route206-north-gate.json` and `.toolchain/tmp/target-vs-current-fullrom-after-route206-north-gate.json`.

## Latest batch: Mt. Coronet 2F Looker script

- Reordered Looker's entry and the shared reward/dialogue helpers to match the target's relative branch layout. Script NARC member 224 now matches all **504/504 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1 `f6e4b4535f9dfa0111cdcc4e08fd259d1149bb9e`. Fresh changed-NARC identity is **6,342/6,492 (97.69%)**, with 150 valid mismatches and 32 unavailable/invalid target entries excluded. This remains a scoped NARC payload metric, not overall completion or whole-ROM identity. The ROM diff remains 20 changed named paths and 304 FAT entries; runtime remains untested. Audits: `.toolchain/tmp/narc-coverage-after-mt-coronet2f.json` and `.toolchain/tmp/target-vs-current-fullrom-after-mt-coronet2f.json`.

## Latest batch: Cycle Shop reference script

- Reconstructed the target Pokéfan scene: close the first message, play the exclamation movement, show imported message 7, and award one Dawn Stone. Moved the manual and Galactic-dialogue helpers after the five entry scripts to match target control flow. Script NARC member 78 now matches all **218/218 bytes**.
- Full US Rev 0 ROM build succeeded; SHA-1 `e29155b48a3a46022ba350916ef49e3bbcf9b640`. Fresh changed-NARC identity is **6,341/6,492 (97.67%)**, with 151 valid mismatches and 32 unavailable/invalid target entries excluded. This is scoped NARC payload identity, not overall completion or whole-ROM identity. The whole-ROM diff remains 20 changed named paths and 304 FAT entries; runtime remains untested. Audits: `.toolchain/tmp/narc-coverage-after-cycle-shop.json` and `.toolchain/tmp/target-vs-current-fullrom-after-cycle-shop.json`.

## Hall-of-Fame script: restore target and clean-ROM parity

- Removed the extra `ClearFlag FLAG_AWAKENED_REGIGIGAS` from the Hall-of-Fame reset path. The rebuilt member 198 now matches both the clean Platinum and Renegade target payloads at **708/708 bytes**.
- Rebuilt the full US Rev 0 ROM successfully. SHA-1: `e769a4e06fdbebc20df1254e313f067cd086fd8a`. The Renegade-specific NARC coverage remains **6,340/6,492 (97.66%)** because member 198 is unchanged between the clean and target ROMs and therefore outside that metric's denominator. Full-ROM diff remains 20 named paths and 304 FAT entries.
- Reports: `.toolchain/tmp/narc-coverage-after-hall-of-fame.json` and `.toolchain/tmp/target-vs-current-fullrom-after-hall-of-fame.json`.

## Poffin House reporter script exact reconstruction

- Placed `AddReporter` immediately before `CollectorFinish`, matching the reference's local branch target and trailing helper layout. Restored the two fade commands to the target's default black color. Script member 118 now matches all **365/365 bytes**.
- Rebuilt the full US Rev 0 ROM successfully. SHA-1: `ee99b55089f0d232c0e10089659d4e5c3c48534f`. Fresh changed-NARC identity is **6,340/6,492 (97.66%)**; 152 entries differ and 32 invalid/unavailable target entries are excluded. This is NARC payload identity, not overall implementation completion.
- The full-ROM comparison remains non-identical: 20 changed named paths and 304 changed FAT entries. The reference reports revision 1 while this build is US Rev 0. Reports: `.toolchain/tmp/narc-coverage-after-poffin-house-exact.json` and `.toolchain/tmp/target-vs-current-fullrom-after-poffin-house-exact.json`.

## Pastoria City Gym script exact reconstruction

- Reordered Wake's badge/reward/loss helpers after the seven target entry scripts and removed the unreachable `End` after the reward jump. Corrected the reward to one HM07 (Waterfall), as encoded by the target, instead of TM55 ×99. Script member 125 now matches all **481/481 bytes**.
- Fresh changed-NARC identity is **6,339/6,492 (97.64%)**, with 153 valid mismatches and 32 unavailable/invalid target entries excluded. This remains a NARC payload identity metric only. Audit after the latest full archive rebuild attempt: `.toolchain/tmp/narc-coverage-after-current-rebuild.json`.
- The full ROM build now succeeds when `SKREW_LIBDIR` points to `tools/metroskrew/lib/metroskrew` (the SDK headers), alongside `SKREW_DATADIR=tools/metroskrew/share/metroskrew`. The new US Rev 0 ROM is `build/pokeplatinum.us.nds`, SHA-1 `6c8d698cc2c3b8d40252f3f27c42bde0396f4345`. Against the reference ROM (SHA-1 `d4ee068b7e0a19a848436369f145e3154afe13ca`), the whole-ROM audit reports 20 changed named paths and 304 changed FAT entries; it is not byte-identical. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/target-vs-current-fullrom-after-build.json`.

## Veilstone City Gym script exact reconstruction

- Moved Maylene's TM60/repeat/loss helpers after the guide, statue, and three poster entry scripts, matching the target's seven-entry layout. Script NARC member 137 now matches all **451/451 bytes**.
- Fresh changed-NARC identity is **6,338/6,492 (97.63%)**, with 154 valid mismatches and 32 unavailable/invalid target entries excluded. This remains a NARC payload identity metric only. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-gym-script.json`.
- Full ROM rebuild and emulator behavior remain outstanding; the current full build still fails at the SDK precompiled-header target because host `gcc` receives CodeWarrior-only flags.

## Oreburgh City Gym script exact reconstruction

- Reordered the Gym Leader helper flows after the Gym Guide and statue handlers to match the reference entry layout; removed three trailing alignment bytes. Script NARC member 52 now matches all **401/401 bytes**.
- Fresh changed-NARC identity is **6,337/6,492 (97.61%)**, with 155 valid mismatches and 32 unavailable/invalid target entries excluded. This remains a NARC payload identity metric only. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-city-gym-script.json`.
- The full ROM build is still blocked at the SDK precompiled-header target because host `gcc` receives CodeWarrior-only flags. Runtime is untested.

## Oreburgh City Middle House Move Deleter exact reconstruction

- Rebuilt the target one-time introduction flag, yes/no branches, party/move selection, target cancellation paths, and forgotten-move fanfare using native script commands. Script NARC member 64 now matches all **323/323 bytes**.
- Fresh changed-NARC identity is **6,336/6,492 (97.60%)**, with 156 valid mismatches and 32 unavailable/invalid target entries excluded. This is NARC payload identity only. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-middle-house-script.json`.
- The full ROM build remains blocked after archive packing: the SDK precompiled-header target invokes host `gcc` with CodeWarrior-only flags. Emulator behavior remains untested.

## Solaceon Ruins Room 1 Psychic Master script exact

Rebuilt the Psychic Master flow from the reference: one Psychic-type party member, Mind Plate reward, persistent flag `0x08EB`, target repeat and decline dialogue, and party healing after a loss. Script member 250 now matches all **271/271 bytes**. Changed-NARC identity is **6,335/6,492 (97,58 %)**; 157 valid mismatches and 32 unavailable/invalid target members remain. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-ruins-room1-script.json`.

## Solaceon Northeast House: Jirachi wish script exact

Reordered the wish sequence and species-response handlers to target offsets. Ponyta, Rapidash, Moltres, Quilava, and Infernape follow the successful wish path; Magmar, Slugma, and Magmortar use the reference rejection dialogue instead. Script member 1082 now matches all **404/404 bytes**. Changed-NARC identity is **6,334/6,492 (97,57 %)**, with 158 valid mismatches and 32 unavailable/invalid target members excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-northeast-jirachi-exact.json`.

## Route 204 North script exact reconstruction

Reordered the Ace Trainer gift, signpost and three Galactic Grunt handlers to target offsets, retained the target TM78 reward, and restored the unreferenced signpost byte block found in the reference. Script member 431 now matches all **238/238 bytes**. Changed-NARC identity is **6,333/6,492 (97,55 %)**; 159 valid mismatches and 32 unavailable/invalid target members remain. Full-ROM and runtime validation remain open. Audit: `.toolchain/tmp/narc-coverage-after-route204-north-exact.json`.

## Route 219 Water Master challenge: target script exact

Corrected the reward to `ITEM_SPLASH_PLATE`, restored the target loss recovery (heal and dialogue), used target flag `0x08E8`, matched the target challenge/decline branches, and removed the final two alignment bytes. Script member 477 now matches all **266/266 bytes**. The map-script NARC audit is **6,332/6,492 (97,54 %)** with 160 mismatches and 32 unavailable/invalid target members excluded. Full-ROM rebuild and runtime validation remain open. Audit: `.toolchain/tmp/narc-coverage-after-route219-exact.json`.

## Iron Island B3F: Regi-Ruinen-Warp und Plattformlift

Der Warp zur Eisen-Ruine folgt jetzt den Referenzbedingungen: Relicanth und Wailord im Team sowie `FLAG_GALACTIC_LEFT_LAKE_VALOR`. Plattformlift-Initialisierung und Eisen-Ruinen-Zustandsreset bleiben erhalten. Skriptmitglied 330 stimmt mit 141/141 Bytes bytegenau überein. NARC-Byteidentität: **6.331/6.492 (97,52 %)**; 161 Abweichungen und 32 ungültige oder nicht verfügbare Zielmitglieder bleiben. Karten-Skriptarchiv erfolgreich gebaut; vollständiger ROM-Build und Emulatorprüfung sind offen. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-b3f-exact.json`.

## Route 225: Heather-Kampfablauf

Heather fragt vor dem optionalen Kampf, spielt nach einem Sieg die Badge-Fanfare und verwendet Ziel-Flagge `0x08C9` für den wiederholten Dialog. Ablehnungs-, Niederlagen- und Nachkampfpfade entsprechen der Referenz. Skriptmitglied 486 stimmt mit 186/186 Bytes bytegenau überein.

## Route 230: Luna-Kampfablauf

Luna fragt jetzt vor dem Kampf, spielt nach dem Sieg die Badge-Fanfare und verwendet die Ziel-Flagge `0x08CE` für den wiederholten Dialog. Die Verlier- und Ablehnpfade sind gemäß Referenz eingebunden. Skriptmitglied 1123 stimmt mit 205/205 Bytes bytegenau überein. NARC-Byteidentität: **6.330/6.492 (97,50 %)**; 162 Abweichungen und 32 ungültige oder nicht verfügbare Zielmitglieder bleiben. Karten-Skriptarchiv erfolgreich gebaut; vollständiger ROM-Build und Emulatorprüfung sind offen. Audit: `.toolchain/tmp/narc-coverage-after-route230-luna-exact.json`.

## Mt. Coronet 1F Nord, Raum 2: Eisberg-Ruinen-Warp

Die Warp-Freischaltung prüft jetzt die Zielbedingungen: Relicanth und Wailord im Team sowie `FLAG_GALACTIC_LEFT_LAKE_VALOR`. Die bestehende Regi-Ruinen-Zustandsrücksetzung bleibt erhalten. Skriptmitglied 233 stimmt mit 116/116 Bytes bytegenau überein. NARC-Byteidentität: **6.330/6.492 (97,50 %)**; 162 Abweichungen und 32 ungültige oder nicht verfügbare Zielmitglieder bleiben. Karten-Skriptarchiv erfolgreich gebaut; vollständiger ROM-Build und Emulatorprüfung sind offen. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-north-ruins-exact.json`.

## Route 218 Tor nach Jubelstadt: zehn Dive Balls zum Old Rod

Der Fischer vergibt jetzt zusätzlich zehn Dive Balls mit dem Old Rod und verwendet den vorhandenen Zieltext dazu. Die Routinen wurden in Zielreihenfolge angeordnet; Skriptmitglied 475 stimmt mit 214/214 Bytes bytegenau überein. NARC-Byteidentität: **6.327/6.492 (97,46 %)**; 165 Abweichungen und 32 ungültige oder nicht verfügbare Zielmitglieder bleiben. Karten-Skriptarchiv erfolgreich gebaut; vollständiger ROM-Build und Emulatorprüfung sind offen. Audit: `.toolchain/tmp/narc-coverage-after-route218-diving-balls-exact.json`.

## Solaceon Ruins, Raum 2: Choice-Scarf-Geschenk und Skriptmitglied bytegenau

Der Hiker gibt jetzt den in der offiziellen Dokumentation angegebenen Choice Scarf statt eines Green Shard. Die Handler stehen in der Referenzreihenfolge; außerdem entfiel ein unerreichbarer `End` nach einem unbedingten Sprung. Skriptmitglied 253 stimmt mit 216/216 Bytes bytegenau überein. NARC-Byteidentität: **6.326/6.492 (97,44 %)**; 166 Abweichungen und 32 ungültige oder nicht verfügbare Zielmitglieder bleiben. Karten-Skriptarchiv erfolgreich gebaut; vollständiger ROM-Build und Emulatorprüfung sind offen. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-ruins-script-correction.json`.

## Canalave City Southeast House: Skriptmitglied bytegenau

Die Lass-Handler-Routine steht jetzt vor den Hilfsroutinen des Ass-Trainers, wie in der Referenz. Die abschließenden drei Füllbytes wurden entfernt; Skriptmitglied 45 stimmt mit 121/121 Bytes bytegenau überein. NARC-Byteidentität: **6.324/6.492 (97,41 %)**, 168 Abweichungen und 32 ungültige oder nicht verfügbare Zielmitglieder ausgeschlossen. Das ist weiterhin ausschließlich ein Vergleich geänderter NARC-Mitglieder. Karten-Skriptarchiv erfolgreich gebaut; vollständiger ROM-Build und Emulatorprüfung sind offen. Audit: `.toolchain/tmp/narc-coverage-after-canalave-southeast-script-exact.json`.

## Route 206 Cycling Road Südtor: Skriptmitglied bytegenau

Force-Biking-Handler, On-Frame-Helfer, `GoThroughMtCoronet` und Bewegungsdaten stehen jetzt in der Referenzreihenfolge. Skriptmitglied 436 stimmt mit 264/264 Bytes bytegenau überein. NARC-Byteidentität: **6.325/6.492 (97,43 %)**, 167 Abweichungen und 32 ungültige oder nicht verfügbare Zielmitglieder ausgeschlossen. Karten-Skriptarchiv erfolgreich gebaut; vollständiger ROM-Build und Emulatorprüfung sind offen. Audit: `.toolchain/tmp/narc-coverage-after-route206-script-exact.json`.

## Twinleaf Rival House 2F: Skriptreihenfolge

Die Wii- und PC-Handler stehen jetzt vor den Bewegungsdaten wie in der Referenz. Dadurch stimmt Skriptmitglied 1054 mit 184/184 Bytes bytegenau überein. Die NARC-Byte-Identität beträgt 6.323/6.492 (**97,40 %**); 169 Skriptmitglieder weichen noch ab, 32 ungültige oder nicht verfügbare Zielmitglieder sind ausgeschlossen. Alle verbleibenden Unterschiede liegen in `scr_seq.narc`. Das ist ein NARC-Bytevergleich und kein Gesamtfortschritt der Rekonstruktion. Kartenarchive wurden gebaut; vollständiger ROM-Build und Emulatorprüfung sind ungeprüft. Audit: `.toolchain/tmp/narc-coverage-after-twinleaf-rival-house-script-order.json`.

## Wayward Cave 1F: Mira-Quest und Gabite-Ereignisse

Ergänzt das fehlende Crimson-Ribbon-Objekt an `(72,11)` und die drei Koordinationsereignisse. Die Quest-Skripte behandeln Miras Bitte, das Verlassen und Wiederkehren, das Finden des Bands sowie die Level-25-Gabite-Begegnungen. Eventmitglied 273 stimmt vollständig mit 1.112/1.112 Zielbytes überein. Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `7a931dd4ce0053c8188b652717e381ee87d3da57`. Die NARC-Byte-Identität beträgt 6.317/6.492 (**97,30 %**), mit 175 verbleibenden Abweichungen und 32 ausgeschlossenen ungültigen Zielmitgliedern. Mira vergibt nach Fund des Bands TM85; bei voller Tasche bleibt das Bandobjekt verfügbar. Das Map-Skriptmitglied 318 ist 924/960 Bytes und noch nicht bytegenau; Laufzeitverhalten ist ungeprüft.

## Mt. Coronet 1F Süd: Cyrus-Zwischensequenz

Die sieben Bewegungsblöcke der Cyrus-Szene wurden in die Referenzreihenfolge gebracht; dadurch stimmen die relativen Skriptziele überein. Skriptmitglied 223 ist jetzt bytegenau. Die NARC-Byte-Identität beträgt 6.322/6.492 (**97,38 %**); 170 Mitglieder im Skriptarchiv weichen noch ab. Die Szene wurde nicht im Emulator geprüft. Voll-ROM-Build und Save-Kompatibilität bleiben ungeprüft.

## Grand Lake Route 213 Lobby: Hotelgäste

Die fehlenden Gäste (Schwarzgurt und Wanderer) wurden ergänzt und die Zielposition des Ass-Trainers korrigiert. Eventmitglied 362 stimmt mit 200/200 Zielbytes überein. Die NARC-Byte-Identität beträgt 6.321/6.492 (**97,37 %**). Skriptmitglied 462 ist 212/312 Bytes und noch nicht exakt; Laufzeit ungeprüft. Der vollständige ROM-Build scheitert weiterhin beim MWCC-Aufruf für `src/string_template.c`; die Kartenarchive wurden erfolgreich gebaut. Audit: `.toolchain/tmp/narc-coverage-after-grand-lake-lobby.json`.

## Old Chateau Dining Room: Geisterfiguren

Die drei Zielobjekte der Geisterszene (Maid und zwei alte Männer) sowie ihre Skriptplätze wurden ergänzt. Eventmitglied 285 stimmt jetzt bytegenau mit 240/240 Zielbytes überein. Die NARC-Byte-Identität beträgt 6.320/6.492 (**97,35 %**). Das Map-Skriptmitglied 333 ist mit 152/468 Bytes weiterhin stark unvollständig; die zusätzlichen Interaktionen sind Platzhalter und Laufzeit ungeprüft. Der vollständige ROM-Build scheitert weiterhin beim MWCC-Aufruf für `src/string_template.c`; Kartenarchive wurden erfolgreich gebaut. Audit: `.toolchain/tmp/narc-coverage-after-old-chateau-dining.json`.

## Route 212 Nord: Team-Galactic-Szene und TV-Team

Die fehlenden zehn Zielobjekte, beide Koordinationsereignisse, die versteckten Story-Flags und die Team-Galactic-/TV-Dialoghandler wurden ergänzt. Eventmitglied 353 stimmt jetzt bytegenau mit 1.444/1.444 Zielbytes überein. Die NARC-Byte-Identität beträgt 6.319/6.492 (**97,34 %**). Das Map-Skriptmitglied 453 ist 908/1.540 Bytes und noch nicht exakt; die Szenensteuerung ist daher nur teilweise rekonstruiert. Laufzeit ungeprüft. Ein vollständiger ROM-Build scheitert weiterhin beim MWCC-Aufruf für `src/string_template.c`; Kartenarchive wurden erfolgreich gebaut. Audit: `.toolchain/tmp/narc-coverage-after-route-212-north.json`.

## Pokémon Mansion: Zimmer der Dienstmädchen

Ergänzt die vier in der Referenz fehlenden Figuren (befreite Maid, gestresste Maid, Jigglypuff und befreite Dame) samt Zieltexten und Sichtbarkeits-Flags. Das Eventmitglied 355 stimmt bytegenau mit der Referenz überein. Die NARC-Byte-Identität beträgt jetzt 6.318/6.492 (**97,32 %**), also eine weitere exakt abgeglichene Archivposition. Der vollständige ROM-Build scheitert derzeit beim unveränderten `src/string_template.c`-MWCC-Aufruf; die Kartenarchive einschließlich `zone_event.narc` und `scr_seq.narc` wurden erzeugt. Die ROM-Datei hat daher noch den SHA-1 des letzten erfolgreichen Builds `7a931dd4ce0053c8188b652717e381ee87d3da57`. Laufzeitverhalten ist ungeprüft. Audit: `.toolchain/tmp/narc-coverage-after-pokemon-mansion-room.json`.

# Reconstruction Progress

## Fullmoon Island Forest: Latias und Latios

- Ergänzt den nach Cresselia sichtbaren Felsen und die beiden ausgeblendeten Zielobjekte. Eventmitglied 254 stimmt vollständig mit 200/200 Zielbytes überein.
- Der Felsen prüft Soul Dew und die Blickrichtung; die rote/blaue Auswahl startet Latias/Latios auf Level 68 und erlaubt neue Kämpfe nach Flucht bis zum Fang. Scriptmitglied 282 bleibt unvollständig (480 statt 712 Zielbytes); Laufzeit ungeprüft.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `5f613fd2547dea9653285eece5951bb0b4c8758b`. Scoped changed-NARC-Identität: 6.316/6.492 (**97,29 %**), 176 Abweichungen und 32 nicht verfügbare Zielmitglieder ausgeschlossen. Dies ist NARC-Byte-Identität, kein Gesamtfortschritt oder ROM-Identität. Audit: `.toolchain/tmp/narc-coverage-after-fullmoon-latias-latios.json`.

## Victory Road 1F: Heil-NPCs und Route-224-Sammler

- Collector-Objekt an die Zielposition verschoben, den zusätzlichen Route-224-Sammler, beide Heil-NPCs sowie den Ziel-Koordinatentrigger ergänzt. Eventmitglied 238 stimmt mit 728/728 Bytes bytegenau überein.
- Beide Krankenschwestern heilen die Gruppe mit den Zieltexten. Der Koordinatentrigger setzt `VAR_SPIRITOMB_COUNTER` auf 1 und zeigt „Hold it!“; der neue Collector verwendet den vorhandenen Route-224-Hinweis. Scriptmitglied 267 bleibt unvollständig (208 statt 412 Zielbytes); Laufzeit ungeprüft.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `5e62ca97aa9f44f358d5eecec0565936f0d7a788`. Scoped changed-NARC-Identität: 6.315/6.492 (**97,27 %**), 177 Abweichungen und 32 nicht verfügbare Zielmitglieder ausgeschlossen. Dies ist NARC-Byte-Identität, kein Gesamtfortschritt oder ROM-Identität. Audit: `.toolchain/tmp/narc-coverage-after-victory-road-1f-support.json`.

## Solaceon Ruins Room 7: Jirachi-Wunsch

- Map-Eventmitglied 235 wurde um den Ziel-Schriftzug, die verborgene Jirachi-Figur und den außerhalb der Karte positionierten Jigglypuff ergänzt; nach Korrektur der Blickrichtungen stimmt der Datensatz bytegenau mit 312/312 Bytes überein.
- Der native Ablauf verwendet die drei vorherigen Wunsch-Flags `0x08DA`–`0x08DC`, fordert Jigglypuff zum Singen auf und startet Jirachi auf Level 40. Scriptmitglied 264 bleibt unvollständig (353 Built-Bytes vs. 608 Ziel-Bytes); Laufzeitverhalten ist ungeprüft.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `a9f566a1fa71759acbde45abb832d7d4e3664fd9`. Scoped changed-NARC-Identität: 6.314/6.492 (**97,26 %**), 178 Abweichungen und 32 nicht verfügbare Zielmitglieder ausgeschlossen. Das ist NARC-Byte-Identität, kein Gesamtfortschritt oder ROM-Identität. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-ruins-jirachi-final2.json`.

## Celestic Town: Ruineninschrift

- Das fehlende Interaktionsfeld bei `(463, 529)` wurde ergänzt und hinter dem versteckten Item in die Zielreihenfolge gesetzt. Eventmitglied 421 stimmt nun bytegenau mit 680/680 Bytes überein. Das Feld verwendet den vorhandenen Ruinen-Text; Scriptmitglied 1086 bleibt insgesamt abweichend, Laufzeit ist ungeprüft.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `6a32faf28579af27c03f9f81ab7a9614fd20dcca`. Scoped changed-NARC-Identität: 6.313/6.492 (**97,24 %**), 179 Abweichungen und 32 nicht verfügbare Zielmitglieder ausgeschlossen. Das ist NARC-Byte-Identität, kein Gesamtfortschritt und keine Byte-Identität der kompletten ROM. Audit: `.toolchain/tmp/narc-coverage-after-celestic-ruins-inscription-final.json`.

## Oreburgh Gate 1F: Ground-Type Master

- Oreburgh Gate 1F now matches the target event layout: the eight extra Rock Smash objects were removed, Picnicker Diana and Camper Curtis were aligned, and the hidden Ground-Type Master was added. Event member 251 matches all 196 target bytes.
- Added the one-Ground-type party challenge against Renegade trainer 1041 Dexter, the Earth Plate reward, and the repeat/decline/loss dialogue paths. Script member 279 remains different (424 built bytes vs. 488 target bytes); emulator behavior is untested.
- Full US Rev 0 build succeeded, SHA-1 `45f3ccc3f3a979cf7e2c6d17d7019641bb01ef22`. Scoped changed-NARC identity is 6,312/6,492 (**97.23%**); 180 members differ and 32 unavailable target entries are excluded. This is NARC payload identity, not overall implementation completion or full-ROM identity. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-gate-type-master.json`.

## Survival Area: zusätzliches Rivalenobjekt entfernt

- Das Referenzarchiv enthält kein Barry-Objekt in Survival Area. Das überschüssige lokale Objekt wurde entfernt; Eventmitglied 429 stimmt nun bytegenau mit 468/468 Bytes überein.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `88f47e5c947f9fad900871a2dbbc22a25346f9d4`. Scoped NARC-Byte-Identität: 6.311/6.492 (**97,21 %**), 181 Abweichungen und 32 nicht verfügbare Zielindizes ausgeschlossen. Audit: `.toolchain/tmp/narc-coverage-after-survival-area-no-rival.json`.

## Solaceon Town: Lucian gifts TM29

- Lucian now appears at the target coordinate trigger, walks in, gives TM29 Psychic (target quantity 99), and exits; target text and the existing Add Item common script are reused. Zone-event member 412 matches all 880 target bytes. Script member 1076 is 812 bytes in the build vs. 804 target bytes, so it remains non-identical; emulator behavior is untested.
- Full US Rev 0 build succeeded, SHA-1 `e8736fb496c0acc341a2a1ae64114e12f674e33f`. Scoped changed-NARC identity is 6,310/6,492 (**97.20%**), with 182 mismatches and 32 unavailable target entries excluded. This is archive payload identity, not overall implementation or full-ROM identity. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-lucian.json`.

## Route 216: Straßensperre nach Route 217

- Zwei Arbeiter mit Zielpositionen, Flag und Dialogen für die Wetter-Sperre hinzugefügt. Eventmitglied 369 ist exakt: 668/668 Bytes. Scriptmitglied 469 bleibt geringfügig verschieden; Laufzeitverhalten ist nicht im Emulator geprüft.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `cdf02c258c199815aa3caa540c3acea3a2448f55`. Scoped NARC-Byte-Identität: 6.298/6.492 (**97,01 %**), 194 gültige Zielmitglieder unterscheiden sich, 32 ungültige oder nicht verfügbare Zielindizes ausgeschlossen. Audit: `.toolchain/tmp/narc-coverage-after-route216-workers.json`.

## Twinleaf Rival House: Palmer

- Palmers Objekt samt Zielposition und Sichtbarkeitsflag ergänzt. Die Mutter erhält den Text für Palmers Anwesenheit; Palmers Begrüßung ist als native NPC-Interaktion eingebunden. Eventmitglied 391 ist exakt: 104/104 Bytes. Scriptmitglied 1053 bleibt abweichend; Laufzeitverhalten ist nicht im Emulator geprüft.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `0f93004ac866929ce6a7d95d0ca52ad0b422ecca`. Scoped NARC-Byte-Identität: 6.297/6.492 (**97,00 %**), 195 gültige Zielmitglieder unterscheiden sich, 32 ungültige oder nicht verfügbare Zielindizes ausgeschlossen. Audit: `.toolchain/tmp/narc-coverage-after-palmer-home.json`.

## Route 207: Psychic und Cycling Road

- Gegenpart, Radfahrer und Rock-Master auf die Zielwerte gesetzt; Psychic-NPC und Koordinaten-Event ergänzt. Die Ziel-IDs für Psychic, Auslöser, Honigbaum und Rock-Master sind in nativer Reihenfolge abgebildet. Eventmitglied 339 ist exakt: 1.140/1.140 Bytes. Die vollständige Story- und Kadabra-Logik ist nicht im Emulator geprüft; Scriptmitglied 438 bleibt insgesamt verschieden.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `62634902d9e787a100329affc71352b0c2f93806`. Scoped NARC-Byte-Identität: 6.296/6.492 (**96,98 %**), 196 gültige Zielmitglieder unterscheiden sich, 32 ungültige oder nicht verfügbare Zielindizes ausgeschlossen. Audit: `.toolchain/tmp/narc-coverage-after-route207-psychic.json`.

## Route 212 Süd: Crasher Wake

- Crasher Wakes Zielobjekt, verborgenes Flag, Position und einmaliges Koordinaten-Event ergänzt; die einmaligen Textpassagen und das Story-Flag sind nativ eingebunden. Eventmitglied 357 ist exakt: 1.684/1.684 Bytes. Das Script ist noch nicht semantisch oder im Emulator geprüft.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `fcbdec85ff801abf296076902ad413a5c2b56c32`. Scoped NARC-Byte-Identität: 6.295/6.492 (**96,97 %**), 197 gültige Zielmitglieder unterscheiden sich, 32 ungültige oder nicht verfügbare Zielindizes ausgeschlossen. Scriptmitglied 457 bleibt abweichend: 615 statt 828 Bytes. Audit: `.toolchain/tmp/narc-coverage-after-route212-wake.json`.

## Route 206 Cycling Road Südtor

- Fünf männliche NPCs mit Zielgrafik, Wanderbewegung, Flag „Fahrrad erhalten“, Zielkoordinaten und gemeinsamem Text „Today, we’re dancing for no reason“ ergänzt. Der vorhandene Battle Girl NPC steht nun auf der Zielposition. Eventmitglied 337 ist exakt: 376/376 Bytes.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `60cc3c412b6b2ec58dcf701de945b1148fdcd593`. Der scoped NARC-Audit liegt bei 6.294/6.492 (**96,95 %**); 198 gültige Zielmitglieder unterscheiden sich weiterhin und 32 ungültige oder nicht verfügbare Zielindizes sind ausgeschlossen. Dies ist NARC-Byte-Identität, kein Gesamtfortschritt. Scriptmitglied 436 ist trotz passender Größe noch nicht vollständig bytegleich; Laufzeitverhalten ist nicht im Emulator geprüft. Audit: `.toolchain/tmp/narc-coverage-after-cycling-road-dancers-final.json`.

## Route 204 North Galaktik-Rüpel

- Die drei im Ziel fehlenden Rüpel sind als native Map-Objekte samt Zielgrafiken, versteckendem Flag, Koordinaten und Dialogen ergänzt. `zone_event.narc` Mitglied 332 entspricht jetzt allen 508 Zielbytes; Scriptmitglied 431 bleibt wegen bereits abweichender Route-204-Skriptbereiche insgesamt verschieden. Laufzeitverhalten ist nicht im Emulator geprüft.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `7b443829fd8f21bc4f8717292d0920fb38511556`. Der frische NARC-Audit steht bei 6.293/6.492 (**96,93 %**), 199 gültige Zielmitglieder unterscheiden sich weiterhin; 32 ungültige oder nicht verfügbare Zielindizes sind ausgeschlossen. Dies ist NARC-Byte-Identität, kein Gesamtfortschritt. Audit: `.toolchain/tmp/narc-coverage-after-route204-grunts-exact.json`.

## Eterna Forest Outside Beedrill swarm

- Added the reference's Worker and three Bug Catchers, gated by `FLAG_TRAVELED_WITH_CHERYL`, and restored the two dialogue handlers. The two new handlers match their target script bodies byte-for-byte; zone-event member 200 matches all 536 target bytes.
- The full ROM rebuild succeeded; SHA-1 is `638eeac604d9f979f7d250c1e44926d1b72c75c9`. Fresh extraction and audit report 6,283/6,492 changed NARC payloads byte-identical (**96.78%**), with 209 valid mismatches and 32 unavailable target entries excluded. This is not overall game completion. Script member 218 still differs overall because the existing Breeder and Honey Tree bodies differ from target; the two added 19-byte bodies themselves match. Runtime behavior remains untested. Audit: `.toolchain/tmp/narc-coverage-after-eterna-beedrill.json`.

## Arbeitsstand (aktualisiert 2026-12-16)

- Ziel ist Pokémon Renegade Platinum v1.3.0 Complete auf Basis von `pret/pokeplatinum`, Upstream-Commit `79f40c44924565dc1e88a498db9728f633dabe01`, Branch `codex/renegade-platinum-reconstruction`.
- Der aktuelle vollständige US-Rev.-0-Quellbuild ist `build-verify-final/pokeplatinum.us.nds`, SHA-1 `1401dfc2af59755074c2b91eea1ac0afd77cf857`. Die Referenz-ROM hat SHA-1 `d4ee068b7e0a19a848436369f145e3154afe13ca`.
- Der frische ROM-Audit bestätigt **53.301/53.301 gültige NARC-Nutzdaten (100 %)**. Die 32 Member außerhalb der deklarierten GMIF-Länge, aber innerhalb der NitroFS-Datei, sind enthalten. Pfade und FAT-Zuordnungen stimmen überein. ARM7 und alle weiteren Nicht-NARC-Dateien stimmen überein. ARM9 und 116 von 122 Overlays weichen binär ab; diese Codeunterschiede sind nicht vollständig semantisch erklärt. Keine Gesamtquote für die Rekonstruktion ist belegt.
- Alle acht Arenaleiter, die fünf Liga-Kämpfe, der erste Starterpfad, acht Vorentwicklungswege, mehrere legendäre Begegnungen und weitere Spielstandabläufe haben begrenzte Emulatorprüfungen. Legacy-Migration ist an 4/4 dokumentierten Centern mit vorbereiteten Spielständen geprüft. Ein vollständiger Spieldurchlauf und echte Spielstände der Versionen 1.0.0 bis 1.0.3 fehlen.
- Die aktuellen Prüfer zur GBA-Migration vergleichen acht Tabellen, sieben Routinen und deren Aufrufkette. Das belegt ausgewählte Binärbereiche und ersetzt keinen Test der tatsächlichen GBA-Übertragung.
- Neue Änderungen müssen den nativen Build aktuell halten und offene Code-, Ressourcen- und Laufzeitunterschiede im Bericht festhalten. Die detaillierten älteren Einträge darunter sind Verlauf, keine Beschreibung des heutigen Stands.

- Route 224 now includes the reference nurse at `(879,557)` and the dynamic Dawn/Lucas counterpart at `(908,492)`. The nurse heals the party; the counterpart selects one of the existing level-69 Renegade teams 975–980 from player gender and starter, then hides after a win using target flag `0x0A12`. Zone-event member 385 matches all 972 target bytes. Route 224 script member 485 remains incomplete (1,976 built bytes vs. 2,900 target bytes); the handlers compile but have not been tested in an emulator. Full ROM SHA-1 `981e7a2f7e5ffe7e709ab1c27c1505b3f0f3f61f`; scoped changed-NARC identity 6,308/6,492 (97.17%), not overall completion. Audit: `.toolchain/tmp/narc-coverage-after-route224-complete-final.json`.
- Follow-up bytecode audit: target script member 485 has nine relative entry pointers. Target zone-event member 385 references local script IDs 3–8 (other references are global trainer/visible-item script ranges); entry 9 at byte offset `0x270` has no direct event reference. A raw scan found no relative pointer in the same member targeting that entry. Its role remains unresolved, so this alone does not establish a missing active event. The member’s remaining byte difference is still open.

## Old Chateau Gengar script exact reconstruction

- Matched target script member 339 byte-for-byte (240/240 bytes), including the slow fade, waits around Gengar’s cry, legendary battle command, capture/repeat dialogue, and shared script branch layout. The target leaves the encounter available after a blackout; state advances after a won battle.
- Full US Rev 0 build succeeded; SHA-1 `de6062871a246f7679521aa042694f121171c34e`. Fresh changed-NARC identity is 6,309/6,492 (**97.18%**), with 183 mismatches and 32 unavailable target entries excluded. This remains a scoped archive byte-identity metric, not overall completion. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-oldchateau-gengar-exact-final.json`.

## Baseline build and reference ROM

- A clean Pokémon Platinum US Rev 0 ROM is available in the workspace as `../Pokemon - Platinum Version (USA).nds`; SHA-1 `ce81046eda7d232513069519cb2085349896dec7` matches the upstream Rev 0 hash exactly. Do not add it to Git.
- System `make`, compilers, and `sudo` are unavailable, so task-local Fedora build tools were unpacked under `.toolchain/` without changing upstream source. The upstream build completed successfully as US Rev 1.
- `build/pokeplatinum.us.nds` SHA-1 is `0862ec35b24de5c7e2dcb88c9eea0873110d755c`, an exact match to the upstream documented US Rev 1 hash.
- The official v1.3.0 patch was applied to the clean US Rev 0 ROM. Reference ROM SHA-1: `d4ee068b7e0a19a848436369f145e3154afe13ca`. Both clean and patched ROMs remain outside Git.
- The official `RenegadePlatinumV130.zip` package was downloaded from Drayano's linked Google Drive folder. Its SHA-256 is `6f66647d134b19369157876879ef9a90458dba0e94208e896d87818cbf55ce8b`. It is stored outside the Git checkout at `../reference-material/official-release/`. The package contains xdelta patches and documentation; the official documentation, changelog, patch readmes, and patching guide have been extracted beside it.
- Direct Pastebin downloads return HTTP 403, but the official package's copies of those documents were acquired successfully. The community wiki remains available for cross-checking.

## Acquired sources

- Upstream source repository: `pokeplatinum/` at the commit above.
- Community documentation repository: `../renegade-platinum-wiki/`, commit `7e8956b8f138deaece1ed9c3ee7be22dc1437438`. It contains v1.3.0 text documents for Pokémon, moves, types, evolution, trainers, wild Pokémon, items, NPCs, trades, special events, FAQs, and changelog, plus location reference pages. These are secondary sources pending comparison with Drayano's release package.
- The brief's PokéDaisy URL, `lidor30/pokedaisy`, returned GitHub 404 during clone attempt; research is pending.

## Differential progress

- Built the unmodified upstream source as US Rev 1 and US Rev 0 and verified exact documented SHA-1 values for both revisions.
- Applied the official patch to the user-provided clean Rev 0 ROM; the reference ROM is outside Git.
- Added `tools/renegade/nds_diff.py` and `tools/renegade/narc_diff.py`. Initial raw comparison found 30 named NitroFS paths changed; ARM9 differs, ARM7 matches. NARC member analysis is partial and flags malformed bounds for some archives.
- Implemented zero egg cycles and imported target stats, catch/experience values, EV yields, held items, friendship, abilities, TM/HM compatibility, and type IDs into native species JSON. Rebuilt personal data matches all 508 target records byte-for-byte.
- Added Fairy type names, move types, Pokédex and battle icons, and Battle Hall selection support. The reference battle effectiveness table has no type-ID 9 rows; the native chart now leaves those combinations neutral by default (target behavior inferred from the missing entries, not emulator-tested). The rebuilt Pokédex archive has the same 130 members as the target; its only changed members are the three Fairy type resources at indices 88–90.
- Imported all 183 wild encounter records from the target NARC into the 158 native map encounter JSON files. The archive now matches all 183 target members byte-for-byte; Route 217 preserves the target 380-byte payload size.
- Updated the shiny XOR threshold to 128, giving 128 accepted values out of 65,536 (1/512), as required by the target specification.
- Imported the target Pokémon icons into 539 native PNG files (540 target icon entries, because one Unown source is reused). All 547 members of the rebuilt `pl_poke_icon.narc` now match the target byte-for-byte; `tools/renegade/import_pokemon_icons.py` verifies every NCGR round-trip before writing source assets.
- At this earlier checkpoint, the US Rev 0 ROM target built successfully with the task-local Fedora toolchain; its SHA-1 was `78cdfde6858d69829bee0c38387fb99ec4243569`.
- Fresh target comparison reports 25 changed named NitroFS paths, 306 changed FAT entries, ARM7 byte-identical, ARM9 and overlays different, and header revision 0 vs target revision 1. Of 24 compared archives, 18 have member changes (763 raw members); archive anomalies remain recorded in the comparison report. Exact coverage is 5,579/6,216 (89.75%) across shared, valid NARC member indices changed between clean Platinum and the target. It excludes 308 missing/invalid member indices, non-NARC content, engine changes, and runtime behavior; it is not overall completion.
- Current focused checks confirm: 508 species personal records exactly match the target; all 508 hatch cycles are zero; 508 learnsets, 508 evolutions, 471 move records, 501 move effect scripts, 468 move names/descriptions, and 501 move animations match; all 183 encounter records match byte-for-byte; all 446 item data records match; all 1066 trainer header records and active party payloads were independently verified against target.
- The rebuilt `pl_pokegra.narc` battle sprite/palette archive now matches all 2,964 target members byte-for-byte, and `height.narc` matches all 1,976 offset members. The 749 changed sprite archive members were imported into 1,250 native PNG/key/palette assets with exact NCGR/NCLR round-trips; 369 y-offset values in 200 `sprite_data.json` files were imported. `tools/renegade/import_pokemon_sprites.py` and `tools/renegade/import_pokemon_sprite_offsets.py` reproduce those changes. The rebuilt title logo has exact target palette and tile pixels (two normalized NCGR metadata offsets differ). The battle type icon image at archive member 236 has matching decompressed image data; only NCGR metadata offsets 8, 20, and 24–27 differ. Target member 342 has an out-of-range FAT entry and cannot be compared as a valid member.
- Added category inventories: `INVENTORY_POKEMON_MOVES.md`, `INVENTORY_TRAINERS.md`, and `INVENTORY_WORLD_ITEMS.md`.
- Added source scripts for the Jubilife random baby Egg, Trainers' School Hidden Power teller, Snowpoint evolution-item shop, Floaroma Item Fanatic, and the Floaroma Cherubi-for-Skorupi trade. Target text and event objects were imported for those maps. The eggs use the 18-species pool in official `SpecialEvents.txt`; item seller prices and item list follow official `NPCChanges.txt` and the target text. The new interactions have not been tested in an emulator.
- Corrected the other three existing trade prompts to request Ponyta for Spheal in Oreburgh, Snorunt for Chatot in Eterna, and Magikarp for Magikarp on Route 226. Their compiled message-bank members 74, 97, and 643 match the target ROM byte-for-byte; the exact text bank importer now covers thirteen NPC banks.
- Removed Heart Scale checks and payment from the Pastoria Move Relearner. Target text-bank member 140 matches byte-for-byte; the interaction still needs emulator validation.
- Added the Route 212 house's three tutor Hikers and free Route 212, Survival Area, and Snowpoint move lists. The event archive member 358 and message bank member 494 match the target byte-for-byte. Script member 458 is 804 bytes in the build versus 1,686 target bytes; the shared native tutor flow is semantically plausible but emulator behavior is untested.
- Added Route 208’s female Scientist and rare-berry shop. All twelve berries are available for $10,000 each; target event member 341 and message bank 479 match byte-for-byte, while script member 440 is 2,568 built bytes versus 1,490 target bytes. Runtime is untested.
- Added the target Canalave East House Ace Trainer relocation dialogue. Canalave message bank 62 and event member 41 now match the target byte-for-byte after correcting the resident to OBJ_EVENT_GFX_POKEFAN_M (target graphics ID 15). The Move Deleter is implemented in Oreburgh City Middle House (map event member 57), which is the target location; the similarly named West House (member 59) is unchanged. Target event member 57, text bank 78, and script member 64 (323/323 bytes) match byte-for-byte; runtime equivalence remains unverified.
- Wrote `RECONSTRUCTION_MANIFEST.md`, `VALIDATION_REPORT.md`, and `ARCHITECTURE.md`; update them as implementation and semantic/runtime validation continue.

## Nächste Arbeitsschritte

1. Die 116 abweichenden Overlays und das ARM9-Programm nach Funktionen und veränderten Tabellen weiter zuordnen. Bekannte veränderte Overlays und ihre geprüften Routinen sind bereits separat erfasst.
2. Laufzeitprüfungen über vorbereitete Einzelfälle hinausführen, insbesondere Zufallsbegegnungen, statische und Geschenk-Pokémon, Handel, Läden und weitere Story-Sperren.
3. Originale Spielstände aus Renegade-Version 1.0.0 bis 1.0.3 beschaffen oder mit offiziellen historischen Patches reproduzierbar herstellen und die vier Center-Migrationen damit prüfen.
4. Weitere Präsentationsressourcen und Tonspuren differenziell prüfen. Die Datenquote allein weist keine Gleichheit im Spielablauf nach.
5. Den nativen Build, maschinenlesbares Manifest und Prüfbericht bei jedem relevanten Quellenbatch aktuell halten.

## Umsetzungsstatus

Die Quellrekonstruktion baut eine eigenständige ROM und die 53.301 vergleichbaren NARC-Member stimmen bytegenau mit der Referenz überein. Das ist eine Datenquote und kein Prozentwert für das ganze Spiel. Die ROM selbst ist nicht bytegenau identisch. ARM9 und 116 Overlays brauchen weitere semantische Prüfung; Laufzeitabdeckung und vollständige Spielbarkeit sind nicht belegt.

## Battleground roster and challenge batch

- Recreated all 18 Battleground target object records and the warp. The 604-byte event member now matches target byte-for-byte, including the local script-table indices.
- Added static rematch handlers for all eight Gym Leaders and five partner Trainers, the Barry challenge, and gender/starter-selected Dawn or Lucas challenge teams. The nurse still gives the one-time Mysterious Invitation and offers healing on later visits.
- The Gym Guide hosts the target-order Battle Marathon. After Buck, it selects Dawn or Lucas by player gender and starter, then Cyrus and the five League teams. Target bytecode confirms 23 actual battles: 16 fixed trainers, one selected rival team, Cyrus, and five League opponents. The target dialogue says 24, so the script/text mismatch is in the reference itself; the source preserves the 23-battle behavior. It heals every three wins and at completion, then awards a Master Ball. Barry has a separate starter-dependent challenge.
- Target text member 593 is exact at 33,748 bytes; built script member 1101 is 6,536 bytes versus 2,432 target bytes. Runtime remains untested.
- Full ROM build succeeds; SHA-1 `78cdfde6858d69829bee0c38387fb99ec4243569`. Scoped exact NARC coverage is 5,579/6,216 (89.75%); it is not overall implementation completion.

## Battleground Marathon target-count audit

- The 604-byte target event member 433 binds the Gym Guide to local script ID 19. In target `scr_seq.narc` member 1101, the relative pointer for entry 19 resolves to offset `0x4D1`, where the Marathon offer begins.
- The target trainer-ID sequence contains 16 fixed opponents, six gender/starter alternatives with exactly one selected (Dawn or Lucas), Cyrus, and the five Elite Four/Champion opponents: 23 reachable trainer battles. The target's Marathon offer/completion text advertises 24, so this is a reference text/code inconsistency, not a missing source battle. Do not add a 24th battle.
- No ROM source changed in this audit. Current full-build SHA-1 remains `cfd579756a745013dcece4b4532393760fb3f9b8`; scoped NARC coverage remains 6,119/6,492 = 94.25%. Runtime behavior remains untested.


## Battleground local script index alignment

Reordered the native `ScriptEntry` table to match target local IDs for the static partners, leaders, Barry, Nurse, Marathon host, and challenge partner. Zone-event member 433 is now byte-identical (604 bytes). The script payload itself remains 6,536 bytes in the build versus 2,432 target bytes. Full US Rev 0 build succeeded (SHA-1 `ca83cf208de07f4bc4e526a43b650ce82640e273`). Fresh scoped NARC coverage is 6,211/6,492 (**95.67%**); 281 valid target-changed members remain different and 32 unavailable target entries are excluded. Battleground runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-battleground-script-order.json`.


## Pal Park Lobby target NPC events

Matched the target's Barry, Caitlin, Darach, and Professor Oak graphics; flags `0x0A0B`/`0x0A0C`; NPC positions; and local script IDs 14–16. Zone-event member 379 is byte-identical. Three reserved `End` entries occupy local IDs 5–7; their target semantics are unknown and they have no current event references. Full US Rev 0 build succeeded (SHA-1 `5b76259ee8555a135a3eed631a6be331614a3d0e`). Fresh scoped NARC coverage is 6,212/6,492 (**95.69%**); 280 valid target-changed members remain different and 32 unavailable target entries are excluded. Runtime and reserved-entry intent are unverified. Audit: `.toolchain/tmp/narc-coverage-after-pal-park-lobby-events.json`.


## Solaceon Day Care batch

- Added the Farmer/Rancher berry bundle seller for $5,000 (15 each of Pomeg, Kelpsy, Qualot, Hondew, Grepa, and Tamato Berries), with money and bag checks.
- Added the Cowgirl's one-time six Power-item pack, stat training against the existing Low/Medium/High trainer teams, and experience training from Lv25 through Lv85 with story gates. Lv65 requires defeating Marley in Victory Road.
- Imported official target text bank 578. Built member 578 matches the reference byte-for-byte (4,576 bytes).
- Rebuilt ROM SHA-1: `3b88d2fed57c89a579d1f6aa1000786ed73ee26b`. Target event member 416 is 144 bytes in both ROMs and differs at three bytes. Script member 1081 is 1,160 bytes in source vs 1,592 target bytes. Training trainer records were already included in the audited matching trainer data. Emulator behavior has not been tested.


## Oreburgh Move Deleter batch

- Added the Old Man Move Deleter at (5, 5) in Oreburgh City Middle House, with selection and removal flow through the native party and summary-screen commands.
- Imported all nine target messages into bank 78. Built text bank 78 (1,144 bytes) and zone event member 57 (60 bytes) match the target byte-for-byte.
- Script member 64 is 250 bytes in the build versus 323 target bytes. ROM SHA-1: `3b88d2fed57c89a579d1f6aa1000786ed73ee26b`. Runtime behavior has not been tested.


## Floaroma Middle House batch

- Recreated the Expert NPC's one-time TM40 (Aerial Ace) item flow using target flag `0x08B6`, followed by the imported Aerial Ace description and the target repeat dialogue. The raw target command grants 99 copies; this unusual quantity is preserved from the reference.
- The town event member 411 matches target at 92 bytes. Script member 1075 is 256 bytes in the build versus 292 bytes in the target. Text IDs 9–18 contain Flying Club dialogue but are not referenced by this target script; no Club trainer battles were found in the member.
- Rebuilt ROM SHA-1: `b166f5e2b31d04d7a2069fd44ac6d3036d53f9bb`. Runtime behavior has not been tested.


## Floaroma Pokémon Center Reporter batch

- Added the reporter and cameraman to the Pokémon Center, imported their target text bank, and implemented the three-question interview, Jenny battle, and sequential Chikorita/Cyndaquil/Totodile gifts. Party-full handling lets the player return after making room.
- Target event member 407 (308 bytes) and message member 571 (4,194 bytes) match byte-for-byte. Script member 1070 is 776 bytes in the build versus 706 bytes in the target. Bytecode inspection identified starter-held Miracle Seed/Charcoal/Mystic Water, extra confirmation sounds, a farewell line, and fade-out/fade-in around removing the NPCs; those steps have now been added. Exact equivalence and runtime behavior remain unverified.
- Rebuilt ROM SHA-1: `da75db83e5de46f00a9172cde6675f2d43eb363c`. The reporter batch was committed; the nickname record follow-up builds successfully.


## Special-event audit inventory

The official v1.3.0 `SpecialEvents.txt` contains one random baby-egg event, nine grouped gift-Pokémon events, four special encounters, and 35 legendary encounters. Native logic is present for the Jubilife random egg and Floaroma reporter gift; target equivalence for the other documented acquisition events has not yet been audited.

The Floaroma reporter nickname flow now increments `RECORD_POKEMON_NICKNAMED` when the naming screen reports a nickname, matching the target command sequence. Runtime behavior remains untested.


## Oreburgh Pokémon Center investigation

- Official documentation places the Treecko, Torchic, and Mudkip gifts here at level 10 after a reporter quiz and battle, with a retry after freeing party space.
- Target `zone_event.narc` member 47 and the built source both contain 11 objects and match byte-for-byte (404 bytes). Local objects 9 and 10 are reporter and cameraman at (3, 4) and (2, 4), using shared hidden flag `0x0A14`; object 1 is relocated to (999, 999).
- Target message bank 68 has 45 entries and matches byte-for-byte (8,176 bytes). Script member 53 is 1,054 bytes in the target versus 1,076 in the build. The target script does not reference message IDs 43 or 44, and the 11-object event list contains no migration NPC; those two imported messages are unused text, not an omitted migration feature. The reporter/gift script difference still needs command-level comparison and runtime validation.


## Oreburgh Pokémon Center Reporter

The reporter quiz and Helen battle give Treecko, Torchic, and Mudkip at level 10 with Miracle Seed, Charcoal, and Mystic Water. Target event member 47 (404 bytes) and text bank 68 (8,176 bytes) match byte-for-byte; script member 53 is 1,076 bytes in the build versus 1,054 in the target. Runtime and script equivalence remain unverified. Target save migration text is imported, but its behavior has not been reconstructed. ROM SHA-1: `da75db83e5de46f00a9172cde6675f2d43eb363c`.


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

The TV encounter now follows the target flow without caught-Rotom, daily-battle, or nighttime gating; the daily and caught flags are no longer set by the script. `scr_seq.narc` member 337 is 109 bytes in the target and 112 bytes in the build, so exact bytecode equivalence is not established. The ROM rebuild succeeded (SHA-1 `bc2c32599731a683ae1ec17d80c8486ade2b6c60`); no emulator test has been run. Measured byte-exact coverage: 5,622 of 6,491 target-changed NARC members (86.61%). This excludes non-NARC and engine changes and must not be read as total game completion.


## Pokémon obedience rule

The native battle engine now returns success from the obedience check for player Pokémon, matching the Renegade Platinum changelog rule that traded Pokémon always obey. The rebuilt ROM succeeded (SHA-1 `cf9caf00199daae5c493670e2264fb93be23711e`). No emulator battle test has been run. Measured byte-exact coverage remains 5,622/6,491 (86.61%) among target-changed NARC members; this source-level ARM9 change is outside that metric, which is not an overall completion percentage.


## Pokédex encounter locations

Added 259 target-derived location-list overrides to `res/field/maps/zukan_encounter_overrides.json` and wired them into the existing native Pokédex encounter generator. `tools/renegade/import_pokedex_encounter_overrides.py` regenerates the structured input from the target NARC and the current generated archive. All 4,954 member payloads in `zukan_enc_platinum.narc` now match the target byte-for-byte; the outer NARC container hash differs. The full ROM build succeeded (SHA-1 `9bff3ca98e260ef9c63f61733a29e5e4c0ab2868`). The scoped byte-exact NARC measure increased from 86.61% to 89.69% (5,822/6,491 target-changed members); this is not a total implementation percentage.

## Eterna Pokémon Center batch

- Added the Idol's TM85 exchange and Clefairy scene, repeated-thanks path, Jirachi-related flag `0x08DA`, Clefairy cry object, and the Game Director's v1.1.0 save migration using the target flag/item checks and variable updates.
- Target event member 68 (372 bytes) and message member 89 (4,790 bytes) match byte-for-byte. Script member 75 is 980 bytes versus 1,152 target bytes; script equivalence and runtime behavior remain open.
- Build succeeded with ROM SHA-1 `32fa1ad45aa8bd761499643a57296f7b4691a7f1`. Runtime testing remains unavailable in this container.

## Current scoped NARC audit

The latest built ROM (`32fa1ad45aa8bd761499643a57296f7b4691a7f1`) was re-extracted and compared member-by-member with the target. Of 6,524 target-changed members, 6,492 have valid shared indices; 5,896 of those match the target byte-for-byte (90.82%). Thirty-two unavailable/invalid member indices are excluded. This measures NARC payload identity only, not overall Renegade Platinum completion; it excludes ARM9/ARM7 code, overlays, non-NARC resources, semantic matches, and runtime behavior.


## Target text bank batch

- Added `tools/renegade/import_matching_target_text_banks.py`, which imports target text while preserving native message IDs and skips banks whose message counts differ or lack a native JSON source.
- Compared against the verified clean Platinum NARC, the importer updated 95 changed banks with stable message counts; 70 JSON source files changed. The built `pl_msg.narc` now matches 103 of 224 target-changed members byte-for-byte; 121 still differ and need message-index reconstruction or a special source mapping.
- Build succeeded with ROM SHA-1 `be71eaf82f67ec8b4ac6e58d4e08d4986b45bf3f`. The scoped exact NARC measure rose from 5,826/6,492 (89.74%) to 5,896/6,492 (90.82%). Neither figure represents total game completion.


## Generated Pokémon and trainer text reconciliation

- Updated all 493 English Pokédex display names from the Renegade target bank; the native species generator now emits the target casing. Updated the Silver Powder source label.
- Replaced 138 trainer-message placeholders with the target dialogue in native trainer JSON. Corrected trainer-name token formatting and extended the generated name bank to the target's 1,201 entries.
- Updated generated bank keys. The rebuilt `build/res/text/pl_msg.narc` members 393, 412, 413, and 617 match target bytes exactly. Member 618 has all 1,201 decoded strings identical to target, but its generated member remains 1,798 bytes smaller, so raw identity is unresolved.
- The full ROM was not regenerated: SDK subproject PCH compilation invokes host GCC with unhandled Metrowerks flags (`-wrap:sdk`, `-proc`, `-sym`, `-fp`). The last full ROM remains SHA-1 `ddb99a5889373b02a20226d3164157422ee44f88`; the last measured packaged-ROM NARC metric remains 5,896/6,492 (90.82%). If the four now exact generated members are integrated, the expected scoped raw metric is 5,900/6,492 (90.88%). This remains a NARC-only byte-identity measure, not total game completion.


## Refreshed full ROM build and NARC audit

- The full target build completed successfully after the targeted data-archive build. New ROM SHA-1: `9a45d4e497326c37c783d199c608352bac8520f7`.
- A fresh NitroFS extraction compared against clean Platinum and the Renegade target finds 6,016 of 6,492 comparable, target-changed NARC members byte-identical: **92.67%**. Thirty-two invalid or unavailable indices remain excluded. This is a NARC-only byte-identity metric, not total game completion.
- In `pl_msg.narc`, 223 of 224 target-changed banks now match byte-for-byte; bank 618 has all 1,201 decoded strings equal while retaining a binary-size/layout mismatch.
- The five remaining raw mismatches from the prior generated-bank audit are reduced to bank 618; bank 392 was also corrected by adding a source-level `nameWithArticle` override for Silver Powder while preserving its normal `SilverPowder` item name.


## Trainerparty-Restdaten

- Der Zielvergleich zeigte 75 `trpoke.narc`-Mitglieder mit Bytes hinter der aktiven Teamlänge. Bei allen 75 ist der von `TrainerHeader.partySize` beschriebene aktive Präfix bytegleich.
- `tools/renegade/import_trainer_unused_party_data.py` importiert 73 nicht aktive Reserve-Pokémon als strukturierte `unused_party`-Einträge und erhält 84 Paddingbytes (42 Trainer mit `0xFF`-Padding). Die aktive Partygröße bleibt unverändert.
- Der native Trainerprozessor erzeugt jetzt alle 1.066 `trpoke.narc`-Mitglieder bytegenau wie die Referenz.
- Vollbuild erfolgreich; ROM SHA-1 `42cedc6833f1e1d7490fc235894d17c25e670ceb`. Frischer NARC-Vergleich: 6.091/6.492 = **93,82 %** bytegleiche, gültige und im Ziel geänderte Mitglieder. Das bleibt eine NARC-Messgröße, keine Gesamtfertigstellung.


## Pokémon-Spriteanimationen und Schattenwerte

- `tools/renegade/import_pokemon_sprite_data.py` überträgt Animationen für Vorder- und Rückseite, zusätzliche Vorderseiten-Y-Offsets sowie Schatten-X-Offset und Schattenform aus dem Zielarchiv in die nativen `sprite_data.json`-Quellen. Die separaten geschlechtsspezifischen Sprite-Y-Offsets bleiben erhalten.
- 244 der 494 Pokémon-Datensätze benötigten Änderungen. Der neu gebaute `pl_poke_data.narc`-Nutzdatenblock stimmt vollständig mit dem Ziel überein (43.966 Bytes). Ein zweiter Importlauf änderte keine Dateien.
- `tools/renegade/audit_narc_coverage.py` berechnet den Dreifachvergleich clean → Ziel → Build und schließt ungültige Zielindizes ausdrücklich aus. Der aktuelle Vollbuild erreicht 6.092/6.492 = **93,84 %** bytegleiche gültige Zieländerungen in NARC-Mitgliedern; 32 ungültige/unverfügbare Zielindizes sind ausgeschlossen. 400 gültige NARC-Mitglieder weichen noch ab. Das ist weiterhin keine Gesamtfertigstellungsquote.
- Vollbuild erfolgreich; ROM SHA-1 `f9c511b726b523f858eaea5d848a65ef665fc1c5`. Emulatorlaufzeit und Save-Kompatibilität wurden nicht getestet.


## Route-217-Begegnungs-Payload

- Referenzmitglied 166 in `pl_enc_data.narc` enthält 380 Bytes; der native Encounter-Datensatz ist 424 Bytes groß, und die letzten 44 Bytes waren Null-Padding. `res/field/maps/route_217/encounters.json` deklariert jetzt `archive_payload_size: 380`; `encounterproc.c` akzeptiert das optionale Feld nur, wenn der ausgelassene Bereich vollständig aus Nullbytes besteht.
- Route 216 bleibt unverändert. Alle 183 Mitglieder von `pl_enc_data.narc` stimmen jetzt bytegenau mit dem Ziel überein.
- Vollbuild erfolgreich; ROM SHA-1 `8a7b62e361c22e160eda52e3f125ea998fb8b06e`. Der Dreifachvergleich erreicht 6.093/6.492 = **93,85 %** gültige target-geänderte NARC-Mitglieder; 32 ungültige Zielindizes sind ausgeschlossen. 399 gültige NARC-Mitglieder bleiben abweichend. Das ist keine Gesamtfertigstellungsquote.


## Eterna Galactic Building and Snowpoint Temple event positions

- Updated Galactic Building floors 1–3 NPC positions and trainer sight ranges and the Snowpoint Temple B4F Strength boulder position from the target event records. Target and build event members 71, 72, 73, and 271 now match byte-for-byte. Runtime behavior and puzzle completion have not been tested.
- Full build succeeded; ROM SHA-1 `d046ad0b06a1d421d3614008f5739ec6f2daefd8`. The scoped three-way NARC audit matches 6,097/6,492 valid target-changed members (93.92%); 395 differ and 32 unavailable target indices are excluded. This is not a total completion percentage.


## Day Care and Route 217 house NPC movement

- Updated the breeder, berry farmer and training cowgirl movement and facing to match target event records. Event members 373 and 416 are byte-identical to the target. Runtime interaction remains untested.
- Full build succeeded, SHA-1 `8f384cea77975373a7b69e0c1c0d80f5d4991445`. Three-way NARC coverage is 6,099/6,492 = 93.95%; 393 valid changed members differ and 32 unavailable target indices are excluded. This is not a total completion percentage.


## Trainer dialogue table

- Mapped 137 target table rows to their target trainer IDs and message types using inspectable `table_trainer` and `table_type` source fields. `trtbl.narc` now matches the target byte-for-byte, and trainer text bank 617 remains byte-identical.
- Offsets are rebuilt for every referenced trainer, including IDs above 927. The target offset member ends after 928 entries; our 1,066-entry member is intentionally extended to provide valid lookups for the new IDs. All generated offsets were checked against first table rows; runtime behavior and exact reference behavior for these out-of-range target reads remain unverified.
- Full build succeeded, SHA-1 `5cfb2e7c29868ca1e203f1d670989122c01a3ab5`. Three-way NARC coverage is 6,100/6,492 = 93.96%; 392 comparable members differ and 32 unavailable target indices are excluded. This is not an overall completion percentage.


## Route 205 South honey tree

- Added the two reference background triggers at (212, 652) and (213, 652) and reconstructed their shared immediate battle flow from reference script entry 11. One Honey is consumed; a 10-way random draw selects Combee 30%, Wurmple 20%, Burmy 20%, Pineco 20%, or Heracross 10%, all level 12. The reference cry, battle command, flag clear, decline, missing-Honey and blackout paths are represented.
- Full build succeeded (SHA-1 `f5126f16c931c8a5429f49798aea4bc7062bd86b`); both trigger records match the target. Whole script and event member still differ due to other map changes. Runtime behavior, battle presentation, and other honey tree locations remain unverified/incomplete. NARC audit stays 6,100/6,492 = 93.96%, 392 valid mismatches, excluding 32 unavailable target entries; not an overall completion percentage.


## Remaining reference honey trees

- Reconstructed immediate honey encounters for 20 additional maps using target script entries: each source script preserves its target species roll order, level, messages, consumption, cry, battle command, flag clear and two target-positioned triggers. Including Route 205 South, 21 trees are represented. Eterna Forest Outside has the fixed level-15 Beedrill encounter.
- `tools/renegade/honey_tree_reference.json` records extracted source values and `verify_honey_trees.py` re-reads reference script bytes, source data and built event archive. The verifier passed for all 20 new trees and 40 triggers; eight maps have different local script indices because other target scripts remain incomplete. Exact full script equivalence and emulator behavior are unverified.
- Full build succeeded (SHA-1 `633692e12a025565c7cb77de92072be29a435eee`). Three-way NARC coverage is 6,104/6,492 = 94.02%; 388 valid members differ and 32 unavailable target indices are excluded. This metric is not overall completion.


## Visible item script assignments

- Imported 110 changed item/quantity assignments from target `scr_seq.narc` member 404 into `res/field/scripts/visible_items.s`. Among them, 57 change a one-item quantity to 99 and 53 retain the quantity while changing the item. Existing script labels remain stable.
- `tools/renegade/import_visible_items.py` reproduces and checks all 327 target assignments. After a successful full build, all 327 compiled assignments and the complete 8,396-byte visible-item script member match target bytes. Map item placement, hidden items, other item rewards and runtime remain separate unfinished work.
- ROM SHA-1 `ba898384511baab572345eaffed0515514341c31`; fresh three-way NARC coverage 6,105/6,492 = 94.04%, 387 comparable mismatches and 32 unavailable target entries excluded. This is not a total completion percentage.


## Hidden item map events

- Updated eight hidden-item positions and removed two background events absent from target map records. Target coordinates 0,0 and 999,999 were retained as encoded; these relocations need gameplay validation.
- `tools/renegade/verify_hidden_items.py` compares all 257 built hidden-item table entries with target ARM9 and the hidden-item event multisets in all 534 map members. All match. This excludes non-hidden events, other items and runtime reachability.
- Full build succeeded (SHA-1 `96f163f43c4ea73971d819e4e8000cee97b60301`); scoped NARC coverage is 6,106/6,492 = 94.05%, with 386 valid mismatches and 32 unavailable target entries excluded. This is not an overall completion percentage.


## Visible-item object positions

- Updated 18 reference-matched item positions without changing object IDs; aligned the Fullmoon Island item flag/coordinates and added the reference-positioned Mansion Office item that shares the original item flag. Includes target-disabled coordinates 0,0 and 999,999.
- A target/build comparison keyed by visible-item script ID finds eight changed objects, one missing object and one extra object across five maps: Mt. Coronet 1F tunnel room, Mt. Coronet B1F, Victory Road 2F, Ravaged Path and Route 209. These depend on remaining map-object and ID changes; full reachability and runtime behavior are untested.
- Full build succeeded (SHA-1 `62447fee953fc9f03041591cbda89a0cee213294`); scoped NARC coverage is 6,107/6,492 = 94.07%, with 385 valid mismatches and 32 unavailable target entries excluded. This is not an overall completion percentage.


## Field obstacle positions

- Imported 202 target positions for Cut trees, Rock Smash rocks and Strength boulders across 31 maps where target and build match in object ID and every field except position. Target coordinates include 0, 600, 999 and 65535; these are preserved exactly. Reusable `tools/renegade/import_field_obstacle_positions.py --check` reports zero remaining position-only mismatches in that eligible class. Objects with differing IDs or other fields were not covered by this import.
- Full build succeeded (SHA-1 `8f8dba1f3526b2640207a0c82847546b16f57a82`); hidden-item and 20-tree verifiers still pass. No emulator tests or full progression validation. NARC coverage is 6,115/6,492 = 94.19%; 377 comparable members differ and 32 unavailable target indices are excluded. This is not overall completion.


## Ravaged Path and remaining item assignments

- Removed 27 Rock Smash objects absent from the target Ravaged Path, preserving its four item objects in target order and positions. Target `zone_event.narc` member 247 matches byte-for-byte. Corrected two pairs of item script/flag assignments in Mt. Coronet B1F and Route 209 against target objects.
- The full visible-item object comparison now reports no changed objects, one target object missing in Mt. Coronet 1F tunnel room and one extra object in Victory Road 2F. Those depend on unreconstructed NPC objects and scripts. Hidden item, honey tree and visible item assignment checks still pass. No emulator or progression testing performed.
- Full build succeeded (SHA-1 `db16e0540e107d199a3be6a9554ae8363a155a9f`); scoped NARC coverage is 6,116/6,492 = 94.21%, with 376 mismatches and 32 unavailable target entries excluded. This is not overall completion.


## Mt. Coronet 1F tunnel room

- Reconstructed all three target NPC messages, removed the unused original NPC movement, moved that object to target coordinates, added two Galactic Grunts controlled by target flag 0x0A10, and added the relocated TM02 item with its target flag and coordinates.
- Full build succeeded (SHA-1 `3fee27878247f39a5965f50718bca97fa31e17d3`); `zone_event.narc` member 213 and `scr_seq.narc` member 232 match target byte-for-byte. The NPC hide-flag lifecycle and runtime story progression are not fully reconstructed or emulator tested. Hidden-item, 20-honey-tree and visible-item-assignment checks pass.
- Scoped NARC coverage is 6,118/6,492 = 94.24%, with 374 valid mismatches and 32 unavailable target entries excluded. This is not overall completion.


## Victory Road Moltres portal

- Replaced the extra visible-item object on Victory Road 2F with the target portal object and switched its text bank to target bank 232. The native local script reconstructs target shared script entry 6: prompt, cry, level-60 Moltres battle, flag 0x008E clear, blackout, retry after non-capture, and portal removal and flag 0x0A2B on capture.
- Target new-game script sets 0x0A2B during the first rival scene and Rowan clears it after the Distortion World scene; both transitions are now represented. Existing saves made before this initialization may not carry the target flag state and have not been tested. Full runtime and flag lifecycle equivalence remain unverified.
- Full build succeeded (SHA-1 `ef7eceaf94e119aa78c5a3501affeb5f33b2e377`). Portal object matches target except script index 1 instead of target shared index 6; rebuilt map uses a local script. Hidden-item, honey-tree and visible-item-assignment checks pass. Scoped NARC coverage remains 6,118/6,492 = 94.24%, with 374 mismatches and 32 unavailable target entries excluded; not overall completion.


## Articuno and Zapdos portals

- Reconstructed the target level-60 Articuno and Zapdos portal flows, including target dialogue, cry, battle, capture/retry, flag handling and new-game/Rowan unlock transitions. The target mountain healer was also implemented with target dialogue and party-heal sequence.
- Full build succeeded (SHA-1 `2339d387dd514cbafcd4f1fa11494bc8af520636`). Valley Windworks event member 198 matches target byte-for-byte; Mt. Coronet north event member 207 differs in the healer and portal script IDs because the source uses local scripts rather than target shared script indices. Target bird script branches were decoded for implementation; runtime, graphics and existing-save behavior are untested. Hidden-item, honey-tree and item-assignment checks pass.
- Scoped NARC coverage is 6,119/6,492 = 94.25%, with 373 valid mismatches and 32 unavailable target entries excluded. This is not overall completion.


## Raikou, Entei and Suicune portals

- Added level-60 portal events on Routes 208, 211 East and 213 with target messages, battle and capture/retry flow. New-game and post-Distortion World Rowan scenes set and clear target visibility flags 0x0A2C–0x0A2E.
- Full build succeeded (SHA-1 `a4d87d2cce5bd2ff4c1f9856bad05bfba33508f0`). Route 208 and 213 portal objects match target bytes; Route 211's object ID 23 and script entry now align after adding the separate roadblock NPC and trigger. Other route objects and scripts remain incomplete. Hidden-item, 20-honey-tree and visible-item-assignment checks pass. No emulator or existing-save tests were performed.
- Scoped NARC coverage stays 6,119/6,492 = 94.25%, with 373 valid mismatches and 32 unavailable target entries excluded. This is not overall completion.


## Route 211 East roadblock

- Added the Slowpoke Tail collector at target object ID 22, before the Entei portal, plus the four-tile coordinate trigger at (445, 527) using `VAR_UNUSED_0x40EC`. The collector's target object record, the shifted Entei portal record, and the coordinate event record all match target bytes exactly.
- Added the direct conversation and triggered approach/retreat movements using the target text IDs. The full Route 211 event member and script member still differ from the target because other route data and shared script numbering remain different.
- Full build succeeded (SHA-1 `bc03fe1342ca473300008762987c5c36444b6301`). Honey-tree checks passed (20/20), hidden-item checks passed (257 records and 534 maps), and all 327 visible-item assignments passed. Scoped exact NARC coverage remains 6,119/6,492 = 94.25%; 373 valid members differ and 32 unavailable target indices are excluded. This is not an overall completion percentage.


## Route 210 North rival trigger and roadblock release

- Added the target healer at local object 26, the variable-graphics counterpart placeholder at 27, and the coordinate trigger at (480, 528), gated by `VAR_UNUSED_0x406D == 0`. Both object records and the coordinate event record match target bytes exactly.
- Added Dawn/Lucas branches and the starter-specific target team IDs 963–968. The counterpart spawns at (489, 530), then uses five position-specific approach paths; all five movement payloads match the target bytes. Both branches use the target fade/heal/fanfare sequence (`SEQ_ASA`, ID 0x048E). After victory it follows one of five target-matching retreat paths, then sets `VAR_UNUSED_0x40EC`, `VAR_UNUSED_0x406D`, and `FLAG_UNK_0x09F6`, releasing the Route 211 collector.
- Full build succeeded (SHA-1 `cfd579756a745013dcece4b4532393760fb3f9b8`). The full Route 210 event and script archive members still differ overall, so complete control-flow equivalence and runtime behavior remain unverified. Honey-tree (20/20), hidden-item (257 records / 534 maps), and visible-item assignment (327) checks passed in the previous source batch; the latest script build's three-way NARC coverage remains 6,119/6,492 = 94.25%, with 373 valid members differing and 32 unavailable indices excluded. This is not an overall completion percentage.


## Pokémon Mansion NPC and dialogue batch

The Mansion source now contains all 26 target object slots, six warps, direct dialogue and four Galactic trainer battles (Renegade trainer records 955–958). The 72-entry Mansion text bank is byte-identical to target. The target coordinate trigger at (33, 3), gated by `VAR_UNK_0x4072 == 0`, is now implemented; event archive member 354 matches the target byte-for-byte at 936 bytes. Native scripts now include the Happiny/Clefairy teleport cutscene and Lucky Egg gift, plus the Barry/Saturn/Backlot invasion dialogue and a starter-selected Barry tag battle against Saturn and Backlot with win/loss handling and story flags. The built script archive member 454 is 3,048 bytes versus 4,084 target bytes; remaining differences are script control flow and supporting handlers. No emulator or save migration validation has been performed.

The full ROM build succeeded with SHA-1 `d28ec389072998f6bc2d7d6d2aa008c296622474`. The fresh NARC audit matches 6,120/6,492 valid target-changed members (**94.27%**); 32 unavailable/invalid target indices are excluded. This is a NARC payload identity metric, not overall implementation completion.


## Item icon palette and NCGR metadata batch

All 20 changed item-icon NARC members now match the target byte-for-byte. Ten NCLR palettes use the native nitrogfx `-nopad` option; ten NCGR images use new explicit `-mapping1d` and `-sizeadjust 4` metadata options while preserving their measured 4×4 tile dimensions. Other item icons keep their existing generation rules. The full ROM build succeeded (SHA-1 `237b8e58b4ff9bff7d0e225a155e41a083fff0fc`). The fresh scoped NARC audit matches 6,140/6,492 = **94.58%**, with 352 valid target-changed members still differing and 32 unavailable target entries excluded. This is a NARC payload identity metric, not overall implementation completion. Runtime and save compatibility remain untested.


## Title logo NCGR metadata

The English title logo NCGR now matches its target archive member exactly. Added an independent NCGR block-size adjustment because its target metadata declares the outer file 12 bytes shorter and its inner graphics block 4 bytes longer than the generated payload. The separate fields are reproduced by explicit nitrogfx options; title NARC is now exact for all target-changed members. Full build succeeded (SHA-1 `013609848ed12eaecf57d5176e08daf209ad2248`). Scoped NARC coverage is 6,141/6,492 = **94.59%**; 351 valid target-changed members differ and 32 unavailable target entries are excluded. This is a NARC payload metric, not overall implementation completion.


## Target-faithful Fairy chart and Day-Care event flags

Removed twelve modern Fairy matchup rows from `src/battle/battle_lib.c`: the official Renegade type notes define Fairy as replacing ??? but give no matchup rules, and the target battle overlay's 108-entry effectiveness table contains no record with type ID 9. The source lookup defaults absent rows to neutral; target neutrality is strongly suggested by the data but has not been runtime-tested.

Corrected the Solaceon Day-Care one-time Power-item package flag to raw target flag `0x08C3` in both the check and set commands. Target zone-event member 416 (144 bytes) and text member 578 (4,576 bytes) match exactly. Script member 1081 remains a semantic/source-level reconstruction at 1,160 bytes versus the 1,592-byte target. Full ROM build succeeded (SHA-1 `5d805af203baa872a4baa57c110ceea80a1b45d4`). Scoped NARC coverage is unchanged at 6,141/6,492 = **94.59%**; 351 valid target-changed members differ and 32 unavailable target entries are excluded. This remains a NARC metric, not overall completion.


## Route 209 story flags and Route 212 reporter visibility

Cross-checking target map headers, zone-event members 109/110, and rival trainer IDs confirms script member 112 is the Route 209 gate and member 113 is the Route 212 gate. Target Route 209 script member 112 sets flags `0x09F9`, `0x09FC–0x0A00`, and `0x0A07` in the post-rival sequence. The native Route 209 win path now sets the same flags after removing the rival; Pastoria no longer sets `0x0A07`. Route 212 event member 110 stores `0x0A07` on both Reporter and Cameraman and matches target bytes exactly (168 bytes). The target script member is 804 bytes; the native member remains a partial semantic reconstruction and is not byte-exact. Full build SHA-1: `a92bd24973a3433133a5b0605a21d2184e49649c`. Fresh scoped NARC coverage is 6,142/6,492 = **94.61%**, with 350 valid mismatches and 32 unavailable target entries excluded. Runtime and save compatibility remain untested.


## Lake guardian cavern visibility flags

Changed the Mesprit, Azelf, and Uxie event hidden flags to the target values `0x0A30`, `0x0A31`, and `0x0A2F`; zone-event members 301, 304, and 307 now match the target byte-for-byte. The corresponding encounter scripts set their target flags, Twinleaf's early rival scene initializes all three, and Sandgem Lab clears all three while preserving separate legacy hide-flag operations used elsewhere. The full US Rev 0 build succeeded (SHA-1 `2f458017b339987b225e8e89166af3d5e8567adf`). Scoped NARC coverage is 6,145/6,492 = **94.65%**, with 347 valid mismatches and 32 unavailable target entries excluded. Script members remain non-identical; emulator and save compatibility are untested.


## Maniac Tunnel script padding

Removed the terminal alignment directive that added one unused zero byte to the Ruin Maniac script. Script member 322 now matches the 35-byte target payload exactly. Full US Rev 0 build succeeded (SHA-1 `dcbfeefbe24d18a19bc9cfce8fe1c2a34a2fdbd4`). Scoped NARC coverage is 6,146/6,492 = **94.67%**; 346 valid mismatches remain and 32 unavailable target entries are excluded. This byte check does not validate runtime behavior.


## Remaining one-byte script padding

Removed terminal padding from the Oreburgh City West House and Route 204 South scripts. Members 66 (83 bytes), 322 (35 bytes), and 430 (79 bytes) now match their target payloads exactly. The full build succeeded (SHA-1 `19909ad313fffe63513e2b9593fefc2c85da093e`). Scoped NARC coverage is 6,148/6,492 = **94.70%**, with 344 valid mismatches and 32 invalid/unavailable target entries excluded. Runtime remains untested.


## Trainer-name text encoding

Updated `tools/msgenc/MessagesEncoder.cpp` to pack the complete 9-bit `{TRNAME}` terminator (`0x1FF`), zero-fill a partial 15-bit word, and then append the separate `0xFFFF` message terminator. All 1,201 strings in trainer-name bank 618 now compile to the exact 24,666-byte target member. Full build SHA-1: `91a9f15eef816b0228266234e1334ea64f839501`. Scoped NARC coverage is 6,149/6,492 = **94.72%**, with 343 valid mismatches and 32 invalid/unavailable target entries excluded. Runtime behavior remains untested.


## Spear Pillar Azure Flute

Added the local Azure Flute coordinate-event script at Spear Pillar. It offers the target dialogue, handles declining, blocks use after Arceus has been caught, plays the Azure Flute sequence, and warps to the Hall of Origin with the target fade and stairway message. The event is now locally indexed and `zone_event.narc` member 217 matches the target byte-for-byte (268 bytes). Script member 236 remains different (1,812 bytes built vs. 2,068 target) because other Spear Pillar script entries also differ; runtime behavior is untested.

The full US Rev 0 ROM build succeeded (SHA-1 `9dea35ce9e3106e56599de0c4223f5ae460e2136`). The fresh NARC audit matches 6,150/6,492 valid target-changed members (**94.73%**); 342 differ and 32 unavailable/invalid target entries are excluded. This is NARC payload identity, not overall implementation completion.


## Male player trainer graphics

Imported the target's native front NCGR, NCLR, and cell NCER for `dp_player_male` and added a reproducible member-based importer. Meson now copies these three Nintendo DS resources directly instead of rebuilding their metadata through the generic PNG encoder. `trfgra.narc` members 475–477 now match the target byte-for-byte; the rest of the trainer front animation and scan assets stay on the existing native pipeline.

The full US Rev 0 ROM build succeeded (SHA-1 `6da8a8e3aae0f708889f0bdb2c964465a9b266b9`). The fresh NARC audit matches 6,153/6,492 valid target-changed members (**94.78%**), with 339 mismatches and 32 unavailable/invalid target entries excluded. This is NARC payload identity, not overall implementation completion.


## Field sprite texture archive

Replaced generic PNG packing for 13 valid changed field-sprite NSBTX members with their target-native Nitro resources: the unused woman/man sprites, Uxie/Mesprit/Azelf, Jasmine, and the five unused Rotom appliance forms. The importer tolerates the target archive's malformed tail while validating each selected member's index and expected size. All 13 changed valid `data/mmodel/mmodel.narc` members now match the target byte-for-byte; 14 other target members in that archive have invalid FAT ranges and remain excluded.

Full US Rev 0 build succeeded (SHA-1 `1a692ef963841d4878ea3f410f4e470b7e47d707`). Fresh scoped NARC coverage is 6,166/6,492 (**94.98%**); 326 valid target-changed members differ and 32 invalid/unavailable indices are excluded. This remains an archive payload metric, not overall implementation completion.


## Native Pokédex- und Schattenkraft-Ressourcen

Die drei Fairy-Typ-Icon-Ressourcen des Pokédex (NCER, NANR, NCGR) werden jetzt direkt aus den Ziel-NARC-Mitgliedern 88–90 übernommen. Der Partikeleffekt `shadow_force.spa` kommt aus Mitglied 484 des Zielarchivs; sein Import ist reproduzierbar und größenvalidiert. Beide Änderungen bauen erfolgreich. Die frische NARC-Prüfung ergibt 6,170/6,492 (**95.04%**); 322 gültige Zielmitglieder unterscheiden sich, 32 ungültige oder nicht verfügbare Zielindizes sind ausgeschlossen. Dies ist NARC-Byte-Identität, kein Gesamtabschlussgrad.

## Fairy-Typicon im Kampf

Der komprimierte NCGR-Eintrag für das Fairy-Typicon wird direkt aus Zielmitglied 236 der `pl_batt_obj.narc` übernommen. Der frische ROM-Build ist erfolgreich; das Archivmitglied stimmt bytegenau. Aktuelle Abdeckung: 6,171/6,492 (**95.06%**); 321 gültige Zielmitglieder unterscheiden sich, 32 ungültige oder nicht verfügbare Zielindizes sind ausgeschlossen. Dies ist NARC-Byte-Identität, kein Gesamtabschlussgrad.

## Endpadding in sechs Map-Skripten

Überflüssige abschließende Nullausrichtung in Canalave City East House, Eterna Galactic Building 2F/3F, Route 212 Gate, Veilstone Store 1F und Sandgem Counterpart House 2F entfernt. Alle sechs Zielmitglieder sind jetzt byteidentisch. Frischer ROM-Build: `180f8a3ae3a4c0f836bd6da73f149cd177ccfb91`. NARC-Abdeckung: 6,177/6,492 (**95.15%**); 315 gültige Zielmitglieder unterscheiden sich, 32 ungültige oder nicht verfügbare Zielindizes sind ausgeschlossen. Dies ist NARC-Byte-Identität, kein Gesamtabschlussgrad.


## Jubilife TV Idol and Route 208 Aaron

- Added the Jubilife TV 1F Idol who gives TM42 x99 once and then uses the repeat dialogue. The target event member 10 now matches; the combined map script member 11 remains non-identical.
- Corrected Fantina's TM65 reward quantity from 99 to 1 using the target script bytes.
- Removed dead unused-script stubs and trailing alignment from Ravaged Path and nine Turnback Cave pillar-room scripts; all ten script members now match the target.
- Added Aaron's hidden Route 208 Gate encounter with the target trainer record, party healing, two-step acceptance dialogue, TM81 x99, and one-time variable. The three existing NPCs use the target offscreen position and Aaron faces east; zone-event member 108 now matches the target byte-for-byte. The text bank is already exact. Script member 111 is 308 bytes in the build versus 1,212 target bytes, so full script parity and runtime behavior remain open.
- Full US Rev 0 ROM build succeeded; SHA-1 `1130c60393c9f6fdd345a7fc76092f15dc4665ea`. Fresh scoped NARC audit matches 6,189/6,492 valid target-changed members (**95.33%**); 303 differ, with 32 unavailable target entries excluded. This is NARC payload identity, not overall completion. Emulator runtime and save compatibility remain untested.


## Hearthome City Buneary object

Changed the target object's graphics from Buneary to Happiny. Hearthome City event member 85 now matches all 1,444 target bytes. Full ROM build SHA-1: `38da03f9ec32de0ce4b2d2d14a70566e03c8a485`. Scoped NARC coverage is 6,190/6,492 (**95.35%**); 302 valid target-changed members remain different and 32 unavailable target indices are excluded. This is payload byte identity, not overall completion.


## Route 214 Maniac Tunnel entrance

Removed the two Unown-count-dependent Ruin Maniac Cave entrances from Route 214, leaving the target Maniac Tunnel warp. Route 214's target NPC records, three warp records, and event callback indices now match target member 366 byte-for-byte; Maniac Tunnel member 489 also matches. At that earlier checkpoint the old cave maps used destination warp value 4; a later byte audit corrected the Short Cave return warp to ID 2 and the Long Cave return warp to ID 3, making both event members exact. The map compiler accepts numeric `dest_warp_id` values for these references. At that earlier checkpoint scoped NARC coverage was 6,192/6,492 (**95.38%**); 300 valid target-changed members differed, excluding 32 invalid/unavailable target indices. Route 214 script behavior and runtime were unverified.


## Route 214 NPC scripts

Added the Black Belt's one-time Choice Band gift, the Artist's dialogue, and the Psyduck cry/dialogue as native map scripts. The Honey Tree species selection is now a shared subroutine, matching the target script table's eight entry offsets. A fresh full build succeeded (SHA-1 `42c8de0a6e159d542b3d6417df06e7a6c2d49819`). The scoped NARC payload audit is 6,193/6,492 (**95.39%**); Route 214 script member 466 matches all 536 target bytes. Event member 366 and Maniac Tunnel member 489 also match exactly. Runtime behavior is untested.


## Sunyshore City East House: Hyper Beam gift

The east-house NPC now uses the target Ace Trainer graphic and grants TM15 (Hyper Beam) ×99 once, with target dialogue and the target one-time flag. The rebuilt zone-event member 162 matches the reference exactly. Script member 170 is still different (372 bytes in both builds); its logic is implemented but remaining bytecode/branch-layout differences and runtime behavior are not resolved. Full US Rev 0 ROM build SHA-1: `43f5c6dc7bf878ef738966d2952de0e42102750c`. Scoped NARC coverage is 6,194/6,492 (**95.41%**); 298 valid changed members still differ and 32 unavailable target entries are excluded. This measures exact NARC payload identity, not overall completion.


### Sunyshore script-layout correction

Reordered the native Pokétch helper blocks to reproduce the target branch layout. Script member 170 now matches byte-for-byte; event member 162 remains exact. Full US Rev 0 ROM build SHA-1: `e394ba711edb1e727431b64bd5639caf5b457c6e`. Fresh scoped NARC coverage is 6,195/6,492 (**95.43%**); 297 valid changed members differ, with 32 unavailable target entries excluded. Runtime remains untested.


## Floaroma reporter script exact match

Reordered the native reporter flow to match target branch destinations, shared the Eterna City dialogue block, matched the target party-count/nickname variables and made each gift path follow the target order. Removed only two trailing alignment bytes. Script member 1070 now matches all 706 target bytes; event member 407 and text member 571 are exact as well. Flags `0x08C5`, `0x0901`, and `0x0902` mark interview completion, Chikorita given, and Cyndaquil given, respectively; the checks prioritize the next unreceived starter, ending with Totodile. Full build SHA-1 `c9f02fa2c3d9723d93a42a4ae8a9b1c13995ac47`. Scoped NARC coverage is 6,196/6,492 (**95.44%**); 296 valid changed members differ, and 32 unavailable target entries are excluded. Runtime remains untested.


## Hearthome Gym Fantina TM reward

Changed the gym reward from TM65 to TM30 (Shadow Ball), matching the official ItemChanges list and target script item ID 357. Script member 98 now matches byte-for-byte. Full build SHA-1 `86a147eef1777a442a5aa186336ebe50e62705f7`. Scoped NARC coverage is 6,197/6,492 (**95.46%**); 295 valid changed members differ and 32 unavailable target entries are excluded.


## Pokémon Center 2F Union Room prompt

Changed the shared Union Room menu's initial text reference to target text ID 70 (the target's blank `Dummy70` entry), correcting the single differing byte. Script member 213 now matches exactly. Full build SHA-1 `cd9dfff1a225592016205116daf2076aa4cfaafe`. Scoped NARC coverage is 6,198/6,492 (**95.47%**); 294 valid changed members differ and 32 unavailable target entries are excluded.


## Old Chateau TV script layout

Reordered the existing malevolent-TV, end, blackout, and Rotom-disappearance handlers to match the target branch layout and removed three final alignment bytes. Script member 337 now matches all 109 target bytes. Full build SHA-1 `1745fc0fcc79389ebfea60aa90c11361e3c8d245`. Scoped NARC coverage is 6,199/6,492 (**95.49%**); 293 valid changed members differ and 32 unavailable target entries are excluded.


## Victory Road 2F portal script index

Reserved local script IDs 1–5 with inert `End` entries so the Moltres portal occupies target local ID 6. Zone-event member 239 now matches byte-for-byte; the five reserved entries have no event references in the current map data. Full US Rev 0 build succeeded (SHA-1 `0adc59c9301300f7a09daaaef50126f3b1c82060`). Fresh scoped NARC coverage is 6,200/6,492 (**95.50%**); 292 valid target-changed members remain different and 32 unavailable target entries are excluded. Portal runtime and the intent of the unused target entries have not been verified. Audit: `.toolchain/tmp/narc-coverage-after-victory-road-2f-script-id.json`.


## Iron Island House Byron event

Changed Byron's hide flag to target flag `0x0A0D` in the map event, transition script, and new-game setup; inserted an inert local entry so Byron uses target local script ID 3. Event member 490 now matches byte-for-byte. Full US Rev 0 build succeeded (SHA-1 `177d20c8d8ba58f6595ce034b2ed1ce656227a84`). Fresh scoped NARC coverage is 6,201/6,492 (**95.52%**); 291 valid target-changed members remain different and 32 unavailable target entries are excluded. The reserved entry is not referenced by event data; Byron behavior has not been tested in an emulator. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-house-event.json`.


## Snowpoint Pokémon Center Maylene position

Set Maylene's event coordinates to the target values `655,655`; event member 167 now matches exactly. Full US Rev 0 build succeeded (SHA-1 `35c4cbd401421f770e7473529ac81da1ba6cc37c`). Fresh scoped NARC coverage is 6,202/6,492 (**95.53%**); 290 valid target-changed members remain different and 32 unavailable target entries are excluded. The coordinates are outside the walkable map area; runtime behavior is unverified. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-center-maylene-coords.json`.


## Fight Area fisherman event position

Set the hidden Fisherman event's target coordinates to `0,0`. Fight Area event member 187 now matches exactly. Full US Rev 0 build succeeded (SHA-1 `8da9af32c6918038fca2009d9ec55e56e114d3f5`). Fresh scoped NARC coverage is 6,203/6,492 (**95.55%**); 289 valid target-changed members remain different and 32 unavailable target entries are excluded. The off-map position is unverified at runtime. Audit: `.toolchain/tmp/narc-coverage-after-fight-area-fisherman-coords.json`.


## Route 208 Hiker Alexander event

Matched the target's stationary south-facing Hiker event at `(420,713)`. Route 208 event member 340 now matches byte-for-byte. Full US Rev 0 build succeeded (SHA-1 `3fecc903a1de1d0b63c136afa72837e8d7f12f01`). Fresh scoped NARC coverage is 6,204/6,492 (**95.56%**); 288 valid target-changed members remain different and 32 unavailable target entries are excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route-208-hiker-npc.json`.


## Route 211 East trainer events

Matched Bird Keeper Katherine's target position `(425,525)`, Ninja Boy Nick's position `(432,521)`, and Ruin Maniac Harry's sight range 3. Event member 352 now matches byte-for-byte. Full US Rev 0 build succeeded (SHA-1 `ddd30dee55d2502758784e63908cae1e928f12be`). Fresh scoped NARC coverage is 6,205/6,492 (**95.58%**); 287 valid target-changed members remain different and 32 unavailable target entries are excluded. Battle behavior and sight range are untested in an emulator. Audit: `.toolchain/tmp/narc-coverage-after-route-211-east-trainers.json`.


## Oreburgh City Battle Girl event

Matched the target's clown graphic, look-south-west-and-east movement, flag `0x0A14`, and position `(298,759,0)`. Event member 44 now matches byte-for-byte. Full US Rev 0 build succeeded (SHA-1 `c2e01c6a5c85d65314970a5dbb524c323f3f533f`). Fresh scoped NARC coverage is 6,206/6,492 (**95.59%**); 286 valid target-changed members remain different and 32 unavailable target entries are excluded. Flag `0x0A14` is also used by the local Reporter/Cameraman flow; interactions have not been tested in an emulator. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-city-battle-girl.json`.


## Snowpoint East House events

Matched the Expert's target position `(6,6)` and the second NPC's Fisherman graphic, position `(4,3)`, and local handler ID 3. A reserved `End` entry fills unreferenced local ID 2. Zone-event member 170 now matches byte-for-byte. Full US Rev 0 build succeeded (SHA-1 `acdaa9cdc25dbe5a86f8fd436f573b14a9f92516`). Fresh scoped NARC coverage is 6,207/6,492 (**95.61%**); 285 valid target-changed members remain different and 32 unavailable target entries are excluded. Reserved-handler intent and runtime are unverified. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-east-house-events.json`.


## Mt. Coronet 1F North Room 1 grunt positions

Set the three hidden Galactic Grunts' target positions to `(0,0)`. Event member 215 now matches exactly. Full US Rev 0 build succeeded (SHA-1 `1c2e30d45efdf539c0702f1cc26ed84237d72f47`). Fresh scoped NARC coverage is 6,208/6,492 (**95.63%**); 284 valid target-changed members remain different and 32 unavailable target entries are excluded. Hidden-state reachability and runtime remain untested. Audit: `.toolchain/tmp/narc-coverage-after-coronet-north-room-grunt-coords.json`.


## Route 210 North Dragon Tamer event

Matched Patrick's stationary, north-facing target state at `(501,541)` with sight range 1. Event member 349 now matches byte-for-byte. Full US Rev 0 build succeeded (SHA-1 `2236b659c01bd4a3dcbbf52c08b8da086055b654`). Fresh scoped NARC coverage is 6,209/6,492 (**95.64%**); 283 valid target-changed members remain different and 32 unavailable target entries are excluded. Trainer runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route-210-north-dragon-tamer.json`.


## Route 205 South event positions and trigger

Matched Hiker Daniel's target Z coordinate, the two Galactic Grunts' `(x,z,y)` values, and the Youngster's stationary/south-facing state. The Grunts' coordinate trigger now uses target position `(207,637)` and width 3. Event member 333 now matches byte-for-byte. Full US Rev 0 build succeeded (SHA-1 `a1faf97e60d2064c45d77c349278e95c395ed509`). Fresh scoped NARC coverage is 6,210/6,492 (**95.66%**); 282 valid target-changed members remain different and 32 unavailable target entries are excluded. Trigger and progression behavior are untested in an emulator. Audit: `.toolchain/tmp/narc-coverage-after-route-205-south-coord-trigger.json`.

## Pal Park Lobby events and Mt. Coronet Outside North event

Pal Park Lobby now matches target event member 379, including Barry, Caitlin, Darach, Professor Oak, their positions, flags `0x0A0B`/`0x0A0C`, and script IDs 14–16. Mt. Coronet Outside North event member 207 now also matches byte-for-byte, including the coordinate trigger at `(49,36)` on variable `0x4049` (`VAR_UNDERGROUND_TALK_COUNTER`). Its script member is outside the valid reference range, so the handler body is reconstructed and not byte-verified. Latest full ROM build SHA-1: `d43df98ee4b572ed01c1a1b75789c41f501b4508`. Exact changed-NARC payload coverage: 6,213/6,492 (**95.70%**), with 279 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-coronet-outside-north-fixed.json`.

## Pastoria Observatory Gate 2F scientist event

Added the target's stationary male Scientist at `(8,3)` with hide flag `0x0A27` and the target local script slot 6. Event member 125 now matches byte-for-byte; the target handler for this object is `End`. Script member 130 still differs elsewhere in its existing handlers. Full US Rev 0 ROM build SHA-1: `34467c62cbe8f0e2a81092aba13662f2ea39f3f8`. Exact changed-NARC payload coverage: 6,214/6,492 (**95.72%**), with 278 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-pastoria-observatory-scientist.json`.

## Route 209 Gate event placeholders

Added the target's zeroed BG event and off-map Maid object at `(99,99)` with script ID 0. Event member 109 now matches byte-for-byte. Full US Rev 0 ROM build SHA-1: `30b59091e3ad74b1c5c0efb055b3a6846cd1af60`. Exact changed-NARC payload coverage: 6,215/6,492 (**95.73%**), with 277 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-route209-maid-placeholders.json`.

## Canalave City Gym Guide event

Added the target's hidden Gym Guide at `(39,732)` with flag `0x0A0D` and local script slot 26. Event member 32 now matches byte-for-byte. The target handler is `NPCMessage CanalaveCity_Text_Imported_044` followed by `End`; its 19 bytes now match exactly. Script member 36 still differs in other routines. Full US Rev 0 ROM build SHA-1: `3aa0776dc49c85daab12c43b78899133d73bd519`. Exact changed-NARC payload coverage: 6,216/6,492 (**95.75%**), with 276 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-canalave-gym-guide.json`.

## Eterna City Galactic Grunt event

Added the target's hidden Grunt at `(305,520)` with flag `0x0A28`, local ID 34, and script slot 29. Matched Gardenia's target GFX ID 168 and slot 30 as well; Eterna City event member 64 now matches byte-for-byte. The target Grunt script checks the Forest Badge and contains additional progression logic; slot 29 is currently an `End` placeholder and remains outstanding. Full US Rev 0 ROM build SHA-1: `7b0cea6bd65d4eee44acfb0b6561304f493eb736`. Exact changed-NARC payload coverage: 6,217/6,492 (**95.76%**), with 275 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-eterna-city-grunt-gardenia-slots.json`.

## Eterna City Galactic Grunt handler

Replaced the slot-29 `End` placeholder with the Forest Badge gate, target no-badge dialogue, trainer 939 battle, loss return, and win path with post-battle text, fade, object removal, and hide flag `0x0A28`. The handler follows the target command flow, but the containing script archive member 71 is still not byte-identical because other script entries/layout in Eterna City differ. Full US Rev 0 ROM build SHA-1: `657bb4246a29fc95972cb87325e1ec125bd89afc`. Fresh exact changed-NARC coverage remains 6,217/6,492 (**95.76%**); 275 valid members differ and 32 unavailable target entries are excluded. This percentage measures NARC payload identity, not overall implementation completion. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-eterna-grunt-handler.json`.

## Turnback Cave pillar-room events and Ruin Maniac warps

Removed the 11–30 native object events from each of the 18 pillar rooms while preserving each room's four warps. All 18 target event members (263–265, 494–508) now match byte-for-byte. Corrected the Short Cave return warp to ID 2 and the Long Cave return warp to ID 3; target event members 275 and 488 now also match exactly. Full US Rev 0 ROM build SHA-1: `6858314f4250a80a31cb626b9693fd7a0039c9e2`. Scoped exact changed-NARC coverage is 6,235/6,492 (**96.04%**), with 257 valid mismatches and 32 unavailable target entries excluded. The two Ruin Maniac members are unchanged from clean Platinum and therefore do not affect that changed-member percentage. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-ruin-maniac-warps.json`.

## Snowpoint Temple 1F script entry

Added the target's third script-table entry and reconstructed its `LockAll; ScrCmd_29F 1; ReleaseAll; End` body. The statue dialogue remains the target `EventMessage` sequence. Script NARC member 312 now matches all 47 target bytes; the map's event member was already exact. Full US Rev 0 ROM build SHA-1: `d5579f2a73cc50f97eeeb0a19ad4c6124514755b`. Scoped exact changed-NARC coverage is 6,236/6,492 (**96.06%**), with 256 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-temple-1f.json`.

## Pokémon Mansion Office Maid and Manaphy Egg

Matched the target Maid event: graphics `MAID`, hide flag `0x0A06`, position `(17,8)`, and script slot 8. Backlot and the Old Man use target flag `0x09F9`; the target-absent statue coordinate event was removed. Event member 356 now matches all 228 bytes. Added the Maid's Manaphy Egg flow, including story-flag response and full-party handling. The full script member 456 remains non-identical (1,168 built bytes vs. 660 target bytes), and the interaction has not been tested in an emulator. Full US Rev 0 ROM build SHA-1: `c87d1cffaf5caf141ab3c914a9ae01f14ec84eaa`. Scoped exact changed-NARC coverage is 6,237/6,492 (**96.07%**), with 255 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-pokemon-mansion-maid-egg.json`.


## Route 230 Luna battle event

Added Luna, the Renegade Fairy-type trainer, at target position `(729,432)` with target direction, graphics, and script slot. Route 230 event member 449 now matches all 696 target bytes. Added an intro, Luna trainer battle, victory text, and rematch dialogue using the imported target text and trainer roster. The full script member 1123 remains non-identical; its runtime flow and any Moon Badge reward behavior still need target-level verification. Full US Rev 0 ROM build SHA-1: `e8bce5390f2231517c5e5cb20d8fd1e39888e2b1`. Scoped exact changed-NARC coverage is 6,238/6,492 (**96.09%**), with 254 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route230-luna.json`.


## Route 229 Gene battle event

Added Gene as the target male Ace Trainer at `(827,438)`, facing south, with script slot 3. Event member 389 now matches all 676 target bytes. Added an intro, battle against Renegade trainer 1024, victory dialogue, and post-battle response using the imported target text. Script member 495 is still non-identical; exact badge-reward and runtime behavior remain unverified. Full US Rev 0 ROM build SHA-1: `2bce09cd66d1b5243773517b8fb2862a8a9822fa`. Scoped exact changed-NARC coverage is 6,239/6,492 (**96.10%**), with 253 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route229-gene.json`.


## Route 228 Shade battle event

Added Shade as the target male Ace Trainer at `(790,404)`, facing south, with script slot 5. Event member 388 now matches all 1,104 target bytes. Added an intro, battle against Renegade trainer 1026, victory dialogue, loss handling, and post-battle response using imported target text. Script member 491 remains non-identical; exact badge-reward and runtime behavior are not verified. Full US Rev 0 ROM build SHA-1: `6328dc826375b02e4ba549e1500755f954a34e7d`. Scoped exact changed-NARC coverage is 6,240/6,492 (**96.12%**), with 252 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route228-shade.json`.


## Route 227 Slythe battle event and Buck trigger

Added Slythe at `(748,280)` with target Ace Trainer graphics, wander movement, and script slot 6. Matched the target positions and states for Buck and Black Belt Griffin, including Buck's trigger at `(758,258)` with width 1 and length 3. Event member 387 now matches all 568 target bytes. Added Slythe's Acid Badge dialogue and battle against Renegade trainer 1025. Script member 489 remains non-identical; exact badge-reward and runtime behavior are not verified. Full US Rev 0 ROM build SHA-1: `4551186b2783d5521969ae2bd1ef570341cc32db`. Scoped exact changed-NARC coverage is 6,241/6,492 (**96.13%**), with 251 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route227-slythe.json`.


## Route 226 Wyver and Fire-type challenge

Added target NPCs Wyver `(716,345)` and the hidden Fire Master `(677,329)`; event member 448 now matches all 728 target bytes. Added Wyver's trainer-1024 challenge and the Fire Master's one-Pokémon Fire-type validation and trainer-1044 battle flow. At this earlier audit point, the Flame Plate reward was inferred from dialogue and script member 1121 was still non-identical. The later exact reconstruction is recorded in the Route 226 Wyver and Edmund batch below; runtime remains untested. Full US Rev 0 ROM build SHA-1: `c4b9057dc1608198600a01667b198b2b1cdf8625`. Scoped exact changed-NARC coverage is 6,242/6,492 (**96.15%**), with 250 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route226-wyver-firemaster.json`.


## Route 225 Heather battle event

Added Heather at `(617,400)` with target Ace Trainer graphics, wander movement, and script slot 3. Event member 386 now matches all 1,156 target bytes. Added trainer 938's Wind Badge challenge, win/loss handling, and post-battle response. The text promises a reward, but the reward item and award flow are unresolved; script member 486 is non-identical and runtime behavior is untested. Full US Rev 0 ROM build SHA-1: `4affd6cd2d40f7d45b26411ffe922ee109435b92`. Scoped exact changed-NARC coverage is 6,243/6,492 (**96.16%**), with 249 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route225-heather.json`.


## Buck's six-leader Battle Zone gate

Buck's Route 227 event now checks the defeated-trainer flags for Heather and the five custom Battle Zone leaders before allowing his challenge. If any leader remains undefeated, he points the player back to the remaining challenges. After all six, he starts Renegade trainer 1023, heals the party after a win, and sends the player to patrol Stark Mountain. Build succeeds; the entire script member 489 still differs from target, and runtime behavior is untested. Coverage remains 6,243/6,492 (**96.16%**); 249 valid mismatches and 32 unavailable target entries are reported. Build SHA-1: `28f87dbac12a981cf3f961e7c15e6841ecbd9fd8`. Audit: `.toolchain/tmp/narc-coverage-after-route227-six-boss-gate.json`.


## Route 219 Water Master challenge and repeated Local ID support

Added the target Beauty NPC at `(172,878)` with hide flag `0x0A27` and target Local ID 3, intentionally shared with the existing item object. Added optional `local_id` support to mapproc so this target data can be represented. Event member 377 now matches all 196 target bytes. Added the one-Pokémon Water-type check and trainer-1045 challenge. The target script sets item ID `0x012B`, which is `ITEM_SPLASH_PLATE`; the earlier Water Stone inference was incorrect and has been corrected. The loss branch now heals the party and shows the target post-loss dialogue rather than triggering a blackout. The initial implementation was later corrected; current script member 477 matches all 266 target bytes. Runtime remains untested. Full US Rev 0 ROM build SHA-1: `1029d83db77c4d07180633c35aa5932668984f9d`. Scoped exact changed-NARC coverage is 6,244/6,492 (**96.18%**), with 248 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route219-water-master.json`.


## Stark Mountain Room 3 off-map boulder record

Added the target Strength Boulder object at `(999,999)` with no script. Event member 258 is byte-identical. Full US Rev 0 ROM build SHA-1: `6976268d612a9265eff6617d7c7a3413c664499a`. Scoped exact changed-NARC coverage is 6,245/6,492 (**96.20%**), with 247 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-stark-mountain-room3-placeholder.json`.


## Hearthome save migration

Added the target Game Director in Hearthome City PokéCenter 1F and ported the native legacy-save migration checks previously implemented in Eterna, including the target migration flags, item checks, and variable updates. The target event member 100 now matches exactly. The migration dialogue and save behavior have not been tested with a real Renegade Platinum save or in an emulator. Full US Rev 0 build succeeded; SHA-1 `fe91351a6cf5842bb05beadc773a23391c08f3b9`. Byte-exact NARC coverage is 6,246/6,492 (**96.21%**); 246 valid changed members still differ and 32 unavailable target entries are excluded. This scoped metric is not overall implementation completion. Audit: `.toolchain/tmp/narc-coverage-after-hearthome-save-migration.json`.


## Hearthome Poffin House Collector

Added the target Collector object at `(6,8)` and its target local handler, `ReleaseAll; End`. Event member 115 now matches byte-for-byte, and the handler body matches target. The five imported Burn Heal/TM55 dialogue strings in this bank are not called by the target script. The whole script archive member still differs because other script entries/layout are not reconstructed. Full US Rev 0 build succeeded; SHA-1 `a693e12f6494b5808d9607e703d3456d1f74911c`. Byte-exact NARC coverage is 6,247/6,492 (**96.23%**); 245 valid changed members differ and 32 unavailable target entries are excluded. This scoped metric is not overall implementation completion. Audit: `.toolchain/tmp/narc-coverage-after-poffin-collector-reference.json`.


## Veilstone City Southwest House Black Belt event

Added the target hidden Black Belt at `(8,4)`; event member 147 matches byte-for-byte. The source now implements the Fighting-type Master interaction and trainer 1039 battle with Fist Plate reward. Script member 154 remains non-identical and runtime behavior is untested.


## Route 217 West House Nurse

Event member 372 is byte-identical. The source reconstructs the Nurse healing interaction; Hiker script member 472 now also matches byte-for-byte after correcting its terminal command to `End` without `ReleaseAll`. Runtime remains untested.


## Vista Lighthouse hidden Guitarist event

Added the target hidden Guitarist at `(4,3)`, using graphics `OBJ_EVENT_GFX_GUITARIST`, flag `0x0A27`, and local handler `ReleaseAll; End`. Event member 163 now matches byte-for-byte; the full script archive member remains different due other handler/layout differences. Full US Rev 0 build succeeded; SHA-1 `f5350db75b23a73bc27001a32a2cb28273165774`. Byte-exact NARC coverage is 6,250/6,492 (**96.27%**); 242 valid changed members differ and 32 unavailable target entries are excluded. This scoped metric is not overall implementation completion. Audit: `.toolchain/tmp/narc-coverage-after-vista-lighthouse-guitarist.json`.


## Route 217 West House script reconciliation

The added Nurse event remains byte-identical to target (event member 372). Reconstructed her healing interaction with the target message, fade, `SEQ_ASA`, party heal, and return dialogue. The existing Hiker now ends with `End` and no `ReleaseAll`, matching the target; script member 472 is byte-identical. Full US Rev 0 build succeeded; SHA-1 `7928e7c9f319791a15345330b52cfc90f1cc3377`. Fresh scoped NARC coverage is 6,251/6,492 (**96.29%**), with 241 valid mismatches and 32 unavailable target entries excluded. This is byte identity among changed valid NARC members, not overall implementation completion. Audit: `.toolchain/tmp/narc-coverage-after-route217-fix2.json`. Runtime remains untested.


## Vista Lighthouse Electric-type Master

Replaced the hidden Guitarist's `Noop` stub with the Electric-type Master challenge, using the target's imported dialogue, one-Electric-Pokémon party check, trainer 1047 (Elton), Zap Plate reward, and target flag `0x08EA`. Official `SpecialEvents.txt` identifies the lighthouse NPC as the Zap Plate master. The map event member 163 is exact; script member 171 remains different because the full map script archive includes other non-identical entries. Full US Rev 0 build succeeded; SHA-1 `3d7d5e2afdc319f339210bd6135dde57c4f3d0ef`. Scoped NARC byte identity remains 6,251/6,492 (**96.29%**), with 241 mismatches and 32 unavailable target entries excluded. The handler has not been run in an emulator. Audit: `.toolchain/tmp/narc-coverage-after-vista-electric-master-final.json`.

## Foreign Building postgame/type-master hub

Replaced the incorrect nine-object event layout with the seven target NPCs in target order and target coordinates, directions, graphics, and script slots. Zone-event member 118 now matches all 252 target bytes. Rebuilt the Old Woman handler around the target's imported Original One dialogue: after the Hall of Fame it reveals the hidden Type Masters, then checks all sixteen Sinnoh Plates and National Dex completion before awarding the Azure Flute. The other NPC handlers are retained in a 12-entry local script table matching the target slot numbering. Script member 122 remains non-identical; exact script equivalence and all runtime behavior are unverified. Full US Rev 0 ROM build SHA-1: `8ae0fddc433d23a82ee0c26cc0d56058a4319445`. Fresh scoped NARC coverage is 6,252/6,492 (**96.30%**), with 240 valid mismatches and 32 unavailable target entries excluded. This byte-identity metric is not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-foreign-building-script.json`.

## Grand Lake Valor Lakefront Dray battle

Added Dray as the second target NPC in the west house at `(8,5)`, facing east. His handler uses the existing Renegade trainer 1053 team, gates the challenge behind becoming Champion, and covers the target decline, battle, loss, victory, and repeat dialogue. Both zone-event member 325 and script member 325 now match the target byte-for-byte. Full US Rev 0 ROM build SHA-1: `28479c8380710541b90e499abe3fe3f54fc2db0c`. Fresh scoped NARC coverage is 6,253/6,492 (**96.32%**), with 239 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-dray-house-fix.json`.

## Lost Tower 1F Ghost-type Master

Added the target Scientist NPC at `(11,3)` and the hidden Psychic-graphic Ghost-type Master at `(2,10)`, using target hide flag `0x0A27` and script slots. Zone-event member 343 matches byte-for-byte. The new challenge requires exactly one Ghost-type Pokémon, battles Renegade trainer 1037 Ross (the single-Gengar team), and awards the Spooky Plate after victory, and marks Ross defeated only after the Plate fits in the Bag. Script member 442 remains non-identical; source semantics and runtime behavior have not been tested in an emulator. Full US Rev 0 ROM build SHA-1: `ebd5d524d6de1bcbf8a88471091a116f2107eb4b`. Fresh scoped NARC coverage is 6,254/6,492 (**96.33%**), with 238 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-ghost-master-rewardfix.json`.

## Lost Tower 5F Ho-Oh portal

Added the target third object (hidden Ho-Oh portal), aligned the two existing NPC/portal event bytes, and implemented a postgame flow requiring the Rainbow Wing and Raikou, Entei, and Suicune, then consumes the Red Chain and starts the level-70 Ho-Oh encounter. On capture it hides the portal. Event member 347 is byte-identical; script member 446 remains non-identical. Full US Rev 0 build succeeded; SHA-1 `7ddc9d1d0b9deaeb87d21bf4be8bbe526c2337c9`. Scoped exact changed-NARC coverage is 6,255/6,492 (**96.35%**); 237 valid mismatches remain and 32 unavailable target entries are excluded. This is not an overall implementation percentage. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-hooh-bytefix.json`.


## Veilstone City Deoxys postgame encounter

Added the target off-map placeholder objects, meteorite postgame trigger, and repeatable level-70 Deoxys portal encounter flow. Zone-event member 131 now matches target byte-for-byte; the coord event uses an explicit enum alias for raw state variable `0x4036`. The script archive member 136 remains different, and runtime behavior is untested. Full US Rev 0 build succeeded; SHA-1 `0bc24221e744ee6045b086eafae072374c21ac17`. Fresh scoped NARC coverage is 6,256/6,492 (**96.36%**), with 236 valid mismatches and 32 unavailable target indices excluded. This archive metric is not overall implementation completion. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-final.json`.


## Veilstone Pokémon Center Nils and save migration

Added the target Dragon Tamer Nils (Renegade trainer 935; four Dragon-types at levels 35–36) and the hidden Game Director. Nils challenges the player once, awards a Dragon Scale via the target common item script, and then uses flag `0x08C2` for the repeat dialogue. The Game Director runs the legacy-save variable migration. Zone-event member 133 and script member 138 now both match byte-for-byte (276 and 667 bytes). Runtime and real-save migration compatibility remain untested. Full US Rev 0 build SHA-1: `b3d02b0f94039bd947c5c1090beb48c038a0ce0f`. Scoped NARC byte identity is 6,258/6,492 (**96.40%**), with 234 valid mismatches and 32 unavailable target indices excluded. This is not an overall implementation percentage. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-center-targeted.json`.


## Veilstone Department Store Bertha TM26 gift

Added the hidden Bertha NPC on 5F, using target flag `0x0A0A` and dialogue IDs 11–12. Her 76-byte handler matches the target byte-for-byte; it grants 99 copies of TM26 (Earthquake) through the target item-quantity common script, then removes her object and sets the flag. Zone-event member 140 matches all 260 target bytes. Whole script member 146 still differs because of other map handlers (744 built bytes versus 835 target bytes); runtime is untested. Full US Rev 0 build SHA-1: `2dafe3d98257e26af67d533ad4c54178bfc95501`. Scoped NARC byte identity is 6,259/6,492 (**96.41%**), with 233 valid mismatches and 32 unavailable target indices excluded. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-bertha.json`.


## Sendoff Spring Dark-type Master

Added the hidden Ace Trainer at `(17,48)` using the shared Type Master hide flag `0x0A27`. The source handler checks for exactly one Dark-type party member, battles Renegade trainer 1051 Kimberly (Tyranitar), and awards the Dread Plate after victory. Event member 259 and Sendoff Spring text bank 265 now match target byte-for-byte; script member 288 remains non-identical. Full US Rev 0 build SHA-1: `64f76e64fac5203046d0d19f07edd92458013086`. Scoped NARC byte identity is 6,260/6,492 (**96.43%**), with 232 valid mismatches and 32 unavailable target entries excluded. This is not an overall completion percentage. Runtime behavior is untested. Audit: `.toolchain/tmp/narc-coverage-after-sendoff-dark-master.json`.


## Route 207 Rock-type Master

Added the hidden Hiker at `(314,723)` with Type Master flag `0x0A27`. The source validates one Rock-type party member, battles Renegade trainer 1042 Hisato (Rhyperior), and awards the Stone Plate. Target dialogue was already present in the native text bank. Route 207 event member 339 still differs because the target also adds a Psychic NPC/coordinate event and changes the counterpart and cyclist records; the map script member is also non-identical. Full US Rev 0 build with the next completed batch below succeeds at SHA-1 `1b43acc99808943f58c89f97bf9c96283dfad1cf`. Runtime is untested.

## Solaceon Ruins Psychic-type Master

Added the hidden Psychic at `(4,7)` under flag `0x0A27`, with a one-Psychic challenge against Renegade trainer 1048 Frasier and the Mind Plate reward. The target dialogue bank already existed. Zone-event member 221 now matches byte-for-byte; the initial script implementation was later brought byte-for-byte in line with reference member 250 (271 bytes). Latest scoped NARC byte identity is 6,335/6,492 (**97.58%**), with 157 valid mismatches and 32 unavailable target entries excluded. This is not an overall completion percentage. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-ruins-room1-script.json`.


## Celestic Town Dragon-type Master

Added the hidden Ace Trainer at `(9,11)` under flag `0x0A27`. The source validates a single Dragon-type Pokémon, battles Renegade trainer 1052 Thea (Dragonite), and awards the Draco Plate. Zone-event member 428 now matches byte-for-byte; the full local map script member remains different. Full US Rev 0 build SHA-1: `8f1be882451a74c9e81f40fcb8f08d63f6b65225`. Scoped NARC byte identity is 6,262/6,492 (**96.46%**), with 230 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-celestic-dragon-master.json`.


## Floaroma Meadow Grass-type Master

Added the hidden Lass at `(47,41)` using the shared Type Master hide flag `0x0A27`. The source validates one Grass-type party member, battles Renegade trainer 1046 Sal (Tropius), and awards the Meadow Plate. Zone-event member 249 now matches byte-for-byte; the full map script member remains different. Full US Rev 0 build SHA-1: `0653d09d002c55ad1558a34e11446add39d1623c`. Scoped NARC byte identity is 6,263/6,492 (**96.47%**), with 229 valid mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-floaroma-grass-master.json`.

## Iron Island Steel-type Master

Added the hidden male Scientist at `(116,505)`, facing south under flag `0x0A27`. The source validates one Steel-type party member, battles Renegade trainer 1043 Julian (Lucario), and awards the Iron Plate. Zone-event member 277 is byte-identical; the full map script member remains non-identical and runtime behavior is untested. Full US Rev 0 build SHA-1: `77f8d8d0125d0a431130b7a7747eee06b4bb6f81`. Scoped changed-NARC identity is 6,264/6,492 (**96.49%**), with 228 valid mismatches and 32 unavailable target entries excluded. This is not an overall completion percentage. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-steel-master.json`.

## Snowpoint City temple event and Ice-type Master

Restored the Gym Guide and Palmer objects, both hidden Ace Trainer objects, and all six target coordinate-event slots. The temple gate challenge uses Renegade trainers 936 Aran and 937 Nephenee; stage triggers use target variable `VAR_WIFI_FRONTIER_CLEARED`. The Palmer coordinate trigger advances `VAR_WIFI_FRONTIER_CLEARED`; the former source-side battle handler was removed after comparison showed the target entry only advances the state. The Ice Master Hazel event remains at local ID 17. Zone-event member 164 matches all 760 target bytes exactly. At this earlier checkpoint, only the noted entry bodies were validated. The latest audit now confirms all 21 entry offsets, while the full member remains different. Full US Rev 0 build succeeded; SHA-1 `29d81a00ef8d79d4803fe2a7918a661ea4f6340d`. Changed-NARC identity is 6,284/6,492 (**96.80%**), with 208 mismatches and 32 unavailable target entries excluded. This is NARC byte identity, not overall completion. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-city-temple.json`.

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


## Solaceon Northeast House wish Socialite

Added the target Socialite at `(2,3)` and reconstructed her party check for Ponyta, Rapidash, Moltres, Quilava, Infernape, Magmar, Slugma, or Magmortar. The target accepts the first five into the wish sequence and rejects Magmar, Slugma, and Magmortar with the target dialogue; there is no Jirachi gift command. Event member 417 and script member 1082 now match byte-for-byte (404 bytes). The interaction has not been tested in an emulator. Full US Rev 0 build succeeded; SHA-1 `05e1bba5c9c91f984717a64653c1de489140789d`. Scoped changed-NARC byte identity is 6,269/6,492 (**96.57%**), with 223 valid mismatches and 32 unavailable target entries excluded. This archive metric is not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-socialite.json`.


## Snowpoint Temple B5F Maylene and Candice event

Added the target Maylene and Candice records and the coordinate trigger around Regigigas. Zone-event member 272 matches the target byte-for-byte, including both hidden flags, script slots, positions, and raw target variable `0x4054` (the upstream alias `VAR_UNDERGROUND_ITEMS_GIVEN_AWAY`). The target's Maylene and Candice script entries are empty `End` handlers; the extra dialogue and HM08 retry paths in those handlers have been removed. The coordinate-event scene still differs: its target movement choreography and gift flow are not yet reconstructed. Script member 317 is 476 bytes vs. 568 target bytes, and its entry pointers do not yet match. The source retains the Regigigas encounter, post-battle text, HM08 reward, and hide/respawn handling, which still need target-level/runtime verification. Full US Rev 0 build SHA-1: `fe6ac3c087ad4e90aabb074037c7a05e2345432c`. Changed-NARC identity remains 6,403/6,492 (**98.63%**), with 89 mismatches and 32 unavailable target entries excluded. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-silent-npcs.json`.

## Eterna City Condominiums 4F TM04 quantity

Corrected the unused fourth-floor gift from TM04 ×99 to the reference quantity of one. Script member 87 now matches the target byte-for-byte. The scoped changed-NARC score remains 6,270/6,492 (**96.58%**) because this member is unchanged between the clean and target ROMs and therefore is outside that metric's denominator. Full US Rev 0 build succeeded; SHA-1 `d9a84ad170e4072c314ab1bdf08c7bfe4e932b8a`. Audit: `.toolchain/tmp/narc-coverage-after-eterna-condominiums-tm04.json`.

## New-game initializer flag reconciliation

Corrected an earlier mistaken transcription: target script member 412 initializes `FLAG_HIDE_IRON_ISLAND_HOUSE_BYRON` (flag 589), not the restaurant trainer flag. The rebuilt `scripts_init_new_game` now matches clean Platinum and Renegade byte-for-byte. It is unchanged in the clean-to-target diff and therefore excluded from the changed-NARC coverage denominator. Full US Rev 0 build SHA-1: `725cf4178f9914dcf8c407074c17edbdf28c58d6`. Changed-NARC identity remains 6,283/6,492 (96.78%); this is NARC payload identity, not total game completion. Audit: `.toolchain/tmp/narc-coverage-after-new-game-flag-reversal.json`.

## Pal Park Tea and Route 218 Canalave gate

Implemented the official progression gate: Pal Park's Darach challenges the player with target trainer 969, then gives the Tea key item after the post-battle Caitlin dialogue. The Route 218 guard checks for Tea, consumes it, opens the gate state, and uses the imported pre-/post-unlock dialogue. The coordinate trigger and policeman event now match target zone-event member 376 byte-for-byte. The existing Pokédex form-detection script is retained in slot 2; the Tea gate uses target slot 3. Script members 476 (Route 218) and 479 (Pal Park Lobby) remain non-identical, and runtime behavior is untested. Full US Rev 0 build succeeded; SHA-1 `1e7abf272df61070b9116603c61c36673b35ab68`. Scoped changed-NARC byte identity is 6,271/6,492 (**96.60%**), with 221 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-palpark-tea-gate-with-pokedex.json`.

## Survival Area south house dialogue

Replaced the incorrect TM42 x99 gift from the Survival Area south house with the target Black Belt climate dialogue. `NPCMessage SurvivalAreaSouthHouse_Text_Imported_002` now compiles to target script member 1102 byte-for-byte. Full US Rev 0 build succeeded; SHA-1 `b83ddc078443423788d68b43a93d8b7ff96198cb`. Scoped changed-NARC byte identity is 6,272/6,492 (**96.61%**), with 220 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-survival-house-dialog-target-text.json`.

## Route 225 house healing service

Replaced the Fresh Water handout with the target's free party-healing sequence and restored the two imported Battle Zone messages. Script member 487 now matches the target byte-for-byte. Full US Rev 0 build succeeded; SHA-1 `45243ef919c8095ee46e8a854a82440ad78fc2b1`. Scoped changed-NARC byte identity is 6,273/6,492 (**96.63%**), with 219 valid mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-route225-healing-service.json`.

## Mew event chain and Pastoria Jirachi wish

Added all four official Mew event stages: Shroomish consumes an Oran Berry on Route 203, Buneary consumes a Sitrus Berry on Route 209, Torchic consumes an Old Gateau in Pastoria, and Pachirisu reveals a repeatable level-40 Mew encounter on Route 201. Added the Pastoria Gym Guide object and Ninja Boy's Carvanha/Sharpedo/Gyarados wish dialogue with the Jirachi cry. The event archives for Route 203 (member 330), Pastoria (119), and Route 201 (328) now match target byte-for-byte; Route 209 member 342 differs only at the Skier F graphics ID (native 33 vs. target 34). All four complete script members remain non-identical and the event chain has not been emulator-tested. Full US Rev 0 build SHA-1: `4cc4412a3becf67f6a2cfe96430d40bae35f738e`. Scoped changed-NARC byte identity is 6,276/6,492 (**96.67%**), with 216 valid mismatches and 32 unavailable target entries excluded; this is not total Renegade Platinum implementation completion. Audit: `.toolchain/tmp/narc-coverage-after-mew-events-v2.json`.


## Latest batch: Professor Oak quests and Lugia portal

- Added a postgame Oak menu for Pokédex and legendary information. His quest branch awards the Silver Wing after the Kanto birds are in the party and the Rainbow Wing after the Johto beasts are in the party, with one-time reward flags.
- Added the Route 220 Lugia portal. It requires the Silver Wing and all three Kanto birds, starts a level-70 Lugia battle, and removes the portal after capture. The Route 220 event member 446 matches the target byte-for-byte. The script archive has differing member counts, so the new script at build member 1125 has no valid direct target index.
- Full US Rev 0 build succeeded. ROM SHA-1: `f6b6607a83184ada0bfcda65207fd3b5149ce7bd`. The latest NARC audit reports 6,277/6,492 comparable changed members byte-identical (**96.69%**), with 215 valid mismatches and 32 unavailable target entries excluded. This is a byte-identity measure for changed NARC data, not the percentage of the game reconstructed. Oak's script and runtime behavior remain unverified in an emulator. Audit: `.toolchain/tmp/narc-coverage-after-oak-quests.json`.


## Latest batch: GS Ball at the Celestic shrine

- After game completion, checking the Celestic cave painting now grants one GS Ball (`ITEM_SEAL_BAG`) once, reusing the text describing the shining sphere and flag `0x0A3C`. This is the prerequisite item for the documented Celebi sequence.
- The full US Rev 0 build succeeded. ROM SHA-1: `de24cc3bcfbc7d71df2f4fd673250005d502afaa`. Latest changed-NARC payload identity remains 6,277/6,492 (**96.69%**), with 215 valid mismatches and 32 unavailable target entries excluded; this does not represent whole-game completion. Celestic event member 428 matches; script member 1095 differs. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-gs-ball.json`.


## Latest batch: Eterna Forest Celebi portals

- Added the ten target object records and two target coordinate records; `zone_event.narc` member 201 now matches all 1,276 target bytes.
- Reconstructed the postgame sequence in native scripts: the GS Ball flag activates the event from the Eterna City entrance, eight portals challenge the player with Renegade trainers Falkner, Bugsy, Whitney, Morty, Chuck, Jasmine, Pryce, and Clair (trainer IDs 1029–1036), and each portal disappears after victory. After all eight wins, the central portal starts a level-40 Celebi battle that can be repeated until capture.
- The native Eterna Forest script member 219 remains different from the malformed target script archive; the two extra target coordinate slots are present but still use placeholder handlers. Emulator behavior has not been tested.
- Full US Rev 0 build succeeded; SHA-1 `ac584e2da40fda32e1bf3ffbfd8121d4da82e71e`. Scoped changed-NARC payload identity is 6,278/6,492 (**96.70%**), with 214 valid mismatches and 32 unavailable target entries excluded. This is not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-celebi.json`.


## Latest batch: Cheryl coordinate events and Celebi portal progression

- Replaced the two Eterna Forest coordinate-event no-ops with Cheryl's Chateau fear interaction and her trainer battle/farewell flow (Renegade trainer 1064). These handlers follow the decoded target command sequence but still omit some target movement/dialogue details; runtime behavior has not been tested.
- Corrected the central Celebi portal condition: it stays hidden until all eight memory-portals have been cleared, then appears unless Celebi has already been caught.
- Full US Rev 0 build succeeded; SHA-1 `959c1bf679f1b7b683977ac256308c1eab6c524e`. Scoped changed-NARC payload identity remains 6,278/6,492 (**96.70%**): 214 valid mismatches and 32 unavailable target entries excluded. This archive-byte metric is not an overall reconstruction percentage. Audit: `.toolchain/tmp/narc-coverage-after-eterna-cheryl-portals.json`.


## Latest batch: Route 209 Mew event object alignment

- Changed the Route 209 Mew event's `LOCALID_HONEY_TREE_SKIER` graphics enum to the target graphics index (34). This removes its only remaining event-archive byte difference; zone-event member 342 now matches byte-for-byte. The unusual reference choice is retained as recorded in the target data.
- Full US Rev 0 build succeeded; SHA-1 `4ba628fed393b7a95b95d096bae5858956934bf1`. Scoped changed-NARC payload identity rose to 6,279/6,492 (**96.72%**), with 213 valid mismatches and 32 unavailable target entries excluded. This is archive byte identity, not overall reconstruction completion. Audit: `.toolchain/tmp/narc-coverage-after-route209-skier.json`.


## Latest batch: Oreburgh Gate Mewtwo portal

- Added the target portal object to Oreburgh Gate B1F. Event member 252 now matches the complete 604-byte target member.
- Implemented the portal interaction using the imported target dialogue and official event documentation: require the Odd Invitation from the existing Battleground nurse and the Red Chain, then start a level-70 Mewtwo encounter; leave it available until Mewtwo is caught, then set the target hide flag.
- Full US Rev 0 build succeeded; SHA-1 `284ad5a835973cd53000e5102a04d4ca80568e2a`. Changed-NARC byte identity is 6,280/6,492 (**96.73%**), with 212 mismatches and 32 unavailable target entries excluded. The script member builds to 192 bytes versus 282 target bytes, so it remains a partial semantic reconstruction. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-mewtwo-oreburgh-final.json`.


## Latest batch: Survival Area North House event alignment

- Matched the Hiker's off-map position and the Psychic's position/facing to target; restored the target Psyduck at `(4,3)` with its imported cry text. Event member 435 now matches all 164 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `b75c726dd525215aadf833849831d96ddc0cb597`. Scoped changed-NARC identity rose to 6,281/6,492 (**96.75%**), with 211 valid mismatches and 32 unavailable target entries excluded. This remains an archive-byte metric, not total game completion.
- Script member 1103 is 635 bytes like the target but has 460 differing bytes; dialogue/runtime equivalence is unverified. Audit: `.toolchain/tmp/narc-coverage-after-survival-npcs.json`.


## Latest batch: Sunyshore City Dahlia challenge

- Added Dahlia at target coordinates `(882,747)` with target graphics, facing, and hide flag. Her handler waits for all eight Sinnoh badges, then offers trainer 973's level-63 Arcade Star team; victory hides her and uses the imported Frontier farewell text.
- Sunyshore City event member 149 now matches all 944 target bytes. Full US Rev 0 build succeeded; SHA-1 `02b005034fd4791c19ed4c7710521516701846e1`. Scoped changed-NARC identity is 6,282/6,492 (**96.77%**), with 210 valid mismatches and 32 unavailable target entries excluded. This is not overall game completion. Script/runtime equivalence is unverified. Audit: `.toolchain/tmp/narc-coverage-after-dahlia.json`.

## Latest batch: Snowpoint City temple sequence

- Restored the target Gym Guide and Palmer objects, both hidden Ace Trainers, and all six coordinate-event slots. The temple gate challenge uses Renegade trainers 936 Aran and 937 Nephenee; stage scripts set `VAR_WIFI_FRONTIER_CLEARED` to 1–4. The Palmer coordinate trigger advances the target frontier state; an earlier dialogue/battle handler was removed because it does not match the target entry. The Hazel Ice Master remains.
- Zone-event member 164 matches all 760 target bytes. Script entries 13–15 and 18–20 match the target bodies; entries 16 and 21 remain non-identical and their complete target behavior is not established. Runtime is untested.
- Full US Rev 0 build succeeded; SHA-1 `29d81a00ef8d79d4803fe2a7918a661ea4f6340d`. Fresh changed-NARC byte identity is 6,284/6,492 (**96.80%**), with 208 valid mismatches and 32 unavailable target entries excluded. This does not measure total game completion. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint-city-temple.json`.

## Latest batch: Mt. Coronet 2F event alignment

- Removed the extra Strength Boulder object; the reference map has eight object records and does not contain it. `zone_event.narc` member 205 now matches all 400 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `326b788fdc5167b2412cb029ade42c6c1c0fad26`. Fresh changed-NARC byte identity is 6,285/6,492 (**96.81%**); 207 valid mismatches remain and 32 unavailable target entries are excluded. This is not a whole-game completion percentage. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-2f.json`.

## Latest batch: Mt. Coronet B1F target object

- Restored object local ID 24 at `(22,36)` with target graphics, movement, hide flag, and script slot. Zone-event member 216 matches all 920 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `f84a9a15ea54c75e68de13d425bdba12a8206c5f`. Fresh changed-NARC byte identity is 6,286/6,492 (**96.83%**); 206 valid mismatches remain and 32 unavailable target entries are excluded. This is not a whole-game completion percentage. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-b1f.json`.

## Latest batch: Iron Island B2F Left nurse object

- Restored the target Nurse object at local ID 17 and `(31,2)`; the 740-byte zone-event member 282 matches exactly. The numeric event script ID is 10; its runtime binding remains unverified.
- Full US Rev 0 build succeeded; SHA-1 `484a1c006ff4bdb656d6e70c5bd0bcd776b70a29`. Fresh changed-NARC byte identity is 6,287/6,492 (**96.84%**); 205 valid mismatches remain and 32 unavailable target entries are excluded. This is not a whole-game completion percentage. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-nurse.json`.

## Latest batch: Iron Island B2F Left healing nurse

- Added the missing 10th local handler: imported nurse dialogue, fade, fanfare, `HealParty`, and farewell. Its 56-byte command body matches target script ID 10 through `End`; the full `scr_seq.narc` member 329 remains different elsewhere. Event member 282 remains exact.
- Full US Rev 0 build succeeded; SHA-1 `060f1ae87306f0e27c0aac05e7392c600a79bc30`. Changed-NARC identity remains 6,287/6,492 (**96.84%**) with 205 mismatches and 32 unavailable target entries excluded. Runtime remains untested. Audit: `.toolchain/tmp/narc-coverage-after-iron-island-healer.json`.

## Latest batch: Stark Mountain Room 1 object

- Restored target object local ID 17 at `(6,6)` with the unused oven graphic, west/east movement, flag `0x0A36`, and script ID 3. Zone-event member 256 matches all 636 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `826ed8bd9614436969881639de6518d0c1e7c396`. Fresh changed-NARC byte identity is 6,288/6,492 (**96.86%**); 204 valid mismatches remain and 32 unavailable target entries are excluded. This is not whole-game completion. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-stark-mountain-object.json`.

## Latest batch: Route 221 Nurse

- Restored the Nurse at `(249,912)` and added its target healing script as local ID 5; shifted Honey Tree to ID 6. The 56-byte Nurse command body matches target, and zone-event member 378 matches all 768 bytes. The entire script member still differs elsewhere.
- Full US Rev 0 build succeeded; SHA-1 `93dac9c292e3fd783d3aadc1ac6e882ddeeca312`. Changed-NARC identity is 6,289/6,492 (**96.87%**), with 203 mismatches and 32 unavailable target entries excluded. This does not measure total game completion. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route-221-nurse.json`.


## Latest batch: Mt. Coronet Outside South events

- Removed seven Rock Smash objects and the Strength Boulder; target zone-event member 208 contains no object events and now matches all 172 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `3e255c9cac44201781d0457accf31ce991ce61e8`. Fresh changed-NARC identity is 6,290/6,492 (**96.89%**), with 202 valid mismatches and 32 unavailable target entries excluded. This is not a whole-game completion percentage. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-mt-coronet-outside-south.json`.


## Latest batch: Route 204 North Youngster position

- Moved the existing Youngster to `(177,695)`; his full target event record now matches. Zone-event member 332 still differs because three target object records are absent.
- Full US Rev 0 build succeeded; SHA-1 `f9e8839f7c0872dd5d138e3f3af7357ffa87f3c9`. Fresh changed-NARC identity remains 6,290/6,492 (**96.89%**), with 202 valid mismatches and 32 unavailable target entries excluded. This remains a scoped byte-identity metric, not whole-game completion. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route-204-north-youngster.json`.


## Latest batch: Route 216 Gardenia and Ice Beam gift

- Added the target Ice Beam NPC, Gardenia, and exact Route 216 event records. The NPC grants 99 TM13 after five badges; repeat and early dialogue use target messages. Gardenia’s encounter removes her Route 216 object and sets the return flag; Eterna City’s guide now explains that she is away.
- Zone-event member 370 matches all 196 target bytes. Script member 470 remains 372 built bytes vs. 504 target bytes; Gardenia’s movement sequence and full script equivalence remain unresolved. Runtime is untested.
- Full US Rev 0 build succeeded; SHA-1 `e76da93221bace003a37283e9975481790456d3b`. Fresh changed-NARC identity is 6,291/6,492 (**96.90%**), with 201 valid mismatches and 32 unavailable target entries excluded. This is scoped archive identity, not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-route-216-gardenia-gift.json`.


## Latest batch: Route 216 Gardenia exit movement

- Recreated Gardenia’s target exclamation animation and both target walking paths, selected from the player’s facing direction. The three movement action sequences match target bytes exactly. The full script member 470 is still non-identical (504 bytes in both builds).
- Full US Rev 0 build succeeded; SHA-1 `b8e299fbf37ff4b4af5d8f6b657295003297835b`. Changed-NARC identity remains 6,291/6,492 (**96.90%**), with 201 valid mismatches and 32 unavailable target entries excluded. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route-216-gardenia-movement.json`.


## Latest batch: Route 216 script exact reconstruction

- Route 216 script archive member 470 now matches all 504 target bytes, including all five handlers and Gardenia’s movement/exit logic. Event member 370 also matches all 196 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `f3eb722165110c7dfdccacdb50e04ba087ddefdc`. Fresh changed-NARC identity is 6,292/6,492 (**96.92%**), with 200 valid mismatches and 32 unavailable target entries excluded. This remains a scoped byte-identity metric, not overall game completion. Runtime is untested. Audit: `.toolchain/tmp/narc-coverage-after-route-216-script-exact.json`.


## Latest batch: Route 213 second Fisherman

- Added the additional Fisherman at `(661,845)` and a dedicated local handler using the existing hotel dialogue. Zone-event member 359 now matches all 1,544 target bytes; the handler body is not verified against the target script.
- Full US Rev 0 build succeeded; SHA-1 `cce4c6e7e7964327d361d6aa635f4e1fa7097b87`. Scoped changed-NARC identity is 6,299/6,492 (**97.03%**), with 193 mismatches and 32 unavailable target entries excluded. This is a byte-identity metric, not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-route213-fisherman.json`.


## Hearthome Pokémon Center script alignment

- Removed the extra alignment directive before the Game Director handler. Script archive member 102 now matches the target byte-for-byte (552/552 bytes).
- Full US Rev 0 build succeeded; SHA-1 `3435d986da82cbbe7767cc97427095f7075387b7`. Scoped changed-NARC identity is 6,300/6,492 (**97.04%**), with 192 mismatches and 32 unavailable target entries excluded. This is a byte-identity metric, not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-hearthome-pc-align.json`.


## Route 216 script padding alignment

- Removed the three trailing alignment bytes from the Route 216 script source. Script archive member 469 now matches all 125 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `8f1f3ce981c5445e2f66b046ea090043f94e54c3`. Scoped changed-NARC identity is 6,301/6,492 (**97.06%**), with 191 mismatches and 32 unavailable target entries excluded. This measures archive payload identity, not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-route216-trim.json`.


## Lake Acuity rival dialogue name buffer

- Added `BufferPlayerName 1` before the Jupiter confrontation dialogue, alongside the existing rival-name buffer. Script archive member 360 now matches all 572 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `3584fc791d310765f53904d80ec92be5a12548e5`. Scoped changed-NARC identity is 6,302/6,492 (**97.07%**), with 190 mismatches and 32 unavailable target entries excluded. This measures archive payload identity, not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-lake-acuity-name-buffer.json`.


## Eterna City Condominiums 2F script alignment

- Moved the Twin and Expert NPC message handlers directly behind the gift handler, then placed the Bag Full and repeat-gift branches afterward in target order. Removed the two trailing alignment bytes. Script archive member 85 now matches all 142 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `0e6fd7c048a661725df79c692d625ea01dcd41b7`. Scoped changed-NARC identity is 6,303/6,492 (**97.09%**), with 189 mismatches and 32 unavailable target entries excluded. This measures archive payload identity, not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-eterna-condo-script.json`.


## Celestic Town Southwest House script order

- Moved the Happiny cry/dialogue handler before the Black Belt's Analog/Digital branch, matching the target script layout while preserving the branch condition. Script archive member 1094 now matches all 100 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `2d11bf97a7d17a989856389bd53c829353a76442`. Scoped changed-NARC identity is 6,304/6,492 (**97.10%**), with 188 mismatches and 32 unavailable target entries excluded. This measures archive payload identity, not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-celestic-southwest-script.json`.


## Route 226 Meister's House script layout

- Placed the sign interaction immediately after the first-visit dialogue's `End` and before the jumped-to trade branch. The first-visit path ends; repeat/trade paths jump over the sign handler. Script archive member 1122 now matches all 248 target bytes.
- Full US Rev 0 build succeeded; SHA-1 `1b448bf77a4c628d22d43bddbbd307f6beb80442`. Scoped changed-NARC identity is 6,305/6,492 (**97.12%**), with 187 mismatches and 32 unavailable target entries excluded. This measures archive payload identity, not overall game completion. Audit: `.toolchain/tmp/narc-coverage-after-route226-sign-layout.json`.


## Old Chateau back middle east room ghost interaction

- Added the target-facing BG interaction at `(12,2)` and a native handler that displays Jubilife message 110 and uses `VAR_HIDDEN_LOCATION_NEW_MOON_ISLAND` as the state value. The 20-byte BG event record matches the reference exactly.
- Handler body is 36 bytes in both target and build; its conditional branch displacement differs because the target branches into a later shared path. The target coordinate event at `(13,7)` and fourth handler remain unresolved. Event member 291 is 112 built bytes vs. 128 target bytes; script member 339 is 148 built bytes vs. 240 target bytes. Runtime is untested.
- Full US Rev 0 build succeeded; SHA-1 `dce186a94e0ccd4ec4e1d86c119b8f9f10397449`. Scoped changed-NARC identity remains 6,305/6,492 (**97.12%**), with 187 mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-oldchateau-gengar-exact-event.json`.


## Old Chateau one-time Gengar encounter

- Restored the target painting interaction at `(12,2)` and exit coordinate event at `(13,7)`. Zone-event member 291 now matches all 128 target bytes. Native scripts show the glowing-red-eyes message, gate the event with `VAR_HIDDEN_LOCATION_NEW_MOON_ISLAND`, and start the documented level-20 Gengar battle once when leaving the room.
- Script member 339 is 220 bytes vs. 240 target bytes. The local script is not byte-identical; its conditional branch layout and additional target flow remain open. Runtime is untested.
- Full US Rev 0 build succeeded; SHA-1 `83d647b88aed36e3a8bb0a58476b39a2fa96ce6c`. Scoped changed-NARC identity is 6,306/6,492 (**97.13%**), with 186 mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-oldchateau-gengar-exact-event.json`.


## Old Chateau one-time Gengar encounter

- Restored the target painting interaction at `(12,2)` and exit coordinate event at `(13,7)`. Zone-event member 291 now matches all 128 target bytes. Native scripts show the glowing-red-eyes message, gate the event with `VAR_HIDDEN_LOCATION_NEW_MOON_ISLAND`, and start the documented level-20 Gengar battle once when leaving the room.
- Script member 339 is 220 bytes vs. 240 target bytes. The local script is not byte-identical; its conditional branch layout and additional target flow remain open. Runtime is untested.
- Full US Rev 0 build succeeded; SHA-1 `83d647b88aed36e3a8bb0a58476b39a2fa96ce6c`. Scoped changed-NARC identity is 6,306/6,492 (**97.13%**), with 186 mismatches and 32 unavailable target entries excluded. Audit: `.toolchain/tmp/narc-coverage-after-oldchateau-gengar-exact-event.json`.

## Celestic Town: fehlender reservierter Objektplatz

- Das unsichtbare Zielobjekt mit lokaler ID 12, Expert-M-Grafik, Standardbewegung und Position `(0,0)` wurde anhand des Referenzdatensatzes wiederhergestellt. Das Eventmitglied 421 wuchs von 628 auf 660 Bytes; es bleibt gegenüber den 680 Zielbytes abweichend, weil ein zusätzliches BG-Ereignis (Script-ID 13) noch nicht sicher einer nativen Skriptlogik zugeordnet werden konnte.
- Vollständiger US-Rev-0-Build erfolgreich, SHA-1 `af3eaa950cbc4285c7baabcf55d7342b350c0b42`. Die NARC-Byte-Identität bleibt bei 6.310/6.492 (**97,20 %**), da Mitglied 421 weiterhin abweicht. Audit: `.toolchain/tmp/narc-coverage-after-celestic-placeholder.json`.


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

- Restored the target's twelfth script entry for the Flying Club dialogue, reordered the school-kid and Beauty helper paths, moved all movement data to the target tail order, and changed Shaymin's test to `FindPartySlotWithFatefulEncounterSpecies`. The ARM9 command table and target bytecode confirm the test returns the party slot of a fateful Shaymin or `0xFF`. Script member 1068 now matches all 460 target bytes.
- Full US Rev 0 ROM build succeeded; SHA-1: `0b462896ff3bc40a3f7e980140f79054f3f277f1`. Fresh changed-NARC identity is 6,354/6,492 (**97.87%**), with 138 valid mismatches and 32 invalid/unavailable target members excluded.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; the reference is US Rev 1 and this build is US Rev 0. Emulator behavior and save compatibility remain unverified. Audit: `.toolchain/tmp/narc-coverage-after-floaroma-dispatch-fix.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-floaroma-dispatch-fix.json`.


## Veilstone City Southwest House script layout

- Reconstructed the duplicate dialogue helper, target script-entry offsets, all Fighting Master branches, and the target fade timing. Script archive member 154 now matches all 563 target bytes. The Fighting Master and massage flows remain untested in an emulator.
- Full US Rev 0 ROM build succeeded; SHA-1: `2619a615779b98068c70e73e80166804cdf84093`. Changed-NARC identity is 6,353/6,492 (**97.86%**), with 139 mismatches and 32 unavailable target entries excluded.
- Whole-ROM comparison against Renegade Platinum US Rev 1 still reports 20 changed named paths and 304 changed FAT entries; this build is US Rev 0. ROM byte identity, emulator behavior, and save compatibility are unverified. Audit: `.toolchain/tmp/narc-coverage-after-veilstone-southwest-exact.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-veilstone-southwest-exact.json`.


## Oreburgh City North House 1F trade script

- Reordered the schoolgirl's trade branches around the three target ScriptEntry positions and restored the target's unreferenced duplicate Expert dialogue. Script member 60 now matches the complete 251-byte target member.
- Full US Rev 0 ROM build succeeded; SHA-1: `8638a075e14357d67d3e1b6ad0e0e6c6480b12b0`. Changed-NARC identity is 6,355/6,492 (**97.89%**), with 137 valid mismatches and 32 unavailable target entries excluded.
- Whole-ROM comparison against Renegade Platinum US Rev 1 remains 20 changed named paths and 304 changed FAT entries; emulator and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-oreburgh-trade-final.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-oreburgh-trade-final.json`.


## Route 210 South script layout

- The eight ScriptEntry offsets match the target. Opcode `0x2BD` is `StartLegendaryBattle` in the native command table. Its target handler pointer (`0x020422B9`) is also present unchanged in clean Platinum; the source command consumes species and level and starts the scripted encounter. The helper probabilities match the official wild-Pokémon documentation (Combee 30%, Pineco 20%, Silcoon/Cascoon/Wormadam/Mothim/Heracross 10% each). Remaining script-member differences are layout/control-flow differences; runtime equivalence is still untested.
- The full target/build script member remains 1,264/1,268 bytes with matching entry pointers. This is a byte-coverage issue; current overall changed-NARC identity remains 6,357/6,492 (**97.92%**).

- Moved the Jogger time-of-day flag handlers out of the opening block and placed the short Psyduck entry before the other map NPC scripts. All eight ScriptEntry offsets now match the target. Script member 447 remains different (target 1,264 bytes; rebuilt 1,268 bytes), with 570 bytes equal at the same positions. The Cafe Cabin sign alignment added the missing two bytes; the honey tree entry is intentionally unaligned in the target.
- Full US Rev 0 build succeeded; ROM SHA-1: `ea4ef8876d00786ed5a991013f405a69981ba1c0`. Changed-NARC identity remains 6,355/6,492 (**97.89%**), with 137 valid mismatches and 32 unavailable target entries excluded. This percentage measures only byte identity for comparable changed NARC members; it is not overall game completion or whole-ROM identity.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; reference is US Rev 1 and rebuilt ROM is US Rev 0. Emulator behavior and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-route210-entry-align.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-route210-entry-align.json`.


## Survival Area North House script exact reconstruction

- Reordered the Psychic, Hiker, book, and Psyduck script entries and the move-tutor handlers to the target layout. Restored Psyduck's confirmation sound and cry sequence; removed six unreachable `End` commands after unconditional `GoTo`s. Script member 1103 now matches all 635 target bytes.
- Full US Rev 0 build succeeded; ROM SHA-1: `1e99d509431ffd222af9e1ce6fbd251bbe5a4a5b`. Changed-NARC identity is now 6,356/6,492 (**97.91%**), with 136 valid mismatches and 32 unavailable target entries excluded. This percentage measures comparable changed NARC payloads only, not overall game completion or whole-ROM identity.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; reference is US Rev 1 and rebuilt ROM is US Rev 0. Emulator behavior and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-survival-north-house.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-survival-north-house.json`.


## Solaceon Town script exact reconstruction

- Moved Cowgirl and Ruin Maniac response handlers to the target offsets; aligned Lucian's branch handlers and daycare direction path; reordered movement data and shared Lucian's notice emote with the identical Rival exclamation movement. Script member 1076 now matches all 804 target bytes.
- Full US Rev 0 build succeeded; ROM SHA-1: `b1819bb178a8eb081c1a4b487a3618b88ff1c2db`. Changed-NARC identity is now 6,357/6,492 (**97.92%**), with 135 valid mismatches and 32 unavailable target entries excluded. This percentage measures comparable changed NARC payloads only, not overall game completion or whole-ROM identity.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; reference is US Rev 1 and rebuilt ROM is US Rev 0. Emulator behavior and save compatibility are untested. Audit: `.toolchain/tmp/narc-coverage-after-solaceon-town.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-solaceon-town.json`.

## Route 217 Northeast House: Lunar Wing / Member Card event

- Replaced the source's Spell Tag handout with the target's sleeping-woman event: checks for the Lunar Wing, plays the glow/wake dialogue and fanfare, awards the Member Card, and retains the one-time event flag. The target's movement and dialogue flow are reproduced. Script archive member 473 is 148 bytes in both target and rebuilt archive; only the two-byte flag operand differs at each of its two references because this source project maps the event flag to its existing one-time gift flag name.
- Rebuilt the script NARC successfully. The full US Rev 0 ROM build succeeded; SHA-1 is `0c244eec2e2d26f9916ef8613864436fce39d260`. The new ROM was freshly extracted and compared. Runtime behavior remains untested.
- NARC coverage remains 6,357/6,492 (**97.92%**); member 473 is still counted as a mismatch because of the flag ID difference. The coverage audit uses a fresh extraction of the new full ROM. Audit: `.toolchain/tmp/narc-coverage-after-route217-darkrai-script.json`.

## Runtime-test environment check

- Checked for `melonDS`, `DeSmuME`, `Mednafen`, and `RetroArch`; none is available in `PATH`. No emulator boot, gameplay, or save-load validation has run. The latest successful US Rev 0 ROM is `0c244eec2e2d26f9916ef8613864436fce39d260`; the latest changed-NARC audit is 6,357/6,492 (**97.92%**), with all 135 valid mismatches confined to the script archive and 32 unavailable target entries excluded.


## Route 217 event flag and Route 210 Honey Tree follow-up

- Route 217 script member 473 now matches all 148 target bytes. Both the repeat-event check and completion write use target flag `0x08D3`; this removes the prior four-byte discrepancy.
- Refactored Route 210's Honey Tree species selection into a native `Call`/`Return` helper with the target 10-way distribution. Script member 447 remains different (1,276 rebuilt bytes vs. 1,264 target bytes); opcode `0x2BD` is `StartLegendaryBattle`; its handler address `0x020422B9` is unchanged from clean Platinum. The native source battle command matches species `VAR_0x8004` at level 29. Remaining byte differences are script layout/control flow; runtime behavior remains untested.
- Full US Rev 0 build succeeded; SHA-1: `554bf9794c36db073b6dd8368ce1c37240961583`. Fresh changed-NARC identity is **6,358/6,492 (97.94%)**, with 134 mismatches and 32 unavailable target entries excluded. This is exact payload coverage for comparable changed NARC members, not overall game completion or byte identity of the complete ROM.
- The full-ROM comparison remains 20 changed named paths and 304 changed FAT entries; the reference is US Rev 1 and this build is US Rev 0. Emulator boot/gameplay and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-route217-flag.json`; comparison: `.toolchain/tmp/target-vs-current-fullrom-after-route217-flag.json`.

## Route 229 Gene battle and Nugget event

- Rebuilt Route 229's Nugget and Gene events in native script source, including the repeated Nugget gift, sign block layout, Gene's yes/no battle prompt, post-battle dialogue, and target event flag. Script NARC member 495 now matches the target byte-for-byte.
- Full US Rev 0 build succeeded; SHA-1: `2fa05e5e6f8160b020128d00670233222477cb85`. Fresh changed-NARC identity is **6,360/6,492 (97.97%)**, with 132 mismatches and 32 unavailable target entries excluded. This percentage measures comparable changed NARC payload identity only, not whole-ROM identity or total game completion.
- The remaining 132 comparable mismatches are all in `fielddata/script/scr_seq.narc`. Runtime behavior and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-route229.json`.

## Route 218 Honey Tree source helper

- Replaced the inline ten-roll selection chain with a native `Call`/`Return` species helper matching the target's helper structure; the ten species outcomes and level 39 encounter remain unchanged.
- Full US Rev 0 build succeeded; SHA-1: `8f5c143f3be2b985c56e45156980d7c9e1bfc5ab`. Fresh changed-NARC identity remains **6,360/6,492 (97.97%)**. Route 218 script member 474 still differs from target (520 rebuilt bytes vs. 528 target bytes); overall 132 comparable mismatches remain. Audit: `.toolchain/tmp/narc-coverage-after-route218.json`.

## Fuego Ironworks Outside Honey Tree helper

- Converted the fire-ironworks honey-tree species selection into a shared `Call`/`Return` helper without changing its ten target outcomes or level 40 encounter.
- Full US Rev 0 build succeeded; SHA-1: `9554b93b37f4c77183f4453003132d5c025fe645`. Fresh changed-NARC identity remains **6,360/6,492 (97.97%)**. Fuego Ironworks script member 220 is closer in size (352 rebuilt bytes vs. 356 target bytes) but still differs; 132 comparable mismatches remain. Audit: `.toolchain/tmp/narc-coverage-after-fuego-helper.json`.

## Honey Tree blackout handler layout follow-up

- Moved the shared blackout handlers after the species-helper `Return` in Route 218 and Fuego Ironworks, matching their ordering in the target bytecode.
- Full US Rev 0 build succeeded; SHA-1: `821180c3e8744c1b7400e326a038be624e23e572`. Fresh changed-NARC identity remains **6,360/6,492 (97.97%)**. Neither script member is byte-identical yet; Route 218 remains 520 vs. 528 bytes and Fuego Ironworks 352 vs. 356 bytes. Audit: `.toolchain/tmp/narc-coverage-after-honey-handler-order.json`.

## Honey Tree verifier special cases

- Updated `verify_honey_trees.py` to validate Eterna Forest's fixed Beedrill encounter and Route 209's event-script wrapper instead of treating them as generic random-roll scripts/direct script entries.
- The verifier now reports **20/20** honey trees matching target species, levels, text references, and built background triggers. This validates those specific behaviors; it does not change the latest NARC byte-identity metric of **6,360/6,492 (97.97%)**. Latest full ROM remains SHA-1 `821180c3e8744c1b7400e326a038be624e23e572`.

## Global encounters and gym/event script follow-up

- Reconstructed the global `everywhere` script entries, including the roaming/legendary handlers, and aligned Canalave Gym's duplicated TM91 reward handler with the target. Script members 401 (902 bytes) and 38 (470 bytes) now match byte-for-byte. Also updated the Uxie encounter, Flower Paradise gates, and Route 209 mansion-guard scene from target script evidence.
- Full US Rev 0 build succeeded; SHA-1: `afc2ab0fa6e49c928c646245db5473a23d86f567`. Fresh changed-NARC identity is **6,362/6,492 (98.00%)**, with 130 mismatches and 32 unavailable target entries excluded. All remaining comparable mismatches are in `fielddata/script/scr_seq.narc`. Audit: `.toolchain/tmp/narc-coverage-after-batch.json`.
- Runtime and save compatibility remain untested. This is a byte-identity score for comparable changed NARC members, not overall game completion or whole-ROM identity.

## Route 218 and Fuego Ironworks Honey Tree script layout follow-up

- Route 218 now has the target's additional `Return` after the species-helper return. Fuego Ironworks Outside no longer inserts alignment before the Honey Tree handler and now includes the target's trailing `Return` after the blackout `End`.
- Full US Rev 0 build succeeded; SHA-1: `dbe72b8347d6c43d3b64b56a13f8ff67d4b374b4`. The fresh changed-NARC audit remains **6,362/6,492 (98.00%)**. Route 218 member 474 is 524/528 bytes and Fuego member 220 is 350/356 bytes; neither is exact yet. All 130 mismatches remain in `fielddata/script/scr_seq.narc`. Audit: `.toolchain/tmp/narc-coverage-after-honey-fix.json`.

## Snowpoint City Gym exact script reconstruction

- Added `BufferPlayerName 0` before Candice's introductory dialogue, reproduced the duplicated pre-badge Gym Guide handler, and reordered handlers to target offsets. Script archive member 176 matches all 431 target bytes.
- Full US Rev 0 build succeeded; SHA-1: `f5e32aeb2da200796accf2556cae7ebe0cb5a4a3`. Fresh changed-NARC identity is **6,363/6,492 (98.01%)**, with 129 mismatches and 32 unavailable target entries excluded. Remaining comparable mismatches are all in `fielddata/script/scr_seq.narc`. Audit: `.toolchain/tmp/narc-coverage-after-snowpoint.json`.
- Runtime and save compatibility remain untested; 98.01% is byte identity among comparable changed NARC members, not overall game completion or whole-ROM identity.

## Route 209 mansion guard script correction

- Moved the guard handler before the Honey Tree handler in emitted source order and added the missing `CloseMessage` after the guard dialogue, matching target bytes at the guard sequence.
- Full US Rev 0 build succeeded; SHA-1: `6ea435df3fe8a498a0606007dc2033e7592ab6a6`. Fresh changed-NARC identity remains **6,363/6,492 (98.01%)**. Route 209 member 441 is 1,272/1,368 bytes and remains non-identical; 129 comparable mismatches remain, all in `fielddata/script/scr_seq.narc`. Audit: `.toolchain/tmp/narc-coverage-after-route209-guard.json`.
- Runtime and save compatibility remain untested.

## Acuity Cavern, Flower Paradise, and Honey Tree follow-up

- Acuity Cavern now clears the capture state before checking the Uxie battle result and omits trailing alignment; member 361 matches the target's 107 bytes. Flower Paradise handlers were reordered to target offsets and trailing alignment removed; member 310 matches all 189 target bytes.
- Added the `NoHoney` cleanup sequence to Route 218 and Fuego Ironworks. Removed Route 221's extra alignment before its Honey Tree handler. These three Honey Tree members remain non-identical: Route 218 528/528 bytes, Fuego 356/356 bytes, Route 221 478/496 bytes.
- Full US Rev 0 build succeeded; SHA-1: `09c80617d267e03c4b4613b532013e63cb0f3258`. Fresh changed-NARC identity is **6,365/6,492 (98.04%)**, with 127 mismatches and 32 unavailable target entries excluded. All remaining comparable mismatches are in `fielddata/script/scr_seq.narc`. Audit: `.toolchain/tmp/narc-coverage-after-script-batch-final.json`.
- Runtime and save compatibility remain untested. This percentage is byte identity among comparable changed NARC members, not total game completion or whole-ROM identity.

## Route 205 North Honey Tree handler reconstruction

- Removed the excess alignment before the handler, added the target's separate `NoHoney` cleanup path, moved the ten-way species roll into a `Call`/`Return` helper, and added the trailing `Return` after blackout. The encounter distribution and level remain unchanged.
- Full US Rev 0 build succeeded; SHA-1: `069b617858ac0340461810a26c7af5dba864d1bb`. Route 205 North member 434 now matches the target size (406/406 bytes) but is not byte-identical. Fresh changed-NARC identity remains **6,365/6,492 (98.04%)**; 127 mismatches remain, all in `fielddata/script/scr_seq.narc`. Audit: `.toolchain/tmp/narc-coverage-after-route205.json`.
- Runtime and save compatibility remain untested.

## Exact Fuego Ironworks and Route 205 North Honey Tree scripts

- Fuego Ironworks Outside's nine species-helper branches now encode the target offsets (`+8`) without changing handler order. Member 220 matches all 356 target bytes.
- Route 205 North's nine species-helper branches now target the second `Return` after the blackout handler, exactly as the reference does. The first and second `Return` both return from the helper; member 434 matches all 406 target bytes.
- Full US Rev 0 build succeeded; SHA-1: `976f8a2a10b7376a7176e38efc3310ac94f81b7b`. Fresh changed-NARC identity is **6,367/6,492 (98.07%)**, with 125 mismatches and 32 unavailable target entries excluded. All remaining comparable mismatches are in `fielddata/script/scr_seq.narc`. Audit: `.toolchain/tmp/narc-coverage-after-route205-return-target.json`.
- Runtime and save compatibility remain untested.

## Route 221 Honey Tree exact reconstruction

- Rebuilt the target's `Call`-based species-selection helper, split the no-honey and cancel cleanup paths, and aligned the helper's return branches with the target.
- Route 221 script archive member 478 matches all 496 target bytes.
- Full US Rev 0 build succeeded; SHA-1: `e72bb58075836a497958a636104e81fbbf063da2`.
- Fresh changed-NARC identity is **6,368/6,492 (98.09%)**, with 124 mismatches and 32 invalid/unavailable target entries excluded. All remaining comparable mismatches are in `fielddata/script/scr_seq.narc`.
- `verify_honey_trees.py` reports 20/20 checked honey trees match reference values and built triggers. This is a focused check, not overall runtime validation. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-route221-exact2.json`; whole-ROM diff: `.toolchain/tmp/target-vs-current-fullrom-after-route221-exact2.json`.

## Grand Lake Route 213 Lobby scripts

- Restored the Electirizer and Magmarizer one-time gifts, their repeat dialogue, the target gift flags `0x08FF`/`0x0900`, and Looker's follow-up dialogue placement.
- Script archive member 462 now matches all 312 target bytes.
- Full US Rev 0 build succeeded; SHA-1: `fea40d77da90311f282f10a3c859391571b18c38`.
- Fresh changed-NARC identity is **6,369/6,492 (98.11%)**, with 123 mismatches and 32 invalid/unavailable target entries excluded. All remaining comparable mismatches are in `fielddata/script/scr_seq.narc`.
- The percentage measures byte identity among comparable changed NARC payloads, not overall implementation completion or whole-ROM identity. Runtime and save compatibility remain untested. Audit: `.toolchain/tmp/narc-coverage-after-grand-lake-hotel-exact.json`; whole-ROM diff: `.toolchain/tmp/target-vs-current-fullrom-after-grand-lake-hotel-exact.json`.

## Oreburgh Gate Mewtwo invitation flow

- Corrected the native event flow to ask for confirmation first, fade the BGM, play the invitation/Red Chain dialogue, and check target item ID 463 (`ITEM_STORAGE_KEY`, renamed to Odd Invitation in Renegade Platinum). Removed the incorrect separate Red Chain requirement and consumption. Added the portal fade sequence before the Mewtwo cry and battle.
- Matched the target's observed message order: the Red Chain message and button wait happen before the invitation check; after a successful check and first portal fade, the Odd Invitation reaction appears. Closed the message before the item check.
- Added target `ClearFlag 0x008E` immediately after the level-70 Mewtwo battle command.
- Full US Rev 0 build succeeded; SHA-1: `f9de00eaaae29622418bad7965115b973a69b71a`.
- Fresh changed-NARC identity remains **6,369/6,492 (98.11%)**, with 123 mismatches and 32 unavailable target entries excluded. Script member 280 is 200 bytes versus 282 target bytes, so exact script encoding is unresolved. Audit: `.toolchain/tmp/narc-coverage-after-mewtwo-clearflag.json`.
- `0x2BD` maps to `SCRCMD_STARTLEGENDARYBATTLE` and `0x2BC` to `SCRCMD_CHECKDIDNOTCAPTURE` in the source command table; no shared opcode reassignment is needed. Runtime and save compatibility remain untested.

## Route 206 Honey Tree exact reconstruction

- Reordered the cycling-road resume helper and Honey Tree blocks to match the target script layout. The Honey Tree now calls a shared species-selection helper, with separate no-Honey and cancel cleanup paths and both target `Return` points around the blackout handler.
- Route 206 script member 435 matches the target byte-for-byte (556/556 bytes). The honey-tree verifier reports 20/20 target species, levels, text references, and built triggers match.
- Full US Rev 0 build succeeded; SHA-1: `3bc331c70adbbb0a1c9f1168ed90ef116b4f72d6`.
- Fresh changed-NARC identity is **6,370/6,492 (98.12%)**, with 122 mismatches and 32 unavailable target entries excluded. The whole ROM still has 20 changed named paths and 304 changed FAT entries versus the US Rev 1 reference; runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route206-final.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route206-final.json`.


## Veilstone Galactic Warehouse exact script

- Reordered the handlers, Looker callbacks, and movement routines to match the target script layout. Script archive member 149 now matches all 848 target bytes.
- Full US Rev 0 build succeeded; SHA-1: `3525476a4f27164f6ff29f8abf88e89aff46156c`. Fresh changed-NARC identity is **6,375/6,492 (98.20%)**, with 117 mismatches and 32 invalid/unavailable target entries excluded.
- This is byte identity among comparable changed NARC payloads, not overall completion or whole-ROM identity. Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ and the target header is US Rev 1 while the build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route149-layout.json`, `.toolchain/tmp/target-vs-current-fullrom-after-route149-layout.json`.


## Canalave Harbor Inn Darkrai script layout

- Reordered the sleep/awaken handlers, Darkrai transition helpers, and movement data using the target's entry pointers and helper offsets. The two main entry pointers now match target values `0x17` and `0xB0`; helper and movement order also follow target layout evidence.
- Full US Rev 0 build succeeded; SHA-1: `cfdfafd4b30752dabc47831d5c05c6b2e1e5448d`. The script member remains non-identical at 416 rebuilt bytes versus 404 target bytes, so changed-NARC identity is unchanged at **6,375/6,492 (98.20%)** with 117 mismatches and 32 unavailable target entries excluded.
- Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ and the build is US Rev 0 versus target US Rev 1. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-canalave-inn-exact.json`, `.toolchain/tmp/target-vs-current-fullrom-after-canalave-inn-layout.json`.


## Turnback Cave Giratina battle level

- Compared the target and rebuilt `StartLegendaryBattle` command directly: target script member 291 specifies species 487 (Giratina) at level 70; the native source had level 47. Updated the native event to level 70.
- Full US Rev 0 build succeeded; SHA-1: `786e16cb295d75579fef3a725b7f322a08d8bba8`. Member 291 remains non-identical (392 rebuilt bytes vs. 430 target bytes), so NARC identity is unchanged at **6,375/6,492 (98.20%)** with 117 mismatches and 32 unavailable target entries excluded. Other member layout/script differences still need reconstruction.
- Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ and target is US Rev 1 while build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-giratina-level70.json`, `.toolchain/tmp/target-vs-current-fullrom-after-giratina-level70.json`.


## Turnback Cave Giratina handler layout

- Reordered the six script handlers so the emitted `ScriptEntry` relative pointers now match the target exactly: `0x18`, `0x21`, `0x6A`, `0xB5`, `0x06`, `0xBE`. Giratina's battle level is 70.
- Full US Rev 0 build succeeded; SHA-1: `22f01088d781ca8a0664cbb41a9fd8aca200c00c`. Script member 291 is still non-identical (392 rebuilt bytes vs. 430 target bytes), so NARC identity remains **6,375/6,492 (98.20%)** with 117 mismatches and 32 unavailable target entries excluded. Remaining differences are in helper layout/content.
- Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM9/overlays differ and target is US Rev 1 while build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-giratina-layout.json`, `.toolchain/tmp/target-vs-current-fullrom-after-giratina-layout.json`.

## Latest batch: Route 215 Honey Tree exact script reconstruction

- Rebuilt the target’s duplicate Arrow sign handler, moved Payback and Bag Is Full handlers, matched Jogger transition handlers, and separated the no-Honey and cancel cleanup blocks. Replaced the inline ten-species roll with the target helper structure and exact weights (Aipom ×3, Vigoroth ×2, Metapod ×2, Kakuna ×2, Munchlax ×1).
- Script NARC member 468 now matches all **705/705 bytes**. The Honey Tree verifier passes 20/20 target maps.
- Full US Rev 0 build succeeded; SHA-1: `c7eae202081ae74f3065e5415319422b3423f204`. Fresh changed-NARC identity is **6,403/6,492 (98.63%)**, with 89 mismatches and 32 unavailable target entries excluded. This is a byte-identity metric for comparable changed NARC payloads, not overall implementation completion.
- Whole-ROM comparison remains 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and the target header is US Rev 1 while the build is US Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-route215-exact.json` and `.toolchain/tmp/current-fullrom-after-route215-exact.json`.

## Sendoff Spring script layout alignment

- Moved the caught-Giratina item helper and Cynthia movement routines after the scene handler so the built entry pointers for Cynthia's OnFrame and dialogue scripts now match the target (`0x1B`, `0x8B`, `0x06`).
- Corrected the Dark Master repeat path to check target flag `0x08EE` once and use target text message 11 after victory or on a repeat visit. Script NARC member 288 remains non-identical at 480 bytes vs. 520 target bytes; its fourth entry pointer is `0xB6` built vs. `0xD4` target, and handler layout still needs reconstruction.
- Full US Rev 0 build succeeded; SHA-1: `c3633c06d763dd4bda7431bc477673dace855f02`. Changed-NARC identity remains **6,403/6,492 (98.63%)**, with 89 mismatches and 32 unavailable target entries excluded. This remains a scoped byte-identity metric, not overall implementation completion.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches while ARM9 and overlays differ. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-sendoff-darkmaster-flag-final.json` and `.toolchain/tmp/target-vs-current-fullrom-after-sendoff-darkmaster-flag-final.json`.


## Snowpoint Temple B5F coordinate cutscene reconstruction

- Replaced the incorrect coordinate-trigger yes/no Regigigas battle flow with the target scene: Candice and Maylene dialogue, Regigigas cry and fade sequence, the HM08 gift, character movements, NPC removal, target flags, and Snowpoint city state update. Maylene/Candice object handlers remain `End`, as in the target.
- Full US Rev 0 build succeeded; SHA-1: `0ebd9dfbcbca56475aa76f580ef35d95ba30fb08`. Fresh changed-NARC identity remains **6,403/6,492 (98.63%)**, with 89 mismatches and 32 unavailable target entries excluded. This percentage measures only byte identity among comparable changed NARC members.
- Script member 317 is 652 bytes vs. 568 target bytes and remains non-identical; target entry pointers are `[0x12, 0x1B, 0x70, 0x6E, 0x6C]`, rebuilt pointers `[0x12, 0x29, 0x149, 0x147, 0x145]`. Regigigas encounter branches and overall handler layout remain to be reconciled. Full-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-snowpoint-cutscene-final.json` and `.toolchain/tmp/target-vs-current-fullrom-after-snowpoint-cutscene.json`.


## Snowpoint Temple B5F exact script reconstruction

- Reordered the target handlers and movement data, restored the `0x0964` eligibility check, corrected Regigigas to level 70, and matched the cutscene's cry timings, wait counters, character movements, HM08 gift, and Snowpoint state variable.
- Script NARC member 317 now matches the target byte-for-byte: **568/568 bytes**, with all five script entry pointers matching. The Snowpoint event member 272 also remains exact.
- Full US Rev 0 build succeeded; SHA-1: `8a2d0a8b612ca88bc2752641f41bc525003aa4bd`. Fresh changed-NARC identity increased to **6,404/6,492 (98.64%)**, with 88 remaining mismatches and 32 unavailable target entries excluded. This percentage measures only byte identity among comparable changed NARC members.
- Full-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and target header is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-snowpoint-regigigas-layout.json` and `.toolchain/tmp/target-vs-current-fullrom-after-snowpoint-regigigas-layout.json`.


## Sandgem Town Counterpart House exact script reconstruction

- Rebuilt both target handlers: the expert's dialogue branches on National Dex ownership, while the counterpart twin uses the target gender-specific sibling dialogue. Removed the swarm activation and outbreak-repeat dialogue branches absent from the target script.
- Script NARC member 1065 now matches all **147/147 target bytes**. Snowpoint Temple B5F member 317 also matches all 568 target bytes.
- Full US Rev 0 build succeeded; SHA-1: `c247b22a758d8b03aa766df59266a705c332bd08`. Fresh changed-NARC identity is **6,405/6,492 (98.66%)**, with 87 remaining mismatches and 32 unavailable target entries excluded. This percentage measures only byte identity among comparable changed NARC members.
- Full-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches, ARM9 and overlays differ, and target header is Rev 1 while the build is Rev 0. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-snowpoint-regigigas-layout.json` and `.toolchain/tmp/target-vs-current-fullrom-after-snowpoint-regigigas-layout.json`.


## Solaceon Ruins Jirachi cutscene — working-tree checkpoint (2026-12-14)

The source now includes the Jigglypuff/Jirachi cutscene and reordered sign handlers, but these latest source edits have not built. `PATH="$PWD/.toolchain/bin:$PATH" ninja -C build res/field/maps/scr_seq.narc` fails because `SolaceonRuinsRoom7_JirachiSleeping` is defined twice (lines 103 and 136). Three sign branches also reference the currently undefined `SolaceonRuinsRoom7_JirachiSignHint` label. Target entry pointers are `[14, 32, 177]` (decimal); the appended sign handlers start at byte offsets `0x177`, `0x182`, and `0x18D` (hex), followed by the no-op hint path at `0x198`. The current source still has additional behavioral and ordering differences documented in the target member disassembly.

The most recent assembled script archive predates the latest source reorder. Member 264 is 596 bytes versus 608 target bytes, with 309 differing bytes and entry offsets `[14, 32, 203]` versus target `[14, 32, 177]`. A fresh audit using that assembled archive reports 6,417/6,492 changed-NARC members (**98.84%**) and 140/215 changed script members (**65.12%**); all 75 comparable NARC mismatches are scripts. These values describe that archived build snapshot, not the current unbuilt source. Audit files: `.toolchain/tmp/script-diagnostics-current-built-archive.json` and `.toolchain/tmp/narc-coverage-current-built-script-archive.json`.

The latest assembled US Rev 0 ROM also differs from the clean US Rev 0 build in 116/122 ARM9 overlay payload hashes. The target-vs-clean audit identifies changed target overlays 11, 16, 21, 73, and 94; none of those five matches the target hash in the built ROM. All five map to native linker groups with sources and built artifacts: 11 `overlay11` (2 objects), 16 `battle` (16), 21 `pokedex` (30), 73 `rowan_intro` (2), and 94 `gts_application` (13). Of the 117 overlays unchanged by the target patch, 111 also differ from the build. ARM7 matches. These raw-binary differences require source-level and runtime reconciliation, not proof by themselves of behavior differences. Audits: `.toolchain/tmp/clean-vs-current-fullrom-after-solaceon-jirachi-reveal.json` and `.toolchain/tmp/overlay-source-map-audit.json`.

Focused data verifiers on the last successful build passed: species records (508, allowing target type-byte offsets 6/7), hatch cycles (508), learnsets (508), evolutions (508), move records (471), move-effect scripts (501), move names/descriptions (468 each), move animations (501), encounter members (183), Honey Trees (20/20), Pokémon icons (547), and title-logo palette/pixels. These checks do not validate the current unbuilt Solaceon source or runtime behavior.

## Script queue from latest assembled archive audit

The fresh direct-ROM audit leaves **61 mismatching changed script members**; changed-NARC members other than scripts now match. Oreburgh Mine B2F member 215 is exact. Next smallest script mismatch is Eterna City South House member 90 (676 target bytes vs. 840 built; target entry offsets `[18, 59, 61, 63]`), followed by Foreign Building member 122 (868 target bytes vs. 780 built). Byte differences guide review but do not measure semantic progress. Evidence: `.toolchain/tmp/script-diagnostics-after-oreburgh-quiz-v3.json`.

## Direct full-ROM build and fresh comparison (2026-12-14)

Built the current project source into `build/pokeplatinum.us.nds` using the local 32-bit Metrowerks runtime loader; the selected ROM target completed all 2,231 Ninja steps. SHA-1: `90633e0ddf8d3e34836d4dccc7c01a069e9a1e27`. A fresh extraction and audit reports **6,429/6,492 (99.03%)** exact changed-NARC members, excluding 32 unavailable target entries; the field-script archive has **153/215 (71.16%)** exact changed members. The remaining 63 changed-NARC mismatches are 62 script members and zone-event member 170. These percentages measure only exact bytes in comparable changed archive members; they are not overall game completion or whole-ROM identity.

Against the Renegade US Rev 1 reference, the built US Rev 0 ROM has 21 changed named NitroFS paths and 305 changed FAT entries; ARM7 matches, while ARM9 and overlays differ. Against the clean US Rev 0 ROM, 29 named paths and 145 FAT entries differ. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-diagnostics-after-direct-rom-build.json`, `.toolchain/tmp/narc-coverage-after-direct-rom-build.json`, `.toolchain/tmp/target-vs-current-fullrom-after-direct-build.json`, and `.toolchain/tmp/clean-vs-current-fullrom-after-direct-build.json`.

## Snowpoint City East House event link (2026-12-14)

Corrected the Hiker object's event pointer to the target Super Rod gift script. `zone_event.narc` member 170 now matches the target byte-for-byte; the script member itself was already exact. After a successful incremental full-ROM build (SHA-1 `f6e7ce8d86cfaa1347286753b823d9fa0a3b7ccb`), fresh audits report **6,430/6,492 (99.04%)** exact comparable changed-NARC members and **153/215 (71.16%)** exact changed script members; 32 unavailable target entries are excluded. This remains a scoped byte-identity measure, not overall completion or whole-ROM identity. The build differs from the target in 20 named NitroFS paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ, and the build is US Rev 0 while the target is Rev 1. Runtime/save compatibility remain untested. Audits: `.toolchain/tmp/narc-coverage-after-snowpoint-east-event.json`, `.toolchain/tmp/script-diagnostics-after-snowpoint-east-event.json`, `.toolchain/tmp/target-vs-current-fullrom-after-snowpoint-east-event.json`.

## Route 208 Gate movement encoding checkpoint (2026-12-14)

- Removed per-record alignment and encoded the movement terminators as the target's two-byte `MOVEMENT_ACTION_END`; the rebuilt Route 208 Gate script shrank from 768 to 748 bytes. Member 111 still differs from the 1,212-byte target (926 differing bytes) because the target contains an additional 444-byte duplicated event-flow block before its active flow.
- The script archive was regenerated, but the full ROM build stopped in two unrelated Metrowerks C compilation jobs (`src_string_template.c.o` and `src_rtc.c.o`, exit code 287). Do not treat this source snapshot as a newly validated ROM.
- The regenerated script audit remains 162/215 exact changed scripts (**75.35%**); this edit did not make another script member exact. Last successful full-ROM audit remains 6,430/6,492 exact comparable changed NARC members (**99.04%**), and describes the previous ROM build, not the current source. These are byte-identity metrics, not overall implementation completion or ROM identity.

## Route 208 Gate build verification (2026-12-14)

- The full US Rev 0 ROM build succeeded after allowing the local Metrowerks compiler to run outside the sandbox restriction. ROM SHA-1: `4b1a838bb88673bf62e88016eb19e7a13084c865`.
- Fresh changed-NARC audit: **6,439/6,492 (99.18%)** exact comparable payloads; the script archive is **162/215 (75.35%)** exact changed scripts. The movement encoding edit did not make another script member exact.
- Route 208 Gate member 111 is still 748 bytes vs. 1,212 target bytes, with 926 differing bytes; its four entry offsets match. The remaining major gap is the duplicated event-flow block present in the target.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches while ARM9 and overlays differ. This is US Rev 0 against a US Rev 1 target. These percentages measure archive-payload byte identity, not overall implementation completion or ROM identity. Audits: `.toolchain/tmp/script-audit-route208-build.json`, `.toolchain/tmp/narc-coverage-route208-build.json`, `.toolchain/tmp/current-vs-renegade-route208-build.json`.

## Route 208 Gate Aaron prompt-flow correction (2026-12-14)

- Added the missing player-name buffer and matched the target's confirmation flow: declining the first prompt opens the follow-up; declining the follow-up repeats it until the battle is accepted. The source now preserves this target behavior instead of allowing an early exit.
- Full US Rev 0 build succeeded; SHA-1 `678cef5107dec012168fff3a41efe79f3ea1b570`. Script member 111 is 752 bytes vs. 1,212 target bytes, with 925 differing bytes and all four entry offsets matching.
- Fresh changed-NARC identity remains **6,439/6,492 (99.18%)**; exact changed scripts remain **162/215 (75.35%)**. These are byte-identity metrics only. The prompt correction did not make another archive member exact.
- Whole-ROM comparison still reports 20 changed named paths and 304 changed FAT entries; ARM7 matches while ARM9/overlays differ, and the build is US Rev 0 vs. target Rev 1. Runtime and save compatibility remain untested. Audits: `.toolchain/tmp/script-audit-route208-prompt-loop.json`, `.toolchain/tmp/narc-coverage-route208-prompt-loop.json`, `.toolchain/tmp/current-vs-renegade-route208-prompt-loop.json`.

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

## Eterna City Pokécenter 1F: Freundschafts-/Idolpfade umgeordnet (2026-12-14)

- Native Script-Quellcode enthält nun auch den im Ziel archivierten, nicht direkt aufrufbaren früheren Idolpfad. Freundschafts- und Gesprächs-Endpfade wurden hinter den Game-Director-Hauptpfad verlagert; ein unerreichbares `End` nach einem bedingungslosen Sprung entfiel.
- Vollbuild erfolgreich. Script-Member 75 ist jetzt 1.152 Byte wie das Ziel (vorher 980 Byte); die abweichenden Bytes sanken von 888 auf 538. Die ersten sechs Entry-Offsets stimmen, die letzten beiden liegen noch 6 bzw. 10 Byte vor dem Ziel. Member noch nicht exakt.
- NARC-Byteidentität bleibt **6.440/6.492 (99,20 %)** und Script-Byteidentität **163/215 (75,81 %)**. Diese Zahlen sind ausschließlich Byteidentität vergleichbarer geänderter Archiveinträge und keine Gesamtumsetzungsquote.
- Audit: `.toolchain/tmp/script-audit-eterna-pc-legacy.json`; Gesamt-ROM-Abgleich weiterhin 20 benannte Pfade/304 FAT-Einträge unterschiedlich, ARM7 identisch, ARM9/Overlays abweichend, Ziel Rev 1 gegen Build Rev 0. Laufzeit-/Speicherstandtests offen.

## Eterna City Condominiums 1F: Script-Member bytegenau rekonstruiert (2026-12-14)

- Die drei Entry-Punkte `[14, 262, 476]` stimmen. Die im Ziel gespeicherten alten Script-Kopien und die aktiven NPC-Pfade sind jetzt in ihrer Zielreihenfolge mit nativen Scriptmakros nachgebildet.
- Member 84 stimmt **1.063/1.063 Byte** mit Renegade Platinum überein. Vollbuild erfolgreich; SHA-1 `70106d1764d859931157671c39cc44c270f9d31a`.
- Frischer Gesamtaudit: **6.441/6.492 (99,21 %) NARC-Member** und **164/215 (76,28 %) geänderte Scripts** byteidentisch. 51 Member-Differenzen bleiben; 32 unbrauchbare Zielmember sind ausgeschlossen. Gesamt-ROM bleibt verschieden (20 Pfade/304 FAT-Einträge; ARM7 gleich, ARM9/Overlays abweichend; Ziel Rev 1, Build Rev 0).
- Laufzeit und Saves ungetestet. Audits: `.toolchain/tmp/script-audit-condo-reordered-v2.json`, `.toolchain/tmp/narc-coverage-condo-exact.json`, `.toolchain/tmp/current-vs-renegade-condo-exact.json`.

## Eterna City Pokécenter 1F: Ziel-Text- und Bewegungsabläufe nachgezogen (2026-12-14)

- Legacypfad und aktiver Idolpfad behalten ihre Zielpositionen; alle acht Einstiegsoffsets stimmen. Ziel-Wartezeit vor der Jirachi-Sequenz, Cry-Wartezeit, Fade-Typen und -Farben, Clefairy-`WaitSE` sowie zwei abweichende Text-IDs sind abgeglichen.
- Script-Member 75: 11 abweichende Bytewerte; Referenz 1.152 Byte, Build 1.160 Byte. Der Legacy-`ApplyMovement`-Offset weicht noch um 8 ab; außerdem sind Reihenfolge/Inhalt der Bewegungsdaten am Memberende noch nicht identisch.
- Letzter Vollbuild SHA-1 `274105f4479ad6b2de4e82424f27415cac8cf524`. Gesamtidentität bleibt **6.441/6.492 (99,21 %) NARC-Member** und **164/215 (76,28 %) Scripts**. Gesamt-ROM, Runtime und Saves weiterhin nicht bytegenau/geprüft.
- Audit: `.toolchain/tmp/script-audit-eterna-pc-current5.json`; NARC- und ROM-Abgleich: `.toolchain/tmp/narc-coverage-pc-current5.json`, `.toolchain/tmp/current-vs-renegade-pc-current5.json`.

## Eterna City Pokécenter 1F: Script-Member bytegenau rekonstruiert (2026-12-14)

- Die zwei Idol-Flows verweisen jetzt auf dieselbe native `JumpOnSpotFastSouth 2`-Bewegung, wie im Ziel. Damit stimmen Script-Member 75 und alle acht Entry-Offsets exakt; Ziel und Build sind **1.152/1.152 Byte**.
- Vollbuild erfolgreich; SHA-1 `06cc45b21011ba36ae87e2e0769499a94b880645`. Gesamtaudit: **6.442/6.492 (99,23 %) NARC-Member** und **165/215 (76,74 %) geänderte Scripts** byteidentisch. 50 Member-Abweichungen bleiben; 32 unbrauchbare Zielmember ausgeschlossen.
- Gesamt-ROM bleibt verschieden (20 Pfade/304 FAT-Einträge; ARM7 gleich, ARM9/Overlays abweichend; Ziel Rev 1, Build Rev 0). Laufzeit, Hardware und Saves nicht geprüft.
- Audits: `.toolchain/tmp/script-audit-pokecenter-movement-shared.json`, `.toolchain/tmp/narc-coverage-pokecenter-shared.json`, `.toolchain/tmp/current-vs-renegade-pokecenter-shared.json`.

## Route 205 South: Grunt-Koordination und Script bytegenau rekonstruiert (2026-12-14)

- Koordinatenereignis für `x=0xCF`, `0xD0` und `0xD1` stimmt mit den positionsabhängigen Bewegungen und dem Dummy-Flag `FLAG_DUMMY_0x007F` überein. Die Honigbaum-Verteilung ist Combee 3/10, Wurmple 2/10, Burmy 2/10, Pineco 2/10 und Heracross 1/10.
- Script-NARC-Member 432 stimmt **1.220/1.220 Byte** mit dem Ziel überein; alle elf Entry-Offsets `[46, 164, 183, 48, 202, 238, 98, 313, 336, 359, 380]` sind identisch. Vollbuild erfolgreich; SHA-1 `c3dcdd994f51cd0b16a5448181f0e846a1ea6c75`.
- Frischer geänderter-NARC-Audit: **6.443/6.492 (99,25 %)** exakt; 49 vergleichbare Member weichen ab, 32 ungültige Zielmember sind ausgeschlossen. Geänderte Scripts: **166/215 (77,21 %)** exakt. Das sind Byteidentitätsquoten der geprüften Archivdaten, keine Gesamtquote der Renegade-Umsetzung.
- Gesamt-ROM ist nicht byteidentisch: 20 benannte Pfade und 304 FAT-Einträge weichen ab; ARM7 stimmt, ARM9/Overlays weichen ab, Ziel US Rev 1 gegen Build US Rev 0. Laufzeit- und Save-Tests bleiben offen.
- Audits: `.toolchain/tmp/script-audit-route205-exact.json`, `.toolchain/tmp/narc-coverage-route205-exact.json`, `.toolchain/tmp/current-vs-renegade-route205-exact.json`.


## Route 210 Nord: Rivale, Schwester und Honigbaum bytegenau rekonstruiert (2026-12-14)

- Script-NARC-Member 449 stimmt **1.324/1.324 Byte** mit dem Ziel überein; alle sechs Entry-Offsets `[26, 45, 68, 91, 147, 333]` stimmen. Nativ rekonstruiert sind die Heilsequenz der Schwester, das Auftauchen und die positionabhängigen Bewegungen des Gegenparts, Dawn-/Lucas-Trainerteams 963–968 samt Starterauswahl, Rückzug/Progressionsflags und die zehnteilige Honigbaum-Verteilung.
- Vollbuild US Rev 0 erfolgreich; SHA-1 `bc86ee7b18699db65bf49804da13adeb146d1736`. Geänderte NARC-Member: **6.444/6.492 (99,26 %)** byteidentisch. Geänderte Scripts: **167/215 (77,67 %)** byteidentisch. Das sind Payload-Byteidentitätsquoten, keine Gesamtquote der Renegade-Umsetzung.
- 48 vergleichbare NARC-Member weichen noch ab; 32 ungültige Zielmember sind ausgeschlossen. Gesamt-ROM nicht byteidentisch: 20 benannte Pfade und 304 FAT-Einträge abweichend, ARM7 identisch, ARM9/Overlays abweichend; Ziel US Rev 1, Build US Rev 0. Laufzeit-, Hardware- und Save-Kompatibilitätstests bleiben offen.
- Audits: `.toolchain/tmp/script-audit-route210-exact.json`, `.toolchain/tmp/narc-coverage-route210-exact.json`, `.toolchain/tmp/current-vs-renegade-route210-exact.json`.


## Route 207: Psychic, rival, Honey Tree, and Rock Master (2026-12-14)

- The native script now reproduces the target's starter-dependent Dawn/Lucas battles and Vs. Seeker reward, Psychic dialogue and coordinate event, cyclist text, Honey Tree distribution, and Rock Master single Rock-type challenge, Stone Plate reward, and loss path.
- Script NARC member 438 matches all **1,316/1,316 bytes**, including all eleven entry offsets and movement sequences. Full US Rev 0 build succeeded; SHA-1 `05cb90413416387eb2cf8fb696bfb19be85c5964`.
- Comparable changed-NARC identity is now **6,445/6,492 (99.28%)**; exact changed-script identity is **168/215 (78.14%)**. These are byte-identity rates for comparable changed archive members, not overall implementation completion or whole-ROM identity.
- Whole-ROM comparison remains 20 changed named paths and 304 FAT entries; ARM7 matches, ARM9 and overlays differ; target is US Rev 1 and build is US Rev 0. Runtime and save compatibility are untested. Audits: `.toolchain/tmp/script-audit-route207-final.json`, `.toolchain/tmp/narc-coverage-route207-final.json`, `.toolchain/tmp/current-vs-renegade-route207-final.json`.


## Valley Windworks exterior: scripts byte-exact rekonstruieren (2026-12-14)

- Script-NARC-Member 216 ist bytegenau: **1.348/1.348 Byte**, alle zehn Einstiegsoffsets stimmen. Rekonstruiert sind der Drifloon-Tagesablauf, der Team-Galactic-Kampf und Works-Key-Türpfad, Looker-Szene, Honigbaum-Auswahl sowie Zapdos-Portal einschließlich der referenzgleichen Hilfsblöcke und Bewegungsdaten.
- Vollständiger US-Rev-0-Build erfolgreich; SHA-1 `8f3aa0dd0300f8fdc5ce21d39bc89e46bcb38a3f`.
- Vergleichbare geänderte NARC-Member: **6.446/6.492 (99,29 %)** byteidentisch. Geänderte Script-Member: **169/215 (78,60 %)** byteidentisch; 46 vergleichbare NARC-Member weichen ab, 32 ungültige Zielmember sind ausgeschlossen. Dies sind Bytequoten, keine Gesamtumsetzungsquote und keine ROM-Identität.
- ROM-Vergleich weiterhin 20 geänderte benannte Pfade/304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden, Ziel US Rev 1 gegen Build US Rev 0. Laufzeit- und Speicherstandtests offen. Audits: `.toolchain/tmp/script-audit-windworks-final.json`, `.toolchain/tmp/narc-coverage-windworks-final.json`, `.toolchain/tmp/current-vs-renegade-windworks-final.json`.

## Sandgem Town: Anfangsszene und Rowan-Geschenke korrigiert (2026-12-14)

- Zielablauf für Rowans Geschenk umgesetzt: Poké Radar ×1 und Repel ×10; die Zieltext-ID für Rowans Abschied wird verwendet. Die zuvor falsche TM27-Menge wurde entfernt. Script-Einstiegsoffsets stimmen alle zwölf mit dem Ziel überein.
- Member 1059 ist noch **nicht byteidentisch**: Ziel 2.284 Byte, Build 2.288 Byte; 1.019 Byte unterscheiden sich. Der Script-Audit bleibt 169/215 = **78,60 %** exakt; die geänderte-NARC-Abdeckung bleibt 6.446/6.492 = **99,29 %**. Keine Quote wird als Gesamtfortschritt interpretiert.
- Vollständiger US-Rev-0-Build erfolgreich; SHA-1 `a01418f79eb97860bd87f2efeaf06a4f02518efe`. ROM-Audit bleibt bei 20 geänderten Pfaden und 304 FAT-Einträgen; ARM7 identisch, ARM9 und Overlays verschieden. Laufzeit- und Speicherstandtests offen.
- Audits: `.toolchain/tmp/script-audit-sandgem-final.json`, `.toolchain/tmp/narc-coverage-sandgem-final.json`, `.toolchain/tmp/current-vs-renegade-sandgem-final.json`.

## Iron Island B2F links und Snowpoint West House (2026-12-14)

- Iron-Island-Scriptmember 329 wurde umgeordnet; der Riolu-Ei-Geschenkpfad enthält jetzt die Zielbefehle inline und der HealParty-Block liegt an der Zielposition. Neun von zehn Einstiegsoffsets stimmen; Nurse liegt bei 678 statt 676. Der Member ist noch nicht identisch: Ziel 1.352 Byte, Build 1.480 Byte, 610 unterschiedliche Bytes.
- Snowpoint City West House erhält den zweiten Ziel-Einstieg samt `End`-Stub. Der Shop-Inhalt ist weiterhin deutlich abweichend (473 Zielbyte gegenüber 1.380 Buildbyte); Member 180 ist nicht byteidentisch.
- Gesamtquoten unverändert: geänderte NARC-Member **6.446/6.492 (99,29 %)**, geänderte Scripts **169/215 (78,60 %)**. Vollständiger Build erfolgreich; SHA-1 `63e7e73459f44b0be90085496c96b55292c5dce9`.
- ROM-Vergleich weiterhin 20 geänderte Pfade/304 FAT-Einträge; ARM7 gleich, ARM9 und Overlays verschieden. Laufzeit- und Speicherstandtests offen. Audits: `.toolchain/tmp/script-audit-iron-snowpoint-v2.json`, `.toolchain/tmp/narc-coverage-iron-snowpoint-v2.json`, `.toolchain/tmp/current-vs-renegade-iron-snowpoint-v2.json`.

## Iron Island B2F links bytegenau abgeschlossen (2026-12-14)

- Script-NARC-Member 329 ist **1.352/1.352 Byte** byteidentisch; alle zehn Einstiegsoffsets stimmen. Riley-Ei-Geschenk, Gesprächsoptionen, Nurse-Heilung, Helper- und Bewegungsdaten entsprechen dem Zielmember.
- Neue Vergleichsquoten: geänderte NARC-Member **6.447/6.492 (99,31 %)**; geänderte Scripts **170/215 (79,07 %)**. Das sind gezählte Byte-Identitätsquoten, keine Gesamtumsetzungsquote.
- Vollständiger US-Rev-0-Build erfolgreich; SHA-1 `756856528284f866f25cc33ae0dee535d31600f9`. ROM-Vergleich: 20 geänderte Pfade/304 FAT-Einträge; ARM7 gleich, ARM9 und Overlays verschieden. Laufzeit- und Speicherstandtests offen.
- Audits: `.toolchain/tmp/script-audit-iron-v5.json`, `.toolchain/tmp/narc-coverage-iron-exact.json`, `.toolchain/tmp/current-vs-renegade-iron-exact.json`.

## Sandgem Town: Script-Member bytegenau rekonstruiert (2026-12-15)

- Script-NARC-Member 1059 stimmt jetzt **2.284/2.284 Byte** mit dem Ziel überein; alle zwölf Einstiegsoffsets `[50, 95, 193, 360, 379, 398, 417, 436, 459, 482, 508, 531]` passen. Der Ablauf vergibt Poké Radar ×1 und Repel ×10 und bildet die Dialog-, Helper- und Sprungzielreihenfolge des Ziels nach.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `05ba54ac86a2f14a52ecf6dbbc3286a112630c78`. Exakte geänderte Scripts: **171/215 (79,53 %)**; vergleichbare geänderte NARC-Member: **6.447/6.492 (99,31 %)**. Die Quoten messen Byteidentität der jeweiligen Payloads, keine Gesamtumsetzung.
- Gesamt-ROM bleibt verschieden: 20 benannte Pfade und 304 FAT-Einträge weichen ab; ARM7 stimmt, ARM9 und Overlays weichen ab; Referenz US Rev 1, Build US Rev 0. Laufzeit- und Speicherstandtests offen.
- Audits: `.toolchain/tmp/script-audit-sandgem-v6.json`, `.toolchain/tmp/narc-coverage-sandgem-exact.json`, `.toolchain/tmp/current-vs-renegade-sandgem-exact.json`.

## Pokémon Mansion Office: Script-Member bytegenau rekonstruiert (2026-12-15)

- Script-NARC-Member 456 stimmt **660/660 Byte** mit dem Ziel überein; alle acht Einstiegsoffsets `[34, 113, 143, 162, 191, 230, 247, 288]` sind identisch. Rekonstruiert sind die stundenabhängige Statue, Backlots Manaphy-Ei-Dialog, alte Mann-/Wach- und Buchabläufe, das Manaphy-Ei der Zofe sowie Bewegungsdaten.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `3c9474b542af1cc0716b1e91cce0cd9c1c3a4c32`. Exakte geänderte Scripts: **172/215 (80,00 %)**; vergleichbare geänderte NARC-Member: **6.448/6.492 (99,32 %)**. Die Werte zählen Byteidentität der Payloads, keine Gesamtumsetzung.
- Gesamt-ROM bleibt verschieden: 20 benannte Pfade und 304 FAT-Einträge weichen ab; ARM7 stimmt, ARM9 und Overlays weichen ab; Referenz US Rev 1, Build US Rev 0. Laufzeit- und Speicherstandtests offen.
- Audits: `.toolchain/tmp/script-audit-office-v5.json`, `.toolchain/tmp/narc-coverage-office-exact.json`, `.toolchain/tmp/current-vs-renegade-office-exact.json`.

## Twinleaf Town Player House 2F: Script-Member bytegenau rekonstruiert (2026-12-15)

- Script-NARC-Member 1056 stimmt **1.556/1.556 Byte** mit dem Ziel überein; alle zehn Einstiegsoffsets `[85, 102, 57, 122, 42, 143, 160, 216, 260, 292]` passen. Die Rekonstruktion umfasst den TV-Special-Program-Pfad, Rivalen-Koordinatenroutinen, die vollständige Objekt-Flagroutine sowie die Zielreihenfolge aller Bewegungsdaten.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `18959c41ac01fbb5e2ae74e331d78bf37074844a`. Exakte geänderte Scripts: **173/215 (80,47 %)**; vergleichbare geänderte NARC-Member: **6.449/6.492 (99,34 %)**. Die Quoten zählen Payload-Byteidentität, keine Gesamtumsetzung.
- Gesamt-ROM bleibt verschieden: 20 benannte Pfade und 304 FAT-Einträge weichen ab; ARM7 stimmt, ARM9 und Overlays weichen ab; Referenz US Rev 1, Build US Rev 0. Laufzeit- und Speicherstandtests offen.
- Audits: `.toolchain/tmp/script-audit-twinleaf2f-v3.json`, `.toolchain/tmp/narc-coverage-twinleaf2f-exact.json`, `.toolchain/tmp/current-vs-renegade-twinleaf2f-exact.json`.

## Route 209: Spiritomb-Kampf an das Zielverhalten angepasst (2026-12-15)

- Der Zielbytecode zeigt `StartWildBattle SPECIES_SPIRITOMB, 30`; die frühere Level-27-Annahme gehörte zur Honigbaum-Begegnung und wurde verworfen. Member 441 hat jetzt alle 13 Ziel-Einstiegsoffsets, ist aber noch verschieden (1.504 Buildbytes/1.368 Zielbytes, 650 Differenzen).
- Vollbuild SHA-1 `0baf826bac9f63bb134cd4afb2730d5ff5f40020`. Byteidentität der geänderten Inhalte: **173/215 Scripts (80,47 %)** und **6.450/6.492 vergleichbare NARC-Member (99,35 %)**. Gesamt-ROM nicht byteidentisch; Laufzeit- und Speicherstandtests offen. Audit: `.toolchain/tmp/script-audit-route209-final.json`.

## Route 209: NPC-, Honigbaum-, Mew- und Spiritomb-Abläufe (2026-12-15)

- Der Mansion-Blockadepolizist zeigt die Zielmeldung aus Textbankeintrag 21. Der Honigbaum nutzt seinen eigenen BG-Event-Kampfeintrag, die Zielverteilung auf Level 27 und die lokale Flaglöschung. Spiritomb startet als normaler Level-30-Wildkampf. Die Buneary/Mew-Sequenz enthält jetzt Ziel-Cry-Wartepunkte, Bewegungen, Objekt-Neupositionierung und weiße Fades.
- Script-Member 441: alle 13 Einstiegsoffsets stimmen; noch 650 Byteunterschiede (1.504 Buildbyte/1.368 Zielbyte). Eventmember 342 ist byteidentisch. Vollbuild SHA-1 `0baf826bac9f63bb134cd4afb2730d5ff5f40020`.
- Der Verifier meldet **20/20** Honigbaumtabellen und Trigger; geänderte Scripts **173/215 (80,47 %)** und vergleichbare geänderte NARC-Member **6.450/6.492 (99,35 %)** byteidentisch. Das sind keine Gesamtumsetzungsquote, und die Gesamt-ROM ist nicht byteidentisch. Laufzeit- und Speicherstandtests offen. Audits: `.toolchain/tmp/script-audit-route209-final.json`, `.toolchain/tmp/narc-coverage-route209-mew-complete.json`, `.toolchain/tmp/current-vs-renegade-route209-mew-complete.json`.

## Eisen-, Eisberg- und Felsgipfelruine: überflüssige Statuen-Sperren entfernt (2026-12-15)

- Zielmember 392, 394 und 396 prüfen am Statuen-Kontakt weder `FLAG_GAME_COMPLETED` noch ein Regigigas mit schicksalhafter Begegnung. Diese beiden zusätzlichen Vanilla-Sperren und ihre exklusiven Textpfade wurden aus allen drei nativen Scripts entfernt. Die sieben Bodenpunkt-Events und ihre weitere Zustandslogik bleiben erhalten.
- Der Script-Audit bestätigt die Verhaltensänderung, aber die drei langen Zielmember bleiben strukturell verschieden. Exakte Memberquote unverändert: **173/215 Scripts (80,47 %)**; vergleichbare geänderte NARC-Member: **6.450/6.492 (99,35 %)**. Diese Werte messen Byteidentität der Payloads, nicht den Gesamtfortschritt.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `7f68da6031dc1bc6db4901a538f758df9d61b2b0`. ROM-Vergleich weiterhin 20 benannte Pfade und 304 FAT-Einträge abweichend; ARM7 identisch, ARM9 und Overlays verschieden. Laufzeit- und Speicherstandtests offen.
- Audits: `.toolchain/tmp/script-audit-regi-gates.json`, `.toolchain/tmp/iron-target-regi-gates.txt`, `.toolchain/tmp/iron-built-regi-gates.txt`, `.toolchain/tmp/narc-coverage-regi-gates.json`, `.toolchain/tmp/current-vs-renegade-regi-gates.json`.

## Snowpoint City West House: Evolutionsitem-Shop exakt rekonstruiert (2026-12-15)

- Scriptmember 180 stimmt jetzt **473/473 Byte** mit dem Ziel überein; beide Einstiegsoffsets `[10, 29]` sind identisch. Der Shop zeigt die zehn Items in zwei Ziel-Menüseiten, wechselt mit „More Items“ zwischen den Seiten und verwendet bei „No Thanks“ den Zielhinweis zu weiteren Evolutionsitems. Kaufbestätigung, Geldanzeige und Ziel-Common-Script zum Übergeben des Items sind ebenfalls rekonstruiert.
- Exakte geänderte Scripts: **174/215 (80,93 %)**; vergleichbare geänderte NARC-Member: **6.451/6.492 (99,37 %)**. Das sind Payload-Byteidentitätswerte und keine Gesamtumsetzungsquote.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `12d1f8434893d6fa08a864b92bde88fdced76cee`. ROM-Vergleich weiterhin 20 benannte Pfade/304 FAT-Einträge abweichend; ARM7 identisch, ARM9 und Overlays verschieden. Laufzeit- und Speicherstandtests offen.
- Audits: `.toolchain/tmp/script-audit-snowpoint-shop-final.json`, `.toolchain/tmp/narc-coverage-snowpoint-shop.json`, `.toolchain/tmp/current-vs-renegade-snowpoint-shop.json`.


## Floaroma-Wiese: Ein-Pokémon-Sonderpfad ergänzt (2026-12-15)

- Der Ziel-Scriptmember 277 prüft nach dem Eröffnungsdialog die Teamgröße. Bei genau einem Pokémon folgen die beiden Zieltexte, eine Spielerbewegung nach Süden und die Zielbewegungen der Grunts; der Kampf wird ausgelassen und alle Sperren werden freigegeben. Bei größeren Teams bleibt der bestehende Doppelkampf erhalten.
- Der relevante Zweig samt Texten, Actor-IDs, Bewegungen und Endpfad ist im nativen Script abgebildet. Der Member ist noch nicht byteidentisch: Build 1.468 Byte, Ziel 1.424 Byte; die Script-Memberquote bleibt **174/215 (80,93 %)**. Die vergleichbare geänderte NARC-Byteidentität bleibt **6.451/6.492 (99,37 %)**. Das sind Payload-Bytequoten und keine Gesamtumsetzungsquote.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `94fceb7e996165961ce0f1989ff3d13bf8aaec47`. Gesamt-ROM nicht byteidentisch (20 benannte Pfade, 304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden; Referenz Rev 1, Build Rev 0). Laufzeit- und Speicherstandtests offen. Honigbaum-Prüfung: 20/20.
- Audits: `.toolchain/tmp/script-audit-floaroma-one-pokemon.json`, `.toolchain/tmp/narc-coverage-floaroma-one-pokemon.json`, `.toolchain/tmp/current-vs-renegade-floaroma-one-pokemon.json`.


## Route 209: nicht vorhandenen Spiritomb-Zählerpfad entfernt (2026-12-15)

- Der Zielbytecode in Scriptmember 441 enthält keinen `GetSpiritombCounter`-Befehl und keine fünf Zwischenmeldungsroutinen. Diese unreferenzierten Vanilla-Scriptabschnitte wurden aus dem nativen Script entfernt; der Zielablauf nach Verbrauch des Odd Keystone bleibt erhalten.
- Member 441 schrumpfte von 1.504 auf 1.372 Byte gegenüber 1.368 Zielbytes; alle 13 Entry-Offsets stimmen. Die Byteabweichungen sanken von 650 auf 501, der Member bleibt jedoch nicht byteidentisch. Geänderte Scriptquote: **174/215 (80,93 %)**; vergleichbare geänderte NARC-Byteidentität: **6.451/6.492 (99,37 %)**. Das sind keine Gesamtumsetzungsquoten.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `303edf6785f6e8203e3d42273901eb5bd760219f`. Gesamt-ROM bleibt verschieden (20 benannte Pfade, 304 FAT-Einträge; ARM7 identisch, ARM9 und Overlays verschieden; Ziel Rev 1, Build Rev 0). Laufzeit- und Speicherstandtests offen. Honigbaumprüfung: 20/20.
- Audits: `.toolchain/tmp/script-audit-route209-counter-removal.json`, `.toolchain/tmp/narc-coverage-route209-counter-removal.json`, `.toolchain/tmp/current-vs-renegade-route209-counter-removal.json`.


## Route 209: gemeinsamer Mew-Abbruchpfad (2026-12-15)

- Die Zielpfade „keine Sitrusbeere“ und „Angebot abgelehnt“ springen beide zum selben Close/Release/End-Block. Das native Script nutzt nun ebenfalls einen gemeinsamen Block.
- Member 441 hat jetzt genau die Ziellänge **1.368 Byte**; alle 13 Entry-Offsets stimmen. Abweichende Bytes: **471** (vorher 501 nach Entfernen des nicht vorhandenen Spiritomb-Zählerpfads). Die Scriptquote ist **174/215 (80,93 %)**, die vergleichbare geänderte NARC-Quote **6.451/6.492 (99,37 %)**. Keine davon ist eine Gesamtumsetzungsquote.
- Vollständiger Build erfolgreich; SHA-1 `440871622008eeb3bb73e89581e1db5da05d4f39`. ROM weiterhin nicht byteidentisch; Laufzeit- und Save-Tests offen. Honigbaumprüfung 20/20.
- Audits: `.toolchain/tmp/script-audit-route209-fisherman-flow.json`, `.toolchain/tmp/narc-coverage-route209-fisherman-flow.json`, `.toolchain/tmp/current-vs-renegade-route209-fisherman-flow.json`.


## Route 209: Good Rod-Menübranch ausgeglichen (2026-12-15)

Eine frühere Auswertung deutete die Branchziele falsch: Die Good-Rod-Vergabe bei „Yes“ gehört zum ersten Angebot, nicht zur Erklärungsfrage nach Erhalt der Angel. Die Zieladressen für diese Erklärungsfrage sind `0x04D5` (Erklärung) und `0x04E0` (Angelhinweis); die native Quelle folgt jetzt diesem Ablauf. Der darauffolgende Batch stellt den gesamten Member bytegenau wieder her.


## Route 209: Scriptmember bytegenau rekonstruiert (2026-12-15)

- Scriptmember 441 stimmt jetzt **1.368/1.368 Byte** mit dem Ziel überein; alle 13 Entry-Offsets stimmen. Native Scriptblöcke sind in Zielreihenfolge angeordnet. Die Good Rod-Erklärungsfrage springt korrekt zu den Zielroutinen `0x04D5`/`0x04E0`; auch der Hallowed-Tower-Flow, Honey-Tree-Helper, Spiritomb-Kampf und Bewegungsdaten stimmen bytegenau.
- Vollständiger US-Rev.-0-Build erfolgreich; SHA-1 `eb1e9ec6b23bc6055303c05a6dff2c77d221b4e7`. Geänderte Script-Member: **175/215 (81,40 %)**; vergleichbare geänderte NARC-Member: **6.452/6.492 (99,38 %)** byteidentisch. Das sind keine Gesamtumsetzungsquoten.
- ROM nicht byteidentisch (20 benannte Pfade, 304 FAT-Einträge; ARM7 identisch, ARM9/Overlays abweichend; Ziel Rev 1, Build Rev 0). Laufzeit- und Save-Tests offen. Honigbaumprüfung 20/20.
- Audits: `.toolchain/tmp/script-audit-route209-exact.json`, `.toolchain/tmp/narc-coverage-route209-exact.json`, `.toolchain/tmp/current-vs-renegade-route209-exact.json`.


## Floaroma-Wiese: weitere Zielpfade rekonstruiert (2026-12-15)

- Korrektur der ersten Kampf-Deutung: Der Zielbytecode startet einen Doppelkampf gegen Trainer `0x0128` und `0x0129`, danach folgt `FloaromaMeadow_DefeatedGrunts`. Die Honigbaum-Artenwahl ist eine eigene Rückgabe-Routine; der Grass Master verwendet Flag `0x08E9` und springt nach dem Sieg in den Wiederholungsdialog.
- Member 277 ist nun 1.456 statt 1.424 Zielbyte lang, weicht an 75 Bytes ab und hat passende Entry-Offsets. Die Script-Quote bleibt **175/215 (81,40 %)**, die NARC-Quote **6.452/6.492 (99,38 %)**. Script-Archiv-Build erfolgreich; Vollbuild derzeit durch `mwccarm` SIGSYS blockiert. Letzter erfolgreicher Vollbuild-SHA-1 `6e9669d5e0d5b13b85d46feae40a1431c70597d7`.
- ROM-Vergleich weiterhin 20 benannte Pfade/304 FAT-Einträge; Laufzeit- und Speicherstandtests sind offen. Honigbaumprüfung 20/20.
- Audits: `.toolchain/tmp/script-audit-floaroma-grassmaster.json`, `.toolchain/tmp/narc-coverage-floaroma-grassmaster.json` und `.toolchain/tmp/current-vs-renegade-floaroma-grassmaster.json`.


## Lake Verity: erste Entry-Offsets angeglichen (2026-12-15)

- Setup-Routinen für Professor Rowan und die Gegenfigur lagen im nativen Script vor OnLoad und Professor Rowan. Sie wurden hinter die Entry-Scripts verschoben. Dadurch stimmen die ersten drei Ziel-Entry-Offsets `[30, 97, 99]` jetzt exakt.
- Member 352 bleibt strukturell unvollständig: Ziel 1.392 Byte, rekonstruiert 800 Byte; abweichende Bytes sanken von 1.148 auf 1.122. Die restlichen vier Entry-Offsets und die mehrfachen Trainer-Szenen fehlen noch.
- Gesamtquoten unverändert: **175/215 Scripts (81,40 %)** und **6.452/6.492 vergleichbare NARC-Member (99,38 %)**. Script-Archiv-Build gelang. Vollbuild weiter durch `mwccarm` SIGSYS blockiert.
- Audit: `.toolchain/tmp/script-audit-lake-verity-order1.json`.


## Lake Verity: Event- und Trainerdaten bestätigt (2026-12-15)

- Der Ziel- und Build-Eventmember 312 stimmt mit **592/592 Byte** überein. Trainerdaten für Mars (405) und die vier Lake-Verity-Grunts (508–511) stimmen in `trdata.narc` und `trpoke.narc` ebenfalls bytegenau.
- Damit liegt die verbleibende Lake-Verity-Abweichung in Scriptmember 352: Ziel 1.392 Byte, Build 800 Byte, 1.122 abweichende Bytes; die ersten drei Entry-Offsets stimmen.
- Gesamtquoten unverändert: **175/215 Scripts (81,40 %)** und **6.452/6.492 vergleichbare NARC-Member (99,38 %)**.

## Lake Verity: Scriptmember bytegenau rekonstruiert (2026-12-15)

- Scriptmember 352 stimmt jetzt **1.392/1.392 Byte** mit dem Ziel überein; alle sieben Einstiegsoffsets `[30, 97, 99, 406, 658, 868, 1043]` stimmen. Die drei im Ziel erhaltenen, nicht als Map-Entry referenzierten Szenenfragmente sind als native Assembler-Makros modelliert und verwenden dieselben benannten Scriptabläufe. Der zusätzliche Ziel-Flag `FLAG_UNK_0x0A0E` ist übernommen.
- Der Script-NARC-Build war erfolgreich. Exakte geänderte Scripts: **176/215 (81,86 %)**; vergleichbare geänderte NARC-Payloads: **6.453/6.492 (99,40 %)**. Das sind Byteidentitätswerte innerhalb dieser Audits, keine Gesamtumsetzungsquote und keine Byteidentität der ROM.
- Kein Voll-ROM-Build nach diesem Batch: der dokumentierte `mwccarm`-SIGSYS-Fehler besteht; der letzte erfolgreiche Vollbuild ist weiterhin SHA-1 `6e9669d5e0d5b13b85d46feae40a1431c70597d7`. Laufzeit- und Speicherstandtests offen.
- Audit: `.toolchain/tmp/script-audit-lake-verity-order3.json`.

## Floaroma-Wiese: Bewegungen und Scriptmember bytegenau rekonstruiert (2026-12-15)

- Scriptmember 277 stimmt jetzt **1.424/1.424 Byte** mit dem Ziel überein; alle neun Entry-Offsets matchen. Die Bewegungsroutinen sind in Zielreihenfolge angeordnet; zwei nicht referenzierte Bewegungsfragmente und zwei unreferenzierte alte Grunt-Bewegungen wurden aus dem NARC-Payload entfernt.
- Der Script-NARC-Build war erfolgreich. Exakte geänderte Scripts: **177/215 (82,33 %)**; vergleichbare geänderte NARC-Payloads: **6.454/6.492 (99,41 %)**. Das sind scoped Byteidentitätswerte, keine Gesamtumsetzungsquote oder ROM-Gleichheit.
- Kein Voll-ROM-Build nach diesem Batch: der dokumentierte `mwccarm`-SIGSYS-Fehler besteht; letzter erfolgreicher Vollbuild SHA-1 `6e9669d5e0d5b13b85d46feae40a1431c70597d7`. Laufzeit- und Speicherstandtests offen.
- Audit: `.toolchain/tmp/script-audit-floaroma-movement-order.json`.

## Regi-Ruinen: letzte Abschlussflag-Sperre entfernt (2026-12-15)

- Beim erneuten Vergleich fiel auf, dass der Dot-Abschlusshelfer in allen drei Ruinen noch `FLAG_GAME_COMPLETED` prüfte. Die Referenz springt nach Aktivierung aller Punkte direkt zur Statue. Diese letzte Zusatzsperre ist aus Eisen-, Eisberg- und Felsgipfelruine entfernt.
- Der Script-NARC-Build gelingt. Die drei Member sind weiterhin strukturell verschieden: je 1.255 Zielbyte und 516 Buildbyte; der aggregierte Scriptmember-Audit bleibt **177/215 (82,33 %)**, die vergleichbare NARC-Payloadquote **6.454/6.492 (99,41 %)**. Die entfernte Sperre reduziert den Buildmember von 524 auf 516 Byte; die große Abweichung liegt weiter in der abweichenden Dot-Scriptstruktur.
- Voll-ROM-Build nach dieser Änderung nicht ausgeführt; Laufzeit- und Speicherstandtests offen. Audit: `.toolchain/tmp/script-audit-regi-gates-final.json`.

## Drei Regi-Ruinen: Dot-Scripts bytegenau rekonstruiert (2026-12-15)

- Die Scriptmember 392, 394 und 396 stimmen jetzt je **1.255/1.255 Byte** mit dem Ziel überein. Alle neun Entry-Offsets matchen `[38, 53, 319, 502, 660, 793, 901, 984, 1042]`. Die wiederholten Dot-Handler und Abschlussblöcke sind über native, zustands- und variablenparametrisierte Assembler-Makros erzeugt. Die Statue aktiviert sich nach dem letzten Dot ohne Postgame-Sperre; die Regi-Kämpfe stehen auf Level 60.
- Script-NARC-Build erfolgreich. Exakte geänderte Scripts: **180/215 (83,72 %)**; vergleichbare geänderte NARC-Payloads: **6.457/6.492 (99,46 %)**. Das sind scoped Payload-Bytequoten, keine Gesamtumsetzungsquote oder ROM-Gleichheit.
- Der Voll-ROM-Build wurde ausgeführt, stoppt aber erneut in den unabhängigen C-Objekten `src_rtc.c` und `src_string_template.c`: `mwccarm` endet mit Fehlercode 287/SIGSYS. Laufzeit- und Speicherstandtests offen.
- Audit: `.toolchain/tmp/script-audit-regi-expanded.json`; Buildlog: `/tmp/renegade-full-build-regi.log`.

## Contest Hall Lobby: Story- und NPC-Abläufe ergänzt (2026-12-15)

- Das erste Treffen bildet jetzt auch den Shiny-Stone-Gegenstand, das zusätzliche Accessory, die Outfit-Dialoge nach Spielergeschlecht und die Rich-Boy-/Fantina-Scriptpfade ab. Die ScriptEntry-Offsets aller elf Einträge stimmen mit dem Referenzmember überein.
- Member 119 ist noch nicht bytegenau: Referenz 1.684 Byte, Build 1.716 Byte, 189 abweichende Bytes; die Abweichungen liegen überwiegend in Reihenfolge, Adressen und Umfang der Bewegungsdaten. Der Script-NARC-Build gelingt.
- Die byteidentische Abdeckung bleibt **180/215 geänderte Scripts (83,72 %)** und **6.457/6.492 vergleichbare geänderte NARC-Payloads (99,46 %)**. Diese Werte messen Byteidentität der geprüften Payloads, keine globale Umsetzungsquote.
- ROM-Vollbuild, Laufzeit- und Speicherstandtests wurden in diesem Batch nicht ausgeführt. Audit: `.toolchain/tmp/script-audit-contest.json`; Disassemblierungen: `.toolchain/tmp/contest-hall-lobby-target.txt` und `.toolchain/tmp/contest-hall-lobby-built.txt`.

## Contest Hall Lobby: Scriptmember bytegenau rekonstruiert (2026-12-15)

- Member 119 stimmt **1.684/1.684 Byte** mit dem Ziel überein; alle elf Entry-Offsets passen. Die Bewegungsblöcke folgen der Zielreihenfolge; vier nicht referenzierte Vanilla-Bewegungen sind entfernt.
- Script-NARC-Build erfolgreich. Exakte geänderte Scripts: **181/215 (84,19 %)**; vergleichbare geänderte NARC-Payloads: **6.458/6.492 (99,48 %)**. Das sind Bytequoten der Audits, keine globale Umsetzungsquote oder ROM-Gleichheit.
- Der Voll-ROM-Build wurde in diesem Batch nicht ausgeführt; der dokumentierte `mwccarm`-SIGSYS-Fehler bleibt bestehen. Laufzeit- und Speicherstandtests offen.
- Audits: `.toolchain/tmp/script-audit-contest-final.json` und `.toolchain/tmp/narc-coverage-contest-final.json`.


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

- Member 174 stimmt jetzt **1.640/1.640 Byte** mit der Renegade-Referenz überein. Alle 21 Einstiegsoffsets passen. Die Bewegungsskripte stehen in Zielreihenfolge; die fehlende 4-Byte-Ausrichtung vor den Bewegungsdaten ist ergänzt.
- Script-NARC-Build erfolgreich. Die gemessene Byteidentität liegt jetzt bei **182/215 geänderten Scripts (84,65 %)** und **6.459/6.492 vergleichbaren geänderten NARC-Payloads (99,49 %)**. Das sind Payload-Bytequoten, keine Gesamtumsetzungsquote oder ROM-Gleichheit.
- In diesem Batch kein Voll-ROM-Build und kein Laufzeittest. Der zuletzt dokumentierte Voll-ROM-Build scheitert weiterhin an `mwccarm`/SIGSYS in `src_rtc.c` und `src_string_template.c`; Laufzeit und Save-Kompatibilität sind offen.
- Audits: `.toolchain/tmp/script-audit-snowpoint-v11.json` und `.toolchain/tmp/narc-coverage-snowpoint-v11.json`.

## Route 213: Script und Vollbuild (2026-12-15)

- Scriptmember 459 stimmt nach Übertragung der Ereignisse und Bewegungen in native Makros **1.684/1.684 Byte** mit der Referenz überein. Alle zehn Einstiegsoffsets passen. Die referenzseitig enthaltenen ungenutzten Blöcke bleiben erhalten.
- Der Script-NARC-Build und der Voll-ROM-Build waren erfolgreich. Der Vollbuild lief mit dem SDK-Compiler unter QEMU, nachdem die native Ausführung mit SIGSYS abgebrochen war. ROM-SHA-1 `a208d38870305683c0a3cb8943ac9859c5c7e558`.
- Der Vergleich der gebauten ROM ergibt **183/215 geänderte Scripts (85,12 %)** und **6.460/6.492 vergleichbare geänderte NARC-Payloads (99,51 %)**. 32 ungültige Zielindizes sind ausgeschlossen. Die Quoten messen Byteidentität der geprüften Payloads.
- Der ROM-Vergleich meldet weiterhin 20 geänderte benannte Pfade und 304 geänderte FAT-Einträge. ARM7 stimmt überein, ARM9 und Overlays weichen ab. Zielheader ist Rev 1, Buildheader Rev 0. Laufzeit und Save-Kompatibilität bleiben ungeprüft.
- Der neue Script-Konverter wurde für Route 213 durch einen bytegenauen Rückbau geprüft. Er unterstützt zusammenhängende feste Befehle und Bewegungsaktionen. Der optionale QEMU-Cross-Build wurde eingerichtet und mit dem RTC-Objekt geprüft.
- Audits liegen unter `.toolchain/tmp/script-audit-route213-final.json`, `.toolchain/tmp/narc-coverage-route213-fullrom.json` und `.toolchain/tmp/target-vs-current-fullrom-route213.json`.

## 20 weitere Karten-Scripts bytegenau rekonstruiert (2026-12-15)

- Der Konverter und die vorhandenen nativen Makros wurden für 20 Scriptmember eingesetzt. Bestehende Namen wurden bei übereinstimmenden Befehlsblöcken übernommen. Bei verbleibenden Hilfslabels bezeichnet die Hexzahl den Offset im Referenzmember. Die Befehlsreihenfolge und auch ungenutzte Referenzblöcke sind erhalten.
- Alle 20 zusätzlichen Member stimmen nach dem Build vollständig mit der Referenz überein. Betroffen sind unter anderem Route 212 Nord, Route 227, Oreburgh, Eterna, Hearthome, Canalave, Pastoria und Jubilife.
- Der Vollbuild unter QEMU gelang. ROM-SHA-1 `4531b162d059f838fed7289b49dffdbee92db104`. Der ROM-Vergleich ergibt **203/215 geänderte Scripts (94,42 %)** und **6.480/6.492 vergleichbare geänderte NARC-Payloads (99,82 %)**. 32 ungültige Zielindizes sind ausgeschlossen. Die Quoten messen die Byteidentität der geprüften Payloads.
- ARM9 und Overlays weichen weiterhin ab. ARM7 stimmt überein. Der Zielheader meldet Rev 1, der Build Rev 0. Laufzeit und Save-Kompatibilität bleiben ungeprüft.
- Audits liegen unter `.toolchain/tmp/script-audit-bulk.json`, `.toolchain/tmp/narc-coverage-bulk.json` und `.toolchain/tmp/target-vs-current-fullrom-bulk.json`.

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

## Kampftabelle, ROM-Header und erste Laufzeittests (2026-12-15)

Die native Kampftabelle enthält jetzt alle 330 Referenzeinträge einschließlich neutraler Treffer und Sondermarkierungen. Die Feen-Palette, Evoli in der Professor-Einleitung und das GTS-Fenster sind angepasst. Der US-Rev-0-Quellstand erzeugt den von der Referenz verwendeten Header-Revisionswert 1. Mit `-Drenegade_header=false` lässt sich für diesen Quellstand der ursprüngliche Header wählen.

Der Vollbuild gelang mit SHA-1 `c89a346879ec110709f78cc4b86f9d69aba19cea`. Der vollständige NARC-Vergleich bestätigt **53.269/53.269 gültige Member in 214 Archiven (100,00 %)**. 32 ungültige Zielindizes sind ausgeschlossen. Alle 596 Kartenheader stimmen überein. Diese Werte beschreiben die jeweiligen Prüfungen und erlauben keine Gesamtquote für das Spiel.

melonDS DS 1.4.0 startete den Build und die Referenz. Die Titelmesspunkte bis Frame 4.800 stimmen überein. Ein automatisierter Durchlauf der Einleitung erreichte das Spielerzimmer. Fünf von sieben späteren Bildmesspunkten waren identisch, zwei zeigten Farbunterschiede während der Evoli-Animation. Im Zimmer erstellte Speicherstände ließen sich in beiden Richtungen laden. Ab Frame 5.600 waren die sechs geprüften Bilder nach dem gegenseitigen Laden identisch. Team, PC, spätere Story und Hardware bleiben ungeprüft.

Prüfwerkzeuge und Eingabefolgen liegen unter `tools/renegade`. Berichte liegen unter `.toolchain/tmp/all-narcs-header.json`, `map-headers-header.json` und `target-vs-current-header.json`.

## Engine-Audit und Laufzeit bis zum ersten Rivalenkampf

Der Build erreichte die Starterauswahl und den ersten Rivalenkampf. Ein nach dem Kampf gespeicherter Spielstand wurde in der Referenz geladen. Das Teamfenster zeigte Turtwig auf Level 6 mit 22/22 KP. Weitere Speicherbereiche und die Gegenrichtung für diesen Spielstand bleiben ungeprüft.

Der neue Overlay-Audit bestätigt drei Gruppen bekannter Referenzstellen. Der Vergleich erfasst zusätzlich Overlay 94 der GTS-Anwendung. Die semantische Prüfung der übrigen Engine-Unterschiede und die Laufzeitprüfungen späterer Spielabschnitte stehen aus. Die **100 %** beziehen sich weiterhin auf 53.269 von 53.269 gültigen NARC-Membern.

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

## Mögliche Erwerbswege aller Arten (2026-12-15)

`tools/renegade/audit_species_availability.py` ermittelt aus Begegnungstabellen, Skripten, Fossilzuordnung, Tauschdaten, Entwicklungen und Zucht mögliche Erwerbswege. Für **493/493 Arten (100 %)** wurde mindestens ein Kandidat gefunden. Der erzeugte Bericht `tools/renegade/species_availability.json` enthält je Art eine Quelle und bei abgeleiteten Wegen die Voraussetzung.

Die Prüfung untersucht keine vollständigen Skriptpfade, Itemverfügbarkeit oder zeitliche Reihenfolge. Insbesondere müssen die Erreichbarkeit und dieselben Fortschrittspunkte wie in der Referenz für bedingte Wege noch separat belegt werden. Die ROM wurde erneut erfolgreich gebaut und blieb byteidentisch zum vorherigen Build. **49/49 Werkzeugtests** bestehen. Die Gesamtquote der Rekonstruktion bleibt unbekannt.

## Shiny-Prädikat im Binärvergleich

Ein begrenzter Thumb-Interpreter prüft die Shiny-Erkennung aus beiden ROMs einschließlich XOR-Berechnung und Grenzwert. **65.536/65.536 XOR-Werte (100 %)** stimmen für die jeweils getestete Eingabekombination überein. Die tatsächliche Verteilung der erzeugten Persönlichkeiten bleibt davon unberührt. **52/52 Werkzeugtests** bestehen. Die ROM ist byteidentisch zum vorherigen Build. Die Gesamtquote bleibt unbekannt.

Der Generator für erzwungene Shiny-Persönlichkeiten stimmt nach Normalisierung der relativen Aufrufe mit der Referenz überein. Alle **9/9 direkten Aufrufziele (100 %)** passen zu den zugeordneten Hilfsroutinen. Der ROM-Build blieb unverändert.

Der GTS-Build-Audit bestätigt **409/409 normalisierte Funktionsbereiche** und **644/644 interne Aufrufziele**, jeweils 100 %. Externe Aufrufziele sind auf widerspruchsfreie Zuordnung geprüft. Ihre vollständige Verhaltensgleichheit bleibt offen. Der ROM-Build blieb unverändert.

Die GTS-Prüfung untersucht zusätzlich die externen Ziele. Von 269 ARM9-Zielpaaren stimmen 200 nach Aufrufnormalisierung überein, weitere 24 nach Verfolgung referenzierter Symbole. 45 ARM9-Paare und 27 Ziele außerhalb von ARM9 bleiben offen. **55/55 Werkzeugtests** bestehen. Die ROM blieb unverändert. Eine Gesamtquote ist weiterhin nicht belastbar.

Die GTS-Zielprüfung ordnet nun auch **27/27 Netzwerk-Overlay-Ziele** und sechs ARM-FP-Bibliotheksbereiche zu. 39 externe ARM9-Zielpaare bleiben ungeklärt. Der ROM-Build blieb unverändert. **56/56 Werkzeugtests** bestehen.

Ein zweiter GTS-Durchlauf findet für die 32 offenen ARM9-Paare plausible Zuordnungen unter der Annahme einer einheitlichen BSS-Verschiebung. Die Zuordnungen bleiben unbestätigt. **57/57 Werkzeugtests** bestehen. Die ROM blieb unverändert.

Die zusätzliche GTS-Prüfung untersucht 792 Aufrufmuster aus 269 ARM9-Bereichen. Von 392 unterschiedlichen Zielpaaren passen 331 ohne die zusätzliche Layoutannahme und 61 mit dieser Annahme. **392/392 haben Kandidaten (100 %)**. Die Prüfung belegt keine vollständige Verhaltensgleichheit. **58/58 Werkzeugtests** bestehen. Die ROM blieb unverändert.

## Cynthia-Runden und Zufallszustände (2026-12-15)

Der neue frameweise Speichervergleich erfasst die Kampfrunde und den Zustand des Kampfgenerators. Im vorbereiteten Cynthia-Versuch stimmen **89/90 geordneten Messwerte (98,89 %)** überein. Das eine abweichende Zwischenpaar liegt auf derselben Zufallsfolge und kann durch den Zeitpunkt innerhalb eines Frames entstehen. Die Ursache des früheren Unterschieds bei AP und Rundenzähler ist damit noch nicht abschließend geklärt. Der ROM-Build ist unverändert. Die Gesamtumsetzungsquote bleibt unbekannt.

Der anschließende Cynthia-Test mit fester Uhrzeit ergibt **9/9 gleiche Spielstand-Kategorien (100 %)** und byteidentische ausgegebene SRAM-Dateien. Die Eingabefolge ist über `--cynthia-fixed-clock` reproduzierbar. Die ROM blieb unverändert. Die Gesamtumsetzungsquote bleibt unbekannt.

## Kartenverbindungen und Erwerbswege (2026-12-15)

Der neue Kartenvergleich findet für **364/493 Arten (73,83 %)** einen direkten Kandidaten auf einer auf Kartenebene verbundenen Karte. Für 122 Arten sind Entwicklungen oder Zucht als bedingte Wege erfasst. Sieben Fossilarten hängen von unterirdischem Abbau und Wiederbelebung ab. Der Bericht erfasst die Abbaugewichte vor und nach dem Nationaldex sowie nach Trainer-ID-Parität. Die vollständige Erreichbarkeit auf Tile- und Ereignisebene bleibt offen. Die Gesamtumsetzungsquote bleibt unbekannt.

## Fossilien im Emulator (2026-12-15)

**7/7 Fossil-Wiederbelebungen (100 %)** waren in beiden ROMs erfolgreich. Bei 62/63 gespeicherten Kategorien stimmen die Ergebnisse überein. Ein Lileep hat unterschiedliche Persönlichkeitswerte. Der Abbau selbst und die Story-Freischaltung bleiben gesondert zu prüfen. Die ROM blieb unverändert.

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
## Rowan schenkt die übrigen Starter

Für alle drei Starterwahlen wurden die Geschenke mit einem, fünf und sechs belegten Teamplätzen in beiden ROMs geprüft. **9/9 Fälle (100 %)** lieferten die erwarteten Arten, Level und Ereignisflags. Bei fünf Plätzen bleibt das zweite Geschenk aus, bei sechs Plätzen werden keine Pokémon hinzugefügt.

Je Fall stimmen **9/9 gespeicherte Kategorien (100 %)** im ausgewerteten Umfang überein. Zufällige Persönlichkeitswerte und die davon betroffenen Hashes neuer Geschenke sind vom Kategorienvergleich ausgenommen. **4/9** vollständige SRAM-Paare sind byteidentisch. Die Teststände setzen die Ereignisvoraussetzungen direkt und prüfen den natürlichen Weg durch die Geschichte nicht. Die Gesamtquote der Rekonstruktion bleibt unbekannt.

Die Testkopie erzeugt `make_starter_gift_fixture.py quelle.sav test.sav eingaben.json --starter turtwig --party-count 5`. Weitere Starter sind `chimchar` und `piplup`. Die Quelle muss genau ein Team-Pokémon enthalten. Die Eingaben wurden bis Frame 30.000 ausgeführt. `verify_starter_gift_saves.py test.sav build.sav referenz.sav turtwig` prüft die Ergebnisse. Der ROM-Build blieb unverändert. **80/80 Werkzeugtests (100 %)** bestehen.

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


## Route-202-Replay mit aktuellem Build (2026-12-16)

Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c` und Referenz `d4ee068b7e0a19a848436369f145e3154afe13ca` wurden in melonDS DS 1.4.0 mit derselben gespeicherten Emulatorlage, denselben Eingaben, fester Emulatorzeit und deaktiviertem Thread-Renderer jeweils 18.000 Frames ausgeführt. **2/10 Vollbilder** stimmen exakt überein (Frames 6000 und 7000); ab Frame 8000 unterscheiden sich die Feldaufnahmen. Ein wilder Kampf erschien in diesem Replay nicht. Die Herkunft des Zustands ist unbekannt, und seine ROM-übergreifende Portabilität ist nicht verifiziert; daher ist die Abweichung kein sicherer Beleg für abweichendes Spielverhalten.

Ein archivierter Lauf vom 2026-12-15 zeigt zwar denselben Burmy-Level-7-Kampf in Build und Referenz an Frame 15.000 und 8/8 gleiche spätere Vollbilder. Da dessen Protokoll weder ROM-Hash noch geladenen Emulatorzustand erfasst, ließ sich dieser Encounter mit den erhaltenen Kandidaten-Eingaben und -Zuständen nicht reproduzieren. Die frühere Zufallsbegegnungsabweichung bleibt offen. Der ROM-Code wurde nicht geändert. Ergebnisse und offene Einschränkungen stehen unter `latest_route202_wild_encounter_runtime_sample` und `latest_route202_current_rom_replay` im JSON-Manifest.


## Encounter-Aufrufgraph an den aktuellen Build gebunden (2026-12-16)

Den transitiven Prüfer erneut direkt auf Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c` und die Renegade-Referenz angewandt. Aktuell: **554/643 ARM9-Ziele (86,16 %)** zugeordnet, 89 offen, keine Konflikte. Fünf Overlay-6-Ziele sind separat geprüft. Der maschinenlesbare Prüfauszug samt SHA-256 liegt unter `.toolchain/tmp/encounter-callgraph-current-build-6d42e4f7.json`.

Der frühere Manifest-Eintrag mit 1.260 Zielen war nicht an einen Build-Hash gebunden und enthält alte Build-Adressen; er wurde als ungepinnter Altstand gekennzeichnet. Die 86,16 % gelten nur für diesen Aufrufgraphen. Der ROM-Code blieb unverändert.


## ARM9-Patchinventar am aktuellen Build (2026-12-16)

`verify_arm9_changed_data.py` lief mit Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c` und Renegade-Referenz `d4ee068b7e0a19a848436369f145e3154afe13ca`. Alle **94/94 bekannten ARM9-Patchgruppen** sind zugeordnet; 0 bleiben offen. Sechs Datenbereiche mit **15.078 Byte** stimmen exakt. Zusätzlich bestätigt der Audit 65.536 Shiny-XOR-Fälle, OTID-Grenzwert 8 und 41/41 Pokémon-Erzeugungs-Aufrufpaare.

Das pinnt diese bekannten ARM9-Änderungen an den aktuellen Build, nicht die gesamte ARM9- oder Overlay-Semantik. Vollständiger Bericht und Hash: `.toolchain/tmp/arm9-changed-current-build-6d42e4f7.json`, SHA-256 `880ae5768fd670c4c7177c480f7e843765c21da1ba9fc429c3aca744c2704d64`. ROM-Code blieb unverändert.


## Schadensberechnung: Aufrufgraph bis zu den Blättern geprüft (2026-12-16)

Der Prüfer folgt jetzt auch den beiden Unteraufrufen von `MoveTable_LoadParam` (`LoadMoveEntry` und `MoveTable_Get`) und verlangt, dass beide ROMs dieselben Aufrufstellen besitzen. Beide Routinen sind danach Blätter ohne weitere Aufrufe. Damit stimmen **26/26 erfasste Helferkörper (100 % dieses Aufrufgraphen)** nach Instruktionsvergleich überein: 12 direkte, 9 zweite Ebene, 3 dritte Ebene und 2 vierte Ebene; zusammen 4.576 Helferbytes. Die 3.128 Byte der Schadensroutine, 122 Byte Tabellen und 28 Zielzuordnungen sind ebenfalls geprüft.

Der aktuelle Prüflauf ist an Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c` und Ziel `d4ee068b7e0a19a848436369f145e3154afe13ca` gebunden. Bericht `.toolchain/tmp/move-damage-current-build-6d42e4f7.json`, SHA-256 `4096ea6b2e29d881b36f76274131c879901fbc73003f1d971085558d2c81aaef. Runtime-Kampfergebnisse wurden damit nicht geprüft; eine Gesamtquote der Rekonstruktion ist nicht ableitbar. ROM-Code blieb unverändert.


## Kampf-Aufrufgraph gegen sauberes Platinum abgegrenzt (2026-12-16)

Der ausgewählte Kampf-Audit umfasst 37 Routinen, 32 direkte externe Helfer und 22 verschachtelte Helfer. Die nächste Ebene enthält 62 weitere Zielpaare. **62/62 (100 % dieses Restbestands)** sind an den jeweiligen Ziel-Offsets bytegleich zur sauberen Platinum-ROM; darunter ist `_u32_div_f`, dessen Größe im ELF fehlt und für diesen Nachweis bis zum nächsten Symbol auf 8 Byte begrenzt wurde. Damit ist in diesem Restbestand kein weiterer Renegade-spezifischer Patch nachgewiesen.

Das bedeutet nicht, dass die gebauten Helfer an diesen Stellen semantisch gleich sind: 22 der 62 Build-Referenz-Funktionskörper weichen nach Aufrufnormalisierung ab und brauchen gegebenenfalls noch einen funktionsbezogenen Vergleich. 27 sind bytegleich und 13 stimmen nach Aufrufnormalisierung überein. 17 der 22 Rohabweichungen hängen am Fehlerbildschirm; die übrigen stammen aus NARC-/Dateisystem- und Pokémon-Datenhelfern. Der SHA-gepinnte Bericht liegt unter `.toolchain/tmp/battle-routine-inventory-corrected.json` (SHA-256 `0cc495d6c0bf970b6d402faa81d36438d04f2c155f1a60da0373e22806efa036`). Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c`, Clean-ROM `ce81046eda7d232513069519cb2085349896dec7`, Referenz `d4ee068b7e0a19a848436369f145e3154afe13ca`. Kein ROM-Code geändert; keine Emulator-Kampfergebnisse geprüft.

Die beiden Helfer im Kampf-Overlay werden nun ausdrücklich aus Overlay 16 gelesen. DS-Overlays teilen sich Ladeadressen. Die frühere Auswahl konnte deshalb `BattleIO_EnqueueVal` aus Overlay 9 lesen. Der korrigierte Vergleich ergibt 27 bytegleiche, 13 nach Aufrufnormalisierung gleiche und 22 weiterhin unterschiedliche Körper. Die Zielbytes aller 62 Helfer stimmen mit der sauberen ROM überein.


## Kritischer-Treffer-Pfad am aktuellen Build geprüft (2026-12-16)

Der aktuelle Build stimmt in der 272-Byte-Routine nach Aufrufnormalisierung mit der Referenz überein; **268/268 Instruktionsbytes (100 % dieses Routinenvergleichs)** und die **5/5 kritischen Ratenwerte** wurden geprüft. Der Audit umfasst zusätzlich fünf direkte Overlay-Helfer, sieben Aufrufstellen, die 1.008-Byte-Divisionsroutine sowie vier Item-Helfer und die 3.744-Byte-Item-Archiv-ID-Tabelle.

Build `6d42e4f7c67bbefc4b364e22d0142fe16113211c`, Referenz `d4ee068b7e0a19a848436369f145e3154afe13ca`. Bericht `.toolchain/tmp/critical-hit-current-build-6d42e4f7.json` (SHA-256 `312ed982641d6702309663a3dedf87bd896dba1c849944bcd603e3d84f95df15`). Keine Emulatorprüfung kritischer Treffer; ROM-Code blieb unverändert.


## Aktuelle Cynthia-Kampfprobe (2026-12-16)

Die Fight-Touch-Steuerung wurde auf die Mitte der Schaltfläche korrigiert; **4/4 gezielte Steuerungstests (100 % dieses Werkzeugs)** bestehen. Das 60.000-Frame-Replay zeigt Dazzling Gleam in Build und Referenz, aber die Kampf-Timelines divergieren; **0/14** Screenshots stimmen überein. Daher kein neuer Nachweis für den Fairy-Multiplikator gegen Garchomp. Keine Spiel-ROM-Datei geändert. Eine globale Prozentangabe ist aus dieser Probe nicht ableitbar. Siehe `current_validation.fairy_cynthia_attack_attempt_current_build` im Manifest.


## Fairy-Typberechnung am aktuellen Build (2026-12-16)

Der direkte Overlay-Abgleich bestätigt **990/990 Typentabellenbytes**, **10/10 Zeigerstellen**, die Multiplikatorroutine (**76 Byte nach Aufrufnormalisierung**), 1.008 Byte Division, die 812-Byte-Tabellenanwendung und **9/9 Helferroutinen**. Das sind **100 % des identifizierten Fairy-Typberechnungspfads** im statischen Build-Referenz-Vergleich; das ist keine globale Fertigstellungsquote und ersetzt keine Laufzeitmessungen. Bericht und SHA-256 sind im Manifest unter `fairy_type_multiplier_current_build` gepinnt. Keine ROM-Datei geändert.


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

## Archivlängen aus der Referenz rekonstruiert

Die 32 zuvor als ungültig ausgeschlossenen Member liegen innerhalb der tatsächlichen NitroFS-Dateien. Die Referenz kürzt bei drei Archiven nur das GMIF-Längenfeld. Der Build bildet diese Felder jetzt beim Packen nach. **3/3 vollständige Archive (100 %)** stimmen bytegenau mit der Referenz überein. Alle **53.301/53.301** Member innerhalb der tatsächlichen Dateigrenzen stimmen weiterhin überein.

Der Build gelang mit SHA-1 `1401dfc2af59755074c2b91eea1ac0afd77cf857`. Die Änderung betrifft die Archivmetadaten, die Nutzdaten bleiben gleich. Ein neuer Emulatorlauf wurde dafür nicht ausgeführt. Eine Gesamtquote für die Rekonstruktion ist nicht belegt.

## Feen-Attacke gegen Giratina im Emulator

Ein vorbereiteter Turtwig mit Dazzling Gleam traf Giratina in Turnback Cave in beiden ROMs. Die Meldung „It's super effective!“ ist in Bild 15.800 sichtbar und das vollständige Bild stimmt überein. **1/1 geprüfte Typbegegnungen (100 %)** bestanden. Die Meldung allein beweist den Faktor nicht. Der statische Tabellenvergleich belegt den Wert 2× für Fee gegen Drache/Geist.

Der Test nutzt künstliche Attacke und erhöhte Testwerte. Andere Typkombinationen und der vollständige Cynthia-Kampf wurden damit nicht geprüft. Die Spiel-ROM blieb unverändert. Eine Gesamtquote ist weiterhin nicht belegt.

## Feen-Typwirkung gegen Ho-Oh und Dialga

Dazzling Gleam zeigte gegen Ho-Oh in beiden ROMs „It's not very effective…“. Gegen Dialga war Bild 16.000 ebenfalls identisch. Zusammen mit Giratina sind **3/3 ausgewählte Typbegegnungen (100 %)** geprüft. Die statischen Tabellen ergeben ½× gegen Ho-Oh, 1× gegen Dialga und 2× gegen Giratina.

Der Dialga-Test zeigt den gleichen Bildstand nach dem Treffer. Für den neutralen Faktor erscheint keine eigene Meldung. Die vollständige Typmatrix und exakte Schadenswerte wurden im Emulator nicht geprüft. Die Spiel-ROM blieb unverändert. Eine Gesamtquote ist weiterhin nicht belegt.

## Korrektur des Trainer-KI-Vergleichs

Der bisherige Engine-Prüfer las zwei vermeintliche Trainer-KI-Routinen aus Overlay 18. Die Symbole gehören laut Link-Map zu Overlay 14. Der Prüfer nutzt jetzt das richtige Overlay und kontrolliert die Symbolzugehörigkeit. Die alten beiden Nachweise sind dadurch ersetzt.

Der neue Vergleich bestätigt **136/136 Routinen (100 %)** nach Normalisierung relativer Aufrufe und Prüfung verschobener Overlay-Zeiger. Das KI-Skript stimmt auf **42.428/42.428 Byte** exakt überein. Vier Tabellen stimmen bytegenau oder bei verschobenen Funktionszeigern nach Zuordnung überein. Die 791 Aufrufstellen ergeben 62 widerspruchsfreie Zielpaare. Externe Zielroutinen wurden hier nicht vollständig geprüft.

Der korrigierte Engine-Prüfer besteht **59/59 Kontrollen**. Der ROM-Code blieb unverändert. Kampfverläufe und die gesamte Rekonstruktion sind damit nicht vollständig bestätigt.

## Overlay-Zuordnung weiterer Prüfwerkzeuge

Der Schadensprüfer las den Vergleich mit TrainerAI_CalcDamage aus Overlay 13. Die Routine gehört zu Overlay 14. Der Vergleich nutzt nun Overlay 14 und prüft die verschobenen Zeiger und Aufrufziele. Die 1.016 Bytes stimmen nach dieser Zuordnung überein.

Sieben Prüfer wurden gegen die Link-Map abgesichert oder korrigiert. **7/7 gezielte Vergleichsläufe (100 %)** bestanden für Engine, Schadensberechnung, Fähigkeiten, kritische Treffer, Kampfparameter, Kampf-Routinen und geänderte Overlays. Bei der Auswahl weiterer Kampfhelfer werden fremde Overlay-Symbole mit gleichen Adressen ausgeschlossen. Drei Werkzeugtests bestanden.

Die Spiel-ROM blieb unverändert. Die Prüfungen belegen ausgewählte Codevergleiche und keine vollständige Laufzeitgleichheit.

## Tabellen der GBA-Migration

Ein zusätzlicher Build aus dem lokalen Stand `main` bestätigt die Größenabweichungen der Overlays 61, 66 und 97 bereits ohne die Rekonstruktionsänderungen. Die Referenz enthält bei allen drei Overlays dieselben Nutzdaten wie die saubere ROM. Der Vergleich erklärt die Größenabweichungen noch nicht vollständig.

Für die GBA-Migration stimmen **8/8 ausgewählte zeigerfreie Tabellen (100 %)** mit jeweils einem eindeutigen Bereich der Referenz überein. Das sind 2.208 Bytes, darunter die Artzuordnung, ungültige Gegenstände und VM-Attacken. Der Prüfer liest die Tabellen anhand der Link-Map aus Overlay 97. Die Migration wurde dafür nicht im Emulator ausgeführt. Eine Gesamtquote für das Spiel ist weiterhin nicht belegt.

Zusätzlich stimmen **4/4 ausgewählte GBA-Routinen (100 %)** mit insgesamt 226 Bytes exakt überein. Dazu gehören Entschlüsselung, Verschlüsselung, Prüfsummenberechnung und Trainer-ID. Die aufgerufenen Funktionen und die vollständige Migration wurden damit noch nicht geprüft.

## Aufrufkette der GBA-Pokémon-Konvertierung

**7/7 ausgewählte Routinen (100 %)** mit 2.422 Bytes wurden nach Zuordnung ihrer 16 Aufrufstellen geprüft. Zwei externe Routinen stimmen auf zusammen 518 Bytes exakt überein. Bei der Artkonvertierung wurden zusätzlich beide verschobenen Tabellenzeiger geprüft. Die vollständige GBA-Migration wurde weiterhin nicht ausgeführt.

## Migration in allen vier Pokémon-Centern

Mit vorbereiteten Altzuständen wurden Eterna, Hearthome und Veilstone im aktuellen Build und in der Referenz ausgeführt. Zusammen mit dem früheren Jubilife-Lauf sind **4/4 dokumentierte Migrationsorte (100 %)** mit je 19 erwarteten Variablen und gesetztem Ausblend-Flag geprüft. Für die drei neuen Läufe stimmen jeweils 9/9 Speicherkategorien überein. Die Spielstände sind künstlich vorbereitet. Echte Speicherdateien der Versionen 1.0.0 bis 1.0.3 bleiben ungeprüft.

`legacy_migration.py prepare QUELLE TEST EINGABEN --center eterna` unterstützt jetzt auch `hearthome`, `veilstone` und `jubilife`. Die ROM blieb unverändert.

Die vier abweichenden Bytes in Eterna sind nun zugeordnet. Zwei sind `unk_30[2]` in den gespeicherten Zuständen von Kartenobjekten, zwei bilden die Blockprüfsumme. Die Bilder bei Frame 20.000 sind in Build und Referenz bytegleich. Die abweichenden Zustandsbytes änderten in diesem Lauf keine sichtbare Ausgabe.

## Vier weitere NARC-Container bytegenau angeglichen (2026-12-16)

Bei vier der 13 bislang roh abweichenden Archiven war ausschließlich der leere, unbenannte FNTB-Wurzeleintrag anders. Der Datenprozessor setzt diese acht Metadatenbytes jetzt nur für `trdata.narc`, `trpoke.narc` und `wotbl.narc` auf den Zielwert. Der vorhandene Pokédex-Generator macht dasselbe für `zukan_enc_platinum.narc`. Beide Pfade prüfen NARC- und Abschnittsgrenzen sowie den erwarteten Ausgangswert.

Die vier erzeugten Archivdateien stimmen vollständig bytegenau mit den vier Referenzarchiven überein. Das behebt **4/13 (30,77 %) der vorherigen Rohcontainer-Differenzen**. Auf Archivdateiebene wären damit 205/214 (95,79 %) Roharchive gleich, sofern die übrigen Ausgaben unverändert bleiben. Die 53.301/53.301 NARC-Nutzdaten des letzten vollständigen ROM-Audits waren schon vorher gleich. Der finale ROM-Schritt dieses Builds wurde nicht abgeschlossen; daher gibt es noch keinen neuen Gesamt-ROM-Audit oder neue ROM-SHA-1. Eine Prozentzahl für die gesamte Renegade-Rekonstruktion ist nicht belegt.

## Gesamt-ROM-Audit nach FNTB-Angleichung (2026-12-16)

Der Quellstand wurde vollständig neu gebaut. ROM-SHA-1 `463578f3ae2b18ec9ef6674201c61e871f4da5e1`. Der Audit bestätigt **53.301/53.301 NARC-Payloads** und alle Dateipfade. Von 214 gemeinsamen NARC-Archiven sind jetzt **205/214 roh bytegleich (95,79 %)**; die vorherige Rohdifferenzliste sank von 13 auf 9 Archive. Die vier gezielt geänderten Dateien sind bytegenau. ARM7 und Nicht-NARC-Dateien stimmen ebenfalls überein. ARM9 sowie 116/122 Overlays unterscheiden sich weiterhin. Der vollständige Audit steht unter `.toolchain/tmp/current-fullrom-audit-463578f3.json`. Keine Gesamtquote der Renegade-Rekonstruktion ist damit bestimmt.

## Drei NARC-Endauffüllungen entfernt (2026-12-16)

Der Nitroarc-Packer kann für ausgewählte Archive nicht referenzierte Endbytes hinter dem letzten BTAF-Member entfernen und die GMIF- sowie NARC-Längen aktualisieren. Die Option wird nur für `land_data.narc` und `pl_msg.narc` aktiviert. Der Datenprozessor macht dasselbe nur für `map_matrix.narc`. Die Nutzdaten der betroffenen Archive endeten bereits vor dem abgeschnittenen Auffüllbereich.

Alle drei erzeugten Dateien stimmen bytegenau mit der Referenz überein. Zusammen mit den vier FNTB-Korrekturen sind nun **7/13 (53,85 %) der vorherigen Rohdifferenzen** behoben. Der neue Vollbuild hat SHA-1 `1771392879db52f58d545a7136b35d716d0dfe94`. Der ROM-Audit bestätigt **208/214 Roharchive (97,20 %)**, **53.301/53.301 identische NARC-Payloads**, identisches ARM7 und identische Nicht-NARC-Dateien. Sechs NARC-Container, ARM9 und 116/122 Overlays weichen weiter ab. Eine Gesamtquote für die Renegade-Rekonstruktion ist nicht belegt. Audit: `.toolchain/tmp/current-fullrom-audit-padding-trim.json`.

## `area_build.narc`-Endauffüllung entfernt (2026-12-16)

Das Alias-Archiv `area_build.narc` stammt aus `prop_model_sets.narc`. Für diesen einzelnen Archivbuild wird jetzt dieselbe Prüfung auf unreferenzierte Endbytes aktiviert. Die erzeugte Datei stimmt **1/1 bytegenau** mit der Referenz überein.

Der neue Voll-ROM-Audit hat SHA-1 `e5d71f9d3927af8ea93b9459d02e4a11336a5348`. Damit sind **8/13 (61,54 %) der vorherigen Rohdifferenzen** behoben und **209/214 Archive (97,66 %)** roh bytegleich. Alle 53.301 NARC-Payloads, ARM7, Dateipfade und Nicht-NARC-Dateien stimmen weiterhin überein. Fünf NARC-Container, ARM9 und 116/122 Overlays weichen noch ab. Eine Gesamtquote für die Renegade-Rekonstruktion ist nicht belegt. Audit: `.toolchain/tmp/current-fullrom-audit-area-build-trim.json`.

## Enge NARC-Mitgliedspackung für vier Ressourcen (2026-12-16)

Der Nitroarc-Packer unterstützt jetzt auswählbare Member-Ausrichtung. Vier Archive verwenden bytegenau aufeinanderfolgende Member statt der bisherigen Vier-Byte-Zwischenauffüllung: `titledemo.narc`, `item_icon.narc`, `trfgra.narc` und `zukan.narc`. Die ersten beiden bekommen zusätzlich die zwei abschließenden `0xFF`-Bytes, die im Ziel die Dateilänge auf eine Vier-Byte-Grenze bringen. **4/4 erzeugte Archive stimmen roh bytegenau überein.**

`scr_seq.narc` wird ebenfalls eng gepackt. Alle 1.124 Member stimmen bytegenau. Das Roharchiv weicht nur in zwei Größenfeldern ab: Die Referenzdatei ist tatsächlich 363.165 Byte lang, deklariert im NARC-Header aber 363.319 Byte. Der GMIF-Abschnitt deklariert entsprechend 154 nicht vorhandene Bytes. Der Neubau schreibt die tatsächliche, intern konsistente Dateigröße und bewahrt alle Member.

Der Vollbuild hat SHA-1 `c7f630043a430bb0d24ea22e8b5f935e1f783d78`. Der Audit bestätigt **213/214 rohe NARC-Archive (99,53 %)** und **53.301/53.301 identische NARC-Payloads**. Es bleibt nur `scr_seq.narc` roh unterschiedlich, außerdem ARM9 und 116/122 Overlays. Eine Gesamtquote für die Renegade-Rekonstruktion ist nicht belegt. Audit: `.toolchain/tmp/current-fullrom-audit-tight-pack.json`.

## Alle NARC-Archive bytegenau (2026-12-16)

`scr_seq.narc` bildet jetzt auch die beiden übergroßen Ziel-Längenfelder nach. Der Nitroarc-Packer erhält dafür nur für dieses Archiv `--declared-tail-padding=154`; die reale Dateilänge und Member bleiben unverändert. Damit sind **214/214 NARC-Container (100 %) bytegenau** und **53.301/53.301 gültige Member** stimmen überein.

Der volle ROM-Audit meldet keine Pfad- oder Nicht-NARC-Abweichungen. ARM7 ist bytegleich. ARM9 und **116/122 Overlays** unterscheiden sich roh. Die Archivabdeckung ist keine Gesamtquote für Renegade. Vollbuild-SHA-1 `5634ae9a503dd593e70f9e4a2f0727975f522ecb`. Audit: `.toolchain/tmp/current-fullrom-audit-narcs-all-exact.json`.

## Aktueller Code-Patch-Audit (2026-12-16)

Für Build `5634ae9a503dd593e70f9e4a2f0727975f522ecb` deckt der ARM9-Datenaudit **94/94** Clean-zu-Ziel-Patchgruppen ab: 93 Datengruppen sind durch 15.078 vollständig verglichene Symbolbytes zugeordnet, eine Gruppe ist die gesondert geprüfte Shiny-Schwelle. Keine Gruppe bleibt unzugeordnet. Der Engine-Audit besteht **59/59 ausgewählte Kontrollen**. Für die fünf tatsächlich geänderten Overlays sind Fairy-Palette, Typentabelle, Gehorsamsprüfung, Einführungsarten und GTS-Layouthilfen den erwarteten Quellgegenstücken zugeordnet; die GTS-Layoutprüfung meldet null ungeklärte Unterschiede.

Diese Prüfungen decken ausgewählte Funktionen und Patchdaten ab. Die Full-ROM-Relokationsdiagnose findet zusätzlich 10.892 rohe Bytes, die bei 117 Overlays zwischen sauberer ROM und Renegade gleich sind, im Quellbuild aber ungeklärt bleiben. Diese Differenzen sind keine identifizierten Renegade-Patches. Eine allgemeine Gleichheit aller Routinen oder vollständige Spiel-Laufzeit ist damit nicht bewiesen. Berichte: `.toolchain/tmp/arm9-data-current-5634ae9a.json`, `.toolchain/tmp/engine-current-5634ae9a.json`, `.toolchain/tmp/overlay-patch-current-build-5634ae9a.json` und `.toolchain/tmp/overlay-relocations-current-5634ae9a.json`.

## A/B-Smoke nach vollständigem NARC-Build (2026-12-16)

Build `5634ae9a503dd593e70f9e4a2f0727975f522ecb` und Renegade-Referenz liefen je 16.000 Frames in melonDS DS 1.4.0 mit derselben Intro-Eingabedatei, absoluter Startzeit und deaktiviertem Threaded Renderer. Beide beendeten den Lauf ohne Emulatorabsturz. **7/8 gespeicherte Bildstichproben** sind bytegleich. Frame 600 unterscheidet sich im animierten Sternenbild mit 387 geänderten Pixeln innerhalb des Bildbereichs (60,188)–(182,272); die Stichproben bei Frame 1200, 2400 und 16.000 stimmen wieder überein. Die Ursache des einzelnen Zwischenbilds ist offen. Dieser kurze Lauf belegt keinen vollständigen Spielstart bis zum ersten Orden oder einen Spieldurchlauf. Ergebnisse: `.toolchain/tmp/final-intro-build/run.json` und `.toolchain/tmp/final-intro-target/run.json`.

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

## Eterna-Gebäude bis zum dritten Stock

Die gebaute ROM und die Referenz erreichten im Emulator den dritten Stock.
Alle drei geprüften Trainer-Flags wurden gesetzt. Beide Spielstände hatten
gültige Prüfsummen. Neun der zehn ausgelesenen Kategorien waren vollständig
gleich. In der Kategorie der Variablen unterschieden sich nur der tägliche
Zufallslevel und die Nachricht des Ferienhaus-Besuchers. Ein vollständiger
Spieldurchlauf ist damit nicht belegt.

Die getesteten Feldpfade und Treppeneingaben erzeugt
`python3 tools/renegade/make_eterna_story_route.py STUFE AUSGABE.json`.
Die Stufen heißen `2f-exit`, `stair-east`, `1f`, `2f` und `stair-west`.
Nach dem jeweiligen Feldpfad wird die Richtung der Treppe nochmals mit
`stair-east` oder `stair-west` ausgelöst. Die Feldpfade verwenden die
Feldzeiger aus dem Abschnitt zur Trainerschule. Für die Kampfsteuerung
wurden `--field-battle-assist --battle-command-fight --battle-move-slot 2`
verwendet. Die Steuerung pausiert den Feldpfad nun anhand des Kindprozesses
des Feldsystems. Nach jeder Treppe wurde ein eigener Spielstand gespeichert.
Der Vergleich erfolgt mit
`python3 tools/renegade/verify_eterna_story_saves.py START.sav BUILD.sav REFERENZ.sav`.

## Jupiter und das Ende des Galaktik-Abschnitts in Eterna

Beide ROMs erreichten den vierten Stock und beendeten den Kampf gegen Jupiter.
Der anschließende Spielstand enthält in beiden Fassungen Stadtzustand 3
und alle acht geprüften Abreise-Flags. Neun von zehn ausgelesenen Kategorien
stimmen vollständig überein. Bei den Variablen unterscheiden sich weiterhin
nur die beiden zuvor genannten Zufallswerte. Die Prüfsummen sind gültig.

Die Feldpfade für den dritten und vierten Stock erzeugt
`make_eterna_story_route.py` mit `3f` und `4f`. Nach dem Weg zum vierten
Stock und der Treppeneingabe `stair-west` führt `jupiter` die Interaktion
aus. Im Test wurde die erste Attacke im Kampf gewählt.
`python3 tools/renegade/verify_eterna_jupiter_saves.py START.sav BUILD.sav REFERENZ.sav`
prüft den Spielstand vor und nach dem Kampf.

## Bearbeitbares Fairy-Kampfsymbol

Das Fairy-Symbol im Kampf wird jetzt aus dem versionierten PNG mit nitrogfx
erzeugt. Die bisher separat kopierte komprimierte Datei und ihr Importskript
entfallen. Mit 1D-Mapping, Größenkorrektur und ungepolsterter Kompression
stimmen 187/187 erzeugte Bytes mit dem bisherigen Zielmitglied überein.
Der vollständige ROM-Build und `make check` bestanden. Der ROM-Hash blieb
unverändert. Diese Prüfung betrifft ein einzelnes Grafiksymbol.

## Bearbeitbare Pokédex-Typensymbole

Alle drei Typenressourcen des Pokédex entstehen jetzt aus JSON und PNG.
Für die Zell- und Animationsdateien unterstützt nitrogfx die optionale
Headerangabe `declaredSectionCount`. Die Zielressourcen deklarieren drei
Abschnitte, enthalten hier aber jeweils nur den Datenabschnitt. Die PNG-Datei
enthält die 308 gespeicherten Kacheln in einem Raster von 32 × 10.

Alle 3/3 erzeugten komprimierten Ressourcen entsprechen den bisherigen
Zielmitgliedern bytegenau. Der vollständige Build und `make check` bestanden.
Der ROM-Hash blieb unverändert. Dies gilt für die drei Typenressourcen.

## Seewächter als bearbeitbare Feldgrafiken

Selfe, Vesprit und Tobutz werden jetzt über den bestehenden PNG- und
nitrobtx-Buildpfad erzeugt. Die drei NSBTX-Dateien stimmen mit den bisherigen
Zielmitgliedern bytegenau überein. Der vollständige Build und `make check` bestanden.
Der ROM-Hash blieb unverändert.


## Weitere Feldtexturen aus PNG

Zehn weitere Feldtexturen für ungenutzte NPCs, Jasmine und Rotom-Geräte
werden aus PNG-Spritesheets erzeugt. Drei NPCs nutzen zusätzlich JSON-Dateien
für die ursprüngliche Anordnung wiederholt gespeicherter Texturen.
Alle 10/10 Mitglieder stimmen bytegenau mit den vorherigen Dateien überein.
Der vollständige ROM-Build behielt denselben SHA-1.
Die Gesamtquote der Spielrekonstruktion ist weiterhin nicht belegt.


## Schattenstoß-Partikel aus Palettenquelle

Die Partikeldatei entsteht aus dem Platinum-Original und einer bearbeitbaren
RGB555-Palettenänderung. Der Import des vollständigen Zielmitglieds entfällt.
Alle 6.204/6.204 Bytes stimmen mit dem bisherigen Zielmitglied überein.
ROM-Build und `make check` bestanden. Der ROM-Hash blieb unverändert.
Eine Gesamtquote der Spielrekonstruktion ist weiterhin nicht belegt.


## ARM9-Funktionszeiger in Overlay-Literalen

Der Vergleich berücksichtigt jetzt PC-relative Literale, die auf verschobene
ARM9-Funktionen zeigen. Die vollständigen Bytes des benannten Build-Ziels
müssen am Referenzziel übereinstimmen. Das ARM/Thumb-Bit muss gleich bleiben.
Damit sind **761/924 benannte Symbole (82,36 %)** zugeordnet, acht mehr als
zuvor. 160 bleiben ungeklärt, drei sind ausgeschlossen. 56 externe Zielpaare
wurden bytegenau verglichen. Sechs Werkzeugtests bestanden.
Die ROM blieb unverändert. Eine globale Spielquote ist weiterhin nicht belegt.


## Begrenzte BSS-Zuordnung für das Hauptmenü

Zwischen zwei benannten BSS-Ankern mit identischer Verschiebung kann der
Prüfer jetzt lückenlos dazwischenliegende Build-Symbole zuordnen. Diese
Zuordnung bleibt eine Annahme über die Referenzanordnung. Zwei weitere
Funktionen in Overlay 97 passen unter dieser Annahme. **761/924 (82,36 %)**
bleiben ohne diese Annahme zugeordnet, zwei sind erschlossen, 158 ungeklärt
und drei ausgeschlossen. Sieben Werkzeugtests bestanden. Die ROM blieb
unverändert. Eine globale Spielquote ist nicht belegt.


## Mystery-Gift-Zustandswechsel im Thumb-Vergleich

Die Routine für die drahtlose Verteilung wurde aus beiden ROMs mit
kontrollierten Argumenten und Ausgangszuständen ausgeführt. **66.564/66.564
Fälle (100 %)** stimmen miteinander und mit den erwarteten Übergängen überein.
Geprüft wurden Werte 0–255 sowie zwei weitere 32-Bit-Werte. Die Adresse des
Referenzzustands ist aus benachbarten BSS-Ankern erschlossen. Eine echte
drahtlose Verteilung wurde damit nicht ausgeführt. Zwei Werkzeugtests bestanden.
Die ROM blieb unverändert. Eine globale Spielquote ist weiterhin nicht belegt.


Die anschließende Aufräumroutine wurde ebenfalls verglichen. **3/3
Aufrufziele** stimmen überein, ebenso die übrigen Instruktionen nach Anpassung
des erschlossenen BSS-Zeigers. Die eigentlichen Treiber wurden dabei nicht
ausgeführt. Die ROM blieb unverändert.


## Abhängigkeiten der Pokémon-Sprites

Die beiden Sprite-Archive deklarieren jetzt alle 1.969 verwendeten
PNG-Schlüssel als Build-Eingaben. Ein geänderter Schlüssel löst damit den
Neubau aus. Die Packskripte brechen bei Compilerfehlern ab. Fehlende
Geschlechtsvarianten leeren vorhandene temporäre Ausgabedateien.

**1.969/1.969 Schlüssel (100 %)** sind im Build-Graphen erfasst. Ein
Zeitstempeltest bestätigt die erneute Planung des Archivs. Zwei Werkzeugtests
und `make check` bestanden. Der ROM-Hash blieb unverändert. Eine globale
Spielquote ist weiterhin nicht belegt.


## Steven in Erzwegstadt nach der Liga

Ein vorbereiteter Spielstand startete beide ROMs vor Steven mit gesetztem
Liga- und Geschenk-Flag. Beide Kämpfe wurden im Emulator gespielt und danach
gespeichert. **8/10 Kategorien (80 %)** stimmen direkt überein. Das Team
unterscheidet sich um einen AP bei Eisstrahl, drei Variablen unterscheiden
sich ebenfalls. Alle geprüften Blockprüfsummen sind gültig.

`verify_steven_postgame.py prepare QUELLE SPIELSTAND EINGABEN` erzeugt die
Testkopie aus einem Stand mit Turtwig und Absorber.
`verify_steven_postgame.py compare TESTSTAND BUILD REFERENZ` prüft die
gespeicherten Ergebnisse. Die natürliche Freischaltung der Liga und vollständige
Kampfgleichheit bleiben ungeprüft. Die ROM blieb unverändert. Eine globale
Spielquote ist weiterhin nicht belegt.

## Steven mit vollständig gleichen Spielständen

Ein weiterer Lauf mit demselben vorbereiteten Stand und Standard-Uhr erreichte
**10/10 Kategorien (100 %)**. Die vollständigen Spielstände stimmen bytegenau
überein, ebenso die fünf Bildstichproben bei Frame 32.000, 39.000, 40.500,
42.000 und 44.000. Beide verbrauchten acht AP. Der angeforderte Seed-Eingriff
wurde nicht ausgelöst. Die Ursache der unterschiedlichen früheren
Kampfverläufe bleibt offen.

`verify_steven_postgame.py compare TESTSTAND BUILD REFERENZ --require-identical`
verlangt zusätzlich vollständige Bytegleichheit. Der Test belegt diesen
vorbereiteten Kampf, die natürliche Freischaltung bleibt ungeprüft.
Die ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## GTS-Levelabfrage ausgeführt

Die Thumb-Routine in Overlay 94 wurde in beiden ROMs für alle Kombinationen
von 0 bis 100 und beide Menüarten ausgeführt. **20.402/20.402 Fälle (100 %)** stimmen
mit dem ersten passenden Tabelleneintrag überein. Beide Tabellen stimmen in
200 Bytes direkt überein. Der letzte Menüeintrag zum Abbrechen wird wie im
Spiel nicht durchsucht.

`verify_gts_level_lookup.py BUILD REFERENZ LINKMAP` wiederholt den Vergleich.
Drei Werkzeugtests bestanden. Netzwerk und Anzeige wurden dabei nicht
ausgeführt. Die ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## GTS-Levelauswahl und Rückabfrage

Für alle **23/23 auswählbaren Einträge (100 %)** schreiben beide ROMs dieselben
Levelgrenzen in die Anforderung. Die anschließende Rückabfrage liefert jeweils
den ursprünglichen Menüindex. Kontrollbytes neben den beiden Feldern bleiben
unverändert. Abbruch und ungültige Indizes sind nicht ausgeführt.

`verify_gts_level_selection.py BUILD REFERENZ LINKMAP` wiederholt den Test.
Die ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## Mewtwo im Erzweg-Tor

Beide ROMs fingen Mewtwo auf Level 70 aus einem vorbereiteten Stand.
**6/6 Ereignisprüfungen (100 %)** bestanden je ROM. Mewtwo ist im Team und
Pokédex, das Portal ist verborgen, das temporäre Flag gelöscht, die Einladung
erhalten und der Meisterball verbraucht. Acht von zehn Spielstandkategorien
sind direkt gleich. Mewtwos Persönlichkeit und KP unterscheiden sich.

`make_mewtwo_test_fixture.py QUELLE SPIELSTAND EINGABEN` erzeugt die
Testdaten. `verify_mewtwo_saves.py BUILD_SAV REFERENZ_SAV` prüft die Ergebnisse.
Der natürliche Zugang zur Einladung und der Dialog ohne Einladung bleiben
ungeprüft. Die ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## Mewtwo ohne Einladung

Beide ROMs zeigten den Dialog ohne Einladung. **6/6 Spielstandprüfungen
(100 %)** bestanden je ROM. Das Portal bleibt sichtbar, Mewtwo wurde nicht
gefangen und der Meisterball bleibt erhalten. Alle sechs Bildstichproben
stimmen überein.

`make_mewtwo_test_fixture.py QUELLE SPIELSTAND EINGABEN --without-invitation`
erzeugt diese Eingabefolge.
`verify_mewtwo_saves.py BUILD REFERENZ --without-invitation TESTSTAND`
prüft die gespeicherten Zustände. Die ROM blieb unverändert. Eine globale
Spielquote ist weiterhin nicht belegt.

## Build-Eingaben mit Inhaltsprüfung

Der Standalone-Prüfer erkennt jetzt auch umbenannte DS-ROMs und Patchdateien
an ihren Dateiköpfen sowie Verweise über symbolische Links. Die beiden
unveränderten Upstream-Download-Datendateien sind anhand ihrer SHA-256-Werte
ausgenommen. Leere ROM-Kopfvorlagen bleiben zulässig.

**32.218/32.218 deklarierte Eingaben (100 %)** wurden geprüft. Es gab keine
verbotene Eingabe. Vier Werkzeugtests bestanden. Nicht deklarierte
Dateizugriffe innerhalb von Build-Werkzeugen werden nicht überwacht.
Die Spiel-ROM blieb unverändert. Eine globale Spielquote ist nicht belegt.

## Bearbeitbare Trainer-Grafik

Die drei zuvor direkt kopierten Dateien des männlichen Spieler-Frontsprites
werden jetzt aus PNG, Palette und Zell-JSON erzeugt. **3/3 Ressourcen (100 %)**
sind bytegleich. Die Zellbeschreibung erhält den außerhalb des CEBK-Blocks
liegenden UCAT-Verweis als explizite Metadaten. Der Importer prüft den
Rückbau vor dem Schreiben der Quelldateien.

Der vollständige ROM-Build, `make check` und die Standalone-Prüfung bestanden.
Der ROM-Hash blieb `5634ae9a503dd593e70f9e4a2f0727975f522ecb`.
Eine globale Spielquote ist weiterhin nicht belegt.

## Route 202 mit gespeicherter Startposition

Der Wegplaner akzeptiert nun die tatsächliche Startposition über
`--start X Z`. Beide ROMs erreichten aus den vorbereiteten Spielständen das
Ende des 19 Positionen langen Pfads. **2/2 Läufe (100 %)** erreichten das
Pfadende, und das einzelne verglichene Schlussbild stimmt bytegenau überein.
In diesen Läufen trat kein wilder Kampf auf. Zwei Werkzeugtests bestanden.
Die Spiel-ROM und ihre Daten blieben unverändert. Eine globale Spielquote
ist weiterhin nicht belegt.

## Fossilgeschenke in Eterna

Der Verfügbarkeitsbericht berücksichtigt jetzt das Geschenk der
Fossilwissenschaftlerin in Eterna. **7/7 Fossilarten (100 %)** haben einen
Geschenkkandidaten vor dem Nationalen Pokédex. Der Alte Bernstein wird einmal,
die übrigen sechs Fossilien jeweils dreimal vergeben. Für die Wiederbelebung
verlangt das Museum das Entdecker-Kit. Die Angaben stammen aus den nativen
Skripten und der Fossilzuordnung. Kartenwege und die tatsächliche Vergabe
wurden in diesem Schritt nicht im Spiel durchlaufen. Sieben Werkzeugtests
bestanden. Die Spiel-ROM blieb unverändert. Eine globale Spielquote ist offen.

## Freundschaft beim Gehen

Die drei Routinen für Schrittzähler, Team und Freundschaft wurden mit der
US-Referenz verglichen. **3/3 Routinen (100 %)** stimmen nach Prüfung der
Aufrufziele und des Tabellenverweises überein. Auch die 30 Tabellenbytes und
60 Bytes der Zufallsroutinen stimmen nach Berücksichtigung der
Speicheradressen überein. Beim Gehzyklus kann ein Zufallsbit den Zuwachs
auslassen. Das ist eine mögliche Erklärung für 82 gegenüber 81
Freundschaftspunkten. Der damalige Zufallszustand wurde nicht aufgezeichnet,
die Ursache bleibt deshalb offen. Die Spiel-ROM blieb unverändert.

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
## Prüfsumme des sicheren ROM-Bereichs (2026-12-16)

Der Build berechnet die Prüfsumme aus dem erzeugten ARM9-Bereich. Die bisher
übernommene Original-Prüfsumme passte nach den Änderungen im Bereich nicht mehr.
Der bekannte Verschlüsselungsanfang wird vor der Berechnung geprüft.
**31/31 Startprüfungen (100 %)** und **23/23 Strukturprüfungen (100 %)** bestanden.
Die gesamte Spielgleichheit bleibt ungeprüft. Ein Test auf echter Hardware fehlt.
Die neue ROM hat SHA-1 `7e5e334475a1bacd8811ae4b6e21c664147639a0`.

Der neue Build und die Referenz lieferten im Emulator bei identischen Eingaben **5/5 gleiche Bildmesspunkte (100 %)** innerhalb der ersten 16.000 Frames. Auch die gepackte Zwischendatei stimmte überein. Es gab keine RAM-Schreibzugriffe.

## Starter-Flags in Floaroma (2026-12-16)

**3/3 Flags (100 %)** sind im Skript jetzt benannt. `0x08C5` wird nach dem
gewonnenen Interviewkampf gesetzt. Beim nächsten Gespräch beginnt die Vergabe
mit Endivie. `0x0901` wird nach Endivie gesetzt und führt beim nächsten
Gespräch zu Feurigel. `0x0902` wird nach Feurigel gesetzt und führt zu
Karnimani. Bei genügend freien Teamplätzen läuft die Vergabe direkt weiter.
Bei vollem Team bleibt der bereits gesetzte Fortschritt erhalten.

Der neu gebaute ROM-Hash ist mit dem vorherigen Build identisch. Die Namen
ändern keine Spielbytes. Ein neuer Interviewdurchlauf war dafür nicht nötig.
