// Y endstop holder, version 2 (print file 26b): replaces holder 26 + the nut/washer spacer on the rear bar.
// - Board holes are 3.4 mm through holes with M3 nut pockets underneath: no drilling, no self-tapping.
// - The 7.2 mm spacer is part of the holder (the block on the bar), with a key in the 2020 slot so it cannot turn.
// - Same board position as holder 26 + spacer, so the roller stays at the height of the Y carriage plate.
// Frame: plate in XY, board face up (Z = blk_h .. blk_h + t), M4 hole at [14, 7], board holes at [4.5, 25] and [23.5, 25].
// Changes from holder 26: board holes 3 mm further from the M4 hole (the M4 head and washer touched the board edge),
// and a 1.5 mm relief under the board (except around its 2 holes), so that the pins on the back of the board do not
// touch the plate. The board stays at the same height as on holder 26 + spacer (roller Z approx. 34.6-39.6).
// The block (Y 0 .. 16) sits on the top face of the rear bar; the board end (Y 16 .. 30) sticks out over the front edge.
// Print: on its side (the 28 x 43 side face on the bed, as exported), no supports: the L profile and the key
// then have no flat overhangs.
include <../config.scad>

t      = 4;                   // plate thickness (as holder 26)
blk_h  = 7.2;                 // integrated spacer (was 1 washer + 2 M4 nuts)
blk_l  = 16;                  // block length along Y, from the M4 end (the bar front edge is at Y = 17)
key    = [5.6, 1.6];          // key in the 2020 slot opening (6.2 mm): [width, depth]
m3_hex = 6.0 / cos(30);       // M3 nut pocket, across corners (6.0 across flats: 0.5 mm play)
nut_d  = 3.0;                 // nut pocket depth (nut 2.4)
plate_l = 32;                 // plate length (holder 26: 30)
hole_y = 25;                  // board holes (holder 26: 22)
pad_d  = 8;                    // the board rests on these pads around its holes
relief = 1.5;                  // relief depth under the rest of the board

module y_endstop_holder() difference() {
    union() {
        translate([0, 0, blk_h]) cube([28, plate_l, t]);                  // plate
        cube([28, blk_l, blk_h + 0.01]);                                   // spacer block on the bar
        translate([0, 7 - key[0]/2, -key[1]]) cube([28, key[0], key[1] + 0.01]);   // key in the slot (along the bar)
    }
    translate([14, 7, -key[1] - 1]) cylinder(d = m5_d, h = blk_h + t + key[1] + 2);              // M4 screw
    translate([14, 7, blk_h + t - 0.6]) cylinder(d = 9.5, h = 1);                                 // seat for the washer
    difference() {                                                                                 // relief under the board
        translate([-1, 12, blk_h + t - relief]) cube([30, plate_l, relief + 1]);
        for (x = [4.5, 23.5]) translate([x, hole_y, blk_h]) cylinder(d = pad_d, h = t + 1);
    }
    for (x = [4.5, 23.5]) translate([x, hole_y, 0]) {
        translate([0, 0, blk_h - 1]) cylinder(d = m3_d, h = t + 2);                              // M3 through hole
        translate([0, 0, blk_h - 1]) cylinder(d = m3_hex, h = nut_d + 1, $fn = 6);                // nut pocket, from below
    }
}

// print orientation: side face (X = 0) on the bed
rotate([0, -90, 0]) y_endstop_holder();
