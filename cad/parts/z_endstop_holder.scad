// Z endstop holder (print file 26z): replaces holder 26 on the front face of the left upright.
// Holder 26 needs self-tapping screws there: a nut behind it would hit the upright. This version has the M3 nuts in
// side slots inside the plate, so the board is held by M3x8 + nut and the screw tips stay inside the plate.
// Same roller height as holder 26 (board holes 15 mm above the M4 hole line of holder 26, bottom edge on the Z-bottom).
// Frame: back face (against the upright) at Z = 0, bottom edge at Y = 0 (sits on top of the Z-bottom part), X = width.
// - lower area (Y 0 .. 10.5): 4 mm thick, M4 hole at [14, 5] (M4x8 + washer + T-nut: 3.2 mm into the T-nut)
// - upper area (Y 10.5 .. 30): 7 mm thick, board on its front face, board holes at [4.5, 22] and [23.5, 22]
// - M3 nut slots open to the left and right side edges, 1.8 mm behind the front face
// Print: back face on the bed (as exported), no supports.
include <../config.scad>

w       = 28;
h       = 30;
t_lo    = 4;                     // thickness at the M4 screw
t_hi    = 7;                     // thickness under the board
step_y  = 10.5;
m4_y    = 5;
hole_y  = 22;
nut_af  = 5.7;                   // M3 nut across flats + clearance
nut_h   = 2.8;
nut_z   = t_hi - 1.8 - nut_h;    // slot bottom (front layer 1.8 mm)

module z_endstop_holder() difference() {
    union() {
        cube([w, step_y, t_lo]);
        translate([0, step_y, 0]) cube([w, h - step_y, t_hi]);
    }
    translate([w / 2, m4_y, -1]) cylinder(d = m5_d, h = t_lo + 2);                  // M4
    for (x = [4.5, w - 4.5]) translate([x, hole_y, 0]) {
        translate([0, 0, -1]) cylinder(d = m3_d, h = t_hi + 2);                        // M3 through hole
        // nut slot from the nearest side edge
        translate([0, 0, nut_z]) hull() {
            rotate(30) cylinder(d = nut_af / cos(30), h = nut_h, $fn = 6);
            translate([x < w / 2 ? -10 : 10, 0, 0]) rotate(30) cylinder(d = nut_af / cos(30), h = nut_h, $fn = 6);
        }
    }
}

z_endstop_holder();
