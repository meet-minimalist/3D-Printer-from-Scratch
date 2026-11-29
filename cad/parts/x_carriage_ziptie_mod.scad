// MK2 X carriage (part 03) with easier zip-tie paths.
// The original curved tunnels under the bearing seats are only approx. 1.5 mm thick, so a zip tie
// jams on its teeth. This version adds, for each tunnel, 2 straight vertical slots at the tunnel ends
// and an open groove on the flat front face (the face against the extruder body) that joins them.
// The zip tie goes straight down, along the open groove, and straight up.
// The source STL is derived from the MK2 model and stays local (not in git).
$fn = 48;

src     = "../../print_files/1_order_now_machine_parts/03_x_carriage_x1.stl";
slot_w  = 4.6;   // along the bearing axis
slot_t  = 2.6;   // radial
groove  = 2.0;   // groove depth in the front face (zip tie approx. 1.1 mm thick)
off     = 10.0;  // slot centre from the bearing axis (tunnel openings measured at 9.95)

// [x centre of tunnel, y of bearing axis]
ties = [[-21, -18.7], [-4.25, -18.7], [4.25, -18.7], [21, -18.7],   // long seat, 2 bearings
        [-8.5, 26.3], [8.5, 26.3]];                                  // short seat, 1 bearing

difference() {
    import(src, convexity = 10);
    for (t = ties) {
        for (s = [-1, 1]) translate([t[0] - slot_w/2, t[1] + s*off - slot_t/2, -1])
            cube([slot_w, slot_t, 13.5]);   // up to z 12.5, just above the seat top
        translate([t[0] - slot_w/2, t[1] - off - slot_t/2, -1])
            cube([slot_w, 2*off + slot_t, groove + 1]);
    }
}
