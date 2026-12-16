# Pokémon Renegade Platinum – Dekompilations-Rekonstruktion

Dieses Repository ist ein **privater Prüfstand** für die native Rekonstruktion von
**Pokémon Renegade Platinum v1.3.0 Complete** auf Basis von
[pret/pokeplatinum](https://github.com/pret/pokeplatinum)
(Basiscommit `79f40c44924565dc1e88a498db9728f633dabe01`).

> **Hinweis:** Dieser Stand wurde mit **OpenAI Codex** erstellt und ist noch nicht
> öffentlich. Das Repository enthält **keine ROMs, keine Patches, keine
> Speicherstände, keine Build-Verzeichnisse, keine Toolchain und kein
> Referenzmaterial**. Für einen Build oder den Patch wird eine rechtmäßig
> erworbene, saubere Pokémon-Platinum-ROM benötigt.

Der aktuelle Stand ist eine **Teilrekonstruktion**. Die Spieldaten und Archive sind
weitgehend bytegleich zum Referenz-ROM, aber die gesamte ROM ist **nicht**
byteidentisch. Ein vollständiger natürlicher Durchlauf, physische DS-Hardware und
vollständige semantische Äquivalenz sind weiterhin offen. Es wird bewusst **keine
globale Fortschritts- oder Gleichheitsquote** behauptet.

## Download / Patch

Unter **Releases** (GitHub-Bereich „Releases“/Downloads) liegt der Patch:

- `renegade-platinum-v1.3.0-reconstruction.xdelta`
- Größe: 1.789.579 Bytes
- SHA-256: `a970ed11354ce003804f764739aab32a2e5d31b038c13e6738c56fd5460bf211`
- Format: xdelta3 (erstellt mit xdelta3 3.1.0)

Der Patch erwartet die saubere **Pokémon Platinum US Rev 0** (No-Intro 3541) und
erzeugt die hier beschriebene Rekonstruktions-ROM.

| Eingabe | Wert |
| --- | --- |
| Saubere Platinum-ROM | `Pokemon - Platinum Version (USA).nds` |
| Größe | 134.217.728 Bytes (128 MiB) |
| SHA-1 | `ce81046eda7d232513069519cb2085349896dec7` |
| SHA-256 | `ede62292aa7f7014ff27d42097e769753380531739889c29b968b67b80f80678` |

Anwenden (Beispiel unter Linux):

```bash
xdelta3 -d -s "Pokemon - Platinum Version (USA).nds" \
  renegade-platinum-v1.3.0-reconstruction.xdelta pokeplatinum.us.nds
```

Die erzeugte ROM muss exakt diese Werte haben:

| Ausgabe | Wert |
| --- | --- |
| Datei | `pokeplatinum.us.nds` |
| Größe | 134.217.728 Bytes (128 MiB) |
| SHA-1 | `7e5e334475a1bacd8811ae4b6e21c664147639a0` |
| SHA-256 | `e890e2a285dd96f56ab51e5bab3cf3c715f26e4995618200a66418b344a84e19` |
| Header | Titel `POKEMON PL`, Code `CPUE`, Revision 1 |

Der Patch wurde nach dem Erzeugen gegen die saubere ROM angewendet und mit `cmp`
gegen den Build geprüft; das Ergebnis ist bytegleich mit dem Build.

## Bytegleichheit und verbleibende Unterschiede

Verglichen wurde der finale Build (`build-verify-final/pokeplatinum.us.nds`,
SHA-1 `7e5e334475a1bacd8811ae4b6e21c664147639a0`) mit der Referenz-ROM
(Renegade Platinum v1.3.0 Complete, SHA-1
`d4ee068b7e0a19a848436369f145e3154afe13ca`, SHA-256
`c76667d191a8c9032ced5650ba87206d5286102c83fb85bb7226484283bbf72c`,
Größe 104.923.028 Bytes).

### Was bytegleich ist

| Bereich | Ergebnis |
| --- | --- |
| NitroFS-Dateien außerhalb der Overlays | **339/339 bytegleich** |
| NARC-Archive | **214/214 Archive roh bytegleich** |
| Gültige NARC-Mitglieder | **53.301/53.301 bytegleich** (100 %) |
| Geänderte NARC-Mitglieder gegenüber sauberem Platinum | **6.492/6.492 bytegleich** |
| Geänderte Skript-Mitglieder in `scr_seq.narc` | **215/215 bytegleich** |
| Dateipfade / FAT-Zuordnung | 0 fehlende oder zusätzliche Datei-IDs, 0 Pfadabweichungen, 0 Unterschiede bei sonstigen Nicht-NARC-Dateien |
| ARM7 | **bytegleich** |

Die 53.301 gültigen NARC-Mitglieder enthalten auch 32 Einträge, die hinter der
deklarierten GMIF-Länge, aber innerhalb der tatsächlichen NitroFS-Datei liegen.
Der Vergleich berücksichtigt diese Dateigrenzen, weil das Spiel die Mitglieder
über FAT-Offsets liest. Es gibt keine Zieleinträge außerhalb der Dateien und keine
ungültigen Ziel-Einträge mehr.

### Was nicht bytegleich ist

| Bereich | Ergebnis / Ursache |
| --- | --- |
| Gesamte ROM | **Nicht bytegleich.** Andere SHA-1-/SHA-256-Hashes und andere Dateigröße (Build 128 MiB, Referenz ca. 100 MiB). |
| Header / sicherer Bereich | Beide Header melden Revision 1. Die Prüfsumme des sicheren Bereichs wurde nach dem Packen neu berechnet: Build `60eb`, Referenz `f8b8`. Die Start-/Headerprüfungen bestehen 31/31. |
| ARM9 | Roh unterschiedlich. 94/94 identifizierte ARM9-Patchgruppen gegenüber sauberem Platinum sind zugeordnet; 6 Datensymbole mit 15.078 Bytes stimmen exakt. Ausgewählte Routinen stimmen nach Normalisierung der Aufrufadressen überein, der gesamte ARM9 ist aber nicht als semantisch identisch bewiesen. Im Encounter-Aufrufgraphen sind 554/643 ARM9-Ziele (86,16 %) abgeglichen, 89 bleiben offen. |
| Overlays | 6/122 Overlays sind roh bytegleich, **116/122 unterscheiden sich roh**. Die Overlay-Metadaten (u. a. Ladeadressen) unterscheiden sich bei 121/122 Einträgen. Von 924 benannten Overlay-Symbolen sind 761 abgeglichen, 158 ungeklärt und 3 ausgeschlossen. |
| Overlays 61, 66 und 97 | Diese drei Overlays haben im Build andere Längen als in der Referenz und in der sauberen Platinum-ROM: 61 ist 96 Bytes kürzer, 66 ist 32 Bytes kürzer, 97 (Hauptmenü/GBA-Migration) ist 1.280 Bytes kürzer. Die Abweichung stammt aus dem Decomp-Build und nicht aus einer Renegade-spezifischen Änderung. |
| Overlay-Rohdiagnose | Bei den 114 gleich langen, zwischen sauberem Platinum und Referenz unveränderten Overlays sind 2.190.252 Bytes direkt gleich; 167.052 Bytes sind Thumb-Aufrufe mit gleichem absolutem Ziel, 51.832 Bytes mögliche interne Zeigerverschiebungen, 34.564 Bytes ungeklärte Aufrufmuster und 10.892 Bytes sonstige ungeklärte Unterschiede. Das ist eine Musteranalyse auf gemischten Code-/Datenbereichen, kein Semantikbeweis. |
| Komprimierte/animierte Container | Die 501/501 über die FAT erreichbaren Animationsmitglieder stimmen überein; das GMIF-Größenfeld von `wazaeffect/we.arc` weicht in zwei Bytes ab (Referenz deklariert 1.104 Bytes weniger als die physische Datei; der Build behält den regulären Archivkopf). |

**Warum unterscheiden sich die Hashes?** Einerseits durch die bewusst neu
berechnete Secure-Area-/Header-Prüfsumme und die andere ROM-Größe/Anordnung,
andererseits durch den Metrowerks-Build von ARM9 und Overlays: Adressen,
Relokationen, Linker-Layout und teilweise erzeugter Code unterscheiden sich roh.
Die NitroFS-Spieldaten sind davon getrennt zu betrachten und oben einzeln
aufgeführt. `audit_rom_equivalence.py` endet deshalb absichtlich mit Status 1,
obwohl alle gültigen NARC-Payloads übereinstimmen.

## Was getestet wurde

Die ausführlichen Einzelnachweise stehen in [PROGRESS.md](PROGRESS.md),
[VALIDATION_REPORT.md](VALIDATION_REPORT.md) sowie
[RECONSTRUCTION_MANIFEST.md](RECONSTRUCTION_MANIFEST.md) und
[RECONSTRUCTION_MANIFEST.json](RECONSTRUCTION_MANIFEST.json). Die folgenden
Angaben fassen den geprüften Umfang zusammen; sie sind **keine** globale
Spielgleichheitsquote.

### Build und Struktur

- Frischer Quellbuild mit QEMU/Metrowerks und lokalen Abhängigkeiten:
  **14.018/14.018 Buildschritte** erfolgreich. Der Build war reproduzierbar
  bytegleich zu seinem vorherigen Build (SHA-1
  `5634ae9a503dd593e70f9e4a2f0727975f522ecb`, vor der abschließenden
  CRC-Anpassung).
- Finaler Build nach Neuberechnung der sicheren ROM-Prüfsumme:
  **31/31 Start-/Headerprüfungen**, **23/23 Strukturprüfungen**,
  **7/7 Werkzeugtests** und `make check` mit 23/23 Prüfungen, 214 Archiven und
  53.301 Mitgliedern bestanden.
- Standalone-Buildprüfung: keine ROM- oder Patchdateien im deklarierten
  Ninja-Abhängigkeitsgraphen (deklarierte Eingaben; keine vollständige
  Laufzeitüberwachung externer Werkzeuge).
- Änderungsprüfung: **1.568/1.568 geänderte versionierte Binärdateien** sind
  gültige PNGs oder zugehörige 4-Byte-Sprite-Schlüssel (1.067 PNGs,
  501 Schlüssel).
- `make check` und Werkzeugtests prüfen Struktur, Header, Dateigrenzen,
  Overlay-Tabelle und NARC-Aufbau; sie ersetzen keinen vollständigen
  Funktionsbeweis.

### Daten, Grafik und Code-Vergleiche

- **ROM-Vergleich:** 214/214 NARC-Archive roh bytegleich, 53.301/53.301 gültige
  Mitglieder bytegleich, 0 Pfad-/Datei-/Nicht-NARC-Abweichungen; ARM7 gleich,
  ARM9 und 116/122 Overlays roh verschieden.
- **Skripte:** 215/215 geänderte Skript-Mitglieder bytegleich; alle gültigen
  Einträge geprüft, keine fehlenden Zielindizes.
- **Trainer-Grafiken:** 525/525 Mitglieder von `trfgra.narc` bytegleich.
- **Kampf-/Engine-Routinen (nach Adressnormalisierung bzw. Ausführung):**
  - Typenwirkung: 708/708 Instruktionsbytes, 990 Typentabellen-Bytes und
    **5.832/5.832** Angriffs-/Verteidigungskombinationen im kompilierten Code.
  - Schadensberechnung: 3.128/3.128 Bytes, 12/12 direkte Helfer (3.266 Bytes),
    9/9 Helfer der zweiten Ebene (730 Bytes), 3/3 der dritten Ebene (474 Bytes).
  - Kritische Treffer: 268/268 Bytes, 5/5 Raten, 5 direkte Overlay-Helfer.
  - Speichertabelle: 38/38 IDs/Blockzuordnungen und 76/76 Callback-Körper.
  - Encounter-Graph: 37/37 native Routinen, 47 externe ARM9-Routinen bytegleich,
    7/7 Overlay-6-Helfer; 554/643 ARM9-Ziele abgeglichen.
  - Kraftreserve: **16.384/16.384** Fälle im Feld, **16.384/16.384** im Kampf,
    **16.384/16.384** in der Trainer-KI und **4.096/4.096** in der
    KI-Schadensberechnung.
  - Erfahrung/Level: **2.400/2.400** Fälle, 8 Wachstumstabellen bytegleich.
  - GTS-Levelsuche: **20.402/20.402** Fälle; GTS-Levelauswahl: 23/23
    Auswahlen und Rückabbildung.
  - Honigbäume: 7/7 Auswahl-/Zeitroutinen, 18/18 Tabelleneinträge, 19/19
    Aufrufstellen.
  - Freundschaft beim Gehen: 3/3 Routinen und 30 Tabellenbytes nach
    Adressprüfung.
  - Wireless-Distribution: 66.564 Zustands-/Argumentpaare.
  - Weitere geprüfte Bereiche: Fähigkeiten, Evolution, Trainerpartys,
    Trainer-KI, Item-Effekte, kritische Treffer, Geldverlust,
    Schadensschwankung, Speicher-/Kampf-/Item-Tabellen und zahlreiche
    verschobene Zeiger und Aufrufziele.
- **Verfügbarkeit/Quellprüfungen:** 48/48 ausgewählte Entwicklungsregeln mit
  Item haben mindestens einen sichtbaren, geskripteten oder Marktkandidaten;
  30/48 haben einen versteckten Fundstellenkandidaten, 26/48 einen
  Marktkandidaten. Das prüft keine Storybedingungen oder tatsächliche
  Begehbarkeit.

### Emulator- und Laufzeittests (melonDS DS 1.4.0)

- **Einleitungs-Smoke-Test:** Build, gepackte Zwischendatei und Referenz liefen
  jeweils 16.000 Frames mit denselben Eingaben; **5/5 Bildmesspunkte** stimmten
  überein, keine RAM-Schreibzugriffe.
- **Spielstand-Kompatibilität:** Referenz- und Build-Spielstände lassen sich in
  beide Richtungen laden und speichern; 9/9 geprüfte Kategorien, gültige
  Prüfsummen. PC-Test mit 540/540 erhaltenen Plätzen. PC-Einstellungen und
  Fachnamen: 10/10 Kategorien je Richtung.
- **Story-/Spielabschnitte mit vorbereiteten Spielständen:** u. a. Starterwahl,
  Sandgem-Labor/Paket, Route 202 (inkl. Fangvorführung), Route 203, Erzelingen
  (Mine, Arena, Roark), Ewigenau (VM01, Arena/Gardenia, Galaktik-Gebäude,
  Jupiter, Mondstein, Fossilgeschenk), Arenen (8/8 Leiter in beiden ROMs
  gewonnen), Liga (5/5 Kämpfe einschließlich Cynthia; mit festem Uhrzeitmodus
  in einem vorbereiteten Lauf bytegleicher Spielstand), Steven-Postgame
  (10/10 Kategorien und bytegleiche Spielstände in einem Lauf ohne
  Seed-Injektion), Mewtwo, Ho-Oh, Giratina, Fossilwiederbelebung (7/7),
  Item-/Tausch-/Stein-Evolutionen (45/45 positive Item-Fälle, 13/13
  Tausch-Alternativen, 7/7 Eevee-Zweige), Ei-/Schritt- und
  Freundschaftsmechaniken, GTS-Levelanzeige, Pal Park, Schleiede-Szenen und
  weitere gezielte Abläufe.
- **Bekannte offene oder abweichende Laufzeitbeobachtungen:**
  - Ein Schleiede-Lagerschlüssel-Szenenlauf hatte 2/4 abweichende
    Bildstichproben (784/98.304 = 0,80 % bzw. 860/98.304 = 0,87 % Pixel,
    oberer rechter Bereich). Ein Kontrolllauf derselben Referenz-ROM wich bei
    anderen Frames ebenfalls ab; die Ursache ist ungeklärt.
  - Beim Route-202-Tutorial/den Trainingsläufen wurden unterschiedliche
    Eingaben benötigt; drei Variablen, ein Flag, KP, Erfahrung und Freundschaft
    unterschieden sich. Die Ursache ist offen.
  - Bei einzelnen Kämpfen (z. B. Route-203-Rivale) unterschieden sich
    Zuganzahl/AP; bei manchen Speicherständen wichen tägliche Zufallswerte
    (Tageslevel, Villa-Besucher/Nachricht) ab und werden gesondert ausgewiesen.
  - Ein archivierter Wilder-Begegnungs-Lauf auf Route 202 ließ sich mit den
    erhaltenen Eingaben/Spielständen nicht reproduzieren; die
    Zufallsbegegnungs-Abweichung ist nicht abschließend geklärt.
  - Kein vollständiger natürlicher Durchspiellauf, keine physische
    DS-Hardwareprüfung und keine vollständige Audio-Wiedergabeprüfung.
  - ARM9 und 116/122 Overlays sind roh unterschiedlich; vollständige
    semantische Äquivalenz ist nicht bewiesen.

## Bauen

Die üblichen Voraussetzungen stehen in [INSTALL.md](INSTALL.md). Der
Renegade-Build berechnet nach dem Packen die Prüfsummen des sicheren
ROM-Bereichs und des Headers. Ändert sich der Verschlüsselungsanfang, stoppt
der Build zur Prüfung. Die fertige Datei heißt `pokeplatinum.us.nds`;
`pokeplatinum.us.packed.nds` ist eine Zwischendatei.

Nach Einrichtung der Voraussetzungen baut `make` standardmäßig die
US-Revision 0 für die Rekonstruktion. Die ROM liegt anschließend unter
`build/pokeplatinum.us.nds`. Alternativ:

```bash
tools/renegade/build_reconstruction.sh
```

Die Hilfe verwendet standardmäßig QEMU und erstellt `build-reconstruction`.
Mit `--native` wird der native Metrowerks-Compiler gewählt; `BUILD_JOBS`
steuert die Parallelität. Ist `.toolchain/root` vorhanden, nutzt die Hilfe die
lokale Fedora-Toolchain. Die Hilfe lädt keine ROM und keinen Patch.

Für eine QEMU-Umgebung gelten `MW_QEMU` und `MW_SYSROOT`; die
Metroskrew-SDK-Dateien müssen unter `tools/metroskrew` installiert sein und
die Meson-Subprojekte lokal vorliegen. Ein frischer Build aus einer Kopie:

```bash
python3 tools/scripts/lsfgen.py platinum.us/main.lsf.in --prefix-dir main.nef.p/ \
  --dest-lsf platinum.us/main.lsf --dest-c src/meson.build
meson setup build-clean --cross-file meson/cross_qemu.ini --native-file meson/native.ini -Drevision=0
ninja -C build-clean pokeplatinum.us.nds
```

Für US Rev 0 wählt `-Drenegade_header=true` (Standard) die Referenz-Header-Revision;
`-Drenegade_archive_headers=true` (Standard) stellt die GMIF-Längenfelder der drei
betroffenen Archive wie in der Referenz ein. `-Drenegade_header=false` bzw.
`-Drenegade_archive_headers=false` schalten die Anpassungen ab. Details zu
Toolchain-Ausweichpfaden, `make check`, `make check-standalone` und den
Vergleichswerkzeugen stehen in [ARCHITECTURE.md](ARCHITECTURE.md) und
[VALIDATION_REPORT.md](VALIDATION_REPORT.md).

## Vergleichswerkzeuge und Repository-Regeln

- `tools/renegade/audit_rom_equivalence.py BUILD_ROM REFERENZ_ROM --output bericht.json`
  vergleicht Datei-IDs, NARC-Payloads und Overlay-Rohdaten.
- `tools/renegade/audit_all_narcs.py TARGET_NITROFS REBUILT_NITROFS --output bericht.json`
  vergleicht gültige NARC-Mitglieder.
- `tools/renegade/audit_overlay_relocations.py SAUBERE_ROM BUILD_ROM REFERENZ_ROM --output bericht.json`
  analysiert die Overlay-Unterschiede.
- `tools/renegade/run_libretro.py CORE_SO ROM --frames 16000 --inputs tools/renegade/intro_smoke_inputs.json --output test-output`
  führt den Einleitungs-Smoke-Test mit einem separat installierten DS-libretro-Core
  (z. B. melonDS DS) aus.
- Basis-ROMs, Referenz-ROMs, Patches, Speicherstände, Build-Ausgaben, Toolchains
  und Testartefakte gehören **nicht** in die Versionsverwaltung und sind in
  `.gitignore` ausgeschlossen.

## Quellen und Credits

- Pokémon und Pokémon Platinum gehören ihren jeweiligen Rechteinhabern.
- Renegade Platinum wurde von **Drayano** erstellt.
- Grundlage der Dekompilation ist [pret/pokeplatinum](https://github.com/pret/pokeplatinum).
- Die Emulationstests verwenden einen separat bereitgestellten
  [melonDS-DS-Core](https://docs.libretro.com/library/melonds_ds/).
- Dieser Stand wurde mit **OpenAI Codex** erstellt.
- Dieses Repository enthält keine ROMs und ist kein eigenständig spielbares Spiel.
