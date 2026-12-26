# SPDX-FileCopyrightText: © 2026 Ken Pettit
# SPDX-License-Identifier: Apache-2.0
"""The bench is the host.  For every word (eight clocks) it presents the
instruction (held for the eight), or a JMP's address three bits a clock in
the four working clocks, and in the four idle ones reads from uo_out what the
chip shows a host: PC[7:0], then A and PC[11:8], then {R1, R0}, then {R3, R2};
in the next word's phase 0, the flags.  All are checked against
tools/microcpu.py after every word.  After INCP or DECP the pair's high
register is read part-way (its new low bits, old high bits): that too is
checked, and the bench, as a host must, steps the pair itself.

  - random words (STEPS from the environment, default 30000), with a reset
    now and then;
  - the Fibonacci program test/fib.asm, to its HALT with 233 on {R1, R0};
  - test/mem.asm, which fills and sums the host's memory: the bench keeps
    that memory and the ports from what it reads on the pins (class Host);
  - test/call.asm: CALL, RET, JPX and stores through {R3, R2};
  - test/ptr.asm: an 8-bit pointer and an 8-bit count in register pairs,
    stepped with INC / DEC and a carry, over 40 cells;
  - test/pair.asm: the same with INCP and DECP.
"""
import os
import random
import sys

import cocotb
from cocotb.triggers import Timer

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "tools"))
from microcpu import Host, Model, assemble  # noqa: E402

HALF = 10  # ns


async def reset(dut):
    dut.clk.value = 0
    dut.ui_in.value = 0
    dut.rst_n.value = 0
    await Timer(HALF, unit="ns")
    dut.rst_n.value = 1
    await Timer(HALF, unit="ns")


async def word(dut, m, w, what):
    """Eight clocks.  w: ui_in for an instruction, the 12-bit address after a JMP.  clk is low on entry and on exit.
    Returns the A, {R1, R0} and {R3, R2} read in the idle phases (after INCP / DECP, the stepped pair as a host computes it)."""
    operand = m.pend
    old = list(m.r)
    m.step(w)
    pair = not operand and (w >> 4) == 0xF and (w & 8)      # INCP / DECP: the high register steps in the idle phases
    for ph in range(8):
        # an instruction is held for the eight clocks; an address is three bits a clock, then its complement, which the chip must ignore
        dut.ui_in.value = w if not operand else ((w >> (3 * ph)) & 7) if ph < 4 else (~w & 0xFF)
        await Timer(HALF, unit="ns")
        dut.clk.value = 1                       # the edge that ends phase ph
        await Timer(HALF, unit="ns")
        v = int(dut.uo_out.value)
        if ph == 3:                             # phase 4: PC[7:0] of the next word
            assert v == m.pc & 0xFF, "%s after %03x: PC[7:0] %02x, model PC %03x" % (what, w, v, m.pc)
        elif ph == 4:                           # phase 5: A and PC[11:8]
            assert v == (m.a << 4) | (m.pc >> 8), \
                "%s after %03x: A %x PC[11:8] %x, model %x %x" % (what, w, v >> 4, v & 15, m.a, m.pc >> 8)
            a = v >> 4
        elif ph == 5:                           # phase 6: {R1, R0}; after INCP / DECP R0, R1 with two of its four bits stepped
            want = m.port if not pair or w & 2 else (((old[1] & 0xC) | (m.r[1] & 0x3)) << 4) | m.r[0]
            assert v == want, "%s after %03x: {R1, R0} %02x, expected %02x" % (what, w, v, want)
            port = m.port
        elif ph == 6:                           # phase 7: {R3, R2}; after INCP / DECP R2, R3 with three bits stepped
            want = m.port2 if not pair or not w & 2 else (((old[3] & 0x8) | (m.r[3] & 0x7)) << 4) | m.r[2]
            assert v == want, "%s after %03x: {R3, R2} %02x, expected %02x" % (what, w, v, want)
            port2 = m.port2
        elif ph == 7:                           # phase 0 of the next word: the flags
            assert v == (m.z << 1) | m.c, "%s after %03x: flags %02x, model Z %d C %d" % (what, w, v, m.z, m.c)
        dut.clk.value = 0
    await Timer(1, unit="ns")
    return a, port, port2


async def start(dut):
    """Reset: the PC, the phase, the jump state, every register and both flags at 0, as in the model."""
    await reset(dut)
    return Model()


@cocotb.test()
async def test_random(dut):
    rng = random.Random(1)
    steps = int(os.environ.get("STEPS", "30000"))
    m = await start(dut)
    seen = set(); jumps = [0, 0]
    for i in range(steps):
        if m.pend:
            w = rng.randrange(4096); jumps[m.jt] += 1
        else:
            r = rng.random()
            # mostly ALU instructions, so that the state gets around; every instruction and operand occurs
            w = rng.randrange(256) if r < 0.5 else rng.randrange(0xA0)
            seen.add(w)
        await word(dut, m, w, "word %d" % i)
        if rng.random() < 0.002:
            await reset(dut)
            m.reset()
    assert len(seen) == 256, "only %d of 256 instructions were tried" % len(seen)
    dut._log.info("%d random words, all 256 instructions, %d jumps taken and %d not: PC, A, every register and the flags equal to the model after each", steps, jumps[1], jumps[0])


async def program(dut, name, limit=3000):
    """Run test/<name> with the bench as the host, from reset to a branch to itself.  -> (words, model, host)"""
    with open(os.path.join(HERE, name)) as f:
        host = Host(assemble(f.read()))
    m = await start(dut)
    a = port = 0
    for i in range(limit):
        pc, pend = m.pc, m.pend
        ui = host.present(pc, pend, a, port)        # the host works from what it read on the pins
        a, port, port2 = await word(dut, m, ui, "%s word %d" % (name, i))
        host.took(ui, pend, a, port, port2)
        if not pend and m.pc == pc:
            return i + 1, m, host
    assert False, "%s: no HALT" % name


@cocotb.test()
async def test_fibonacci(dut):
    n, m, host = await program(dut, "fib.asm")
    assert m.port == 233, "halted with %d in {R1, R0}" % m.port
    dut._log.info("halted after %d words with %d in {R1, R0}", n, m.port)


@cocotb.test()
async def test_memory(dut):
    """mem.asm: STM, LDM and OUT.  The host's memory and ports are filled from the pins, not from the model."""
    n, m, host = await program(dut, "mem.asm")
    want = [(3 + 5 * k) & 15 for k in range(32)]
    assert host.mem[:32] == want, "memory %s" % host.mem[:32]
    total = host.out[0] | (host.out[1] << 4)
    assert total == sum(want) & 255, "sum on the output ports %d, expected %d" % (total, sum(want) & 255)
    dut._log.info("halted after %d words: 32 nibbles stored and read back, sum %d on output ports 0 and 1", n, total)


@cocotb.test()
async def test_call(dut):
    """call.asm: CALL and RET (the host's stack), JPX, and STN (a store through {R3, R2})."""
    n, m, host = await program(dut, "call.asm")
    want = [(1 + 3 * k) & 15 for k in range(16)]
    assert host.mem[:16] == want and host.mem[0x40:0x50] == want, "memory %s, %s" % (host.mem[:16], host.mem[0x40:0x50])
    assert host.out[0] == 5 and not host.stack, "output port 0 = %d, %d return addresses left" % (host.out[0], len(host.stack))
    dut._log.info("halted after %d words: 16 cells filled through a subroutine two calls deep, copied through {R3, R2}, and the computed jump taken", n)


@cocotb.test()
async def test_pointer(dut):
    """ptr.asm: {R1, R0} walked across the 16-cell rows with INC and a carry, {R3, R2} counted down with DEC and a borrow."""
    n, m, host = await program(dut, "ptr.asm")
    want = [((k & 15) + (k >> 4)) & 15 if 0x0A <= k < 0x32 else 0 for k in range(256)]
    assert host.mem == want, "memory %s" % host.mem[:0x40]
    assert m.port == 0x32 and m.port2 == 0, "pointer %02x, count %02x" % (m.port, m.port2)
    assert host.out[4] == 0xA and host.out[5] == 0x5, "output ports 4 and 5: %x %x" % (host.out[4], host.out[5])
    dut._log.info("halted after %d words: 40 cells from 0x0A written through an 8-bit pointer, counted by an 8-bit count", n)


@cocotb.test()
async def test_pair(dut):
    """pair.asm: ptr.asm's 40 cells with the pointer stepped by INCP and the count by DECP, whose Z is of all 8 bits."""
    n, m, host = await program(dut, "pair.asm")
    want = [((k & 15) + (k >> 4)) & 15 if 0x0A <= k < 0x32 else 0 for k in range(256)]
    assert host.mem == want, "memory %s" % host.mem[:0x40]
    assert m.port == 0x32 and m.port2 == 0, "pointer %02x, count %02x" % (m.port, m.port2)
    assert host.out[4] == 0xA and host.out[5] == 0x5, "output ports 4 and 5: %x %x" % (host.out[4], host.out[5])
    dut._log.info("halted after %d words: 40 cells written through a pointer stepped by INCP, counted down by DECP", n)
