// Printed Y carriage (PETG), as an alternative to the laser-cut 3 mm aluminium plate.
// Same outline and holes as mk2/y_carriage_plate.scad. 3 mm base (same bed spacers as the aluminium plate)
// plus 5 mm ribs on the TOP side: rims along every edge, rings around the screw holes, and a centre cross.
// The bearings, rods and belt are under the plate, so nothing goes below the base.
// Print as modelled: base on the bed, ribs up. Size 220 x 220 mm.
include <../config.scad>
use <../mk2/y_carriage_plate.scad>

ycp_base = mk2_carriage_t;        // 3
ycp_rib  = 5;                     // rib height above the base
ycp_rim  = 3;                     // rib width along edges and around holes
ycp_free = 16;                    // no ribs here around the bed holes: the bed spacers (d 12) sit on the base

module ycp_ribs_2d() difference() {
    union() {
        difference() {                                            // rims along all edges, rings around holes
            y_carriage_plate();
            offset(delta = -ycp_rim) y_carriage_plate();
        }
        intersection() {                                          // centre cross
            y_carriage_plate();
            union() {
                square([ycp_rim, 2 * 38], center = true);
                square([2 * 20, ycp_rim], center = true);
            }
        }
    }
    for (x = [-1, 1], y = [-1, 1]) translate([x * bed_holes/2, y * bed_holes/2]) circle(d = ycp_free);
}

module y_carriage_printed() {
    linear_extrude(ycp_base) y_carriage_plate();
    translate([0, 0, ycp_base]) linear_extrude(ycp_rib) ycp_ribs_2d();
}

y_carriage_printed();
