# Harden tt_um_pettit_microcpu on IHP sg13cmos5l on this machine with LibreLane.
#
#   make harden TAG=t1 [OVERLAY=trial.json] [TO=OpenROAD.GlobalRouting]
#   make synth  TAG=s1          synthesis only: runs/s1/*-yosys-synthesis/reports/stat.rpt
#   make status RUN=runs/t1 ; make clean
#
# LibreLane and the tools come from the dev shell of a LibreLane checkout
# (LIBRELANE, 3.1 for the ihp-sg13cmos5l PDK), the PDK from PDK_ROOT (LibreLane
# fetches the version it pins into PDK_ROOT/ciel with ciel).
# Results: runs/<tag>/final/.
LIBRELANE ?= $(HOME)/projects/tiny_tapeout/librelane-3.1.0rc1
export PDK_ROOT ?= $(HOME)/projects/fossi
PDK = ihp-sg13cmos5l
TOP = tt_um_pettit_microcpu
TAG ?= $(shell date +%Y%m%d-%H%M%S)
TO ?=
OVERLAY ?=
CONF = $(if $(OVERLAY),--overlay=$(OVERLAY),)
FLOW = librelane --pdk-root $(PDK_ROOT) --pdk $(PDK) --hide-progress-bar --run-tag $(TAG)

ifeq ($(IN_NIX_SHELL),)
NIX_RUN = nix-shell $(LIBRELANE)/shell.nix --run
else
NIX_RUN = sh -c
endif

harden:
	$(NIX_RUN) "python3 configure.py $(CONF) && $(FLOW) $(if $(TO),--to $(TO),) config_merged.json"

synth:
	$(NIX_RUN) "python3 configure.py $(CONF) && $(FLOW) --to Yosys.Synthesis config_merged.json"

# The same flow through flow.py (Classic plus the project's Tile.PlacementBlockages
# step, a no-op unless the overlay sets HARD_PLACEMENT_BLOCKAGES)
hardenpy:
	$(NIX_RUN) "python3 configure.py $(CONF) && python3 flow.py $(if $(TO),--to=$(TO),) $(TAG)"

RUN ?=
status:
	python3 status.py $(RUN)

clean:
	rm -rf runs config_merged.json

.PHONY: harden hardenpy synth status clean

# The shuttle's own flow and its precheck.  Needs tt (a symlink to a checkout of
# tt-support-tools main with micro tile support) and TT_VENV (a venv with the tools'
# requirements: yaml, klayout, gdstk, chevron, yowasp-yosys); LibreLane comes from the nix
# shell, which must be first on the PATH for the tool's `python -m librelane`.
#   make ttharden                  -> ../runs/wokwi (the TT run tag, at the repo root)
#   make precheck RUN=../runs/wokwi (or RUN=runs/r3) -> the precheck on a run's GDS, from a submission-shaped copy
TT_VENV ?= $(HOME)/projects/tiny_tapeout/ttihp27a/ttihp27a-um-pettit-flying-prisms/.venv-tt
TT_PDK_ROOT = $(shell ls -d $(PDK_ROOT)/ciel/ihp-sg13/versions/*/ 2>/dev/null | head -1)
TT_ENV = export PDK_ROOT=$(TT_PDK_ROOT) PDK=$(PDK) PATH=\$$PATH:$(TT_VENV)/bin;

ttharden:
	@test -e ../tt || (echo "no ../tt: ln -s <tt-support-tools checkout> ../tt"; exit 1)
	cd .. && rm -rf runs/wokwi && $(NIX_RUN) "$(TT_ENV) $(TT_VENV)/bin/python tt/tt_tool.py --pdk $(PDK) --no-docker --no-venv --create-user-config --harden"

PRECHECK_DIR = $(abspath precheck_tmp)
precheck:
	@test -f $(RUN)/final/gds/$(TOP).gds || (echo "no final GDS in '$(RUN)'"; exit 1)
	rm -rf $(PRECHECK_DIR) && mkdir -p $(PRECHECK_DIR)/gds $(PRECHECK_DIR)/lef
	cp $(RUN)/final/gds/$(TOP).gds $(PRECHECK_DIR)/gds/ && cp $(RUN)/final/lef/$(TOP).lef $(PRECHECK_DIR)/lef/
	cp $(RUN)/final/pnl/$(TOP).pnl.v $(PRECHECK_DIR)/gds/$(TOP).v && cp ../info.yaml $(PRECHECK_DIR)/
	cd ../tt/precheck && $(NIX_RUN) "$(TT_ENV) $(TT_VENV)/bin/python precheck.py --gds $(PRECHECK_DIR)/gds/$(TOP).gds --tech $(PDK)"

.PHONY: ttharden precheck

# Copy a run's GDS, LEF and netlists to ../local_build/, for a gds workflow
# that publishes a local harden (TinyTapeout/tt-gds-action/custom_gds) instead
# of hardening on the runner:  make promote RUN=runs/t1
promote:
	@test -f $(RUN)/final/gds/$(TOP).gds || (echo "no final GDS in '$(RUN)'"; exit 1)
	mkdir -p ../local_build/gds ../local_build/lef ../local_build/nl ../local_build/pnl
	cp $(RUN)/final/gds/$(TOP).gds ../local_build/gds/
	cp $(RUN)/final/lef/$(TOP).lef ../local_build/lef/
	cp $(RUN)/final/nl/$(TOP).nl.v ../local_build/nl/
	cp $(RUN)/final/pnl/$(TOP).pnl.v ../local_build/pnl/

.PHONY: promote
