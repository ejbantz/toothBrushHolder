# Toothbrush Holder - Multi-Part Snap-Together Design

A professional, stable toothbrush holder designed for office/cubicle use.

## Parts

| Part | File | Description |
|------|------|-------------|
| Base | `export_base.scad` | Wide, stable base with snap-fit post |
| Holder | `export_holder.scad` | Ring that holds the toothbrush, snaps onto base |

## Features

- **Snap-fit assembly** - No glue or screws needed
- **Wide base** - 70mm diameter prevents tipping
- **Rounded edges** - Professional appearance, comfortable handling
- **Drainage holes** - Allows water to escape
- **Easy to print** - All parts print flat, no supports needed

## Print Settings

| Setting | Recommended |
|---------|-------------|
| Layer Height | 0.2mm |
| Infill | 20-30% |
| Supports | None needed |
| Material | PLA or PETG |

## Assembly

1. Print both parts
2. Align the holder ring over the base post
3. Press down firmly until it clicks into place

## Customization

Edit `toothbrush_holder.scad` to adjust:

- `base_diameter` - Make wider for more stability
- `holder_inner_diameter` - Adjust for different brush handle sizes
- `holder_height` - Taller or shorter holder
- `snap_tolerance` - Adjust if fit is too tight/loose (try 0.2-0.4)

## Files

- `toothbrush_holder.scad` - Main design with all parameters
- `export_base.scad` - Renders base only for STL export
- `export_holder.scad` - Renders holder only for STL export
