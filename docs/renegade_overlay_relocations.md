# Overlay-Relokationen prüfen

Aufruf aus dem Repository mit sauberer US-ROM, lokalem Build und Renegade-Referenz:

```sh
python3 tools/renegade/audit_symbol_relocations.py \
  '../Pokemon - Platinum Version (USA).nds' \
  build-verify-final/pokeplatinum.us.nds \
  '../reference-material/reference-roms/Renegade Platinum v1.3.0 Complete US Rev 0.nds' \
  build-verify-final/main.nef.xMAP platinum.us/main.lsf.in \
  --output .toolchain/tmp/overlay-symbol-relocations-sdk-final.json
```

Das Werkzeug untersucht die vom bisherigen Vergleich ungeklärten Halbwortstellen in Overlays, die zwischen Clean und Renegade gleich sind und im Build dieselbe Länge haben. ROMs bleiben unverändert.

Bei ARM-Aufrufen und initialisierten Zeigern wird das gesamte lokale Zielsymbol (8 bis 4.096 Byte) mit den Bytes am ermittelten Referenzziel verglichen. Die Referenz hat keine Symbolkarte; gleiche Bytes belegen den Inhalt, nicht den Symbolnamen. BSS enthält keine initialisierten Daten. Diese Verweise werden anhand der lokalen Symbolkarte und des unveränderten Clean/Referenz-Worts gesondert als erschlossene Zuordnung geführt. Bei Overlay-BSS müssen beide Adressen zusätzlich im jeweiligen BSS-Bereich liegen.

Für SDK-Routinen kann der Vergleich außerdem unterschiedliche ARM-BL-Befehle und Literale in Datenbereichen verfolgen. Jede abweichende Stelle muss auf ein bekanntes, vollständig vergleichbares Symbol führen. Die ARM- und Datenbereiche stammen aus den `$a`- und `$d`-Markierungen der lokalen Symbolkarte. Der Vergleich endet bei unbekannten Zielen, BSS, anderen Befehlsänderungen oder nach sechs Ebenen beziehungsweise 128 Symbolpaaren. Gleiche Befehlswörter bleiben im Vergleich unverändert. Die Prüfung belegt die erkannten Relokationsmuster und keine vollständige Ausführungsäquivalenz.

Für Build `5634ae9a`:

| Zuordnung | Byte |
| --- | ---: |
| ARM-BL mit gleichen Zielsymbolbytes | 3.266 |
| ARM9-Zeiger mit gleichen Zielsymbolbytes | 150 |
| ARM-BL mit intern verglichenen SDK-Relokationen | 152 |
| ARM9-Zeiger mit intern verglichenen SDK-Relokationen | 6 |
| Haupt-BSS, erschlossen | 740 |
| Overlay-BSS, erschlossen | 4.338 |
| Offen | 2.240 |

Die Prüfung misst keine ROM-Gleichheit. Sie schließt die fünf durch Renegade geänderten Overlays und Overlays mit abweichender Länge aus.
