---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "Redesigning a Formula SAE Space Frame for Four-Wheel Drive"
short: "FSAE Space Frame"
weight: 1
draft: true
context: "MIT Motorsports · Formula SAE"
blurb: "Led the MY25 frame redesign for four-wheel drive and decoupled suspension: 18% lighter, and stiffer than our model predicted."
outcome: >-
  As frame lead, I led the MY25 redesign of MIT Motorsports' steel space frame as the car moved from rear-wheel to
  four-wheel drive and from four-corner to decoupled suspension. The 31.3 kg frame came out 18% lighter than MY24's 38 kg, and
  torsion testing measured 1,945 Nm/deg, beating the 1,660 Nm/deg our test-correlated FEA model predicted.
hero: my25-frame.jpg
heroCaption: "The MY25 frame, fully jigged and welded in house."
role: "Frame lead (MY25); frame welder (MY24)"
team: "4-person frame team"
timeline: "Fall 2023 – Spring 2025"
skills: ["Space frame design", "1D beam FEA", "Torsion testing", "Model–test correlation", "TIG welding", "Jig design"]
contributions:
  - "Led the MY25 frame redesign around four-wheel drive and decoupled suspension"
  - "Correlated a 1D FEA model to MY24 torsion tests and used it to predict MY25 stiffness"
  - "Learned TIG welding and welded the MY24 frame with one other welder in an eight-day build"
---

{{< slide title="Designing MY25 around four-wheel drive and decoupled suspension" >}}
{{< text >}}
Moving from rear-wheel to four-wheel drive and from four-corner to decoupled suspension meant laying out a new frame rather than iterating on MY24.

- **31.3 kg** (26 kg tubes + 5.3 kg tabs), **18% lighter** than MY24's 38 kg
- **12.5 in** CG height, **51%** rear weight bias
- Suspension points within **±0.1 in**, fully jigged and welded in house
- Lap-sim sensitivities (points per inch of CG, per % weight bias) and a full-scale ergonomics jig guided the layout

{{< todo >}}Add one line on what four-wheel drive and decoupled suspension changed in the frame.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="my25-cad.png" caption="MY25 frame CAD, tubes colored by size, with the battery volumes in orange" wide="true" >}}
{{< pimg src="cg-sensitivity.png" caption="Lap-sim sensitivity to CG height" >}}
{{< pimg src="ergonomics-jig.jpg" caption="Full-scale ergonomics jig" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="A frame model correlated to torsion tests" >}}
{{< text >}}
To design MY25 with confidence, I first modeled MY24 with 1D beam elements and compared it to torsion tests in three configurations: rules minimum, with diagonal braces, and with braces plus the battery.

- Braces and battery raised MY24's stiffness from **900 to 2,000 Nm/deg**
- Measured stiffness was **68–83%** of the FEA prediction, since the 1D model ignores tube bending
- The model ranked every configuration correctly, so a scaled version became our MY25 design tool

{{< todo >}}Fix the chart: the blue "Torsionator" points are labeled with the FEA values.{{< /todo >}}
{{< /text >}}
{{< visuals >}}
{{< pimg src="content_pics/frame-FEA/MY24-Torsion.png" caption="MY24: measured vs. FEA torsional stiffness, with the 1D model and load case" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Validation: MY25 came out stiffer than predicted" >}}
{{< text >}}
Applying a 75% correction from the MY24 tests, the model predicted **1,368 Nm/deg** with cockpit diagonals and **1,660 Nm/deg** with the battery installed.

Torsion testing measured **1,273** and **1,945 Nm/deg**: within 7% of prediction without the battery and 17% stiffer with it.

MY25 went on to place **9th** at competition.

{{< todo >}}What you would change in the next frame.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="my25-stiffness.png" caption="MY25 stiffness: FEA, 75% of FEA, and measured" >}}
{{< pimg src="torsion-test.jpg" caption="MY25 on the torsion rig" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Building it: from first welds to precision jigs" >}}
{{< text >}}
I learned TIG welding as a freshman and was one of two welders on MY24, which we finished in an eight-day IAP build.

For MY25 the whole frame was jigged and welded in house; milled aluminum jig blocks set each suspension tab's height and angles.
{{< /text >}}
{{< visuals cols="2" fit="cover" >}}
{{< pimg src="content_pics/welding-progression/6weld.jpg" caption="TIG welds after a semester of practice" >}}
{{< pimg src="content_pics/frame-welding/rolling.jpg" caption="MY24 at Rolling, with the team" >}}
{{< pimg src="my25-welding.jpg" caption="MY25 tubes fixtured for welding" >}}
{{< pimg src="tab-jig.jpg" caption="Milled jig block for suspension tabs" >}}
{{< /visuals >}}
{{< /slide >}}
