# Pokémon Renegade Platinum

Dieses Projekt rekonstruiert Pokémon Renegade Platinum v1.3.0 Complete auf Basis von [pret/pokeplatinum](https://github.com/pret/pokeplatinum). Spielregeln, Daten und Ereignisse werden in den Quellformaten des Projekts bearbeitet. Der aktuelle Stand ist eine Teilrekonstruktion. Die vollständige Übereinstimmung und die Spielbarkeit über den gesamten Spielverlauf sind noch offen.

## Bauen

Die üblichen Voraussetzungen stehen in [INSTALL.md](INSTALL.md). Nach deren Einrichtung lässt sich die US-Fassung mit `ROM_REVISION=0 make` bauen. Die ROM liegt anschließend unter `build/pokeplatinum.us.nds`.

Falls der native 32-Bit-Metrowerks-Compiler in der Umgebung mit `SIGSYS` endet, steht ein optionaler QEMU-Build zur Verfügung. Dafür werden zusätzlich `qemu-i386` oder `qemu-i386-static` und ein i686-Userspace mit dem 32-Bit-Glibc-Lader benötigt. Die Pfade lassen sich beim Aufruf setzen.

~~~bash
export MW_QEMU=/pfad/zu/qemu-i386-static
export MW_SYSROOT=/pfad/zum/i686-sysroot
meson setup build-qemu --cross-file meson/cross_qemu.ini --native-file meson/native.ini -Drevision=0
ninja -C build-qemu pokeplatinum.us.nds
~~~

`MW_SYSROOT` muss die Verzeichnisstruktur des i686-Userspace enthalten. Standardmäßig sucht der Runner QEMU unter `.toolchain/qemu/usr/bin/qemu-i386-static` und den Userspace unter `.toolchain/i686`. Bei einem lokalen Host-Toolchain-Verzeichnis können außerdem die üblichen Meson- und pkg-config-Pfade erforderlich sein. Der QEMU-Pfad verwendet die im Repository vorhandene Metrowerks-SDK-Konfiguration.

## Stand und Vergleich

[PROGRESS.md](PROGRESS.md) hält die Arbeitsschritte fest. [RECONSTRUCTION_MANIFEST.md](RECONSTRUCTION_MANIFEST.md) und das zugehörige JSON erfassen Änderungen und Nachweise. [VALIDATION_REPORT.md](VALIDATION_REPORT.md) enthält die Ergebnisse und offenen Prüfungen. Die aktuellen Quoten beziehen sich auf bytegleiche Archivmitglieder. Für die gesamte ROM ist bisher keine Gleichheit nachgewiesen.

Die Vergleichswerkzeuge liegen unter `tools/renegade/`. Die Architektur beschreibt [ARCHITECTURE.md](ARCHITECTURE.md). Basis-ROMs, Referenz-ROMs und lokale Buildausgaben gehören nicht in die Versionsverwaltung. Für die Referenz wird eine rechtmäßig bereitgestellte saubere Platinum-ROM mit dem offiziellen Patch verwendet.
