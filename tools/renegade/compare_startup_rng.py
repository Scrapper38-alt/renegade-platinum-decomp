#!/usr/bin/env python3
"""Compare startup RNG transitions at equal VBlank counts in libretro traces."""

import argparse
import json
from pathlib import Path
import struct

from verify_engine_reconstruction import arm9_image, thumb_call_targets


def rng_addresses(image, base, init_offset=0x1028):
    """Resolve the US InitRNG seed store and its System literal from ARM9."""
    init = image[init_offset:init_offset + 68]
    if len(init) != 68:
        raise ValueError("Truncated InitRNG")
    calls = list(thumb_call_targets(init, base + init_offset))
    if len(calls) != 3:
        raise ValueError("Unexpected InitRNG call structure")
    seed_offset = calls[-1][1] - base
    if not 0 <= seed_offset <= len(image) - 8:
        raise ValueError("Seed setter outside ARM9")
    load, store, ret = struct.unpack_from("<HHH", image, seed_offset)
    if load & 0xf800 != 0x4800 or store & 0xf800 != 0x6000 or ret != 0x4770:
        raise ValueError("Unexpected seed setter instructions")
    base_reg = (load >> 8) & 7
    if (store >> 3) & 7 != base_reg or store & 7 != 0:
        raise ValueError("Unexpected seed store registers")
    literal = ((seed_offset + 4) & ~3) + (load & 0xff) * 4
    seed_base = struct.unpack_from("<I", image, literal)[0]
    seed_address = seed_base + ((store >> 6) & 31) * 4
    system_address = struct.unpack_from("<I", init, 64)[0]
    if not all(0x02000000 <= address < 0x02400000 and address % 4 == 0
               for address in (seed_address, system_address)):
        raise ValueError("Unexpected RAM address")
    # System.vblankCounter is at offset 0x2c in include/system.h.
    return {"rng": seed_address, "vblank": system_address + 0x2c}


def transitions(observations, first, last):
    """Return observed RNG changes indexed by VBlank, including the first sample."""
    if first < 0 or last < first:
        raise ValueError("Invalid VBlank interval")
    result = []
    previous = None
    observed_vblanks = set()
    for frame, row in sorted(observations.items(), key=lambda pair: int(pair[0])):
        rng, vblank = row["rng"], row["vblank"]
        if rng is None or vblank is None or not first <= vblank <= last:
            continue
        observed_vblanks.add(vblank)
        if rng != previous:
            result.append((vblank, rng))
            previous = rng
    if not result:
        raise ValueError("No observations in requested interval")
    if len(observed_vblanks) != last - first + 1:
        raise ValueError("Trace does not cover every requested VBlank")
    return result


def compare(left, right, first, last):
    a, b = (transitions(trace["memory_observations"], first, last) for trace in (left, right))
    differences = [{"index": i, "built": a[i] if i < len(a) else None,
                    "reference": b[i] if i < len(b) else None}
                   for i in range(max(len(a), len(b)))
                   if (a[i] if i < len(a) else None) != (b[i] if i < len(b) else None)]
    return {"first_vblank": first, "last_vblank": last, "built_transitions": len(a),
            "reference_transitions": len(b), "matching": not differences,
            "differences": differences}


def seed_event(trace, value, first_vblank, last_vblank):
    """Find the first observed seed value and subtract its sampled VBlank."""
    for frame, row in sorted(trace["memory_observations"].items(), key=lambda pair: int(pair[0])):
        if row["rng"] == value and row["vblank"] is not None and first_vblank <= row["vblank"] <= last_vblank:
            return {"frame": int(frame), "vblank": row["vblank"], "seed": value,
                    "seed_minus_vblank": (value - row["vblank"]) & 0xffffffff}
    raise ValueError("Seed value not found in requested interval")


def draw_progress(trace, first, last, max_steps=256):
    """Count observable LCG advances, stopping on an unrecognized reseed."""
    if max_steps < 1:
        raise ValueError("Maximum step count must be positive")
    transitions(trace["memory_observations"], first, last)
    samples = {}
    for frame, row in sorted(trace["memory_observations"].items(), key=lambda pair: int(pair[0])):
        if row["rng"] is not None and row["vblank"] is not None and first <= row["vblank"] <= last:
            samples[row["vblank"]] = row["rng"]
    progress = {}
    previous = samples[first]
    count = 0
    for vblank, value in sorted(samples.items()):
        if value != previous:
            candidate = previous
            for steps in range(1, max_steps + 1):
                candidate = (candidate * 1103515245 + 24691) & 0xffffffff
                if candidate == value:
                    count += steps
                    break
            else:
                raise ValueError(f"Unrecognized RNG change at VBlank {vblank}")
        progress[vblank] = count
        previous = value
    return samples[first], progress


def compare_draws(left, right, first, last, max_steps=256):
    (seed_a, a), (seed_b, b) = (draw_progress(trace, first, last, max_steps) for trace in (left, right))
    if seed_a != seed_b:
        raise ValueError("Initial RNG states differ")
    differing = [v for v in a if a[v] != b[v]]
    return {"first_vblank": first, "last_vblank": last, "built_draws": a[last],
            "reference_draws": b[last], "different_vblanks": len(differing),
            "first_difference": ({"vblank": differing[0], "built": a[differing[0]],
                                  "reference": b[differing[0]]} if differing else None),
            "max_draw_difference": max(abs(a[v] - b[v]) for v in a)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    addresses = sub.add_parser("addresses")
    addresses.add_argument("rom", type=Path)
    trace = sub.add_parser("compare")
    trace.add_argument("built", type=Path)
    trace.add_argument("reference", type=Path)
    trace.add_argument("--first-vblank", type=int, required=True)
    trace.add_argument("--last-vblank", type=int, required=True)
    seed = sub.add_parser("seed-event")
    seed.add_argument("trace", type=Path)
    seed.add_argument("--value", type=lambda value: int(value, 0), required=True)
    seed.add_argument("--first-vblank", type=int, required=True)
    seed.add_argument("--last-vblank", type=int, required=True)
    draws = sub.add_parser("draws")
    draws.add_argument("built", type=Path)
    draws.add_argument("reference", type=Path)
    draws.add_argument("--first-vblank", type=int, required=True)
    draws.add_argument("--last-vblank", type=int, required=True)
    draws.add_argument("--max-steps", type=int, default=256)
    args = parser.parse_args()
    if args.command == "addresses":
        base, image = arm9_image(args.rom)
        result = {key: hex(value) for key, value in rng_addresses(image, base).items()}
    elif args.command == "compare":
        result = compare(*(json.loads(path.read_text()) for path in (args.built, args.reference)),
                         args.first_vblank, args.last_vblank)
    elif args.command == "seed-event":
        result = seed_event(json.loads(args.trace.read_text()), args.value,
                            args.first_vblank, args.last_vblank)
    else:
        result = compare_draws(*(json.loads(path.read_text()) for path in (args.built, args.reference)),
                               args.first_vblank, args.last_vblank, args.max_steps)
    print(json.dumps(result, indent=2))
    if args.command == "compare" and not result["matching"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
