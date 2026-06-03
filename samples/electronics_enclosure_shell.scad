// Wilson Mugabo - OpenSCAD Portfolio Sample
// Electronics enclosure shell with lid concept

$fn = 48;

outer_width = 110;
outer_depth = 75;
outer_height = 32;
wall = 3;
lid_height = 4;
post_radius = 4;
post_hole_radius = 1.6;

module box_shell() {
    difference() {
        cube([outer_width, outer_depth, outer_height]);

        translate([wall, wall, wall])
            cube([
                outer_width - (wall * 2),
                outer_depth - (wall * 2),
                outer_height
            ]);
    }
}

module standoff(x, y) {
    translate([x, y, wall])
        difference() {
            cylinder(h = outer_height - wall - lid_height, r = post_radius);
            translate([0, 0, -1])
                cylinder(h = outer_height + 2, r = post_hole_radius);
        }
}

module lid() {
    translate([0, outer_depth + 18, 0])
        difference() {
            cube([outer_width, outer_depth, lid_height]);

            translate([12, 12, -1])
                cylinder(h = lid_height + 2, r = post_hole_radius);
            translate([outer_width - 12, 12, -1])
                cylinder(h = lid_height + 2, r = post_hole_radius);
            translate([12, outer_depth - 12, -1])
                cylinder(h = lid_height + 2, r = post_hole_radius);
            translate([outer_width - 12, outer_depth - 12, -1])
                cylinder(h = lid_height + 2, r = post_hole_radius);
        }
}

box_shell();
standoff(12, 12);
standoff(outer_width - 12, 12);
standoff(12, outer_depth - 12);
standoff(outer_width - 12, outer_depth - 12);
lid();
