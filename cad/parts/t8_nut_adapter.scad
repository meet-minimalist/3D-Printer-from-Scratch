// T8 nut adapter: fits a standard T8 brass nut (22 mm flange, 4 holes on a 15.5 mm circle)
// to the MK2 X-ends (2 holes 19.0 mm apart, 13.75 mm nut hole).
// Print 2 (one for each X-end), PETG, top face (nut side) down on the bed, no supports.
// Same part for both X-ends: on the idler X-end, turn it 90 deg so that the ears are on the screw holes.
// Brass nut: 4 x M3x10 through 3.4 mm holes into M3 nuts in side slots (no self-tapping). Push the nuts in from the
// outer edge before the nut goes on. The slots run diagonally (towards 45 / 225 deg), away from the 2 X-end screw
// recesses (135 / 315 deg). The slots are at the bottom (Z 0..3) and the recesses at the top (Z 3.9..7): in plan view
// they are close (the nut circle is fixed by the brass nut), so they are separated in height. The bottom face sits on
// the X-end, which closes the slots. M3x10: 2 mm of thread in the nut.
$fn = 64;

nut_body_d = 9.9;    // MEASURE: outer diameter of the nut body under the flange
nut_pcd    = 15.5;   // nut flange: distance between centres of 2 opposite holes
xend_pitch = 19.0;   // X-end: distance between the 2 existing screw holes
xend_hole  = 13.75;  // X-end: nut hole diameter
t          = 7;      // plate thickness
r_disc     = 12;     // keeps 1 mm clear of the Z rod (rod centre 17 mm from the nut centre)
ear_r      = 4;
cb_d       = 6.5;    // counterbore for M3 socket head
cb_h       = 3.1;    // head recess (M3 head 3 mm); M3x8 goes approx. 4 mm into the X-end
collar_h   = 3;
m3_af      = 6.0;    // M3 nut slot, across flats (nut 5.5: 0.5 mm play, easy to push in)
m3_slot_h  = 3.0;    // nut 2.4 mm: 0.6 mm play
m3_slot_z  = -0.01;  // slots at the bottom face (open to it): 0.9 mm below the X-end screw recesses, so no thin walls

module adapter() {
    difference() {
        union() {
            hull() {
                cylinder(r = r_disc, h = t);
                for (a = [135, 315]) rotate(a) translate([xend_pitch/2, 0, 0]) cylinder(r = ear_r, h = t);
            }
            // collar: goes into the 13.75 mm hole and keeps the plate centred
            translate([0, 0, -collar_h]) cylinder(d = xend_hole - 0.35, h = collar_h + 0.01);
        }
        // nut body
        translate([0, 0, -collar_h - 1]) cylinder(d = nut_body_d + 0.4, h = t + collar_h + 2);
        // 4 x M3 through holes + nut slots to the outer edge, running towards 45 deg (holes 0, 90) or 225 deg (holes 180, 270)
        for (a = [0, 90, 180, 270]) {
            d = a < 135 ? 45 : 225;
            p = nut_pcd/2 * [cos(a), sin(a)];
            translate([p[0], p[1], -0.01]) cylinder(d = 3.4, h = t + 1);
            translate([p[0], p[1], m3_slot_z]) rotate(d) hull() for (r = [0, 14])
                translate([r, 0, 0]) cylinder(d = m3_af / cos(30), h = m3_slot_h, $fn = 6);
        }
        // 2 holes to the X-end (M3x8), heads recessed under the nut flange
        for (a = [135, 315]) rotate(a) translate([xend_pitch/2, 0, 0]) {
            translate([0, 0, -1]) cylinder(d = 3.4, h = t + 2);
            translate([0, 0, t - cb_h]) cylinder(d = cb_d, h = cb_h + 1);
        }
    }
}

// Print orientation: nut side down
rotate([180, 0, 0]) translate([0, 0, -t]) adapter();
