// Z motor mount and Z top rod holder, left side. Print a mirrored copy for the right.
// Local frame: origin on the Z screw axis. +X points to the frame centre.
// Motor mount: Z = 0 at the motor top face. Top holder: Z = 0 at the top bar bottom.
include <../config.scad>

part = "all";   // "motor_mount", "top_holder" or "all"

up_x  = [z_screw_x - cross_l/2 - ext, z_screw_x - cross_l/2];        // upright: [-55, -35]
up_fy = gantry_y - ext/2 - z_plane_y;                                 // upright front face: 23

module m5_along_y(x, z, y0, l) translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(d = m5_d, h = l);

module z_motor_mount() {
    t = 6;
    difference() {
        union() {
            translate([-nema_w/2, -nema_w/2, 0]) cube([nema_w, nema_w, t]);
            translate([up_x[0], -nema_w/2, 0]) cube([up_x[1] - up_x[0] + 14, nema_w/2 + up_fy, t]);
            translate([up_x[0], up_fy - 6, -(z_motor_top - ext)]) cube([up_x[1] - up_x[0], 6, z_motor_top - ext + 40]);
            translate([-z_rod_off, 0, 0]) cylinder(d = 14, h = 20);
        }
        translate([-z_rod_off, 0, 3]) cylinder(d = rod_d + clr, h = 20);
        translate([0, 0, -1]) cylinder(d = nema_boss + 1, h = t + 2);
        for (x = [-1, 1], y = [-1, 1]) translate([x * nema_hole/2, y * nema_hole/2, -1]) {
            cylinder(d = m3_d, h = t + 2);
            translate([0, 0, t - 3]) cylinder(d = 6.5, h = 10);
        }
        for (z = [15, 32]) m5_along_y((up_x[0] + up_x[1])/2, z, up_fy - 10, 20);
    }
}

module z_top_holder() {
    difference() {
        union() {
            translate([up_x[0], up_fy - 6, -25]) cube([up_x[1] - up_x[0], 6, 45]);
            translate([up_x[1] - 1, up_fy - 6, 0]) cube([41, 6, ext]);
            translate([-z_rod_off - 8, -8, 0]) cube([16, up_fy - 6 + 8, ext]);
            translate([-z_rod_off, 0, 0]) cylinder(d = 16, h = ext);
        }
        translate([-z_rod_off, 0, -1]) cylinder(d = rod_d + clr, h = ext + 2);
        for (z = [-12, 10]) m5_along_y((up_x[0] + up_x[1])/2, z, up_fy - 10, 20);
        m5_along_y(-3, ext/2, up_fy - 10, 20);
    }
}

if (part == "motor_mount" || part == "all") z_motor_mount();
if (part == "top_holder" || part == "all") translate([0, part == "all" ? 70 : 0, 0]) z_top_holder();
if (part == "motor_mount_right") mirror([1, 0, 0]) z_motor_mount();
if (part == "top_holder_right") mirror([1, 0, 0]) z_top_holder();
