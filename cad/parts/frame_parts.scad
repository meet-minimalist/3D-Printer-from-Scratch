// Frame parts: brace gusset plates (on the outer faces) and an endstop holder for 2020.
include <../config.scad>

part = "all";   // "gusset_top", "gusset_bottom", "endstop_holder" or "all"

bd = [cos(brace_a), -sin(brace_a)];     // brace direction, top to bottom, in [Y, Z]
bn = [sin(brace_a),  cos(brace_a)];     // brace normal

// 2D shapes in the global [Y, Z] plane. The plate is 5 thick in +X (outer face of the left side).
function brace_pt(p, along, across) = p + along * bd + across * bn;

module brace_patch(p, dir) polygon([
    brace_pt(p, 0, -ext/2), brace_pt(p, 0, ext/2),
    brace_pt(p, dir * 45, ext/2), brace_pt(p, dir * 45, -ext/2)]);

module gusset_plate(holes) linear_extrude(5) difference() {
    offset(r = 4) offset(delta = -4) hull() children();      // 4 mm corner radius: less warping on the bed
    for (h = holes) translate(h) circle(d = m5_d);
}

module brace_gusset_top() gusset_plate(holes = [
        [gantry_y, brace_top[1] - 30], [gantry_y, brace_top[1] + 20],
        brace_pt(brace_top, 25, 0)]) {
    translate([gantry_y - ext/2, brace_top[1] - 45]) square([ext, 80]);
    brace_patch(brace_top, 1);
}

module brace_gusset_bottom() gusset_plate(holes = [
        [brace_bot[0] - 55, ext/2], [brace_bot[0] - 5, ext/2],
        brace_pt(brace_bot, -25, 0)]) {
    translate([brace_bot[0] - 70, 0]) square([side_l/2 - brace_bot[0] + 70, ext]);
    brace_patch(brace_bot, -1);
}

// Slides on any 2020 bar (M5 T-nut). Endstop board holes 19 mm apart (M3 self-tapping).
module endstop_holder() difference() {
    cube([28, 30, 4]);
    translate([14, 7, -1]) cylinder(d = m5_d, h = 6);
    for (x = [14 - 9.5, 14 + 9.5]) translate([x, 22, -1]) cylinder(d = 2.5, h = 6);
}

// Gussets are flat plates: 2D X = global Y, 2D Y = global Z. They print as modelled.
if (part == "gusset_top" || part == "all") brace_gusset_top();
if (part == "gusset_bottom" || part == "all") translate([0, part == "all" ? 150 : 0, 0]) brace_gusset_bottom();
if (part == "endstop_holder" || part == "all") translate([part == "all" ? -60 : 0, 0, 0]) endstop_holder();
