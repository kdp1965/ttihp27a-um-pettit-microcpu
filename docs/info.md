## How it works

![](block_diagram.png)

MicroCPU is a bit-serial 4-bit accumulator CPU that fits in an IHP sg13cmos5l 'micro' tile. It
is the CPU of the sky130 chip of ttsky26e and the gf180mcu chip of ttgf26e, with the latter's
instruction set (`INCP` and `DECP` included), on a bus redone for this tile. A micro tile has
only a clock, a reset, eight inputs and eight outputs, so the program is kept outside the chip:
a host (the RP2040 on the demo board) reads the program counter from `uo_out` and presents the
word at that address on `ui_in`.

The CPU has a 4-bit accumulator A, four 4-bit registers R0 to R3, a carry flag C, a zero flag
Z and a 12-bit program counter (PC), a 4096-word address space. The host also keeps the
data memory, the input and output ports and the subroutine return addresses: it sees every
register, and R1 and R0 together are the 8-bit address into that memory.

An instruction takes eight clocks: four that do the work, one bit per clock, least significant
bit first, and four idle ones in which the host reads the result. Every register rotates one
bit per clock and the PC three, so after the eight they are back in place. Because nothing ever
has to hold still, no flip-flop needs a hold multiplexer, and the ALU is one bit wide; that is
what makes it fit. A 3-bit phase counter numbers the clocks 0 to 7; it is 0 after reset. In
phases 4 to 7 nothing is written and the PC only rotates, except that `INCP` and `DECP` use
them to step the second register of their pair.

Reset clears everything: the PC, the phase, the jump state, the registers and the flags.

### What the host sees

In the idle phases `uo_out` shows the state of the CPU after the instruction, one byte a
phase (phase 4 is the fifth clock):

| Phase | `uo_out`                                              |
|-------|-------------------------------------------------------|
| 4     | PC[7:0] of the next instruction                       |
| 5     | `[7:4]` = A, `[3:0]` = PC[11:8] of the next instruction |
| 6     | `[7:4]` = R1, `[3:0]` = R0                            |
| 7     | `[7:4]` = R3, `[3:0]` = R2                            |
| 0 to 3 | `[1]` = Z, `[0]` = C, the rest 0                     |

In phase 0 the flags are those left by the previous instruction; in phases 1 to 3 they are
part-way through the current one. The one exception to "final": after `INCP` or `DECP` the
pair's high register is still stepping while phase 6 or 7 is read (the nibble shown is its new
low bits and old high bits), so a host steps that pair itself; everything is in place again by
the next word.

### Instructions

An instruction is a 4-bit opcode in `ui_in[7:4]` and a 4-bit operand `n` in `ui_in[3:0]`,
held for the eight clocks (`INCP` and `DECP` are decoded in the idle ones too, so the next
word must not come early). For the register instructions the operand is a 2-bit function and a
2-bit register number `rr`.

| Opcode | n      | Instruction | Operation                    | Flags |
|--------|--------|-------------|------------------------------|-------|
| 0      | n      | LDI n       | A = n                        | Z     |
| 1      | n      | ADI n       | A = A + n                    | Z C   |
| 2      | n      | ANI n       | A = A & n                    | Z     |
| 3      | n      | ORI n       | A = A \| n                   | Z     |
| 4      | n      | XRI n       | A = A ^ n                    | Z     |
| 5      | n      | CPI n       | compare A with n             | Z C   |
| 6      | 00rr   | ADD r       | A = A + r                    | Z C   |
| 6      | 01rr   | ADC r       | A = A + r + C                | Z C   |
| 6      | 10rr   | SUB r       | A = A - r                    | Z C   |
| 6      | 11rr   | SBC r       | A = A - r - (not C)          | Z C   |
| 7      | 00rr   | AND r       | A = A & r                    | Z     |
| 7      | 01rr   | OR r        | A = A \| r                   | Z     |
| 7      | 10rr   | XOR r       | A = A ^ r                    | Z     |
| 7      | 11rr   | CMP r       | compare A with r             | Z C   |
| 8      | 00rr   | LD r        | A = r                        | Z     |
| 8      | 01rr   | ST r        | r = A                        |       |
| 8      | 10rr   | INC r       | r = r + 1                    | Z     |
| 8      | 11rr   | DEC r       | r = r - 1                    | Z     |
| 9      | 0000   | SHR         | A = A >> 1                   | Z C   |
| 9      | 0001   | RRC         | A = A >> 1, C into bit 3     | Z C   |
| 9      | 0010   | SHL         | A = A << 1                   | Z C   |
| 9      | 0011   | RLC         | A = A << 1, C into bit 0     | Z C   |
| 9      | 4 + p  | OUT p       | output port p = A (p = 0 to 9) |     |
| 9      | 1110   | STN         | memory[R3:R2] = A            |       |
| 9      | 1111   | STM         | memory[R1:R0] = A            |       |
| A      | n      | BR n        | PC[3:0] = n                  |       |
| B      | n      | BZ n        | the same if Z is set         |       |
| C      | n      | BNZ n       | the same if Z is clear       |       |
| D      | n      | BC n        | the same if C is set         |       |
| E      | p      | IN p        | A = input port p (p = 0 to 14) | Z   |
| E      | 1111   | LDM         | A = memory[R1:R0]            | Z     |
| F      | 0 to 4 | JMP, JZ, JNZ, JC, JNC | PC = the next word, on a condition |  |
| F      | 0101   | CALL        | the same, and the host keeps the return address |  |
| F      | 0110   | RET         | PC = the address the host kept last |  |
| F      | 0111   | JPX         | PC = A:R1:R0                 |       |
| F      | 10p0   | INCP p      | R1:R0 (p = 0) or R3:R2 (p = 1) + 1, as 8 bits | Z |
| F      | 11p0   | DECP p      | R1:R0 or R3:R2 - 1           | Z     |

F0 to F7 are two-word jumps. `INCP` and `DECP` step a register pair as one 8-bit number: the
low register in the four working clocks, as `INC` and `DEC` do, and the high one, with the
carry, in the four idle ones; Z is of all 8 bits, C is left alone, and bit 0 of the operand is
ignored. (On the sky130 chip every F is a jump; a program without `INCP` and `DECP` runs on
all three chips, `test/ptr.asm` steps its pairs with `INC`, `BNZ`, `INC`.)

C is the carry out of an addition and the bit shifted out by a shift. After a subtraction or
a compare it is set when there was no borrow, so `CPI n` then `BC` branches when A >= n.

### Memory and ports

The data memory and the ports belong to the host, which is what lets them fit: the chip only
has to show the host an address and a value.

- `IN p` and `LDM` load A from `ui_in[3:0]` like `LDI`. When the host sees one of them in the
  program it puts the value there: input port `p`, or the memory nibble at address R1:R0.
- `OUT p`, `STM` and `STN` do nothing in the chip. The host, which reads the registers from
  `uo_out`, takes A as output port `p`, or stores it at address R1:R0, or at address R3:R2.

R1:R0 is therefore a pointer into 256 nibbles of read-write memory, and R3:R2 a second one
for stores, which makes a copy loop `LDM`, `STN` and two increments; `INC` and `DEC` walk a
pointer within a row of 16, and a carry into the high register takes it across rows.
A host can offer more than 256 by using an output port as a bank select.

### Branches and jumps

The branches BR, BZ, BNZ and BC go to word `n` of the 16-word page they are in. A branch to
itself is a halt.

`JMP` reaches anywhere. It is two words: the second is a 12-bit address, which the host
presents three bits per clock on `ui_in[2:0]`, bits 2:0 first, in the four working clocks of
that word. The operand of `JMP` is a condition: 0 always, 1 if Z is set, 2 if Z is clear, 3 if
C is set, 4 if C is clear (the assembler's JMP, JZ, JNZ, JC and JNC). The address word is
consumed whether or not the jump is taken.

Conditions 5, 6 and 7 are always taken too. To the chip they are plain jumps; because the
host supplies the address, it can give them a meaning:

- `CALL`: the host presents the address in the program, and keeps the address of the word
  after it.
- `RET`: the host presents the address it kept last. Calls nest as deep as the host allows.
- `JPX`: the host presents A:R1:R0, a computed jump for tables.

`tools/microcpu.py` in the repository is an assembler and a reference model of the CPU.

## How to test

Reset the chip with `clk` low. Then, for each word of the program:

1. Look up the word at the PC (0 after reset; from then on, read in step 3 of the word
   before). For an instruction, put its 8 bits on `ui_in`; for the address after a `JMP`
   (opcode F), put bits 2:0, 5:3, 8:6 and 11:9 on `ui_in[2:0]` in turn, one per clock.
2. Give four clocks. The word must be on `ui_in` before the first rising edge and, for an
   instruction, stay there until the fourth.
3. Give four more clocks, and read `uo_out` after each rising edge: the next PC[7:0], then A
   and the next PC[11:8], then R1 and R0, then R3 and R2. `ui_in` is free during these four,
   so the next word can be put there as soon as the PC is known.
4. If the instruction was `OUT p`, `STM` or `STN`, act on it with the A and the registers just
   read.

For `IN p` or `LDM` in step 1, replace the low four bits of the instruction with the value.
For the address after `RET` or `JPX`, present the kept address or A:R1:R0.

`test/fib.asm` computes the 8-bit Fibonacci numbers in R1:R0 and halts with 233.
`test/mem.asm` fills 32 nibbles of memory, reads them back, and puts their sum on output
ports 0 and 1. `test/ptr.asm` writes 40 nibbles through an 8-bit pointer stepped across the
rows with a carry, counted by an 8-bit count; `test/pair.asm` does the same with `INCP` and
`DECP`. `test/call.asm` calls subroutines two deep, copies memory through the second pointer
and takes a computed jump. The cocotb bench in `test/` is such a host: it runs those programs
and 30000 random words, and checks the PC, A, every register and the flags against the
reference model after every word. `tools/microcpu.py` has the same host as a Python class.
`host/microcpu_host.py` is the
host for the demo board's RP2 in MicroPython, with the eight clocks of a word done by one PIO
state machine; `host/fpga_test.py` runs the same tests with it on the FPGA breakout or the chip.

## External hardware

A host for the program, the data memory and the ports: the RP2040 on the Tiny Tapeout demo
board.
