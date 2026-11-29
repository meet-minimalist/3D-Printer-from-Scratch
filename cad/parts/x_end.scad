// X-ends: motor end (left) and idler end (right, printed as the mirror).
// Local frame: origin on the Z screw axis at the X-end bottom.
// +X points to the frame centre. Z smooth rod at X = -z_rod_off. X rods at Y = xr_y.
include <../config.scad>

part = "all";   // "motor", "idler" or "all"

xr_y    = x_rod_y - z_plane_y;          // -22
body_x  = [-32.5, 15];                  // keeps the bearing housing and zip groove off the end face
body_y  = [xr_y - 8, 0];
rod_zs  = [xend_rod_z, xend_rod_z + x_rod_dist];
house_r = lm_d/2 + 4.5;

module zip_ring(r_in, r_out, w) difference() {
    cylinder(r = r_out, h = w, center = true);
    cylinder(r = r_in, h = w + 1, center = true);
}

module x_end_base() {
    difference() {
        union() {
            translate([body_x[0], body_y[0], 0])
                cube([body_x[1] - body_x[0], body_y[1] - body_y[0], xend_h]);
            translate([-z_rod_off, 0, 0]) cylinder(r = house_r, h = xend_h);
            cylinder(r = t8_flange[0]/2 + 1, h = xend_h);     // carries the T8 nut flange
        }
        // LM8UU pocket (2 bearings): push the bearings in from the top and bottom. The rear slot lets the zip ties clamp them
        translate([-z_rod_off, 0, -1]) cylinder(d = lm_d + 0.1, h = xend_h + 2);
        translate([-z_rod_off - 4.5, 0, -1]) cube([9, house_r + 1, xend_h + 2]);
        for (z = [xend_h/4, 3*xend_h/4])
            translate([-z_rod_off, 0, z]) zip_ring(house_r - 2.5, house_r - 0.5, 4);   // channel, open at the rear slot
        // Z screw clearance and T8 nut seat: body goes up into the bore, flange under the bottom face
        translate([0, 0, -1]) cylinder(d = screw_d + 2, h = xend_h + 2);
        translate([0, 0, -1]) cylinder(d = t8_body[0] + 2*clr, h = t8_body[1] + 1.5);
        for (a = [45 : 90 : 315]) rotate(a) translate([t8_holes[0]/2, 0, -1])
            cylinder(d = 2.9, h = 13);                                  // M3 x 12 self-tapping
        // X rods
        for (z = rod_zs)
            translate([body_x[0] - 1, xr_y, z]) rotate([0, 90, 0])
                cylinder(d = rod_d + clr, h = body_x[1] - body_x[0] + 2);
        // Belt passage
        translate([body_x[0] - 1, xr_y - 5, belt_z - 9])
            cube([body_x[1] - body_x[0] + 2, 10, 18]);
    }
}

module x_end_motor() {
    plate_y = [-39, -33];                 // motor face at plate_y[0]
    pz = [belt_z - 23, belt_z + 23];
    difference() {
        union() {
            x_end_base();
            translate([x_motor_x - 22, plate_y[0], pz[0]])
                cube([body_x[0] - x_motor_x + 23, plate_y[1] - plate_y[0], pz[1] - pz[0]]);
            // connector to the body and top/bottom ribs
            translate([-34, plate_y[0], pz[0]]) cube([5, body_y[0] - plate_y[0] + 1, pz[1] - pz[0]]);
            for (z = [pz[0], pz[1] - 4])
                translate([x_motor_x - 22, plate_y[0], z]) cube([body_x[0] - x_motor_x + 23, 10, 4]);
        }
        translate([x_motor_x, plate_y[0] - 1, belt_z]) rotate([-90, 0, 0]) {
            cylinder(d = nema_boss + 1, h = 20);
            for (x = [-1, 1], z = [-1, 1])
                translate([x * nema_hole/2, z * nema_hole/2, 0]) cylinder(d = m3_d, h = 20);
        }
    }
}

module x_end_idler() {
    gap = [xr_y - 7, xr_y + 7];
    difference() {
        union() {
            x_end_base();
            translate([x_idler_x - 10, gap[0] - 5, belt_z - 14])
                cube([body_x[0] - x_idler_x + 10, gap[1] - gap[0] + 10, 28]);
        }
        translate([x_idler_x - 11, gap[0], belt_z - 10]) cube([body_x[0] - x_idler_x + 11.5, gap[1] - gap[0], 20]);
        translate([x_idler_x, gap[0] - 6, belt_z]) rotate([-90, 0, 0]) cylinder(d = m3_d, h = 30);
    }
}

if (part == "motor" || part == "all") x_end_motor();
if (part == "idler") mirror([1, 0, 0]) x_end_idler();
if (part == "all") translate([120, 0, 0]) mirror([1, 0, 0]) x_end_idler();
