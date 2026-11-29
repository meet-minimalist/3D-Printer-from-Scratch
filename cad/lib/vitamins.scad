// Bought parts ("vitamins"), simplified for the assembly view. Do not print these.
// Each module is in its own local frame, described in the comment.
// Colours go through gc(): set $gc to draw a part in one colour (used for the grey "already fitted" parts in the build guide).
function gc(c) = is_undef($gc) ? c : $gc;     // no file-level $gc, so the caller's $gc reaches used files

module profile2020() {
    difference() {
        square(ext, center = true);
        circle(d = 4.2);
        for (a = [0 : 90 : 270]) rotate(a) {
            translate([ext/2 - 1.05, 0]) square([2.3, 6.2], center = true);
            translate([6.25, 0]) square([3.5, 11], center = true);
        }
    }
}

// Along +Z from Z = 0, centred on the axis.
module extrusion(l) color(gc("silver")) linear_extrude(l) profile2020();

module rod(l, d = rod_d) color(gc("#9fa8b2")) cylinder(d = d, h = l);

module threaded_rod(l) color(gc("dimgray")) cylinder(d = screw_d, h = l, $fn = 16);

// Meshes in vendor/ are converted from the owner's GrabCAD STEP files (preview only).
// import() paths resolve from the top file, so include this file only from cad/ (assembly.scad).

// Face at Z = 0, body below, shaft along +Z. Wires leave at -Y.
// NEMA17, face at Z = 0, shaft up. l = body length: the mesh is 47 mm; the body (below the face) is scaled to l,
// the shaft and boss (above the face) are not. Owner's motors: 17HS4417 = 39 mm (Z, extruder), SM42STH48 = 48 mm (X, Y).
module nema17(l = 47) color(gc("#333")) {
    scale([1, 1, l / 47]) intersection() { import("vendor/nema_17_stepper_motor.stl"); translate([-50, -50, -100]) cube([100, 100, 100]); }
    intersection() { import("vendor/nema_17_stepper_motor.stl"); translate([-50, -50, 0]) cube([100, 100, 50]); }
}

// Centred, axis along Z.
module lm8uu() color(gc("lightsteelblue")) difference() {
    cylinder(d = lm_d, h = lm_l, center = true);
    cylinder(d = rod_d, h = lm_l + 1, center = true);
}

// Base (hub end) at Z = 0, axis along Z, 16 long. Teeth centre is 10.95 above the base.
module gt2_pulley() color(gc("gold")) rotate([0, -90, 0]) import("vendor/gt2_pulley.stl");

// Base at Z = 0, axis along Z, 8.5 high.
module gt2_idler() color(gc("gold")) {
    cylinder(d = 18, h = 1);
    translate([0, 0, 1]) cylinder(r = pulley_r - 0.4, h = 6.5);
    translate([0, 0, 7.5]) cylinder(d = 18, h = 1);
}

// 5 mm to 8 mm, d 20 x 25. Base at Z = 0, axis along Z.
module coupler() color(gc("lightgray")) import("vendor/flexible_coupling_5mmx8mm.stl");

// T8 brass flange nut, as installed under the X-end: flange top face at Z = 0,
// flange and boss below, body above. Flange holes on the diagonals.
module t8_nut() color(gc("#c9a74a")) translate([0, 0, -t8_flange[1]]) rotate([180, 0, 45])
    import("vendor/leadscrew_nut_8mm_x_2mmpitch.stl");

// Straight belt run between points a and b. s = cross-section box.
module belt(a, b, s) color(gc("#222")) hull() {
    translate(a) cube(s, center = true);
    translate(b) cube(s, center = true);
}

// Top of the hotend at Z = 0, nozzle tip at Z = -v6_len.
module v6_hotend() {
    color(gc("silver")) {
        translate([0, 0, -3.7])  cylinder(d = 16, h = 3.7);
        translate([0, 0, -9.7])  cylinder(d = 12, h = 6);
        translate([0, 0, -12.7]) cylinder(d = 16, h = 3);
        translate([0, 0, -42.7]) cylinder(d = 22.3, h = 30);
        translate([0, 0, -46.5]) cylinder(d = 3, h = 4);
        translate([-8, -8, -57.5]) cube([20, 16, 11]);
    }
    color(gc("gold")) translate([0, 0, -v6_len]) cylinder(d1 = 1, d2 = 7, h = 5);
    color(gc("#ddd")) cylinder(d = 10, h = 8);          // Bowden coupler
}

// MK3 type 220 x 220 heatbed with PEI sheet. Bottom at Z = 0, centred.
module heatbed() {
    color(gc("#b22")) translate([-bed_size[0]/2, -bed_size[1]/2, 0]) cube([bed_size[0], bed_size[1], 3]);
    color(gc("#c9a74a")) translate([-bed_size[0]/2, -bed_size[1]/2, 3]) cube([bed_size[0], bed_size[1], 1]);
}

module spring(h) color(gc("silver")) difference() {
    cylinder(d = 8, h = h);
    translate([0, 0, -1]) cylinder(d = 6, h = h + 2);
}

// Mechanical endstop board, 39.5 x 16.1 PCB in the XZ plane, switch on +Y. Corner at origin.
module endstop() color(gc("#c00")) translate([19.77, 0, 8.05]) import("vendor/end-stop.stl");

// Cast 2020 corner bracket (approx. 20 x 20 x 20). Corner edge along local Y from the origin.
module corner_bracket() color(gc("#7d8896")) {
    cube([20, 20, 4]); cube([4, 20, 20]);
    translate([0, 8.5, 0]) hull() { cube([20, 3, 4]); cube([4, 3, 20]); }
}
// Place a bracket: n1 = normal of the face under plate 1, n2 = normal of the face under plate 2, p = start of the corner edge.
module bracket_at(p, n1, n2) {
    e = cross(n1, n2);
    multmatrix([[n2[0], e[0], n1[0], p[0]], [n2[1], e[1], n1[1], p[1]], [n2[2], e[2], n1[2], p[2]], [0, 0, 0, 1]]) corner_bracket();
}
// T-shape joining plate on the rear face of an upright/top bar joint. s = side (-1 left, 1 right).
module t_plate(s) color(gc("#7d8896")) translate([0, gantry_y + ext/2 + 3, 0]) rotate([90, 0, 0]) linear_extrude(3)
    polygon(s > 0 ? [[172.5, 540], [220, 540], [220, 492.5], [200, 492.5], [200, 520], [172.5, 520]]
                  : [[-172.5, 540], [-220, 540], [-220, 492.5], [-200, 492.5], [-200, 520], [-172.5, 520]]);
// Penn-Elcom F1697 rubber foot. Top at Z = 0.
module rubber_foot() color(gc("#222")) translate([0, 0, -32]) cylinder(d = 25, h = 32);
// Heatbed MOSFET module (Flyrobo "hot bed module MOS tube", 60 x 50 x 25). PCB at X = 0, parts toward +X.
module mos_module() { color(gc("#1d4fa0")) cube([1.6, 60, 50]); color(gc("#444")) translate([1.6, 5, 5]) cube([22, 30, 40]); }

module psu()        color(gc("silver"))    cube([50, 215, 115]);
module controller() color(gc("darkgreen")) cube([1.6, 110, 85]);
module rpi()        color(gc("green"))     cube([1.6, 85, 56]);
