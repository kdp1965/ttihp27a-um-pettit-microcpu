# Harden log

Local LibreLane 3.1 runs (`harden/`, IHP-Open-PDK ihp-sg13cmos5l, the version LibreLane pins) of
tt_um_pettit_microcpu on the ttihp27a micro tile. The design is the gf180mcu MicroCPU
(ttgf26e) as ported; the recipe is `src/config.json` and `src/tt_um_pettit_microcpu.sdc`
(the ADPCM port's, with the hold uncertainty at 0.05 ns).

## The tile

See the ADPCM port's HARDEN.md: 86.40 x 68.04 um, 16 rows of 168 sites (0.48 x 3.78 um),
4877 um2 of core, of which the 8 leftmost and 8 rightmost site columns of every row are never
given a logic cell (the Metal2 power stripe pairs' via metal keeps pins out): the usable core
is 4413 um2. A design legalizes reliably at about 4000 um2 of cells after the clock tree and
the repairs; at 4300 (97% of the usable area) it is a coin flip. The IHP flop is 49 um2
(dfrbpq_1), a nand2 7.3, a mux2 18.1, a buf_4 14.5. The liberty's `default_max_fanout : 8`
makes the resizer buffer every net with more than 8 loads whatever MAX_FANOUT_CONSTRAINT says.

## Synthesis (2026-12-25/26)

| run | RTL | strategy | um2 | flops | tiehi |
|---|---|---|---|---|---|
| s1 | as ported (25 flops without reset) | AREA 0 | 4338 | 40 | 25 |
| s_arst | every flop on the asynchronous reset | AREA 0 | 4209 | 40 | 0 |
| s_arst_area1 | the same | AREA 1 | 4175 | 40 | 0 |
| s_arst_area2 | | AREA 2 | 4180 | | |
| s_arst_area3 | | AREA 3 | 4541 | | |
| s_arst_delay0 | | DELAY 0 | 4626 | | |
| s_arst_nopair | without INCP / DECP | AREA 0 | 3910 | 40 | 0 |

A library flop has a RESET_B pin either way; a flop without a reset costs a tiehi (7.3 um2)
on it, and 25 of them were 181 um2. The gf180mcu chip synthesized to 6140 um2 in its 63.7 um2
flops; the logic here is 2215 um2 against the flops' 1960.

What each feature costs (harden/trials/tt_um_pettit_microcpu_t.v with one `ifdef` knob, every
flop on the asynchronous reset, AREA 1, against 4175 um2; `trial_a_*.json`):

| removed | um2 saved |
|---|---|
| JMP (pend, jt, the address word on ui_in) | 304 |
| INCP / DECP | 265 |
| the shifts | 167 |
| the page branches BR BZ BNZ BC | 157 |
| the phase-3 low view ({A, next PC[11:8]} on uo_out) | 75 |
| AND OR XOR | 73 |
| the {R3, R2} view at phase 1 | 43 |
| INC / DEC | 40 |

Writing the logic-op select from `lf`'s bits directly cost 20 um2 more, not less: the mapper
does this better than hand-written muxes.

## Hardens (2026-12-26)

| run | recipe | result |
|---|---|---|
| r1 | s_arst_area1 as is (MAX_FANOUT 24) | GPL utilization 95.6% (GPL-0302: the pin-density adjust is 490 um2 here), 22 fanout buffers, 88.9% at RepairDesignPostGPL: DPL-0033 (1 overlap, 1 padding, 2 blocked-layer cells) |
| r2 | MAX_FANOUT_CONSTRAINT 64, PL_TARGET_DENSITY_PCT 98, PL_ROUTABILITY_DRIVEN off | still 23 buffers in 12 nets (the liberty's fanout 8), 89.0%: DPL-0033 |
| r3 | the same with routability-driven placement on | the same, 5 blocked-layer cells |
| r4 | without INCP / DECP, routability off, density 94 | 18 buffers in 11 nets, 82.9% after placement; CTS added 308 um2 (16 clock buffers: 7 for the 40 registers and 9 for the 16 output muxes that take `clk` as data, "clock net clk for macros has 16 sinks"), 89.2%: DPL-0033 |

As designed, 4175 + 131 (fanout buffers) + 308 (clock tree) = 4614 um2 of cells, 94.6% of the
core and 105% of its usable area: the MicroCPU does not fit this tile, and without INCP / DECP
it is still at 89% of the core at CTS, where the ADPCM was a coin flip at 88%. About 600 um2
have to go for a reliable harden, and no single feature is that big: an instruction-set or
host-protocol decision, not a flow one. The fanout buffers and most of the clock tree are fixed
costs of the library and of the output mux on the clock level.

## Without INCP / DECP, through the whole flow (2026-12-26)

Ken asked for the smallest ISA change first: drop INCP / DECP only (every F opcode a jump again,
as on the sky130 chip), async reset on every flop, `SYNTH_STRATEGY AREA 1`, and six placement
draws through the full flow: `PL_TARGET_DENSITY_PCT` 92 / 94 / 96 / 98 with routability-driven
placement, 92 / 96 without (`trials/trial_p*.json`, `trial_pn*.json`). Synthesis: 3806.6 um2,
227 cells, 237 nets, 860 pins; the placer's pin-density adjust is 420 um2 here (313 on the
ADPCM), so global placement sees 86.7%.

| run | density | CTS | router |
|---|---|---|---|
| p92 | 92 | 4287 um2, 87.9%, legal | 64 iterations, 4 h 37 min: 782 -> 300 (iteration 46) -> 214 from iteration 61; final 214 route DRC (109 Metal2 spacing, 105 shorts; 150 on Metal2, 64 on Metal3), 229 Magic DRC, 42 LVS; hold +0.070, setup +13.0 |
| p94 | 94 | DPL-0033 (`delaybuf_0_clk` on a blocked layer) | - |
| p96 | 96 | 4264 um2, 87.4%, legal | 346 -> 214 at iteration 57 and frozen there; stopped at iteration 59 after 3 h 20 min |
| p98, pn92, pn96 | | not run: stopped, see below | |

The cells fit now (97% of the usable area, legal in two draws of three), and the wiring does not.
The global router's final report on p92 used 85.0% of Metal2 and 68.6% of Metal3 for 17.2 mm of
wire; the ADPCM r3, the same cell area on the same tile, used 68.1% / 53.0% for 13.2 mm and the
detailed router closed in 13 iterations (262 -> 0). Here the router's count fell from 300 to 214
over fifteen iterations and then stopped moving; 160 of the 214 violations sit in rows 14 to 17
at x 50 to 70 um, the upper right quadrant, on the busiest nets: `ui_in[7]` (43), the register
clock tree `clknet_0_clk_regs` (30), `r2[0]` (28) and the second clock tree's `delaynet_4_clk`
(19) and `delaynet_3_clk` (12). The same 214 on two different placements says the wiring, not the
draw, is the limit: p98, pn92 and pn96 could only repeat it, so the loop was stopped.

What this tile offers a design is therefore two budgets, and the CPU breaks the second: about
4000 um2 of cells after CTS, and a wiring density near the ADPCM's (two routing layers, 68% of
Metal2 at global routing). A CPU has more pins per cell than a codec (3.8 against 3.6) and its
operand buses and the instruction input cross the tile; its clock tree is 332 um2 against the
ADPCM's 131 because the 16 output muxes take `clk` as data and CTS builds them a second tree
with delay nets, which then show up among the violations. The output protocol is the one feature
whose removal cuts both budgets at once (about 200 um2 of clock buffers and one of the two clock
trees); the 8-bit PC (option 2) cuts cells and the address bus. Neither alone is measured to
route; the two together, or the full 1x1 tile, are the choices left.
