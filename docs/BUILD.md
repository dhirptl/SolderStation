# Build guide

## Print list

All parts are PETG, printed on a 235 × 235 mm bed. Only the hose posts need supports. About 840 g of filament in total.

| Part | Qty | Orientation | Walls / infill | About |
|---|---|---|---|---|
| Fit gauge (print first) | 1 | flat | 3 / 50% | 23 g |
| Base | 1 | top face down | 3 / 15% | 207 g |
| Base lid | 1 | flat | 2 / 30% | 87 g |
| Fan shroud | 1 | front face down | 3 / 25% | 255 g |
| Front grille | 1 | flat | 2 / 100% | 49 g |
| Rear fan guard | 1 | flat | 2 / 100% | 70 g |
| Control tower | 1 | open bottom down | 3 / 25% | 37 g |
| Hinge support | 1 | inner face down | 4 / 40% | 35 g |
| Tilt knob | 1 | flat face down | 4 / 50% | 10 g |
| Spool stand | 1 | foot down | 3 / 30% | 18 g |
| Spool axle | 1 | on one end | 4 / 50% | 8 g |
| Hose post | 4 | on its side, on the flat, with supports | 4 / 60% | 7 g each |
| Clip tip | 4 | standing up | 4 / 100% | 4 g each |

The `stl/` folder has one STL per part. `stl/plates/` has the same parts laid out as five ready-to-slice 3MF plates.

## Wiring

12 V DC jack (+) → 1 A inline fuse → rocker switch → PWM speed controller → fan red wire. The pilot LED runs from the switched 12 V through a 1 kΩ resistor (about 10 mA). All grounds are common. The fan's yellow wire only reports speed, so it is taped off.

The fuse matters because a PC power supply can push a lot of current into a short.

## Assembly

1. Print the fit gauge and set the hose ball and nozzle sizes.
2. Screw the hose posts, control tower, hinge support and spool stand to the base with M3 × 20 screws from below.
3. Pour about 0.7 L of dry sand into the base cells and screw on the lid (6 × M3 × 10 countersunk). Stick on the rubber feet.
4. Screw the fan to the rear guard (4 × M3 × 30 with nuts), slide it into the shroud and fix the guard with 4 × M3 × 8.
5. Drop the carbon pad in behind the front grille and screw the grille on (4 × M3 × 10 countersunk).
6. Glue an M3 × 30 screw's head into the tilt knob, drop an M3 nut into the shroud's slot, and join the shroud to the tower. On the other side, put an M3 × 20 through the hinge support and thread it into the shroud's boss, snug but not tight so it can turn.
7. Wire the control tower, then snap the coolant hoses onto the posts and fit the clip tips and alligator clips.
