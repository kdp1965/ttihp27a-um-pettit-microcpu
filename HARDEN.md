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
