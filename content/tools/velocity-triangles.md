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
- In an axial machine U is the same at rotor inlet and exit. Choose *Mixed flow* under *Stage* when the radius changes through the rotor (see below).

## Stage parameters

| Parameter | Definition |
| --- | --- |
| Flow coefficient | φ = c<sub>x</sub> / U |
| Stage loading | ψ = Δh<sub>0</sub> / U² = (c<sub>θ2</sub> − c<sub>θ1</sub>) / U for a compressor, (c<sub>θ1</sub> − c<sub>θ2</sub>) / U for a turbine |
| Degree of reaction | R = Δh<sub>rotor</sub> / Δh<sub>stage</sub> = (w<sub>1</sub>² − w<sub>2</sub>²) / (2U(c<sub>θ2</sub> − c<sub>θ1</sub>)) |
| de Haller number | w<sub>2</sub> / w<sub>1</sub> (keep above about 0.72 in a compressor rotor) |

## Mixed flow

In a mixed-flow machine the flow moves outward (or inward) as it passes through the rotor, so the rotor inlet and exit sit at different radii and have different blade speeds: U<sub>2</sub> = U<sub>1</sub> r<sub>2</sub> / r<sub>1</sub>. Choose *Mixed flow* under *Stage* and enter the radius ratio, rotor exit over rotor inlet: above 1 for a compressor or pump, below 1 for a radial-inflow turbine. Centrifugal compressors and radial turbines work the same way, with c<sub>m</sub> being the radial velocity at a radial inlet or exit.

- **Meridional velocity.** The vertical direction is now the meridional direction (along the flow path, in the axial–radial plane), so c<sub>m</sub> replaces c<sub>x</sub> and angles are measured from it.
- **Reference blade speed.** The U you type in, the non-dimensional unit and the U in φ and ψ are the blade speed at rotor exit for a compressor and at rotor inlet for a turbine. That's the larger one in most machines, as in Dixon.
- **Layout.** Two different U's can't share a base, so *Common base* becomes *Side by side*. *Common apex* still works, with each U in its station's colour and the swirl c<sub>θ</sub> of each triangle dimensioned below.
- **Hub, mean & tip** is for axial machines only.

| Parameter | Mixed flow |
| --- | --- |
| Work (Euler) | Δh<sub>0</sub> = U<sub>2</sub>c<sub>θ2</sub> − U<sub>1</sub>c<sub>θ1</sub> for a compressor (reversed for a turbine) |
| Flow coefficient | φ = c<sub>m</sub> / U<sub>ref</sub> |
| Stage loading | ψ = Δh<sub>0</sub> / U<sub>ref</sub>² |
| Degree of reaction | R = [(w<sub>1</sub>² − w<sub>2</sub>²) + (U<sub>2</sub>² − U<sub>1</sub>²)] / 2Δh<sub>0</sub>; the U² term is the static pressure rise from the change in radius |

The *Stage: φ, ψ, R* input assumes constant c<sub>m</sub>, so R = 1 − (c<sub>θ2</sub>² − c<sub>θ1</sub>²) / 2Δh<sub>0</sub>. Because the change in radius already does part of the rotor's work, some low-reaction, low-loading combinations have no solution, and the plotter says so. The de Haller limit of 0.72 is an axial-compressor rule, so in mixed flow w<sub>2</sub>/w<sub>1</sub> is shown without a warning.

## Hub, mean and tip

Choose *Hub, mean & tip* under *Radii* to see how the triangles change along the blade. Everything else on the page sets the triangles at the mean radius, taken halfway between hub and tip: r<sub>m</sub> = (r<sub>h</sub> + r<sub>t</sub>) / 2. The blade speed scales with radius, U = U<sub>m</sub> r / r<sub>m</sub>, and the three radii are drawn at the same scale so you can compare them directly.

| Swirl design | Swirl | Axial velocity |
| --- | --- | --- |
| Free vortex | r c<sub>θ</sub> constant | c<sub>x</sub> constant (the work U Δc<sub>θ</sub> is the same at every radius) |
| Forced vortex | c<sub>θ</sub> ∝ r | From simple radial equilibrium, matched to the mean-radius value: c<sub>x1</sub>² = c<sub>x1m</sub>² − 2c<sub>θ1m</sub>²(k² − 1) at rotor inlet and c<sub>x2</sub>² = c<sub>x2m</sub>² + 2[U<sub>m</sub>(c<sub>θ2m</sub> − c<sub>θ1m</sub>) − c<sub>θ2m</sub>²](k² − 1) at rotor exit, with k = r / r<sub>m</sub> |

The forced-vortex axial velocities are anchored at the mean radius rather than re-balanced for mass flow, which is the usual textbook simplification. The table under the plot lists φ, ψ, reaction and the de Haller number at each radius. With a free vortex the reaction drops toward the hub, so it's the place to check for negative reaction.

## Assumptions

The reaction assumes a repeating stage (the stage exit velocity equals the rotor inlet velocity). With constant c<sub>x</sub> it reduces to R = 1 − (c<sub>θ1</sub> + c<sub>θ2</sub>) / 2U, which is what the *Stage: φ, ψ, R* input uses to place the triangles.
