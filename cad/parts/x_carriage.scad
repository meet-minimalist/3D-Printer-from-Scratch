// X carriage with V6 groove mount, and the front hotend clamp.
// Local frame: origin on the bottom X rod axis at the carriage centre. Rods along X.
include <../config.scad>

part = "all";   // "carriage", "clamp" or "all"

cw       = 60;                          // carriage width
plate_y  = [-17, -11];
snap_y   = 3;                           // bearing blocks wrap 3 mm past the rod axis: bearings snap in
belt_cz  = x_rod_dist/2 + pulley_r;     // top run of the X belt
clamp_d  = 17;                          // depth of the front clamp
bolt_x   = 12.5;
bolt_z   = hotend_top - 6.35;

module v6_groove() translate([0, hotend_y, hotend_top]) {
    translate([0, 0, -3.8])  cylinder(d = 16.3, h = 4);
    translate([0, 0, -9.8])  cylinder(d = 12.3, h = 6.2);
    translate([0, 0, -12.9]) cylinder(d = 16.3, h = 3.2);
}

module clamp_bolts() for (x = [-bolt_x, bolt_x])
    translate([x, hotend_y - clamp_d - 1, bolt_z]) rotate([-90, 0, 0]) cylinder(d = m3_d, h = 40);

module x_carriage() {
    difference() {
        union() {
            translate([-cw/2, plate_y[0], -12]) cube([cw, plate_y[1] - plate_y[0], x_rod_dist + 24]);
            for (z = [0, x_rod_dist]) translate([-cw/2, plate_y[1], z - 10.5]) cube([cw, snap_y - plate_y[1], 21]);
            translate([-15, plate_y[1], belt_cz - 5]) cube([30, 18, 10]);
            translate([-17, hotend_y, hotend_top - 12.7]) cube([34, plate_y[0] - hotend_y, 12.7]);
        }
        for (z = [0, x_rod_dist]) {
            translate([-cw/2 - 1, 0, z]) rotate([0, 90, 0]) cylinder(d = lm_d + 0.1, h = cw + 2);
            for (x = [-cw/4, cw/4]) translate([x, 0, z]) rotate([0, 90, 0]) difference() {
                cylinder(r = 12, h = 4, center = true);
                cylinder(r = 9.5, h = 5, center = true);
            }
        }
        // belt slot (6 mm GT2)
        translate([-16, -3.5, belt_cz - 1]) cube([32, 7, 2]);
        v6_groove();
        clamp_bolts();
        for (x = [-bolt_x, bolt_x]) translate([x, plate_y[1] + 2, bolt_z]) rotate([90, 0, 0])
            cylinder(d = m3_nut, h = 5, $fn = 6);
    }
}

module hotend_clamp() difference() {
    translate([-17, hotend_y - clamp_d, hotend_top - 12.7]) cube([34, clamp_d, 12.7]);
    v6_groove();
    clamp_bolts();
}

if (part == "carriage" || part == "all") x_carriage();
if (part == "clamp" || part == "all") translate([0, part == "all" ? -30 : 0, 0]) hotend_clamp();
