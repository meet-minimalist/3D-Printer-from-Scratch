// MK2 X-ends changed for a standard T8 brass nut (22 mm flange, 4 holes on a 15.5 mm circle).
// The top of the 13.75 mm nut hole is filled, a nut-body hole is cut, the 2 old holes are filled,
// and 4 new self-tapping holes are cut, turned 45 deg so that they stay clear of the bearing hole.
// Motor part only: the head seats of the 3 long motor screw channels are 2.5 mm deeper (and 6.0 mm wide), so that an
// M3x16 goes approx. 5 mm into the motor instead of 2.5 mm (the channel below the seat is now 11 mm, was 13.5 mm).
// The source STLs are derived from the MK2 model and stay local (not in git).
// Render: openscad -D part=\"motor\" (or \"idler\") -o out.stl x_end_t8_mod.scad
$fn = 64;
part = "motor";

nut_body_d = 9.9;    // MEASURE: outer diameter of the nut body under the flange
nut_pcd    = 15.5;
fill_h     = 9;      // depth of the changed zone under the top face
hole_h     = 8;      // depth of the new screw holes (M3x10 through the 4 mm flange)

src  = part == "motor" ? "../../print_files/1_order_now_machine_parts/01_x_end_motor_x1.stl"
                       : "../../print_files/1_order_now_machine_parts/02_x_end_idler_x1.stl";
c    = part == "motor" ? [30.675, -5.465] : [-7.345, -5.465];   // nut centre (midpoint of the 2 old holes)
top  = part == "motor" ? 62 : 58;
old  = part == "motor" ? [[23.96, 1.25], [37.39, -12.18]] : [[-0.65, 1.23], [-14.04, -12.16]];

difference() {
    union() {
        import(src, convexity = 10);
        translate([c[0], c[1], top - fill_h]) cylinder(r = 7.2, h = fill_h);
        for (p = old) translate([p[0], p[1], top - 8]) cylinder(r = 1.8, h = 8);
    }
    translate([c[0], c[1], top - fill_h - 1]) cylinder(d = nut_body_d + 0.4, h = fill_h + 2);
    for (a = [45, 135, 225, 315]) translate([c[0], c[1], top - hole_h]) rotate(a)
        translate([nut_pcd/2, 0, 0]) cylinder(d = 2.6, h = hole_h + 1);
    // deeper head seats for the 3 long motor screws (seat bottom was at Y = 4.5, now 7.0; motor face at Y = 18)
    if (part == "motor") for (p = [[-34, 47], [-3, 47], [-3, 16]])
        translate([p[0], 0.5, p[1]]) rotate([-90, 0, 0]) cylinder(d = 6.0, h = 6.5);
}
