// Wilson Mugabo - OpenSCAD Portfolio Sample
// Cable grommet plate

$fn = 64;

plate_width = 120;
plate_height = 65;
plate_thickness = 4;
corner_radius = 8;
cable_opening_radius = 18;
mount_hole_radius = 3;

module rounded_rectangle(width, height, radius) {
    hull() {
        translate([radius, radius, 0])
            circle(r = radius);
        translate([width - radius, radius, 0])
            circle(r = radius);
        translate([radius, height - radius, 0])
            circle(r = radius);
        translate([width - radius, height - radius, 0])
            circle(r = radius);
    }
}

module mounting_holes() {
    translate([18, plate_height / 2, -1])
        cylinder(h = plate_thickness + 2, r = mount_hole_radius);

    translate([plate_width - 18, plate_height / 2, -1])
        cylinder(h = plate_thickness + 2, r = mount_hole_radius);
}

difference() {
    linear_extrude(height = plate_thickness)
        rounded_rectangle(plate_width, plate_height, corner_radius);

    translate([plate_width / 2, plate_height / 2, -1])
        cylinder(h = plate_thickness + 2, r = cable_opening_radius);

    mounting_holes();
}
