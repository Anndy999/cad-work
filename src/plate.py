"""Rectangular plate with a centered through-hole. Dimensions in mm."""

import build123d as bd
from cad import model

LENGTH = model.param("length", 60.0)
WIDTH = model.param("width", 40.0)
THICKNESS = model.param("thickness", 5.0)
HOLE_DIAMETER = model.param("hole_diameter", 10.0)


@model
def plate():
    blank = bd.Box(LENGTH, WIDTH, THICKNESS)
    cutter = bd.Cylinder(HOLE_DIAMETER / 2, THICKNESS)
    part = blank - cutter
    part.label = "center-drilled plate"
    return part


if __name__ == "__main__":
    plate()
