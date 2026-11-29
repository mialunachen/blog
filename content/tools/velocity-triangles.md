---
title: "Velocity Triangle Plotter"
description: "Free online plotter for compressor and turbine velocity triangles: single or composite, mean line or hub to tip, with φ, ψ and reaction."
date: 2026-11-28
image: images/tools/velocity-triangles.svg
# The interactive plotter: layouts/partials/tools/velocity-triangles.html + assets/js/tools/velocity-triangles.js
tool: velocity-triangles
---

## How to read the plot

- **Axial direction is vertical** (flow goes down the page) and **blade speed U is horizontal**, pointing right.
- Each triangle is drawn from its apex: the **absolute velocity c** (solid) and the **relative velocity w** (dashed) both start at the apex, and **U** joins the tip of w to the tip of c, so **c = w + U**.
- A **composite** diagram puts the rotor inlet and rotor exit triangles on the same U base (or on a common apex), like the classic textbook figures comparing reaction.
- **Non-dimensional** mode divides every velocity by U, so the base has length 1 and the height of each apex is the flow coefficient φ = c<sub>x</sub>/U.

## Conventions

- Angles are measured from the axial direction.
- By default α is positive along U and β is positive against U (the usual compressor convention, as in Dixon). Under *Display*, you can switch to signed angles where α and β are both positive along U.
- U is the same at rotor inlet and exit (axial machine, constant radius).

## Stage parameters

| Parameter | Definition |
| --- | --- |
| Flow coefficient | φ = c<sub>x</sub> / U |
| Stage loading | ψ = Δh<sub>0</sub> / U² = (c<sub>θ2</sub> − c<sub>θ1</sub>) / U for a compressor, (c<sub>θ1</sub> − c<sub>θ2</sub>) / U for a turbine |
| Degree of reaction | R = Δh<sub>rotor</sub> / Δh<sub>stage</sub> = (w<sub>1</sub>² − w<sub>2</sub>²) / (2U(c<sub>θ2</sub> − c<sub>θ1</sub>)) |
| de Haller number | w<sub>2</sub> / w<sub>1</sub> (keep above about 0.72 in a compressor rotor) |

## Hub, mean and tip

Choose *Hub, mean & tip* under *Radii* to see how the triangles change along the blade. Everything else on the page sets the triangles at the mean radius, taken halfway between hub and tip: r<sub>m</sub> = (r<sub>h</sub> + r<sub>t</sub>) / 2. The blade speed scales with radius, U = U<sub>m</sub> r / r<sub>m</sub>, and the three radii are drawn at the same scale so you can compare them directly.

| Swirl design | Swirl | Axial velocity |
| --- | --- | --- |
| Free vortex | r c<sub>θ</sub> constant | c<sub>x</sub> constant (the work U Δc<sub>θ</sub> is the same at every radius) |
| Forced vortex | c<sub>θ</sub> ∝ r | From simple radial equilibrium, matched to the mean-radius value: c<sub>x1</sub>² = c<sub>x1m</sub>² − 2c<sub>θ1m</sub>²(k² − 1) at rotor inlet and c<sub>x2</sub>² = c<sub>x2m</sub>² + 2[U<sub>m</sub>(c<sub>θ2m</sub> − c<sub>θ1m</sub>) − c<sub>θ2m</sub>²](k² − 1) at rotor exit, with k = r / r<sub>m</sub> |

The forced-vortex axial velocities are anchored at the mean radius rather than re-balanced for mass flow, which is the usual textbook simplification. The table under the plot lists φ, ψ, reaction and the de Haller number at each radius. With a free vortex the reaction drops toward the hub, so it's the place to check for negative reaction.

## Assumptions

The reaction assumes a repeating stage (the stage exit velocity equals the rotor inlet velocity). With constant c<sub>x</sub> it reduces to R = 1 − (c<sub>θ1</sub> + c<sub>θ2</sub>) / 2U, which is what the *Stage: φ, ψ, R* input uses to place the triangles.
