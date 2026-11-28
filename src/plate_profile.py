"""Planar cut profile derived from the plate dimensions."""

import build123d as bd
from cad import model
from plate import HOLE_DIAMETER, LENGTH, WIDTH


@model
def plate_profile():
    with bd.BuildSketch() as profile:
        bd.Rectangle(LENGTH, WIDTH)
        bd.Circle(HOLE_DIAMETER / 2, mode=bd.Mode.SUBTRACT)
    return profile.sketch


if __name__ == "__main__":
    plate_profile()
