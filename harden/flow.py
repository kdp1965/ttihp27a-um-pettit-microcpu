#!/usr/bin/env python3
"""flow.py [--to=Step.Id] [tag] - LibreLane's Classic flow on config_merged.json
(configure.py) plus one project step, Tile.PlacementBlockages, right after the
PDN: hard placement blockages over the boxes in HARD_PLACEMENT_BLOCKAGES
(odb_blockages.py).  Unset, the step does nothing and the flow is the Classic
one `make harden` runs.  Inside the LibreLane nix shell, PDK_ROOT set:

    python3 flow.py [--to=Step.Id] tag        (make hardenpy TAG=x [OVERLAY=..] [TO=..])
"""
import json
import os
import sys
from decimal import Decimal
from typing import List, Optional

from librelane.config import Variable
from librelane.flows.classic import Classic
from librelane.steps import OpenROAD, Step
from librelane.steps.odb import OdbpyStep

HERE = os.path.dirname(os.path.abspath(__file__))


@Step.factory.register()
class PlacementBlockages(OdbpyStep):
    """Hard placement blockages (no cell, buffer or filler ever) over boxes of
    the die, with the rows and the Metal1 rails left running through them."""
    id = "Tile.PlacementBlockages"
    name = "Hard Placement Blockages"
    config_vars = [
        Variable("HARD_PLACEMENT_BLOCKAGES", Optional[List[List[Decimal]]],
                 "Boxes [x0, y0, x1, y1] in um that never hold a cell; the rows (and the rails) run through. Unset: nothing.", default=None),
    ]

    def get_script_path(self):
        return os.path.join(HERE, "odb_blockages.py")

    def get_command(self) -> List[str]:
        cmd = super().get_command()
        for box in self.config["HARD_PLACEMENT_BLOCKAGES"]:
            cmd += ["--box"] + [str(v) for v in box]
        return cmd

    def run(self, state_in, **kwargs):
        if not self.config["HARD_PLACEMENT_BLOCKAGES"]:
            return {}, {}
        return super().run(state_in, **kwargs)


class TileFlow(Classic):
    Steps = list(Classic.Steps)
    Steps.insert(Steps.index(OpenROAD.GeneratePDN) + 1, PlacementBlockages)


def main():
    to = next((a.split("=", 1)[1] for a in sys.argv if a.startswith("--to=")), None)
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    cfg = json.load(open(os.path.join(HERE, "config_merged.json"), encoding="utf8"))
    flow = TileFlow(cfg, design_dir=HERE, pdk="ihp-sg13cmos5l", pdk_root=os.environ["PDK_ROOT"])
    flow.start(tag=args[0] if args else None, **({"to": to} if to else {}))


if __name__ == "__main__":
    main()
