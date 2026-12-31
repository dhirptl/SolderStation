# DP's SolderStation
![Render](images/station_iso.png)

A 3D-printed soldering station with a fume extractor and four helping hands, built around a 92 mm Sunon fan reused from an old Dell PC. A sand-weighted base keeps the arms from tipping it, and every screw is M3. Designed with Claude 3D Builds (parametric CAD in Partdown) for printing in PETG on an AnkerMake M5.

**Status:** designed and checked in CAD, not printed or built yet. The numbers here are design estimates, not measurements.

## Bill of Materials (BOM)
* 1x Sunon EE92251S3 92 × 92 × 25 mm 12 V fan (reused from a Dell PC)
* 1x Activated carbon pad, 130 × 130 × 10 mm
* 4x 1/4" coolant hose arms with round nozzles
* 4x Small alligator clips
* 1x KCD1 rocker switch, 15 × 21 mm
* 1x 1.8–12 V PWM fan speed controller
* 1x 5.5 × 2.1 mm DC panel jack
* 1x Inline fuse holder with a 1 A fuse
* 1x 5 mm LED and 1 kΩ resistor
* 27x M3 screws and 5x M3 nuts
* 4x Stick-on rubber feet
* About 0.7 L of dry sand for ballast
* About 0.8 kg of PETG for the 3D printed parts

Links, prices and the full screw list are in [BOM.md](BOM.md).

## Project Gallery

### 1. The Station
![Station from the back](images/station_back.png)

*The tilting fume extractor housing, with the 92 mm fan behind the rear guard and the control tower and knob-locked tilt hinge on the right.*

### 2. The Helping Hands
![Front view](images/helping_hands_front.png)

*Two side arms grip the board's edges about 5 cm in front of the grille. Two front arms come over the top to hold a wire or part.*

### 3. The Layout
![Top view](images/layout_top.png)

*The base from above: side posts about 8 cm from the edges they grip, front posts at the front edge, and the solder spool stand on the right.*

### 4. The Airflow Check
![Airflow check](images/airflow_check.png)

*Estimated suction in front of the grille. Warm colors are strong pull and blue is weak.*

## Design challenges and what I changed

1. **Getting enough airflow from a small fan.** The first version used a 120 mm high static pressure fan. I switched to a 92 mm Sunon EE92251S3 I already had. Instead of shrinking the carbon pad to 92 mm, I kept the 130 mm pad and added a 45° funnel from the pad down to the fan. A bigger pad means slower air through the carbon and less pressure lost, so the estimate went from about 13 CFM with a 92 mm pad to about 18 to 20 CFM with the 130 mm pad. The 45° funnel also prints without supports.
2. **Suction drops off fast.** Capture speed in front of a hood falls roughly with the square of the distance. With this fan it is about 0.28 m/s at 5 cm and about 0.1 m/s at 10 cm, and solder fumes need at least about 0.25 m/s. So the arms hold the board about 5 cm in front of the grille, and the housing tilts down toward the work instead of up (tilting up would hit the spool).
3. **Using only the screws I own.** The design started with M4 and M5 hardware. I redrew every hole for M3: 3.4 mm clearance holes and 2.7 mm pilot holes that M3 screws thread straight into in PETG. The tilt hinge went from an M5 bolt to an M3 × 30 screw with its head glued into the knob and a captive nut in a slot in the housing. The tradeoff is less clamping force, so a washer under the knob may be needed if the fan creeps down.
4. **Placing the hose posts.** My first layout was placed by eye. When I reworked it I found the real constraint: each clip plus its tip is about 7 cm long and has to come in close to level to grip a board edge, so a side post needs about 8 cm between it and the edge it holds. Any closer and the hose has to loop back on itself, which is what the right arm was doing over the spool. The side posts now sit about 8 cm from their grip points and mirror each other, and the two front posts carry the over-the-top arms.
5. **Not tipping over.** Arms reaching out act as levers on a light base, so the base is hollow with ribs that split the sand into cells and carry the lid screws.
6. **Printability.** Every printed part prints in PETG without supports. The base prints top face down, so its top edge is chamfered instead of rounded.
7. **Parts I couldn't measure yet.** The hose ball size (about 11 mm) and the nozzle size are guesses, so there is a fit gauge to print first. Snap a hose segment and nozzle onto it, then set the post and clip tip sizes to match.

## Analysis

### Airflow (estimate)

| | Value |
|---|---|
| Fan rating, free air | 37.5 CFM (17.7 L/s) at 12 V |
| Air through the pad | about 18 CFM (8.6 L/s) |
| Speed through the pad | about 0.52 m/s |
| Pressure across the pad | about 10 Pa |
| Pull at 5 cm from the grille | about 0.28 m/s |
| Pull at 10 cm | about 0.1 m/s |

How I got these numbers:
- The fan curve is a straight-line fit between the fan's free-air flow and its maximum static pressure (about 24 Pa, from a sibling Sunon model's datasheet).
- The carbon pad is modeled as about 10 Pa at 0.5 m/s, which is typical of thin carbon foam and is the biggest guess. A clogged or thicker pad is worse.
- The funnel loss uses a contraction loss coefficient of 1.5.
- The operating point is where the fan curve meets the system losses, and capture speed in front of the opening uses the Dalla Valle formula for a flanged hood.
- These figures could be off by about 30%. The real test is an incense stick 5 cm in front of the grille.

### Stress test (simulation, not a physical test)

This is a finite-element simulation in the CAD tool plus hand calculations to check it. Nothing has been printed and loaded yet, so treat every number as an estimate. I aimed for a safety factor of 2 on every test, and picked that before running them.

| Test | Load | Safety factor | Result |
|---|---|---|---|
| Hose post, arm weight | 0.37 N arm and clip, for 10 years | 4.5 | Passes |
| Hose post, arm knocked | 10 N sideways plus 0.5 N·m from the arm, brief | 0.87 | Too weak |
| Tilt hinge, housing weight | 4.8 N housing, for 10 years | 1.6 | Below target |
| Tilt hinge, hand on housing | weight plus a 20 N push on the far corner, brief | 0.57 | Too weak |

Where the loads come from:
- **Housing weight:** shroud, fan, grille, guard and carbon pad, about 490 g. Its centre of mass sits about 84 mm out from the hinge cheek, because the housing hangs off one friction hinge on the control tower.
- **Hand push:** 20 N (about 2 kg) pressed straight down on the far corner of the housing, the way you'd push it out of the way mid-job. That corner is about 157 mm from the cheek.
- **Arm knock:** 10 N at the ball, plus 0.5 N·m of twist. The twist is my guess at how much torque the coolant hose joints pass on before they slip, so a stiffer hose would load the post more.
- **Arm weight:** one hose arm with its tip and alligator clip, about 38 g, plus the small twist from its reach.

Material and setup:
- PETG at the print settings in the files: posts at 4 walls and 60% infill, tower at 3 walls and 25% infill, both printed standing up.
- The solver weakens printed PETG across the layers. For the 10-year loads it allows for creep at room temperature, which leaves about 27% of the short-term strength.
- Posts are held by their M3 screw and the base socket. The tower is held by its two M3 screws and rests on the deck.

What it found:
- **Hose post:** the weak spot is the 7 mm neck just under the ball, where layers pull apart. A hand check agrees: about 0.56 N·m on a 7 mm neck is roughly 17 MPa of bending stress, which is right around what PETG layers hold.
- **Tilt hinge:** the weak spot is the plastic around the 3.4 mm pivot hole in the tower cheek, not the cheek as a whole. The housing's weight twists the screw in the hole, and the hole wall takes it. A hand check puts the bending stress across the whole cheek under 1 MPa, but the pressure on the hole edge at about 4 MPa from weight alone and about 35 MPa under the push.
- **Hinge friction (hand calculation):** finger-tight on the knob (about 0.3 N·m) gives the M3 screw roughly 500 N of clamp. With PETG on PETG that is about 2 N·m of friction, against about 0.05 N·m needed to hold the tilt. PETG creep will relax that clamp over time, so it may need a tighten now and then.

Fixes I tried on a copy of the design (not applied):
- Neck at 9 mm, the largest the ball allows: knock factor rises to about 1.6. Still short of 2. Printing the posts on their side, so the layers run along the neck, or ordering them in SLS nylon (the files already allow it) should clear it.
- Tower at 6 walls and 100% infill: weight factor rises to about 3.2, push to about 1.1. Better, but a hard push could still crack it. A second support on the far side of the housing, or a metal pin through a thicker boss, would fix it properly.

Limits: the simulation leaves out screws, heat, impact and repeated loads, and it assumes the screw fills its hole. The test files are in [`analysis/stress/`](analysis/stress/).

### Not done yet

- The fixes above aren't in the design yet.
- No heat test. The iron stays in its own stand, but I haven't checked how close the hot tip gets to the PETG arms in use, and PETG softens around 80 °C.
- No physical load test of a printed post or hinge.
- The wiring hasn't been reviewed by anyone qualified yet.

## Print list

All parts are PETG, printed on a 235 × 235 mm bed with no supports. About 800 g of filament in total.

| Part | Qty | Orientation | Walls / infill | About |
|---|---|---|---|---|
| Fit gauge (print first) | 1 | flat | 3 / 50% | 23 g |
| Base | 1 | top face down | 3 / 15% | 207 g |
| Base lid | 1 | flat | 2 / 30% | 87 g |
| Fan shroud | 1 | front face down | 3 / 25% | 255 g |
| Front grille | 1 | flat | 2 / 100% | 49 g |
| Rear fan guard | 1 | flat | 2 / 100% | 70 g |
| Control tower | 1 | open bottom down | 3 / 25% | 37 g |
| Tilt knob | 1 | flat face down | 4 / 50% | 10 g |
| Spool stand | 1 | foot down | 3 / 30% | 18 g |
| Spool axle | 1 | on one end | 4 / 50% | 8 g |
| Hose post | 4 | standing up | 4 / 60% | 8 g each |
| Clip tip | 4 | standing up | 4 / 100% | 4 g each |

The `stl/` folder has one STL per part. `stl/plates/` has the same parts laid out as five ready-to-slice 3MF plates.

## Wiring

12 V DC jack (+) → 1 A inline fuse → rocker switch → PWM speed controller → fan red wire. The pilot LED runs from the switched 12 V through a 1 kΩ resistor (about 10 mA). All grounds are common. The fan's yellow wire only reports speed, so it is taped off.

The fuse matters because a PC power supply can push a lot of current into a short.

## Assembly

1. Print the fit gauge and set the hose ball and nozzle sizes.
2. Screw the hose posts, control tower and spool stand to the base with M3 × 20 screws from below.
3. Pour about 0.7 L of dry sand into the base cells and screw on the lid (6 × M3 × 10 countersunk). Stick on the rubber feet.
4. Screw the fan to the rear guard (4 × M3 × 30 with nuts), slide it into the shroud and fix the guard with 4 × M3 × 8.
5. Drop the carbon pad in behind the front grille and screw the grille on (4 × M3 × 10 countersunk).
6. Glue an M3 × 30 screw's head into the tilt knob, drop an M3 nut into the shroud's slot, and join the shroud to the tower.
7. Wire the control tower, then snap the coolant hoses onto the posts and fit the clip tips and alligator clips.

## Repository layout

```
cad/       STEP of the full assembly
stl/       one STL per printed part, plus 3MF print plates
images/    renders and analysis pictures
analysis/  stress test setups (loads, clamps, targets)
source/    the parametric design source (plain-text CAD, one file per part)
BOM.md     bill of materials
```

The files in `source/` are Partdown, a plain-text parametric CAD format. Each `.part` file is one part with its sizes as named parameters and a comment above each feature saying why it's there. `main.asm` puts them together, and the `.tab` files hold the demo and the airflow check.

## Safety

This is a hobby design that hasn't been built or tested. Have someone qualified check the design and especially the wiring before using it. Carbon pads absorb flux fumes and smell but not the fine smoke particles, so keep the room ventilated too.
