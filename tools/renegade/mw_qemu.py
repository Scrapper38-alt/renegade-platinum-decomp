#!/usr/bin/env python3
"""Run the repository's Metrowerks tools with qemu-i386 when native i386 is unavailable.

Usage: mw_qemu.py mwccarm -wrap:sdk 2.0/sp2p2 [compiler arguments]
Set MW_QEMU, MW_SYSROOT or MW_TOOLCHAIN to override the local paths.
"""

import os
import sys
from pathlib import Path


def main():
    root = Path(__file__).resolve().parents[2]
    tools = Path(os.environ.get("MW_TOOLCHAIN", root / "tools/metroskrew")).resolve()
    sysroot = Path(os.environ.get("MW_SYSROOT", root / ".toolchain/i686")).resolve()
    qemu = Path(os.environ.get("MW_QEMU", root / ".toolchain/qemu/usr/bin/qemu-i386-static")).resolve()
    tool, *args = sys.argv[1:]
    if tool not in ("mwccarm", "mwasmarm", "mwldarm"):
        raise SystemExit("expected mwccarm, mwasmarm or mwldarm")
    if args[:1] != ["-wrap:sdk"] or len(args) < 2:
        raise SystemExit("expected -wrap:sdk VERSION")
    # Nested subprojects may request SDK include sets. NitroSDK PCH files
    # require the sp1p2 compiler. The NitroSystem sp2 selection also uses
    # a distinct compiler. Legacy crypto SDK selections only affect
    # library headers, so retain the primary compiler for those.
    sdk_args = []
    remaining = []
    while args:
        arg, *args = args
        if arg == "-wrap:sdk":
            if not args:
                raise SystemExit("missing SDK version")
            version, *args = args
            if not version or any(char not in "0123456789abcdefghijklmnopqrstuvwxyz/._-" for char in version) or ".." in version:
                raise SystemExit("invalid SDK version")
            sdk_args.append(version)
        elif arg == "-wrap:noipa":
            continue
        elif arg.startswith("-wrap:"):
            raise SystemExit("unsupported wrapper option")
        else:
            remaining.append(arg)
    version = sdk_args[-1] if sdk_args[-1] in ("2.0/sp1p2", "2.0/sp2") else sdk_args[0]
    args = remaining
    config = tools / "share/metroskrew/sdk/ds" / version
    executable = tools / "bin" / (config / f"{tool}.exe.txt").read_text().strip()
    sdk = tools / "lib/metroskrew/sdk" / (config / "lib.txt").read_text().strip()
    includes = ["msl/MSL_C/MSL_ARM/Include", "msl/MSL_C/MSL_Common/Include",
                "msl/MSL_C/MSL_Common_Embedded/Math/Include", "msl/MSL_C++/MSL_ARM/Include",
                "msl/MSL_C++/MSL_Common/Include", "msl/MSL_Extras/MSL_Common/Include",
                "Profiler/include", "Runtime/Runtime_ARM/Runtime_NITRO/Common_Includes",
                "msl/MSL_Extras/MSL_ARM/Include"]
    libraries = ["msl/MSL_C/MSL_ARM/Lib", "msl/MSL_C++/MSL_ARM/Lib",
                 "msl/MSL_Extras/MSL_ARM/Lib", "Runtime/Runtime_ARM/Runtime_NITRO/Lib", "Mathlib/lib"]
    env = os.environ.copy()
    env["MWCIncludes"] = ";".join(str(sdk / path) for path in includes)
    env["MWLibraries"] = ";".join(str(sdk / path) for path in libraries)
    env["MWLibraryFiles"] = "MSL_C_NITRO_Ai_LE.a;MSL_Extras_NITRO_Ai_LE.a;MSL_CPP_NITRO_Ai_LE.a;FP_fastI_v5t_LE.a;NITRO_Runtime_Ai_LE.a"
    os.execve(qemu, [str(qemu), "-L", str(sysroot), str(executable), *args], env)


if __name__ == "__main__":
    main()
