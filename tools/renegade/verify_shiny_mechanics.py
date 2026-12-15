#!/usr/bin/env python3
"""Verify Renegade's boosted shiny threshold and separate Poké Radar odds."""

import argparse
import json
from pathlib import Path
import re


def function_body(source, name):
    match = re.search(rf"\b{re.escape(name)}\s*\([^;{{}}]*\)\s*{{", source)
    if not match:
        raise ValueError(f"Function not found: {name}")
    start = source.index("{", match.start())
    depth = 0
    for pos in range(start, len(source)):
        if source[pos] == "{":
            depth += 1
        elif source[pos] == "}":
            depth -= 1
            if depth == 0:
                return source[start + 1:pos]
    raise ValueError(f"Unclosed function: {name}")


def check(condition, message):
    if not condition:
        raise ValueError(message)


def verify(pokemon_path, radar_path, encounters_path):
    pokemon = pokemon_path.read_text()
    radar = radar_path.read_text()
    encounters = encounters_path.read_text()

    threshold_match = re.search(r"#define\s+SHINY_VALUE_THRESHOLD\s+(\d+)", pokemon)
    check(threshold_match is not None, "Missing shiny threshold")
    threshold = int(threshold_match.group(1))
    shiny_body = function_body(pokemon, "Pokemon_InlineIsPersonalityShiny")
    check("return shinyValue < SHINY_VALUE_THRESHOLD;" in shiny_body,
          "Shiny check no longer uses the configured XOR threshold")
    shiny_xor_values = sum(value < threshold for value in range(0x10000))
    check(shiny_xor_values == 128, f"Expected 128 shiny XOR values, got {shiny_xor_values}")

    radar_body = function_body(radar, "CheckPatchShiny")
    check("if (!chainCount)" in radar_body, "Radar chain zero must not create shiny patches")
    check(re.search(r"int\s+rate\s*=\s*8200\s*-\s*\(chainCount\s*\*\s*200\)", radar_body),
          "Poké Radar chain-rate formula changed")
    check(re.search(r"if\s*\(rate\s*<\s*200\)\s*{\s*rate\s*=\s*200;", radar_body),
          "Poké Radar minimum rate changed")
    check("if (!LCRNG_RandMod(rate))" in radar_body,
          "Poké Radar must use its own chain RNG rate")
    check("SHINY_VALUE_THRESHOLD" not in radar_body and "Pokemon_IsPersonalityShiny" not in radar_body,
          "Poké Radar patch roll must remain independent of the general shiny threshold")

    patch_body = function_body(radar, "SetupGrassPatches")
    check("chain->patch[patchRing].shiny = FALSE;" in patch_body
          and "chain->patch[patchRing].shiny = CheckPatchShiny(fieldSystem->chain->count);" in patch_body,
          "Only continuing radar patches should use the dedicated shiny roll")
    encounter_body = function_body(encounters, "CreateWildMon_FromRadarKeepChain")
    check("if (isShiny)" in encounter_body
          and "CreateWildMonShinyWithGenderOrNature" in encounter_body,
          "A radar shiny patch must create a guaranteed shiny Pokémon")

    rates = {chain: max(8200 - chain * 200, 200) for chain in (1, 39, 40, 999)}
    return {
        "general_shiny_threshold": threshold,
        "accepted_xor_values": shiny_xor_values,
        "possible_xor_values": 65536,
        "general_shiny_rate": "1/512",
        "radar_chain_rates": rates,
        "radar_uses_separate_chain_rng": True,
        "radar_shiny_personality_is_forced_after_patch_roll": True,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pokemon_source", type=Path)
    parser.add_argument("radar_source", type=Path)
    parser.add_argument("wild_encounters_source", type=Path)
    args = parser.parse_args()
    print(json.dumps(verify(args.pokemon_source, args.radar_source, args.wild_encounters_source), indent=2))


if __name__ == "__main__":
    main()
