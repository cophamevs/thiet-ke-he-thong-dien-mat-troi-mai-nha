"""
Auto-generate solar PV layout DXF using ezdxf backend (headless, no AutoCAD needed).
Usage: python generate-layout.py --width 15000 --height 8000 --module-w 1134 --module-h 1722 --cols 10 --rows 4 --output layout.dxf
"""

import argparse
import math

try:
    import ezdxf
except ImportError:
    print("Install ezdxf: pip install ezdxf")
    exit(1)


def create_pv_layout(
    roof_w: float,
    roof_h: float,
    mod_w: float,
    mod_h: float,
    cols: int,
    rows: int,
    gap: float = 20,
    output: str = "layout.dxf",
):
    doc = ezdxf.new("R2010")
    doc.layers.new("PV-ROOF", dxfattribs={"color": 8})
    doc.layers.new("PV-MODULE", dxfattribs={"color": 2})
    doc.layers.new("PV-STRING", dxfattribs={"color": 3})
    doc.layers.new("PV-DIM", dxfattribs={"color": 3})
    doc.layers.new("PV-ANNO", dxfattribs={"color": 7})

    msp = doc.modelspace()

    # Roof outline
    msp.add_lwpolyline(
        [(0, 0), (roof_w, 0), (roof_w, roof_h), (0, roof_h), (0, 0)],
        dxfattribs={"layer": "PV-ROOF"},
    )

    # Modules in grid
    string_no = 1
    for r in range(rows):
        for c in range(cols):
            x = c * (mod_w + gap)
            y = r * (mod_h + gap)
            msp.add_lwpolyline(
                [
                    (x, y),
                    (x + mod_w, y),
                    (x + mod_w, y + mod_h),
                    (x, y + mod_h),
                    (x, y),
                ],
                dxfattribs={"layer": "PV-MODULE"},
            )

        # String label
        mid_y = r * (mod_h + gap) + mod_h / 2
        msp.add_text(
            f"S{string_no}",
            dxfattribs={
                "layer": "PV-ANNO",
                "height": 150,
                "insert": (cols * (mod_w + gap) + 200, mid_y),
            },
        )
        string_no += 1

    # Dimensions
    msp.add_aligned_dim(
        p1=(0, 0), p2=(roof_w, 0), dimline=(roof_w / 2, -500),
        dxfattribs={"layer": "PV-DIM"},
    ).render()
    msp.add_aligned_dim(
        p1=(0, 0), p2=(0, roof_h), dimline=(-500, roof_h / 2),
        dxfattribs={"layer": "PV-DIM"},
    ).render()

    doc.saveas(output)
    print(f"Saved: {output}")
    print(f"  Array: {cols} cols x {rows} rows = {cols * rows} modules")
    print(f"  Roof: {roof_w} x {roof_h} mm")
    print(f"  Area: {roof_w * roof_h / 1e6:.1f} m²")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Generate solar PV layout DXF")
    parser.add_argument("--width", type=float, default=15000, help="Roof width (mm)")
    parser.add_argument("--height", type=float, default=8000, help="Roof height (mm)")
    parser.add_argument("--module-w", type=float, default=1134, help="Module width (mm)")
    parser.add_argument("--module-h", type=float, default=1722, help="Module height (mm)")
    parser.add_argument("--cols", type=int, default=10, help="Number of columns")
    parser.add_argument("--rows", type=int, default=4, help="Number of rows")
    parser.add_argument("--gap", type=float, default=20, help="Gap between modules (mm)")
    parser.add_argument("--output", default="layout.dxf", help="Output DXF file")
    args = parser.parse_args()

    create_pv_layout(
        roof_w=args.width,
        roof_h=args.height,
        mod_w=args.module_w,
        mod_h=args.module_h,
        cols=args.cols,
        rows=args.rows,
        gap=args.gap,
        output=args.output,
    )
