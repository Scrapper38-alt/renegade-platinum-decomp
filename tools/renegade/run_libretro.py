#!/usr/bin/env python3
"""Run a DS libretro core headlessly with deterministic frame-based inputs."""

import argparse
from collections import Counter
import ctypes as C
import hashlib
import json
import struct
from wild_battle_control import WildBattleControl
from battle_move_control import BattleMoveControl
from field_path_control import FieldPathControl
from field_battle_assist import FieldBattleAssist
from pathlib import Path


class GameInfo(C.Structure):
    _fields_ = [("path", C.c_char_p), ("data", C.c_void_p),
                ("size", C.c_size_t), ("meta", C.c_char_p)]


class SystemInfo(C.Structure):
    _fields_ = [("name", C.c_char_p), ("version", C.c_char_p),
                ("extensions", C.c_char_p), ("need_fullpath", C.c_bool),
                ("block_extract", C.c_bool)]


class Variable(C.Structure):
    _fields_ = [("key", C.c_char_p), ("value", C.c_char_p)]


def restore_inputs(core, state_in, save):
    """Restore the state first, then let an explicit cartridge save take precedence."""
    if state_in:
        saved = state_in.read_bytes()
        state_buffer = C.create_string_buffer(saved)
        if not core.retro_unserialize(state_buffer, len(saved)):
            raise SystemExit("Core could not load the save state")
    if save:
        saved = save.read_bytes()
        ptr, size = core.retro_get_memory_data(0), core.retro_get_memory_size(0)
        if not ptr or len(saved) != size:
            raise SystemExit(f"Save size {len(saved)} does not match core memory size {size}")
        C.memmove(ptr, saved, size)


def parse_memory_write(spec):
    """Parse a diagnostic write as zero-based frame:address:32-bit value."""
    try:
        frame, address, value = (int(part, 0) for part in spec.split(":"))
    except ValueError as exc:
        raise argparse.ArgumentTypeError("Expected frame:address:value") from exc
    if frame < 0 or address % 4 or not 0 <= value <= 0xffffffff:
        raise argparse.ArgumentTypeError("Expected a nonnegative frame, aligned address and 32-bit value")
    return frame, address, value


def write_memory_word(core, address, value):
    """Write a diagnostic word to DS main RAM through the libretro API."""
    ram, size = core.retro_get_memory_data(2), core.retro_get_memory_size(2)
    if not ram or not 0x02000000 <= address <= 0x02000000 + size - 4:
        raise ValueError(f"Address outside DS main RAM: {address:#x}")
    C.memmove(ram + address - 0x02000000, struct.pack("<I", value), 4)


def read_watches(core, watches):
    """Read DS main-RAM words, following each chain until its final value."""
    ram, size = core.retro_get_memory_data(2), core.retro_get_memory_size(2)
    values = {}
    for name, chain in watches.items():
        address = chain[0]
        value = None
        for offset in [*chain[1:], None]:
            if not ram or not 0x02000000 <= address <= 0x02000000 + size - 4:
                value = None
                break
            value = struct.unpack("<I", C.string_at(ram + address - 0x02000000, 4))[0]
            if offset is not None:
                address = value + offset
        values[name] = value
    return values


def set_initial_battle_seed(core, application_pointer, seed):
    """Set the first initialized US battle's seed for an explicit diagnostic run."""
    app = application_pointer
    values = read_watches(core, {
        "overlay": [app, 0x1c, 0, 4, 0xc],
        "battle": [app, 0x1c, 0, 4, 0x1c],
    })
    battle = values["battle"]
    if (values["overlay"] != 16 or battle is None or battle % 4
            or not 0x02000000 <= battle <= 0x02400000 - 0x2450):
        return None
    seeds = read_watches(core, {"current": [battle + 0x2448], "initial": [battle + 0x244c]})
    if not seeds["initial"] or seeds["current"] is None:
        return None
    write_memory_word(core, battle + 0x2448, seed)
    write_memory_word(core, battle + 0x244c, seed)
    return {"battle_address": battle, "previous_seed": seeds["initial"], "seed": seed}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("core", type=Path)
    parser.add_argument("rom", type=Path)
    parser.add_argument("--frames", type=int, default=600)
    parser.add_argument("--inputs", type=Path, help="JSON list of frame/start, end, buttons and optional touch")
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--snapshots", help="comma-separated frame numbers to capture")
    parser.add_argument("--option", action="append", default=[], help="core option as key=value")
    parser.add_argument("--watch", action="append", default=[], help="read name=address,offset,... pointer chain from DS main RAM at snapshots")
    parser.add_argument("--watch-interval", type=int, help="sample watches every N frames without taking extra images")
    parser.add_argument("--watch-if", help="record only when a named watch equals an integer, e.g. overlay=16")
    parser.add_argument("--watch-changes", action="store_true", help="record only changed watch values")
    parser.add_argument("--write-memory", action="append", default=[], type=parse_memory_write,
                        help="diagnostic DS RAM word write before frame:address:value (zero-based frame)")
    parser.add_argument("--battle-seed", type=lambda value: int(value, 0),
                        help="diagnostic seed for the first initialized US battle")
    parser.add_argument("--battle-application-pointer", type=lambda value: int(value, 0),
                        help="address of the current application pointer for this build")
    parser.add_argument("--trace-inputs", action="store_true")
    parser.add_argument("--battle-command-fight", action="store_true",
                        help="touch Fight on the command panel with --battle-move-slot")
    parser.add_argument("--field-battle-assist", action="store_true",
                        help="pause field movement and advance trainer battle text")
    parser.add_argument("--field-path", type=Path, help="JSON path of adjacent field coordinates")
    parser.add_argument("--field-pointer", type=lambda value: int(value, 0), help="FieldSystem pointer address for this build")
    parser.add_argument("--field-path-start", type=int, default=0, help="Frame to start following the field path")
    parser.add_argument("--battle-move-slot", type=int, choices=range(4),
                        help="touch this zero-based move slot when the battle move panel appears")
    parser.add_argument("--auto-escape-wild", action="store_true",
                        help="pause field inputs and use Run in wild battles only")
    parser.add_argument("--save", type=Path, help="initial raw cartridge save")
    parser.add_argument("--state-in", type=Path, help="load a core save state for the same ROM and core")
    parser.add_argument("--state-out", type=Path, help="write a core save state after the last frame")
    args = parser.parse_args()
    if (args.battle_seed is None) != (args.battle_application_pointer is None):
        parser.error("--battle-seed and --battle-application-pointer must be supplied together")
    if args.battle_seed is not None and not 0 <= args.battle_seed <= 0xffffffff:
        parser.error("--battle-seed must be a 32-bit unsigned integer")
    if args.battle_application_pointer is not None and (
            args.battle_application_pointer % 4 or
            not 0x02000000 <= args.battle_application_pointer < 0x02400000):
        parser.error("--battle-application-pointer must be an aligned DS RAM address")
    if args.field_battle_assist and (not args.field_path or args.battle_move_slot is None or args.auto_escape_wild):
        parser.error("--field-battle-assist needs a field path and battle move slot without auto escape")
    if args.frames < 1:
        parser.error("--frames must be positive")
    if args.watch_interval is not None and args.watch_interval < 1:
        parser.error("--watch-interval must be positive")
    if args.field_path and (args.field_pointer is None or args.auto_escape_wild):
        parser.error("--field-path needs --field-pointer and cannot be combined with --auto-escape-wild")
    args.output.mkdir(parents=True, exist_ok=True)
    events = json.loads(args.inputs.read_text()) if args.inputs else []
    events_by_frame = {}
    for event in events:
        for frame in range(event["start"], event["end"]):
            events_by_frame.setdefault(frame, []).append(event)
    overrides = dict(item.encode().split(b"=", 1) for item in args.option)
    captures = {int(n) for n in args.snapshots.split(",")} if args.snapshots else {1, 60, 180, 300, 600, 1200, 2400}
    core = C.CDLL(str(args.core.resolve()))
    env_type = C.CFUNCTYPE(C.c_bool, C.c_uint, C.c_void_p)
    video_type = C.CFUNCTYPE(None, C.c_void_p, C.c_uint, C.c_uint, C.c_size_t)
    audio_type = C.CFUNCTYPE(None, C.c_int16, C.c_int16)
    batch_type = C.CFUNCTYPE(C.c_size_t, C.c_void_p, C.c_size_t)
    poll_type = C.CFUNCTYPE(None)
    input_type = C.CFUNCTYPE(C.c_int16, C.c_uint, C.c_uint, C.c_uint, C.c_uint)
    state = {"format": 0, "frame": 0, "video": None, "options": {}, "shutdown": False}
    directory = str(args.output.resolve()).encode()
    names = {"B": 0, "Y": 1, "SELECT": 2, "START": 3, "UP": 4,
             "DOWN": 5, "LEFT": 6, "RIGHT": 7, "A": 8, "X": 9, "L": 10, "R": 11, "L2": 12, "R2": 13}

    @env_type
    def environment(command, ptr):
        command &= 0xffff
        if command in (9, 31):  # system and save directories
            C.cast(ptr, C.POINTER(C.c_char_p))[0] = directory
            return True
        if command == 3:
            C.cast(ptr, C.POINTER(C.c_bool))[0] = True
            return True
        if command == 10:
            state["format"] = C.cast(ptr, C.POINTER(C.c_int))[0]
            return state["format"] in (0, 1, 2)
        if command == 16:
            variables = C.cast(ptr, C.POINTER(Variable))
            i = 0
            while variables[i].key:
                key, value = variables[i].key, variables[i].value
                if value and b";" in value:
                    state["options"][key] = overrides.get(key, value.split(b";", 1)[1].strip().split(b"|", 1)[0])
                i += 1
            return True
        if command == 15:
            var = C.cast(ptr, C.POINTER(Variable))
            value = state["options"].get(var[0].key)
            if value is None:
                return False
            var[0].value = value
            return True
        if command == 17:
            C.cast(ptr, C.POINTER(C.c_bool))[0] = False
            return True
        if command == 7:
            state["shutdown"] = True
            return True
        if command == 24:
            C.cast(ptr, C.POINTER(C.c_uint64))[0] = (1 << 1) | (1 << 6)
            return True
        if command == 59:
            C.cast(ptr, C.POINTER(C.c_uint))[0] = 1
            return True
        if command == 39:
            C.cast(ptr, C.POINTER(C.c_uint))[0] = 0
            return True
        if command in (18, 32, 35, 36, 37):
            return True
        return False

    @video_type
    def video(data, width, height, pitch):
        if data and data != C.c_void_p(-1).value:
            state["video"] = (C.string_at(data, pitch * height), width, height, pitch, state["format"])

    @audio_type
    def audio(left, right):
        pass

    @batch_type
    def audio_batch(data, frames):
        return frames

    @poll_type
    def poll():
        pass

    counts = Counter()
    @input_type
    def input_state(port, device, index, button):
        active = events_by_frame.get(state["frame"], ())
        device &= 0xff
        if args.trace_inputs:
            counts[(device, button)] += 1
        if device == 1 and port == 0:
            if state.get("override_buttons") is not None:
                return int(any(names.get(name) == button for name in state["override_buttons"]))
            return int(any(names.get(name.upper()) == button for event in active for name in event.get("buttons", [])))
        if device == 6 and port == 0:
            if state.get("move_panel_active"):
                touch = state.get("override_touch")
            elif state.get("override_buttons") is not None:
                return 0
            else:
                touch = next((event["touch"] for event in active if "touch" in event), None)
            if touch is None:
                return 0
            if button == 0:
                return int(touch[0])
            if button == 1:
                return int(touch[1])
            if button in (2, 3):
                return 1
        return 0

    for name, callback, typ in (
        ("retro_set_environment", environment, env_type),
        ("retro_set_video_refresh", video, video_type),
        ("retro_set_audio_sample", audio, audio_type),
        ("retro_set_audio_sample_batch", audio_batch, batch_type),
        ("retro_set_input_poll", poll, poll_type),
        ("retro_set_input_state", input_state, input_type),
    ):
        fn = getattr(core, name)
        fn.argtypes = [typ]
        fn(callback)
    core.retro_get_system_info.argtypes = [C.POINTER(SystemInfo)]
    info = SystemInfo()
    core.retro_get_system_info(C.byref(info))
    core.retro_init()
    core.retro_load_game.argtypes = [C.POINTER(GameInfo)]
    core.retro_load_game.restype = C.c_bool
    rom_bytes = None if info.need_fullpath else args.rom.read_bytes()
    buffer = C.create_string_buffer(rom_bytes) if rom_bytes is not None else None
    game = GameInfo(str(args.rom.resolve()).encode(), C.cast(buffer, C.c_void_p) if buffer else None,
                    len(rom_bytes) if rom_bytes else 0, None)
    if not core.retro_load_game(C.byref(game)):
        raise SystemExit("Core could not load the ROM")
    core.retro_get_memory_data.argtypes = [C.c_uint]
    core.retro_get_memory_data.restype = C.c_void_p
    core.retro_get_memory_size.argtypes = [C.c_uint]
    core.retro_get_memory_size.restype = C.c_size_t
    if args.state_in or args.state_out:
        core.retro_serialize_size.restype = C.c_size_t
        core.retro_serialize.argtypes = [C.c_void_p, C.c_size_t]
        core.retro_serialize.restype = C.c_bool
        core.retro_unserialize.argtypes = [C.c_void_p, C.c_size_t]
        core.retro_unserialize.restype = C.c_bool
    restore_inputs(core, args.state_in, args.save)

    watches = {}
    for spec in args.watch:
        name, chain = spec.split("=", 1)
        watches[name] = [int(value, 0) for value in chain.split(",")]
    observations = {}
    gate = None
    if args.watch_if:
        name, value = args.watch_if.split("=", 1)
        if name not in watches:
            parser.error("--watch-if must name an existing watch")
        gate = (name, int(value, 0))
    last_values = None

    def inspect_memory(frame):
        nonlocal last_values
        if not watches:
            return
        values = read_watches(core, watches)
        if gate and values.get(gate[0]) != gate[1]:
            last_values = None
            return
        if args.watch_changes and values == last_values:
            return
        observations[str(frame)] = values
        last_values = values

    def snapshot(frame):
        if args.watch_interval is None:
            inspect_memory(frame)
        if state["video"] is None:
            return None
        raw, width, height, pitch, fmt = state["video"]
        pixels = bytearray()
        for y in range(height):
            for x in range(width):
                offset = y * pitch + x * (4 if fmt == 1 else 2)
                value = int.from_bytes(raw[offset:offset + (4 if fmt == 1 else 2)], "little")
                if fmt == 1:
                    rgb = ((value >> 16) & 255, (value >> 8) & 255, value & 255)
                else:
                    bits = 6 if fmt == 2 else 5
                    red = (value >> (bits + 5)) & 31
                    green = (value >> 5) & ((1 << bits) - 1)
                    blue = value & 31
                    rgb = (red * 255 // 31, green * 255 // ((1 << bits) - 1), blue * 255 // 31)
                pixels.extend(rgb)
        image = f"P6\n{width} {height}\n255\n".encode() + pixels
        (args.output / f"frame-{frame:06}.ppm").write_bytes(image)
        return hashlib.sha256(image).hexdigest()

    hashes = {}
    writes_by_frame = {}
    for frame, address, value in args.write_memory:
        if frame >= args.frames:
            parser.error("--write-memory frame must be smaller than --frames")
        writes_by_frame.setdefault(frame, []).append((address, value))
    controller = WildBattleControl() if args.auto_escape_wild else None
    field_control = None
    if args.field_path:
        field_control = FieldPathControl(json.loads(args.field_path.read_text()),
                                         core.retro_get_memory_data(2), core.retro_get_memory_size(2),
                                         args.field_pointer, args.field_path_start)
    battle_assist = FieldBattleAssist() if args.field_battle_assist else None
    move_control = BattleMoveControl(args.battle_move_slot, args.battle_command_fight) if args.battle_move_slot is not None else None
    frame = 0
    physical_frames = 0
    battle_seed_control = None
    while frame < args.frames:
        state["frame"] = frame
        if args.battle_seed is not None and battle_seed_control is None:
            battle_seed_control = set_initial_battle_seed(core, args.battle_application_pointer, args.battle_seed)
            if battle_seed_control is not None:
                battle_seed_control["frame"] = frame
        override = controller.update(state["video"]) if controller else None
        if field_control:
            battle_override = None
            if battle_assist and frame >= args.field_path_start:
                child = read_watches(core, {"child": [args.field_pointer, 0, 4]})["child"]
                if child is not None and 0x02000000 <= child < 0x02400000:
                    battle_override = battle_assist.update_child(True)
                else:
                    # Wild battles can appear without the field's child pointer.
                    battle_override = battle_assist.update(state["video"])
            override = battle_override if battle_override is not None else field_control.update(frame)
        state["override_buttons"] = override
        if move_control:
            active, touch = move_control.update(state["video"])
            state["move_panel_active"] = active
            state["override_touch"] = touch
            if active:
                state["override_buttons"] = []
        if controller and override is not None:
            core.retro_run()
            physical_frames += 1
            if state["shutdown"]:
                break
            continue
        for address, value in writes_by_frame.get(frame, []):
            try:
                write_memory_word(core, address, value)
            except ValueError as exc:
                raise SystemExit(str(exc)) from exc
        core.retro_run()
        physical_frames += 1
        frame += 1
        if args.watch_interval and frame % args.watch_interval == 0:
            inspect_memory(frame)
        if frame in captures or frame == args.frames:
            hashes[str(frame)] = snapshot(frame)
        if state["shutdown"]:
            break
    ptr, size = core.retro_get_memory_data(0), core.retro_get_memory_size(0)
    if args.state_out:
        state_size = core.retro_serialize_size()
        state_buffer = C.create_string_buffer(state_size)
        if not state_size or not core.retro_serialize(state_buffer, state_size):
            raise SystemExit("Core could not create the save state")
        args.state_out.write_bytes(state_buffer.raw)
    if ptr and size:
        (args.output / "cartridge.sav").write_bytes(C.string_at(ptr, size))
    result = {"core": (info.name or b"").decode(), "version": (info.version or b"").decode(),
              "frames": frame, "physical_frames": physical_frames,
              "escaped_encounters": controller.encounters if controller else 0,
              "field_path_complete": field_control.done if field_control else None,
              "shutdown": state["shutdown"], "video_sha256": hashes,
              "save_size": size, "memory_observations": observations, "memory_writes": args.write_memory,
              "battle_seed_control": battle_seed_control,
              "input_counts": {str(k): v for k, v in counts.items()}, "core_options": {k.decode(): v.decode() for k, v in state["options"].items()}}
    (args.output / "run.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({key: value for key, value in result.items() if key != "core_options"}))
    core.retro_unload_game()
    core.retro_deinit()


if __name__ == "__main__":
    main()
