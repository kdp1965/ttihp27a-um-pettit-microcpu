#!/usr/bin/env python3
"""lef_template_pins.py IN.lef OUT.lef --x X0 X1 [--layer Metal3] [--net VPWR --net VGND]

The micro tile container (tt-support-tools micro_container.py, check_micro_tile)
admits a tile only if its LEF's power pins on the pin layer are exactly the
template's straps (x from 2.88 to 83.52 um on the cmos5l tile).  Magic's LEF
writer declares the whole labeled strap as the pin, so a tile whose straps
run on into the die margins (the margin-stripe experiment, HARDEN.md) fails
that check although the precheck passes.  This trims the power pins'
rectangles on the layer to x in [X0, X1] and declares the metal trimmed off
as obstructions on the layer: the pins where the container's vias land, the
strap ends under the Metal2 margin stripes an obstruction like the rest of the
tile's metal.  Pins within the range, other layers and other pins are left as
they are.  Returns/prints the number of rectangles trimmed.
"""
import re
import sys

RECT = re.compile(r"^(\s*)RECT ([\d.]+) ([\d.]+) ([\d.]+) ([\d.]+) ;\s*$")


def template_pins(text, x0, x1, layer="Metal3", nets=("VPWR", "VGND")):
    """-> (new LEF text, [trimmed-off boxes])."""
    out, cut = [], []
    pin = cur_layer = None
    in_obs = False
    for line in text.splitlines():
        s = line.strip()
        if s.startswith("PIN "):
            pin, cur_layer = s.split()[1], None
        elif s.startswith("END ") and pin and s.split()[1] == pin:
            pin = None
        elif s == "OBS":
            in_obs = True
        elif s == "END" and in_obs:
            if cut:
                out.append(f"      LAYER {layer} ;")
                out += [f"        RECT {a:.3f} {b:.3f} {c:.3f} {d:.3f} ;" for a, b, c, d in cut]
            in_obs = False
        elif s.startswith("LAYER "):
            cur_layer = s.split()[1]
        elif pin in nets and cur_layer == layer:
            m = RECT.match(line)
            if m:
                a, b, c, d = (float(v) for v in m.groups()[1:])
                if a < x0 or c > x1:
                    if a < x0:
                        cut.append((a, b, min(c, x0), d))
                    if c > x1:
                        cut.append((max(a, x1), b, c, d))
                    line = f"{m.group(1)}RECT {max(a, x0):.3f} {b:.3f} {min(c, x1):.3f} {d:.3f} ;"
        out.append(line)
    return "\n".join(out) + "\n", cut


def rewrite(src, dst, x0, x1, layer="Metal3", nets=("VPWR", "VGND")):
    with open(src, encoding="utf8") as f:
        text, cut = template_pins(f.read(), x0, x1, layer, nets)
    with open(dst, "w", encoding="utf8") as f:
        f.write(text)
    return cut


def main(argv):
    args = [a for a in argv if not a.startswith("--")]
    x = [float(v) for v in argv[argv.index("--x") + 1:argv.index("--x") + 3]]
    layer = argv[argv.index("--layer") + 1] if "--layer" in argv else "Metal3"
    nets = tuple(argv[i + 1] for i, a in enumerate(argv) if a == "--net") or ("VPWR", "VGND")
    src, dst = [a for a in args if a.endswith(".lef")][:2]
    cut = rewrite(src, dst, x[0], x[1], layer, nets)
    for a, b, c, d in cut:
        print(f"{layer} {a:.3f} {b:.3f} {c:.3f} {d:.3f} pin -> obstruction")
    print(f"{len(cut)} strap ends trimmed off the {layer} power pins, x kept in [{x[0]}, {x[1]}]")


if __name__ == "__main__":
    main(sys.argv[1:])
