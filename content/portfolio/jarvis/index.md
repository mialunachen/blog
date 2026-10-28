---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "Designing the Turbine for a 3D-Printed Turbojet"
short: "JARVIS Turbojet"
weight: 4
draft: true
context: "Safran JARVIS Competition · MIT Team Fast & Fractured"
blurb: "Designed the 230 kW axial turbine for a student-built, 3D-printed turbojet that lit on propane and Jet-A in hot-fire tests."
outcome: >-
  Our five-person team designed, built and hot-fire tested a 41 lb turbojet sized for 164 lbf of thrust. I designed its
  single-stage axial turbine: a 3D-printed Inconel 718 rotor and stator extracting 230 kW at 85% polytropic efficiency
  to drive the compressor. The engine lit on propane and Jet-A across four runs before the turbine rotor seized against
  its stator, a hard lesson in tolerances and thermal growth.
hero: hot-fire.jpg
heroCaption: "Hot-fire test of the Fast & Fractured engine."
role: "Turbine design lead"
team: "5 (compressor, turbine, combustor, rotordynamics, controls)"
timeline: "To do"
skills: ["Axial turbine design", "Turbomachinery CFD", "Rotor FEA", "Metal 3D printing (Inconel 718)", "Post-machining", "Clearance analysis"]
contributions:
  - "Designed the single-stage axial turbine rotor and stator for the engine's design point"
  - "Checked blade stresses with FEA at 65,000 rpm and the flow path with CFD"
  - "Took the printed Inconel turbine through post-machining and engine assembly"
---

{{< slide title="Turbine design: 230 kW from one axial stage" >}}
{{< text >}}
At the engine's design point (pressure ratio 3, 1100 K turbine inlet, ~63,000 rpm), the turbine has to power the compressor.

- One axial stage, **1.45 kg/s**, pressure ratio **1.84**, **230 kW**, 85% polytropic efficiency
- Laser powder bed fusion **Inconel 718** rotor and stator
- FEA at 65,000 rpm: safety factor **1.19** on yield and **1.53** on ultimate; burst at ~80,500 rpm
- CFD: no flow separation or stall; exit Mach 0.85

{{< todo >}}Check these against your own turbine work, and add the timeline and course or competition context.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="engine-section.png" caption="Engine cross-section: compressor, combustor, turbine" >}}
{{< pimg src="turbine-cad.png" caption="Turbine stator and rotor" >}}
{{< pimg src="turbine-fea.png" caption="Rotor stress at 65,000 rpm" >}}
{{< pimg src="turbine-cfd.png" caption="Blade-passage CFD" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="From printed Inconel to a balanced rotor" >}}
{{< text >}}
The turbine rotor and stator were printed in Inconel 718 and post-machined to final dimensions. The rotor assembly was then balanced to about ISO G1.0 before the engine was put together.

{{< todo >}}Say which of these steps you did yourself.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" fit="cover" >}}
{{< pimg src="turbine-rotor.jpg" caption="Turbine rotor on its shaft" wide="true" >}}
{{< pimg src="turbine-post-machining.jpg" caption="Post-machining the printed turbine" >}}
{{< pimg src="rotor-balancing.jpg" caption="Balancing the rotor" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Hot-fire testing, and what went wrong" >}}
{{< text >}}
Across four runs the engine lit on propane, then on propane and Jet-A, but the rotor began locking and releasing, and on the final run it locked for good.

The cause: the turbine rotor touched its stator. A **0.40 mm** cold tip clearance was predicted to shrink to **0.05 mm** hot and at speed, leaving no room for real part tolerances.

**Lesson:** budget for the as-built tolerance stack, not just thermal growth, and measure parts before the first run.

{{< todo >}}Put the lesson in your own words: what would you change in the turbine design?{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" fit="cover" >}}
{{< pimg src="flame.jpg" caption="Propane and Jet-A light-off" >}}
{{< pimg src="test-site.jpg" caption="Test site" >}}
{{< /visuals >}}
{{< /slide >}}
