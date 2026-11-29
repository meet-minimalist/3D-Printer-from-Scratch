// Y axis parts: motor mount, idler, rod holder, bearing holder, belt clamp.
include <../config.scad>

part = "all";   // "motor_mount", "idler", "rod_holder", "bearing_holder", "belt_clamp" or "all"

// Local frame: origin at the front face of the front bar, X = 0, Z = 0 (table). -Y is outward.
module y_motor_mount() {
    mw = nema_w/2 + 2;
    difference() {
        union() {
            translate([8, y_motor_y - mw, 0]) cube([6, mw - y_motor_y, y_pulley_z + mw]);
            translate([-30, -5, 0]) cube([44, 5, ext]);
            translate([-30, y_motor_y - mw, 0]) cube([44, mw - y_motor_y, 4]);
        }
        translate([7, y_motor_y, y_pulley_z]) rotate([0, 90, 0]) {
            cylinder(d = nema_boss + 1, h = 10);
            for (a = [-1, 1], b = [-1, 1]) translate([a * nema_hole/2, b * nema_hole/2, 0]) cylinder(d = m3_d, h = 10);
        }
        for (x = [-22, 0]) translate([x, -6, ext/2]) rotate([-90, 0, 0]) cylinder(d = m5_d, h = 10);
    }
}

// Local frame: origin at the rear face of the rear bar, X = 0, Z = 0. +Y is outward.
module y_idler() difference() {
    union() {
        translate([-20, 0, 0]) cube([40, 5, ext]);
        for (x = [-11, 6]) translate([x, 0, 0]) cube([5, y_idler_y + 8, y_pulley_z + 8]);
        translate([-11, 0, 0]) cube([22, y_idler_y + 8, 4]);
    }
    translate([-15, y_idler_y, y_pulley_z]) rotate([0, 90, 0]) cylinder(d = m3_d, h = 30);
    for (x = [-16, 16]) translate([x, -1, ext/2]) rotate([-90, 0, 0]) cylinder(d = m5_d, h = 10);
}

// Local frame: origin on the rod axis at the rod end. +Y points along the rod.
module y_rod_holder() {
    bz = ext - y_rod_z;     // bar top: -10
    difference() {
        translate([-17, -9, bz]) cube([34, 24, -bz + rod_d/2 + 4]);
        rotate([-90, 0, 0]) cylinder(d = rod_d + clr, h = 20);
        for (x = [-11, 11]) translate([x, 0, bz - 1]) {
            cylinder(d = m5_d, h = 30);
            translate([0, 0, 7]) cylinder(d = m5_head, h = 30);
        }
    }
}

// Local frame: origin at the bearing centre. Top face touches the aluminium Y plate.
module y_bearing_holder() {
    top = carriage_plate_z - y_rod_z;   // 10.5
    difference() {
        translate([-12, -15, -3]) cube([24, 30, top + 3]);
        rotate([90, 0, 0]) cylinder(d = lm_d + 0.1, h = lm_l + 0.4, center = true);
        rotate([90, 0, 0]) cylinder(d = rod_d + 3, h = 40, center = true);
        for (x = [-8, 8], y = [-13, 13]) translate([x, y, -4]) {
            cylinder(d = m3_d, h = 20);
            cylinder(d = m3_nut, h = 4, $fn = 6);
        }
    }
}

// Local frame: origin at the plate bottom, carriage centre.
module y_belt_clamp() {
    bz = y_belt_z - carriage_plate_z;   // belt centre: -4.5
    difference() {
        translate([-10, -20, -9]) cube([20, 40, 9]);
        translate([-3.5, -21, bz - 1]) cube([7, 42, 2]);
        for (x = [-7, 7]) translate([x, 0, -10]) {
            cylinder(d = m3_d, h = 12);
            cylinder(d = m3_nut, h = 4, $fn = 6);
        }
    }
}

if (part == "motor_mount" || part == "all") y_motor_mount();
if (part == "idler" || part == "all") translate([part == "all" ? 80 : 0, 0, 0]) y_idler();
if (part == "rod_holder" || part == "all") translate([part == "all" ? 140 : 0, 0, 0]) y_rod_holder();
if (part == "bearing_holder" || part == "all") translate([part == "all" ? 190 : 0, 0, 0]) y_bearing_holder();
if (part == "belt_clamp" || part == "all") translate([part == "all" ? 230 : 0, 0, 0]) y_belt_clamp();
