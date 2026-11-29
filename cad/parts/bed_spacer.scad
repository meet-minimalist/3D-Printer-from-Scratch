// Bed spacer (print file 16b, 38 mm): raises the heatbed so the X-ends clear the Z couplers and the Z endstop is
// reached at Z = 0 (see mk2_bed_raise). Sits on the Y carriage at each bed corner; the levelling spring sits on top.
// Two captive M3 nuts, so that short screws are enough (an M3 screw through the whole stack would be approx. 62 mm):
// - upper nut: the bed screw (M3x40, from the top, through the bed and the spring) screws into it; turn it to level the bed
// - lower nut: an M3x8 from under the carriage holds the spacer on the carriage
// Between the nuts the hole is free, so the bed screw tip can move down while levelling. Print 4, standing (as exported).
include <../config.scad>

sp_d      = 14;                   // body diameter (was 12: room for the nut slots)
nut_af    = 6.0;                  // M3 nut 5.5 across flats: 0.5 mm play
nut_h     = 3.0;                  // M3 nut 2.4 thick: 0.6 mm play
nut_up_z  = bed_spacer_h - 20;    // upper nut centre: 20 mm below the top
nut_lo_z  = 4;                    // lower nut centre: 4 mm above the bottom

module nut_slot(z) translate([0, 0, z - nut_h / 2]) hull() {
    rotate(30) cylinder(d = nut_af / cos(30), h = nut_h, $fn = 6);
    translate([sp_d, 0, 0]) rotate(30) cylinder(d = nut_af / cos(30), h = nut_h, $fn = 6);
}

module bed_spacer() difference() {
    cylinder(d = sp_d, h = bed_spacer_h);
    translate([0, 0, -1]) cylinder(d = m3_d, h = bed_spacer_h + 2);
    translate([0, 0, bed_spacer_h - 3]) cylinder(d = 8.6, h = 4);       // spring seat
    nut_slot(nut_up_z);                                                // both slots open to the same side
    nut_slot(nut_lo_z);
}

bed_spacer();
