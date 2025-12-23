// Professional Toothbrush Holder - Multi-Part Snap-Together Design
// Designed for office cubicle use - stable, clean, professional look

// ============================================
// PARAMETERS - Adjust these to customize
// ============================================

// Toothbrush dimensions
brush_handle_diameter = 14;      // Diameter of toothbrush handle
brush_head_width = 15;           // Width of brush head

// Base parameters
base_diameter = 70;              // Wide base for stability
base_height = 12;                // Height of the base
base_wall_thickness = 4;         // Thick walls for weight/stability

// Holder ring parameters
holder_height = 35;              // Height of the holder ring
holder_inner_diameter = 22;      // Inner diameter for toothbrush
holder_wall_thickness = 3;       // Wall thickness of holder

// Snap-fit parameters
snap_tolerance = 0.3;            // Tolerance for snap fit
snap_lip_height = 2;             // Height of snap lip
snap_lip_depth = 1.5;            // Depth of snap lip protrusion

// Rounding parameters
corner_radius = 3;               // Radius for rounded edges
$fn = 60;                        // Smoothness of curves

// ============================================
// MODULES
// ============================================

// Rounded cylinder helper - creates a cylinder with rounded top edge
module rounded_cylinder(d, h, r) {
    hull() {
        // Bottom disk
        cylinder(d=d, h=0.01);

        // Top rounded edge
        translate([0, 0, h - r])
            rotate_extrude()
                translate([d/2 - r, 0, 0])
                    circle(r=r);

        // Middle section
        translate([0, 0, r])
            cylinder(d=d, h=h - 2*r);
    }
}

// Rounded ring helper - creates a ring with rounded outer edges
module rounded_ring(outer_d, inner_d, h, r) {
    difference() {
        rounded_cylinder(d=outer_d, h=h, r=r);
        translate([0, 0, -0.1])
            cylinder(d=inner_d, h=h + 0.2);
    }
}

// ============================================
// BASE COMPONENT
// ============================================
module base() {
    snap_ring_outer = holder_inner_diameter + holder_wall_thickness * 2 + snap_lip_depth * 2;
    snap_ring_inner = holder_inner_diameter + holder_wall_thickness * 2 - snap_tolerance;

    difference() {
        union() {
            // Main base body - solid with rounded edges
            rounded_cylinder(d=base_diameter, h=base_height, r=corner_radius);

            // Snap ring post (male connector)
            translate([0, 0, base_height - 0.01])
                cylinder(d=snap_ring_inner, h=snap_lip_height + 2);

            // Snap lip (the part that catches)
            translate([0, 0, base_height + snap_lip_height])
                cylinder(d1=snap_ring_inner, d2=snap_ring_inner + snap_lip_depth, h=snap_lip_depth);
            translate([0, 0, base_height + snap_lip_height + snap_lip_depth])
                cylinder(d=snap_ring_inner + snap_lip_depth, h=1);
        }

        // Center drainage hole
        translate([0, 0, -0.1])
            cylinder(d=8, h=base_height + 0.2);

        // Weight reduction cavity (optional - comment out for heavier base)
        // translate([0, 0, base_wall_thickness])
        //     cylinder(d=base_diameter - base_wall_thickness * 4, h=base_height - base_wall_thickness - 2);
    }
}

// ============================================
// HOLDER RING COMPONENT
// ============================================
module holder_ring() {
    snap_ring_outer = holder_inner_diameter + holder_wall_thickness * 2 + snap_lip_depth * 2 + snap_tolerance;
    snap_ring_inner = holder_inner_diameter + holder_wall_thickness * 2 + snap_tolerance;
    snap_cavity_height = snap_lip_height + snap_lip_depth + 2;

    difference() {
        union() {
            // Main holder body - rounded ring
            translate([0, 0, snap_cavity_height])
                rounded_ring(
                    outer_d = holder_inner_diameter + holder_wall_thickness * 2,
                    inner_d = holder_inner_diameter,
                    h = holder_height,
                    r = corner_radius
                );

            // Snap ring base (female connector)
            rounded_ring(
                outer_d = snap_ring_outer,
                inner_d = holder_inner_diameter,
                h = snap_cavity_height + 5,
                r = corner_radius / 2
            );
        }

        // Snap cavity (where the male connector fits)
        translate([0, 0, -0.1])
            cylinder(d=snap_ring_inner, h=snap_cavity_height + 0.1);

        // Snap lip cavity
        translate([0, 0, snap_lip_height])
            cylinder(d1=snap_ring_inner, d2=snap_ring_inner + snap_lip_depth + snap_tolerance, h=snap_lip_depth + snap_tolerance);
        translate([0, 0, snap_lip_height + snap_lip_depth])
            cylinder(d=snap_ring_inner + snap_lip_depth + snap_tolerance, h=2);

        // Flex slots for easier snap-fit (4 slots)
        for (i = [0:3]) {
            rotate([0, 0, i * 90 + 45])
                translate([0, 0, -0.1])
                    cube([2, snap_ring_outer, snap_cavity_height + 1]);
        }

        // Drainage slots at bottom of holder
        for (i = [0:3]) {
            rotate([0, 0, i * 90])
                translate([holder_inner_diameter/4, 0, snap_cavity_height - 0.1])
                    cylinder(d=4, h=3);
        }
    }
}

// ============================================
// ASSEMBLED VIEW
// ============================================
module assembled() {
    color("SlateGray") base();
    color("DarkSlateGray")
        translate([0, 0, base_height + snap_lip_height + snap_lip_depth - 1])
            holder_ring();
}

// ============================================
// RENDER SELECTION
// ============================================
// Uncomment ONE of these to render:

assembled();          // View assembled holder
// base();            // Export base only
// holder_ring();     // Export holder ring only
