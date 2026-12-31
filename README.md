# DP's SolderStation

![SolderStation](images/station_iso.png)

A 3D-printed soldering station with a fume extractor, four helping hands and a solder spool, designed in parametric CAD, checked with airflow and stress simulations, and built around a fan salvaged from an old Dell PC.

**Status:** designed and simulated, not printed yet.

## Highlights

- **Fume extraction:** a 92 mm fan pulls about 18 CFM through a 130 mm carbon pad, enough to catch fumes up to about 5 cm in front of the grille.
- **Strength:** I ran 7 stress tests. The first round found two parts that would break. I redesigned both, and every test now passes with a safety factor of at least 3.
- **Built for a home printer:** 13 different PETG parts, all fitting a 235 mm bed. Only the hose posts need supports.
- **One screw size:** every fastener is M3, 30 screws and 5 nuts in total.
- **Weighted base:** a ribbed base you fill with dry sand, so the arms are less likely to tip it.

## Skills shown

| Area | What I did |
|---|---|
| Mechanical design | Parametric CAD of 13 printed parts, a friction tilt hinge and a hose arm layout |
| Simulation | Finite-element stress tests with long-term creep, checked against hand calculations |
| Fluids | Fan curve against system losses, and a hood capture-speed model |
| Design for printing | Print orientation chosen for layer strength, 45° funnel that needs no supports |
| Electronics | 12 V fan circuit with a fuse, switch, PWM speed control and LED |
| Sourcing | Full parts list with links and prices |

## Results

| Check | Result |
|---|---|
| Air through the carbon pad | about 18 CFM |
| Capture speed at 5 cm | about 0.28 m/s (fumes need about 0.25) |
| Weakest stress test, before redesign | safety factor 0.57 (tilt hinge) |
| Weakest stress test, after redesign | safety factor 3.0 (target was 2) |

Methods, loads and assumptions are in [docs/ANALYSIS.md](docs/ANALYSIS.md).

## Design challenges

1. **A small fan for a big filter.** Instead of shrinking the carbon pad to fit the 92 mm fan, I kept the 130 mm pad and added a 45° funnel. Slower air through more carbon means less pressure lost, which raised airflow from about 13 to about 18 CFM.
2. **Suction drops off fast.** Capture speed falls with roughly the square of the distance, so the arms hold the board about 5 cm from the grille and the housing tilts down toward the work.
3. **A hinge that cracked under a push.** The housing first hung off one side of a single hinge. The stress test showed a firm push would crack it, so I added a second support on the far side. The safety factor went from 0.57 to 3.0.
4. **Posts that broke at the layer lines.** 3D prints are weakest between layers. The hose post necks failed when an arm got knocked, so I widened them and turned the posts to print on their side. The safety factor went from 0.87 to 3.4.
5. **Only M3 screws.** I redrew every hole for the screws I already had: 3.4 mm clearance holes and 2.7 mm holes that M3 screws thread straight into.

## Gallery

| | |
|---|---|
| ![Front](images/helping_hands_front.png) | ![Back](images/station_back.png) |
| Four helping hands in front of the grille | The housing turns between two supports |
| ![Top](images/layout_top.png) | ![Airflow](images/airflow_check.png) |
| Layout from above | Estimated suction in front of the grille |

## In this repo

| Folder | What's in it |
|---|---|
| [`stl/`](stl/) | One STL per part, plus five ready-to-slice 3MF plates |
| [`cad/`](cad/) | STEP file of the full assembly |
| [`source/`](source/) | Parametric CAD source, one plain-text file per part |
| [`analysis/stress/`](analysis/stress/) | Stress test setups |
| [`docs/`](docs/) | [Analysis](docs/ANALYSIS.md) and [build guide](docs/BUILD.md) |
| [`BOM.md`](BOM.md) | Parts list with links and prices |

## Next steps

- Print it and smoke-test the airflow with an incense stick.
- Check how close the hot iron gets to the PETG arms, since PETG softens around 80 °C.
- Have the wiring reviewed before first power-on.

Designed with Claude 3D Builds. This hobby design hasn't been built or tested, so have someone qualified check it, especially the wiring, before use. Carbon pads catch flux fumes and smell but not fine smoke particles, so keep the room ventilated too.

MIT License.
