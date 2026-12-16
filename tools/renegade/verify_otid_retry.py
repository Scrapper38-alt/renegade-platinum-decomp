"""Execute the small Thumb OT-ID retry loop with controlled RNG draws."""
import struct

from verify_engine_reconstruction import thumb_call_targets


def run_retry(code, address, rng_address, compare_offset, personality, layout, draws, mask):
    """Run only the retry loop. Reject instructions outside its known subset."""
    branch = struct.unpack_from("<H", code, compare_offset + 2)[0]
    if branch & 0xff00 != 0xd300:
        raise ValueError("Expected unsigned-low retry branch")
    displacement = branch & 255
    if displacement >= 128:
        displacement -= 256
    retry = compare_offset + 6 + displacement * 2
    calls = dict(thumb_call_targets(code, address))
    registers = [0] * 8
    stack = {}
    if layout == "build":
        stack[0x2c] = personality
        result_slot = 0x34
    elif layout == "reference":
        registers[6] = mask
        registers[7] = mask
        stack[0x34] = personality
        result_slot = 0x3c
    else:
        raise ValueError("Unknown compiler layout")
    pc, consumed, carry = retry, 0, False
    for _ in range(500):
        if pc == compare_offset + 4:
            if result_slot not in stack:
                raise ValueError("OT-ID was not stored")
            return stack[result_slot], consumed
        if pc in calls:
            if calls[pc] != rng_address or consumed >= len(draws):
                raise ValueError("Unexpected RNG call or exhausted draws")
            registers[0] = draws[consumed]
            registers[1:4] = [0x13579bdf, 0x2468ace0, 0xffffffff]
            consumed += 1
            pc += 4
            continue
        if pc < 0 or pc + 2 > len(code):
            raise ValueError("PC outside retry routine")
        op = struct.unpack_from("<H", code, pc)[0]
        pc += 2
        if op & 0xf800 in (0x0000, 0x0800):
            shift, src, dest = (op >> 6) & 31, (op >> 3) & 7, op & 7
            value = registers[src]
            registers[dest] = ((value << shift) & 0xffffffff if op & 0xf800 == 0
                               else value >> (shift or 32))
        elif op & 0xfe00 == 0x1c00:
            registers[op & 7] = (registers[(op >> 3) & 7] + ((op >> 6) & 7)) & 0xffffffff
        elif op & 0xffc0 in (0x4000, 0x4040, 0x4300):
            dest, src = op & 7, (op >> 3) & 7
            kind = op & 0xffc0
            if kind == 0x4000:
                registers[dest] &= registers[src]
            elif kind == 0x4040:
                registers[dest] ^= registers[src]
            else:
                registers[dest] |= registers[src]
        elif op & 0xf800 == 0x9800:
            registers[(op >> 8) & 7] = stack[(op & 255) * 4]
        elif op & 0xf800 == 0x9000:
            stack[(op & 255) * 4] = registers[(op >> 8) & 7]
        elif op & 0xf800 == 0x2800:
            carry = registers[(op >> 8) & 7] >= (op & 255)
        elif op & 0xff00 == 0xd300:
            if not carry:
                delta = op & 255
                pc += 2 + 2 * (delta if delta < 128 else delta - 256)
        else:
            raise ValueError(f"Unexpected Thumb instruction {op:04x}")
    raise ValueError("OT-ID loop did not finish")


def verify_cases(build, build_address, build_rng, build_compare,
                 target, target_address, target_rng, target_compare, mask):
    cases = 0
    for personality in (0, 0x12345678, 0xffffffff):
        for xor_values in ((0, 7, 8), (7, 128), (8,), (127,), (128,), (65535,)):
            draws = []
            expected = None
            for xor in xor_values:
                high = 0xa53c
                low = xor ^ high ^ (personality >> 16) ^ (personality & 0xffff)
                draws.extend((low, high))
                expected = (high << 16) | low
            a = run_retry(build, build_address, build_rng, build_compare, personality, "build", draws, mask)
            b = run_retry(target, target_address, target_rng, target_compare, personality, "reference", draws, mask)
            if a != (expected, len(draws)) or b != a:
                raise ValueError(f"OT-ID retry mismatch for {personality:#x}, {xor_values}: {a}, {b}")
            cases += 1
    return cases
