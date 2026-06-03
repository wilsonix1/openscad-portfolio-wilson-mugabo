// Wilson Mugabo - OpenSCAD Portfolio Sample
// Parametric wall bracket

$fn = 48;

bracket_width = 90;
bracket_height = 70;
bracket_depth = 55;
plate_thickness = 6;
hole_radius = 4;
brace_thickness = 8;

module screw_holes() {
    translate([bracket_width * 0.25, bracket_height * 0.3, -1])
        cylinder(h = plate_thickness + 2, r = hole_radius);

    translate([bracket_width * 0.75, bracket_height * 0.3, -1])
        cylinder(h = plate_thickness + 2, r = hole_radius);

    translate([bracket_width * 0.5, bracket_height * 0.72, -1])
        cylinder(h = plate_thickness + 2, r = hole_radius);
}

module wall_plate() {
    difference() {
        cube([bracket_width, bracket_height, plate_thickness]);
        screw_holes();
    }
}

module support_arm() {
    translate([0, bracket_height - plate_thickness, 0])
        cube([bracket_width, plate_thickness, bracket_depth]);
}

module triangular_brace(x_position) {
    translate([x_position, bracket_height - plate_thickness, plate_thickness])
        rotate([90, 0, 90])
            linear_extrude(height = brace_thickness)
                polygon(points = [
                    [0, 0],
                    [bracket_depth - plate_thickness, 0],
                    [0, bracket_height - plate_thickness]
                ]);
}

union() {
    wall_plate();
    support_arm();
    triangular_brace(bracket_width * 0.25);
    triangular_brace(bracket_width * 0.70);
}
