"""Dimensioned PDF derived from the plate model."""

from cad.eng_drawing import Sheet, eng_drawing
from plate import HOLE_DIAMETER, THICKNESS, plate


@eng_drawing(out="../exports/plate.pdf")
def plate_drawing():
    sheet = Sheet("A4", title="CENTER-DRILLED PLATE", part_number="PLATE-001", revision="A")
    top, front, right, iso = sheet.three_views(plate().shape, iso=True)
    top.overall()
    front.overall()
    top.hole((0, 0, THICKNESS / 2), HOLE_DIAMETER, thru=True)
    return sheet


if __name__ == "__main__":
    plate_drawing()
