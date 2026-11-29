// Extruder (feeder) motor mount on top of the top bar. Holds a NEMA17 + MK8 Bowden feeder.
// Local frame: origin on the top face of the top bar, at the motor axis X, bar centre Y.
// Motor face against the plate rear face (Y = 0), body to +Y, shaft to -Y. Feeder bolts on the front.
include <../config.scad>

em_base  = [80, 30, 5];                         // [X, Y, Z]; Y from -20 to +10
em_plate = [54, 5];                             // vertical plate [width, thickness]

module extruder_mount() difference() {
    union() {
        translate([-em_base[0]/2, -20, 0]) cube(em_base);
        translate([-em_plate[0]/2, -em_plate[1], 0]) cube([em_plate[0], em_plate[1], e_motor_z + nema_w/2]);
        for (s = [-1, 1]) hull() {                // ribs outside the 42 mm feeder area
            translate([s * (em_plate[0]/2 - 2) - 2, -19, 0]) cube([4, 14, em_base[2]]);
            translate([s * (em_plate[0]/2 - 2) - 2, -em_plate[1] - 1, 0]) cube([4, 2, e_motor_z + 10]);
        }
    }
    translate([0, 1, e_motor_z]) rotate([90, 0, 0]) {
        cylinder(d = nema_boss + 1, h = em_plate[1] + 2);
        for (x = [-1, 1], z = [-1, 1]) translate([x * nema_hole/2, z * nema_hole/2, 0]) cylinder(d = m3_d, h = em_plate[1] + 2);
    }
    for (x = [-1, 1]) translate([x * (em_base[0]/2 - 6), 0, -1]) {   // M5 + T-nut into the bar top slot
        cylinder(d = m5_d, h = em_base[2] + 2);
        translate([0, 0, em_base[2] - 0.5]) cylinder(d = m5_head + 1, h = 30);
    }
}

extruder_mount();
