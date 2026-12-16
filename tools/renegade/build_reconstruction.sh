#!/usr/bin/env bash
# Build the native reconstruction. Run from any directory.
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
cd "$root"
build=build-reconstruction
mode=qemu
setup_only=false
while (($#)); do
    case "$1" in
        --native) mode=native ;;
        --qemu) mode=qemu ;;
        --setup-only) setup_only=true ;;
        --help|-h)
            echo "Usage: $0 [BUILD_DIR] [--qemu|--native] [--setup-only]"
            exit 0 ;;
        --*) echo "Unknown option: $1" >&2; exit 2 ;;
        *) build=$1 ;;
    esac
    shift
done

# Use a locally provisioned Fedora toolchain when present. Installed host
# tools remain supported when this directory is absent.
local_root="$root/.toolchain/root"
if [[ -d "$local_root/usr" ]]; then
    export PATH="$root/.toolchain/bin:$PATH"
    for package_dir in "$local_root"/usr/lib/python*/site-packages; do
        [[ -d "$package_dir" ]] || continue
        export PYTHONPATH="$package_dir${PYTHONPATH:+:$PYTHONPATH}"
    done
    export BISON_PKGDATADIR="${BISON_PKGDATADIR:-$local_root/usr/share/bison}"
    export M4="${M4:-$root/.toolchain/bin/m4}"
    export PKG_CONFIG_PATH="$local_root/usr/lib64/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
    if [[ -x "$root/.toolchain/bin/pkgconf" ]]; then
        export PKG_CONFIG="${PKG_CONFIG:-pkgconf}"
        export PKG_CONFIG_FOR_BUILD="${PKG_CONFIG_FOR_BUILD:-pkgconf}"
    fi
fi

if [[ -f "$build/meson-private/coredata.dat" && ! -f "$build/build.ninja" ]]; then
    echo "Incomplete Meson build directory: $build. Choose a new build directory." >&2
    exit 1
fi
if [[ ! -f "$build/build.ninja" ]]; then
    python3 tools/scripts/lsfgen.py platinum.us/main.lsf.in --prefix-dir main.nef.p/ \
        --dest-lsf platinum.us/main.lsf --dest-c src/meson.build
    options=(--native-file meson/native.ini -Drevision=0)
    if [[ "$mode" == qemu ]]; then
        options+=(--cross-file meson/cross_qemu.ini)
    else
        if ! ( ulimit -c 0; exec "$root/tools/metroskrew/bin/mwccarm" -wrap:sdk 2.0/sp2p2 --version ) >/dev/null 2>&1; then
            echo "Native Metrowerks compiler cannot run. Use --qemu or check the SDK installation." >&2
            exit 1
        fi
        options+=(--cross-file meson/cross_unix.ini)
    fi
    if [[ -d "$local_root/usr/lib64/pkgconfig" ]]; then
        options+=("-Dbuild.pkg_config_path=$local_root/usr/lib64/pkgconfig")
    fi
    meson setup "$build" "${options[@]}"
fi

if [[ "$setup_only" == false ]]; then
    ninja -C "$build" -j "${BUILD_JOBS:-8}" pokeplatinum.us.nds
fi
