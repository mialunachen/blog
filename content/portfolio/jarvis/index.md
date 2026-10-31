---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "Mean-Line and Compressor Design for a 3D-Printed Turbojet"
short: "JARVIS Turbojet"
weight: 4
draft: true
context: "Safran JARVIS Competition · MIT Team Fast & Fractured"
blurb: "Set the engine's design point and designed the 3D-printed titanium compressor for a student-built turbojet that lit on propane and Jet-A."
outcome: >-
  Our five-person team designed, built and hot-fire tested a 41 lb turbojet sized for 164 lbf of thrust. I worked on
  the mean-line design that set its design point and on its 3D-printed titanium radial compressor (pressure ratio 3,
  79% polytropic efficiency). The engine lit on propane and Jet-A before the turbine rotor seized against its stator.
hero: hot-fire.jpg
heroCaption: "Hot-fire test of the Fast & Fractured engine."
role: "Mean-line and compressor design"
team: "5 (compressor, turbine, combustor, rotordynamics, controls)"
timeline: "To do"
skills: ["Mean-line design", "Centrifugal compressor design", "Turbomachinery CFD", "Rotor FEA", "Metal 3D printing (Ti-6Al-4V)", "Rotor balancing"]
contributions:
  - "Worked on the mean-line design that set the engine's design point"
  - "Designed the single-stage radial compressor and checked it with FEA and CFD at 65,000 rpm"
  - "Balanced the rotor and fully manufactured a subscale combustor in house with the team"
---

{{< slide title="Mean-line design: choosing the design point" >}}
{{< text >}}
The mean-line model ties compressor, combustor and turbine together at one operating point, trading mass flow, shaft speed and turbine inlet temperature against thrust and fuel consumption.

- Pressure ratio **3**: past this, fuel-consumption gains diminish while stall, tip-Mach and turbine work-match limits tighten
- Turbine inlet **1100 K**, capped by what the Inconel turbine can survive
- Result: **164 lbf** predicted thrust, SFC **1.43 lbm/(lbf·hr)**, **~63,000 rpm**, a **41 lb** engine

{{< todo >}}Say which parts of the mean-line design were yours (the model, the trade studies, the tools you used), and add the timeline and course or competition context.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="engine-section.png" caption="Engine flow path: compressor, combustor, turbine" wide="true" >}}
{{< pimg src="cycle-ts.png" caption="Design-point cycle on a temperature–entropy diagram" >}}
{{< pimg src="thrust-sfc-map.png" caption="Thrust vs. fuel consumption across the design space" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Compressor design: pressure ratio 3 from one radial stage" >}}
{{< text >}}
- Single-stage radial compressor, **79%** polytropic efficiency, **393 m/s** tip speed
- 3D-printed **Ti-6Al-4V**, with 0.002 in radial clearance to the shroud
- FEA at 65,000 rpm: safety factor **1.3** on yield and **1.42** on ultimate; burst at ~77,000 rpm
- CFD (AxCent into Ansys CFX): **315 kPa** outlet pressure with minimal stall at 65,000 rpm

{{< todo >}}Check these numbers, and add what you'd highlight about the blade design.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="rotor.jpg" caption="Finished rotor: compressor in front, turbine behind" >}}
{{< pimg src="compressor-cad.png" caption="Compressor and diffuser" >}}
{{< pimg src="compressor-fea.png" caption="Compressor stress at 65,000 rpm" >}}
{{< pimg src="compressor-cfd.png" caption="Compressor CFD streamlines" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Built and balanced in house" >}}
{{< text >}}
To prove the combustor architecture before the full engine, we manufactured a **subscale combustor entirely in house**. It lit on its first fire test, held stable ignition and transitioned to Jet-A.

We also **balanced the rotor ourselves**, to about ISO G1.0.

{{< todo >}}Note your own part in the combustor build and in balancing.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" fit="cover" >}}
{{< pimg src="subscale-combustor-machining.jpg" caption="Machining a subscale combustor part" >}}
{{< pimg src="subscale-combustor-test.jpg" caption="Subscale combustor test bench" >}}
{{< pimg src="balancing.jpg" caption="Balancing the rotor" >}}
{{< pimg src="rotor-balancing.jpg" caption="Balancing rig" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Hot-fire testing, and what went wrong" >}}
{{< text >}}
Across four runs the engine lit on propane, then on propane and Jet-A, but the rotor began locking and releasing, and on the final run it locked for good.

The cause: the turbine rotor touched its stator. A **0.40 mm** cold tip clearance was predicted to shrink to **0.05 mm** hot and at speed, leaving no room for real part tolerances.

**Lesson:** budget for the as-built tolerance stack, not just thermal growth, and measure parts before the first run.

{{< todo >}}Put the lesson in your own words: what would you do differently?{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" fit="cover" >}}
{{< pimg src="flame.jpg" caption="Propane and Jet-A light-off" >}}
{{< pimg src="test-site.jpg" caption="Test site" >}}
{{< /visuals >}}
{{< /slide >}}
