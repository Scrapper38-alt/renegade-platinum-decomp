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

Bei ARM-Aufrufen und initialisierten Zeigern wird das gesamte lokale Zielsymbol (4 bis 4.096 Byte bei Datensymbolen, sonst 8 bis 4.096 Byte) mit den Bytes am ermittelten Referenzziel verglichen. Die Referenz hat keine Symbolkarte; gleiche Bytes belegen den Inhalt, nicht den Symbolnamen. BSS enthält keine initialisierten Daten. Diese Verweise werden anhand der lokalen Symbolkarte und des unveränderten Clean/Referenz-Worts gesondert als erschlossene Zuordnung geführt. Bei Overlay-BSS müssen beide Adressen zusätzlich im jeweiligen BSS-Bereich liegen.

Für SDK-Routinen kann der Vergleich außerdem unterschiedliche ARM-BL-Befehle und Literale in Datenbereichen verfolgen. Jede abweichende Stelle muss auf ein bekanntes, vollständig vergleichbares Symbol führen. Für SDK- und MSL-Routinen können zusätzlich BSS-Verweise als erschlossen gelten. Der Prüfer nutzt dazu direkte, übereinstimmende Overlay-Literalpaare oder zwei umgebende, widerspruchsfreie Anker mit gleicher Verschiebung und höchstens 32 KiB Abstand. Diese Zuordnung beweist keine Identität der Ziel-BSS-Symbole. Initialisierte Datensymbole werden bis 64 KiB vollständig verglichen. Die ARM- und Datenbereiche stammen aus den `$a`- und `$d`-Markierungen der lokalen Symbolkarte. Der Vergleich endet bei unbekannten Zielen, BSS, anderen Befehlsänderungen oder nach sechs Ebenen beziehungsweise 128 Symbolpaaren. Gleiche Befehlswörter bleiben im Vergleich unverändert. Die Prüfung belegt die erkannten Relokationsmuster und keine vollständige Ausführungsäquivalenz.

Für Build `5634ae9a`:

| Zuordnung | Byte |
| --- | ---: |
| Gleiche Zielsymbolbytes, einschließlich Datentabellen | 3.504 |
| Intern verglichene SDK- und MSL-Relokationen | 906 |
| SDK- und MSL-Relokationen mit erschlossenem BSS | 892 |
| Haupt-BSS, erschlossen | 740 |
| Overlay-BSS, erschlossen | 4.338 |
| Zielsymbol in anderem Overlay als Kandidat | 312 |
| Ohne Zuordnung | 200 |

Von 10.892 Bytes sind 3.504 über gleiche Zielsymbolbytes und 906 über interne Relokationsvergleiche zugeordnet. Weitere 5.970 beruhen auf BSS-Annahmen. Für 312 gibt es bytegleiche Zielsymbol-Kandidaten in anderen Overlays. Welche davon zur Laufzeit geladen sind, bleibt offen. Die Zuordnung ist keine globale Umsetzungsquote.

Die Prüfung misst keine ROM-Gleichheit. Sie schließt die fünf durch Renegade geänderten Overlays und Overlays mit abweichender Länge aus.


## Funktionszeiger in Literalen

PC-relative Literalwerte dürfen auf verschobene ARM9-Funktionen zeigen, wenn
das ARM/Thumb-Bit gleich bleibt und der gesamte benannte Funktionsinhalt
übereinstimmt. Die Literalstelle muss im Datenbereich liegen und von einem
passenden Ladebefehl referenziert werden. Der Vergleich ergibt für Overlays
61, 66 und 97 insgesamt 761/924 zugeordnete Symbole, 160 ungeklärte und drei
ausgeschlossene. Die Prüfung umfasst keine transitive Verhaltensgarantie.


## BSS-Annahmen im Hauptmenü

Zwischen zwei explizit benannten BSS-Ankern mit gleicher Verschiebung dürfen
lückenlos angeordnete Symbole bis höchstens 256 Byte Abstand erschlossen
werden. Die Ausgabe führt davon abhängige Funktionen getrennt unter
`inferred_bss`. Für zwei Funktionen in Overlay 97 reicht diese Annahme aus.
Die Referenz enthält keine BSS-Symbolnamen, daher bleibt die Zuordnung offen.
