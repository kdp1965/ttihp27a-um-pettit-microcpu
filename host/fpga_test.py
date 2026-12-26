#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""fpga_test.py - test tt_um_pettit_microcpu on the Tiny Tapeout FPGA breakout
(or the chip) against the reference model, through the demo board's RP2.

    python3 host/fpga_test.py [--port /dev/cu.usbmodemXXXX] [--words 20000] [--freq 2000000 --half 2]

It needs mpremote, and the bitstream on the board (make -C fpga upload).  It
copies host/microcpu_host.py and the test files to the board's flash, then:

  - streams random words through the PIO and compares every word's PC, A,
    {R1, R0} and {R3, R2} with tools/microcpu.py (after INCP / DECP the pair
    being stepped is left out: the chip shows it part-way);
  - runs the programs in test/ with the board as the host (its memory, its
    ports) through Cpu's compiled loop, and compares where they end with the
    model's host.  (FastCpu, the PIO + DMA host, is not yet ported to this
    chip's eight-clock protocol and is not run.)

The defaults give a 500 kHz project clock.  For a fast one put the PIO on the
system clock (--freq 0): each view is on the pins for a whole clock and is
read just before the next edge, so the round trip to the board and back
(52 to 60 ns on the FPGA breakout, TTDBv3, RP2350B at 133 MHz) fits at
--half 6 (an 11 MHz clock).  Not yet run on hardware since the protocol change.
"""
import argparse
import os
import random
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "tools"))
from microcpu import Model, assemble, run as model_run  # noqa: E402

def pack(w, operand):
    return ((w & 7) | ((w >> 3 & 7) << 8) | ((w >> 6 & 7) << 16) | ((w >> 9 & 7) << 24)) if operand else (w & 0xFF) * 0x01010101


def random_stream(words, seed=1):
    """The random words of the bench, and for each the word the PIO returns: PC[7:0], {A, PC[11:8]}, {R1, R0}, {R3, R2}."""
    rng = random.Random(seed); m = Model(); stim = bytearray(); exp = bytearray()
    for i in range(words):
        operand = m.pend
        if operand: w = rng.randrange(4096)
        else: w = rng.randrange(256) if rng.random() < 0.5 else rng.randrange(0xA0)
        m.step(w)
        v = (m.pc & 0xFF) | (((m.a << 4) | (m.pc >> 8)) << 8) | (m.port << 16) | (m.port2 << 24)
        mask = 0xFFFFFFFF
        if not operand and (w >> 4) == 0xF and (w & 8): mask = 0x00FFFFFF if w & 2 else 0xFF00FFFF     # INCP / DECP: that pair is read part-way
        stim += pack(w, operand).to_bytes(4, "little")
        exp += v.to_bytes(4, "little") + mask.to_bytes(4, "little")
    return stim, exp


BOARD = '''
from ttboard.boot.demoboard_detect import DemoboardDetect
from ttboard.demoboard import DemoBoard
from ttboard.mode import RPMode
import time
DemoboardDetect.probe(); tt = DemoBoard()
tt.shuttle.tt_um_pettit_microcpu.enable()
tt.clock_project_stop(); tt.mode = RPMode.ASIC_RP_CONTROL
import microcpu_host
import machine
freq = %d or machine.freq()
cpu = microcpu_host.Cpu(tt, freq=freq, half=%d)
print("RESULT clock", machine.freq(), freq, freq // (2 * %d))
t = time.ticks_ms(); r = cpu.stream("/mc_stim.bin", "/mc_exp.bin"); t = time.ticks_diff(time.ticks_ms(), t)
print("RESULT stream", r[0], r[1], t, r[2])
for name in %r:
    for i in range(256): cpu.mem[i] = 0
    for i in range(10): cpu.out[i] = 0
    t = time.ticks_ms(); n = cpu.run("/mc_" + name + ".rom"); t = time.ticks_diff(time.ticks_ms(), t)
    print("RESULT run", name, n, cpu.pc, cpu.r, cpu.a, cpu.r32, bytes(cpu.out).hex(), bytes(cpu.mem).hex(), t)
cpu.close()
'''


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", default="auto"); ap.add_argument("--words", type=int, default=20000); ap.add_argument("--freq", type=int, default=2000000, help="of the PIO; 0: the RP2's system clock")
    ap.add_argument("--half", type=int, default=2, help="PIO cycles in half a project clock")
    a = ap.parse_args()
    progs = ["fib", "mem", "memrw", "call", "sub", "count", "ptr", "pair"]; d = tempfile.mkdtemp(); mp = ["mpremote", "connect", a.port]
    stim, exp = random_stream(a.words)
    files = {"mc_stim.bin": stim, "mc_exp.bin": exp}
    want = {}
    for p in progs:
        rom = assemble(open(os.path.join(HERE, "..", "test", p + ".asm")).read())
        files["mc_%s.rom" % p] = b"".join(w.to_bytes(2, "little") for w in rom)
        want[p] = model_run(rom)
    cmd = list(mp)
    for name, data in files.items():
        open(os.path.join(d, name), "wb").write(data); cmd += ["cp", os.path.join(d, name), ":/" + name, "+"]
    cmd += ["cp", os.path.join(HERE, "microcpu_host.py"), ":/microcpu_host.py"]
    subprocess.run(cmd, check=True, stdout=subprocess.DEVNULL)
    script = os.path.join(d, "board.py"); open(script, "w").write(BOARD % (a.freq, a.half, a.half, progs))
    out = subprocess.run(mp + ["run", script], capture_output=True, text=True)
    res = [l.split(None, 2) for l in out.stdout.splitlines() if l.startswith("RESULT")]
    if not res or "Traceback" in out.stdout + out.stderr:
        print("\n".join(l for l in (out.stdout + out.stderr).splitlines() if not l.startswith(("BOOT", "RESULT")))[-2000:])
        if not res: sys.exit("no result from the board")
    ok = True
    for _, kind, rest in res:
        if kind == "clock":
            sysf, piof, clkf = rest.split()
            print("PIO at %.3f MHz (system clock %.0f MHz), project clock %.3f MHz, half = %d" % (int(piof) / 1e6, int(sysf) / 1e6, int(clkf) / 1e6, a.half))
        elif kind == "stream":
            n, bad, ms, first = rest.split(None, 3)
            print("random words: %s sent, %s differ from the model, %.1f s (%.0f words/s)" % (n, bad, int(ms) / 1000, int(n) * 1000 / max(int(ms), 1)))
            if int(bad): ok = False; print("  first (word, read, expected, mask):", first)
        elif kind == "fast":
            name, us, pc, r, acc, traps, outs, mem, unsup = rest.split()
            count, m, h = want[name]
            if int(unsup):
                print("PIO + DMA  %s.asm: not run to the end: it uses STN, which FastCpu does not have" % name); continue
            got = (int(pc), int(r), int(acc), outs, mem)
            exp_ = (m.pc, m.port, m.a, bytes(h.out).hex(), bytes(h.mem).hex())
            same = got == exp_ and int(us) >= 0; ok &= same
            rate = "%.0f words/s" % (count * 1e6 / int(us)) if int(us) > 0 else "did not halt"
            print("PIO + DMA  %s.asm: %d words in %.1f ms (%s), %s traps, halted at %03x, {R1, R0} = %d: %s" % (name, count, int(us) / 1000, rate, traps, int(pc), int(r), "equal to the model" if same else "DIFFERS from the model"))
            if not same: print("  board", got[:4], "\n  model", exp_[:4])
        else:
            name, n, pc, r, acc, r32, outs, mem, ms = rest.split()
            count, m, h = want[name]
            got = (int(n), int(pc), int(r), int(acc), int(r32), outs, mem)
            exp_ = (count, m.pc, m.port, m.a, m.port2, bytes(h.out).hex(), bytes(h.mem).hex())
            same = got == exp_; ok &= same
            print("compiled   %s.asm: %s words in %d ms (%.0f words/s), halted at %03x, {R1, R0} = %d: %s" % (name, n, int(ms), int(n) * 1000 / max(int(ms), 1), int(pc), int(r), "equal to the model" if same else "DIFFERS from the model"))
            if not same: print("  board", got[:6], "\\n  model", exp_[:6])
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
