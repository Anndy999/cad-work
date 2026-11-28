"""Verify the source geometry and parse the plate's exported deliverables."""

import math
import sys
from pathlib import Path

import build123d as bd
import ezdxf
from PIL import Image
from pygltflib import GLTF2

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from plate import plate

EXPORTS = ROOT / "exports"
DIMENSIONS = (60, 40, 5)
VOLUME = (60 * 40 - math.pi * 5**2) * 5


def check_solid(shape):
    assert shape.is_valid and len(shape.solids()) == 1
    assert all(math.isclose(a, b, abs_tol=1e-6)
               for a, b in zip(shape.bounding_box().size, DIMENSIONS, strict=True))
    assert math.isclose(shape.volume, VOLUME, abs_tol=1e-5)
    [bore] = [face for face in shape.faces() if face.geom_type == bd.GeomType.CYLINDER]
    assert math.isclose(2 * bore.radius, 10, abs_tol=1e-6)
    box = bore.bounding_box()
    assert all(math.isclose(a, b, abs_tol=1e-6)
               for a, b in zip((*box.min, *box.max), (-5, -5, -2.5, 5, 5, 2.5), strict=True))
    return shape.volume


print(f"Live model volume {check_solid(plate().shape):.9f} mm³")
print(f"STEP round-trip volume {check_solid(bd.import_step(EXPORTS / 'plate.step')):.9f} mm³")

for suffix in ("stl", "3mf"):
    [mesh] = bd.Mesher().read(EXPORTS / f"plate.{suffix}")
    assert mesh.solids()
    assert all(math.isclose(a, b, abs_tol=1e-5)
               for a, b in zip(mesh.bounding_box().size, DIMENSIONS, strict=True))
    assert math.isclose(mesh.volume, VOLUME, rel_tol=1e-3), mesh.volume
    print(f"{suffix.upper()} mesh volume {mesh.volume:.6f} mm³")

gltf = GLTF2().load(EXPORTS / "plate.glb")
[mesh] = gltf.meshes
[primitive] = mesh.primitives
positions = gltf.accessors[primitive.attributes.POSITION]
assert positions.count > 0 and gltf.accessors[primitive.indices].count > 0
assert tuple(b - a for a, b in zip(positions.min, positions.max, strict=True)) == DIMENSIONS
print(f"GLB {positions.count} positions")

drawing = ezdxf.readfile(EXPORTS / "plate.dxf")
entities = drawing.modelspace()
assert drawing.units == 4 and len(entities.query("LINE")) == 4
[circle] = list(entities.query("CIRCLE"))
assert math.isclose(circle.dxf.radius, 5, abs_tol=1e-6)
assert circle.dxf.center.isclose((0, 0, 0))
print("DXF 4 lines and centered Ø10 mm circle")

for suffix in ("step", "stl", "3mf", "glb", "dxf", "pdf"):
    assert (EXPORTS / f"plate.{suffix}").stat().st_size > 0

if "--png" in sys.argv:
    with Image.open(EXPORTS / "plate.png") as image:
        assert image.format == "PNG"
        image.load()
        assert image.getbbox() and any(low != high for low, high in image.convert("RGB").getextrema())
        print(f"PNG decoded {image.width}×{image.height}")
