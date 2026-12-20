// Starter parametric OpenSCAD model (dimensions in mm)

/* [Dimensions (mm)] */
plate_width = 60.0;
plate_depth = 40.0;
plate_height = 4.0;
corner_radius = 5.0;
hole_diameter = 4.2;
hole_inset = 8.0;

$fn = 32;

eps = 0.05;

module rounded_plate() {
    difference() {
        linear_extrude(height = plate_height)
            offset(r = corner_radius)
                square([plate_width - 2 * corner_radius, plate_depth - 2 * corner_radius], center = true);

        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([
                sx * (plate_width / 2 - hole_inset),
                sy * (plate_depth / 2 - hole_inset),
                -eps
            ])
                cylinder(d = hole_diameter, h = plate_height + 2 * eps);
        }
    }
}

rounded_plate();
