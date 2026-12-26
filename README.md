![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

# MicroCPU

A bit-serial 4-bit accumulator CPU small enough for a Tiny Tapeout IHP sg13cmos5l **micro tile**
(a quarter of a 1x1 tile, with only `clk`, `rst_n`, `ui_in` and `uo_out`). The top module is
`tt_um_pettit_microcpu`.

- [Read the documentation for the project](docs/info.md): the instruction set and the host's side of the bus.
- This is the IHP port (ttihp27a) of the [sky130 MicroCPU](https://github.com/kdp1965/ttsky26e-um-pettit-microcpu) (ttsky26e) and the [gf180mcu one](https://github.com/kdp1965/ttgf26e-um-pettit-microcpu) (ttgf26e): the sky130 instruction set, with the host's side of the bus redone for the smaller tile (eight clocks a word, one byte of state a clock; [HARDEN.md](HARDEN.md) tells why).
- [MicroCPU IDE](https://kdp1965.github.io/microcpu-ide/): write, run and debug programs in the browser, in a simulator or on a Tiny Tapeout demo board over Web Serial ([repository](https://github.com/kdp1965/microcpu-ide)).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/block_diagram_dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/block_diagram.png">
  <img alt="Block diagram" src="docs/block_diagram.png" width="640">
</picture>

## In short

- A 4-bit accumulator, four 4-bit registers, carry and zero flags, and a 12-bit program
  counter: a 4096-word address space.
- 37 instructions: add and subtract with carry, AND, OR, XOR, compare, shifts through carry,
  register increment and decrement, four page branches, a conditional jump to any address,
  call, return and a computed jump, input and output ports, and load and store to 256
  nibbles of memory addressed by R1:R0, with R3:R2 as a second pointer for stores. (The
  gf180mcu chip's `INCP` and `DECP` are not here: an 8-bit step is three instructions.)
- Bit-serial: an instruction takes eight clocks, four of work and four in which the host reads
  the result, and every register rotates as it runs, so no flip-flop needs a hold mux. 41
  flip-flops and a one-bit ALU.
- The program, the data memory, the ports and the return addresses are outside the chip,
  kept by a host. It reads the program counter and every register from the outputs and
  presents each word on the inputs.

## Files

| Path | What |
|------|------|
| `src/tt_um_pettit_microcpu.v` | The CPU |
| `tools/microcpu.py` | Assembler, reference model and host: `python3 tools/microcpu.py test/mem.asm -r 600` (`--sky` for the sky130 chip, `--gf` for the gf180mcu one with `INCP` and `DECP`) |
| `test/` | cocotb bench: random words and the programs `fib.asm`, `mem.asm`, `call.asm` and `ptr.asm` against the model (`make -B`, or `make -B GATES=yes` on the hardened netlist) |
| `fpga/` | The design on the Tiny Tapeout FPGA breakout: `make`, `make upload` |
| `host/` | `microcpu_host.py`: the host in MicroPython for the demo board's RP2. `Cpu` gives a word at a time through one PIO state machine (about 560,000 words a second with its compiled loop). `FastCpu` takes the processor out of the loop: PIO state machines and DMA channels fetch the program from a table and serve LDM and STM from another (1.3 to 1.7 million words a second); only IN and OUT reach Python. `fpga_test.py` runs the random test and the programs on the board against the model |
| `harden/` | Local LibreLane harden: `make harden TAG=r1`, then `make promote RUN=runs/r1`; [HARDEN.md](HARDEN.md) is the log of fitting the CPU on this tile |
| `local_build/` | The GDS, LEF and netlists of the clean local run r5, which the `gds` workflow publishes and prechecks (`custom_gds`): the build that was simulated at gate level and reproduced by the shuttle's own flow is the one submitted ([HARDEN.md](HARDEN.md)) |

## What is Tiny Tapeout?

Tiny Tapeout is an educational project that makes it easier and cheaper than ever to get
digital and analog designs manufactured on a real chip. To learn more, visit
https://tinytapeout.com.
