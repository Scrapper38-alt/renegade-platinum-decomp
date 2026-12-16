# Pokémon Renegade Platinum

Dieses Projekt rekonstruiert Pokémon Renegade Platinum v1.3.0 Complete auf Basis von [pret/pokeplatinum](https://github.com/pret/pokeplatinum). Spielregeln, Daten und Ereignisse werden in den Quellformaten des Projekts bearbeitet. Der aktuelle Stand ist eine Teilrekonstruktion. Die vollständige Übereinstimmung und die Spielbarkeit über den gesamten Spielverlauf sind noch offen.

## Bauen

Beim Renegade-Build werden die Prüfsummen des sicheren ROM-Bereichs und des
Headers nach dem Packen berechnet. Ändert sich der Verschlüsselungsanfang,
stoppt der Build zur Prüfung. Die fertige Datei heißt `pokeplatinum.us.nds`.
`pokeplatinum.us.packed.nds` ist eine Zwischendatei.

Die üblichen Voraussetzungen stehen in [INSTALL.md](INSTALL.md). Nach deren Einrichtung baut `make` standardmäßig die US-Revision 0 für die Rekonstruktion. Die ROM liegt anschließend unter `build/pokeplatinum.us.nds`.

Falls der native 32-Bit-Metrowerks-Compiler in der Umgebung mit `SIGSYS` endet, steht ein optionaler QEMU-Build zur Verfügung. Dafür werden zusätzlich `qemu-i386` oder `qemu-i386-static` und ein i686-Userspace mit dem 32-Bit-Glibc-Lader benötigt. Die Pfade lassen sich beim Aufruf setzen.

~~~bash
export MW_QEMU=/pfad/zu/qemu-i386-static
export MW_SYSROOT=/pfad/zum/i686-sysroot
python3 tools/scripts/lsfgen.py platinum.us/main.lsf.in --prefix-dir main.nef.p/ \
  --dest-lsf platinum.us/main.lsf --dest-c src/meson.build
meson setup build-qemu --cross-file meson/cross_qemu.ini --native-file meson/native.ini -Drevision=0
ninja -C build-qemu pokeplatinum.us.nds
~~~

`MW_SYSROOT` muss die Verzeichnisstruktur des i686-Userspace enthalten. Standardmäßig sucht der Runner QEMU unter `.toolchain/qemu/usr/bin/qemu-i386-static` und den Userspace unter `.toolchain/i686`. Die Metroskrew-SDK-Dateien müssen unter `tools/metroskrew` installiert sein. Der Generator vor `meson setup` erstellt die von Meson benötigten lokalen Quelldateilisten. Bei einem lokalen Host-Toolchain-Verzeichnis können außerdem die üblichen Meson- und pkg-config-Pfade erforderlich sein.

## Build-Hilfe

Nach Installation der Voraussetzungen kann der Build mit einem Aufruf starten.

~~~bash
tools/renegade/build_reconstruction.sh
~~~

Die Hilfe verwendet standardmäßig QEMU und erstellt `build-reconstruction`.
Mit `--native` wird der native Metrowerks-Compiler gewählt. Dafür muss die
Umgebung seine 32-Bit-Ausführung erlauben. Die Hilfe prüft dies vor der Einrichtung. Ein anderer
Buildordner kann als erstes Argument angegeben werden. `--setup-only` richtet
nur Meson ein. `BUILD_JOBS` steuert die Anzahl der parallelen Buildschritte
(Standardwert 8). Eine vorhandene Meson-Konfiguration wird weiterverwendet.

Ist `.toolchain/root` vorhanden, nutzt die Hilfe die lokale Fedora-Toolchain.
SDK und Subprojekte müssen wie oben beschrieben bereitstehen. Die Hilfe lädt
keine ROM und keinen Patch. Ein frischer Build mit dieser Hilfe absolvierte
14.018 Schritte und erzeugte SHA-1
`5634ae9a503dd593e70f9e4a2f0727975f522ecb`.

## Build aus einer frischen Kopie

Nach Einrichtung der oben beschriebenen Werkzeuge, des Metroskrew-SDK und der Meson-Subprojekte lassen sich die generierten Quelldateilisten und der Build neu erstellen. Für die QEMU-Umgebung gelten die oben genannten `MW_*`-Variablen. Falls `libpng` nur in einem lokalen Präfix installiert ist, muss dessen `pkgconfig`-Verzeichnis über `-Dbuild.pkg_config_path` angegeben werden.

~~~bash
python3 tools/scripts/lsfgen.py platinum.us/main.lsf.in --prefix-dir main.nef.p/ \
  --dest-lsf platinum.us/main.lsf --dest-c src/meson.build
meson setup build-clean --cross-file meson/cross_qemu.ini --native-file meson/native.ini -Drevision=0
ninja -C build-clean pokeplatinum.us.nds
~~~

### Lokale Fedora-Toolchain mit Sysroot

Falls der Host-Compiler wegen `libc_nonshared.a` oder Bison wegen `m4sugar.m4` abbricht, benötigt die lokal entpackte Fedora-Toolchain ihren Sysroot und die Bison-Daten. Für eine solche Installation kann ein kurzer Wrapper den Host-Compiler mit `--sysroot` starten. Ein kurzer Pfad ohne Leerzeichen zum Toolchain-Präfix erleichtert die Nutzung.

~~~bash
export TOOLROOT=/pfad/zur/fedora-toolchain
mkdir -p /tmp/renegade-host-tools
for compiler in gcc g++; do
  printf '#!/bin/sh\nexec "%s/usr/bin/%s" --sysroot="%s" "$@"\n' \
    "$TOOLROOT" "$compiler" "$TOOLROOT" > "/tmp/renegade-host-tools/$compiler"
  chmod +x "/tmp/renegade-host-tools/$compiler"
done
export PATH="/tmp/renegade-host-tools:$TOOLROOT/usr/bin:$PATH"
export PYTHONPATH="$TOOLROOT/usr/lib/python3.15/site-packages"
export LD_LIBRARY_PATH="$TOOLROOT/usr/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export BISON_PKGDATADIR="$TOOLROOT/usr/share/bison" M4="$TOOLROOT/usr/bin/m4"
export PKG_CONFIG="$TOOLROOT/usr/bin/pkgconf" PKG_CONFIG_FOR_BUILD="$TOOLROOT/usr/bin/pkgconf"
export PKG_CONFIG_SYSROOT_DIR="$TOOLROOT" PKG_CONFIG_PATH="$TOOLROOT/usr/lib64/pkgconfig"
~~~

Der Pfad zu Python-Paketen hängt von der installierten Python-Version ab. Die Meson-Subprojekte müssen lokal vorliegen, wenn `-Dwrap_mode=nodownload` verwendet wird. Die `MW_*`-Variablen aus dem QEMU-Abschnitt gelten weiterhin.

## Stand und Vergleich

[PROGRESS.md](PROGRESS.md) hält die Arbeitsschritte fest. [RECONSTRUCTION_MANIFEST.md](RECONSTRUCTION_MANIFEST.md) und das zugehörige JSON erfassen Änderungen und Nachweise. [VALIDATION_REPORT.md](VALIDATION_REPORT.md) enthält die Ergebnisse und offenen Prüfungen. Die aktuellen Quoten beziehen sich auf bytegleiche Archivmitglieder. Für die gesamte ROM ist bisher keine Gleichheit nachgewiesen.

Die Vergleichswerkzeuge liegen unter `tools/renegade/`. Die Architektur beschreibt [ARCHITECTURE.md](ARCHITECTURE.md). Basis-ROMs, Referenz-ROMs und lokale Buildausgaben gehören nicht in die Versionsverwaltung. Für die Referenz wird eine rechtmäßig bereitgestellte saubere Platinum-ROM mit dem offiziellen Patch verwendet.

## Renegade reconstruction checks

For the US Rev 0 source build, configure Meson with `-Drevision=0`. The default `-Drenegade_header=true` selects the reference header revision. Set it to false to use the original Rev 0 header. The optional `meson/cross_qemu.ini` runs the Metrowerks tools through `tools/renegade/mw_qemu.py` when native i386 execution is unavailable. The runner expects the installed Metroskrew SDK, qemu-i386-static and an i386 sysroot. Its paths can be overridden using `MW_TOOLCHAIN`, `MW_QEMU` and `MW_SYSROOT`.

`tools/renegade/audit_all_narcs.py TARGET_NITROFS REBUILT_NITROFS --output report.json` compares valid NARC members. `tools/renegade/run_libretro.py CORE_SO ROM --frames 16000 --inputs tools/renegade/intro_smoke_inputs.json --output test-output` runs the introductory smoke test with a separately installed DS libretro core. Use `--save` to load a raw cartridge save. See `VALIDATION_REPORT.md` for the tested scope.

Für US Rev 0 stellt `-Drenegade_archive_headers=true` (Standard) die GMIF-Längenfelder der drei betroffenen Archive entsprechend der Referenz ein. Die vollständigen Dateien und Member bleiben erhalten. Mit `false` werden die üblichen Archivlängen geschrieben.

### Eigenständigen Build prüfen

`make check-standalone BUILD=build` baut die ROM und prüft die Renegade-Buildoptionen sowie den Ninja-Abhängigkeitsgraphen auf ROM- und Patchdateien. Alternativ lässt sich `python3 tools/renegade/check_standalone_build.py build` für einen konfigurierten Build ausführen. Die Prüfung erfasst deklarierte Build-Eingaben. Verdeckte Dateizugriffe einzelner Werkzeuge werden dadurch nicht ausgeschlossen.

### ROM-Prüfung mit Make

`make check` prüft im Renegade-Standardmodus den DS-Header, die Dateigrenzen, die Overlay-Tabelle und die Struktur der NARC-Archive. Die Prüfung benötigt keine Referenz-ROM. Sie bestätigt keine vollständige Spielgleichheit. Für den direkten Referenzvergleich stehen die Werkzeuge unter `tools/renegade/` bereit. Bei deaktivierten Renegade-Optionen bleiben die ursprünglichen Prüfsummentests aktiv.
