// Y motor mount for the MK2 layout: holds the NEMA17 with 4 screws (the MK2 holder uses 2).
// Bolts to the rear base bar: 2 x M5 into the front slot, 2 x M5 into the top slot.
// Local frame: origin on the motor axis at the motor face. Shaft along -X, motor body along +X.
// The rear bar front face is at Y = ymm_bar_y, the base top at Z = ymm_bar_top (both from the motor axis).
include <../config.scad>

part = "all";

ymm_t       = 6;                  // motor plate thickness (between the motor face and the pulley)
ymm_bar_y   = 21.2;               // rear bar front face, from the motor axis (MK2 layout on our frame)
ymm_bar_top = 8;                  // top of the base bars, from the motor axis
ymm_fl      = [-34, -ymm_t];      // X range of the flanges (on the pulley side of the motor face)

module y_motor_mount_mk2() difference() {
    union() {
        // motor plate: 42 x 42 around the axis, up to the bar front face
        // corners rounded r = 3 (the bed face when printed; r = 4 would cut into the motor screw holes)
        hull() for (y = [-nema_w/2 + 3, ymm_bar_y - 3], z = [-nema_w/2 + 3, nema_w/2 - 3])
            translate([-ymm_t, y, z]) rotate([0, 90, 0]) cylinder(r = 3, h = ymm_t);
        // flange against the bar front face
        translate([ymm_fl[0], ymm_bar_y - 6, ymm_bar_top - ext]) cube([ymm_fl[1] - ymm_fl[0] + ymm_t, 6, ext + 5]);
        // flange on the bar top
        translate([ymm_fl[0], ymm_bar_y - 6, ymm_bar_top]) cube([ymm_fl[1] - ymm_fl[0] + ymm_t, ext + 6, 5]);
        // gusset between the motor plate and the flanges (above the pulley)
        hull() {
            translate([-ymm_t - 1, ymm_bar_y - 6, ymm_bar_top]) cube([1, 6, 5]);
            translate([ymm_fl[0], ymm_bar_y - 6, ymm_bar_top]) cube([1, 6, 5]);
            translate([-ymm_t - 1, ymm_bar_y - 6, nema_w/2 - 1]) cube([1, 6, 1]);
        }
    }
    // motor boss, 4 x M3 (heads on the pulley side, counterbored)
    translate([1, 0, 0]) rotate([0, -90, 0]) {
        cylinder(d = nema_boss + 1, h = ymm_t + 2);
        for (y = [-1, 1], z = [-1, 1]) translate([z * nema_hole/2, y * nema_hole/2, 0]) {
            cylinder(d = m3_d, h = ymm_t + 2);
            translate([0, 0, ymm_t - 2]) cylinder(d = 6.5, h = 10);
        }
    }
    // 2 x M5 into the front slot, 2 x M5 into the top slot of the rear bar
    for (x = [ymm_fl[0] + 7, -ymm_t - 7]) {
        translate([x, ymm_bar_y - 7, ymm_bar_top - ext/2]) rotate([-90, 0, 0]) cylinder(d = m5_d, h = 10);
        translate([x, ymm_bar_y + ext/2, ymm_bar_top - 1]) cylinder(d = m5_d, h = 10);
    }
}

rotate([0, 90, 0]) y_motor_mount_mk2();    // print orientation: motor-face side on the bed, flanges up
