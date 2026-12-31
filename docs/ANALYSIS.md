# Analysis

Every number here is a design estimate from simulation or hand calculation. Nothing has been printed and tested yet.

## Airflow (estimate)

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

## Stress test (simulation, not a physical test)

This is a finite-element simulation in the CAD tool plus hand calculations to check it. Nothing has been printed and loaded yet, so treat every number as an estimate. I aimed for a safety factor of 2 on every test, and picked that before running them.

The first round failed on the tilt hinge and the hose posts, so I changed the design (see the README) and ran it again.

| Test | Load | First design | Now |
|---|---|---|---|
| Hose post, arm weight | 0.37 N arm and clip, for 10 years | 4.5 | 18.5 |
| Hose post, arm knocked forward | 10 N plus 0.5 N·m from the arm, brief | 0.87 | 3.4 |
| Hose post, arm knocked sideways | same, at 90° | not run | 4.4 |
| Tower cheek, housing weight | for 10 years | 1.6 | 83 |
| Tower cheek, hand on housing | weight plus a 20 N push on the far corner, brief | 0.57 | 3.0 |
| Hinge support, housing weight | for 10 years | (new part) | 141 |
| Hinge support, hand on housing | weight plus the 20 N push | (new part) | 41 |

Where the loads come from:
- **Housing weight:** shroud, fan, grille, guard and carbon pad, about 490 g. With a cheek at each end, I split it half and half between them.
- **Hand push:** 20 N (about 2 kg) pressed straight down on the far corner of the housing, the way you'd push it out of the way mid-job. That corner sits near the new hinge support, so it takes about 19 N of the push and the tower about 1 N. The push also twists the housing about 0.6 N·m around the hinge, which the tower's friction clamp holds. As a worst case I also loaded the tower with the whole push and the weight, as if the far pivot weren't there, and it still came out at 2.8.
- **Arm knock:** 10 N at the ball, plus 0.5 N·m of twist. The twist is my guess at how much torque the coolant hose joints pass on before they slip, so a stiffer hose would load the post more.
- **Arm weight:** one hose arm with its tip and alligator clip, about 38 g, plus the small twist from its reach.

Material and setup:
- PETG at the print settings in the files: posts at 4 walls and 60% infill printed on their side, tower at 3 walls and 25% infill printed standing up, hinge support at 4 walls and 40% infill printed lying on its inner face.
- The solver weakens printed PETG across the layers. For the 10-year loads it allows for creep at room temperature, which leaves about 27% of the short-term strength.
- Posts are held by their M3 screw and the base socket. The tower and the hinge support are each held by two M3 screws and rest on the deck.

What changed and why it worked:
- **Hose post:** the weak spot was the 7 mm neck under the ball, where layers pulled apart. A hand check agreed: about 0.56 N·m on a 7 mm neck is roughly 17 MPa, right around what PETG layers hold. A 9 mm neck alone only got it to about 1.6. Printing it on its side puts the bending along the layers instead of across them, which is what got it past 3.
- **Tilt hinge:** the weak spot was the plastic around the 3.4 mm pivot hole in the tower cheek. With the housing hanging off one side, its weight twisted the screw in the hole and the hole wall took it, about 35 MPa on the hole edge under the push. With a cheek at each end, each pivot mostly carries a straight-down load instead of a twist.
- **Hinge friction (hand calculation):** finger-tight on the knob (about 0.3 N·m) gives the M3 screw roughly 500 N of clamp. With PETG on PETG that is about 2 N·m of friction, against about 0.6 N·m from the push and 0.05 N·m from the housing alone. The far-side pivot is a plain M3 × 20 screw that threads into the housing and turns in a clearance hole, so it adds no friction of its own. PETG creep will relax the clamp over time, so the knob may need a tighten now and then.

Limits: the simulation leaves out screws, heat, impact and repeated loads, it assumes each screw fills its hole, and the half-and-half split of the weight is an assumption. The test files are in [`analysis/stress/`](analysis/stress/).
