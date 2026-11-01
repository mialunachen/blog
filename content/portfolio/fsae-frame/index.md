---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "Redesigning a Formula SAE Space Frame for Four-Wheel Drive"
short: "FSAE Space Frame"
weight: 1
draft: true
context: "MIT Motorsports · Formula SAE"
blurb: "Led the MY25 frame redesign for four-wheel drive: 18% lighter, and stiffer than our model predicted."
outcome: >-
  As frame lead, I redesigned MIT Motorsports' steel space frame for the car's move to four-wheel drive and decoupled
  suspension. The MY25 frame was 18% lighter than MY24 and stiffer than our test-correlated model predicted, and the
  car placed 9th of 100 teams at competition.
hero: my25-frame.jpg
heroCaption: "The MY25 frame, jigged and welded in house."
contributions:
  - "Led a four-person team through the MY25 frame's design, build and testing"
  - "Correlated a 1D FEA model to torsion tests and used it to design MY25"
  - "Learned TIG welding and welded MY24 as one of the team's two welders"
---

{{< slide title="A new layout for four-wheel drive" >}}
{{< text >}}
Four-wheel drive and decoupled suspension called for a new frame layout, not an update of MY24.

- **31.3 kg**, down from 38 kg
- Lap-sim trade studies and a full-scale ergonomics jig set the layout
- Jigged and welded in house, with suspension points within ±0.1 in

{{< todo >}}One line on what four-wheel drive and decoupled suspension changed in the frame.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="my25-cad.png" caption="MY25 frame CAD, tubes colored by size, battery volumes in orange" wide="true" >}}
{{< pimg src="ergonomics-jig.jpg" caption="Full-scale ergonomics jig" >}}
{{< pimg src="my25-welding.jpg" caption="MY25 tubes fixtured for welding" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Validated by torsion testing" layout="wide" >}}
{{< text >}}
I correlated a 1D FEA model to MY24 torsion tests: measured stiffness was 68–83% of the prediction, and the model ranked every configuration correctly.

Scaled the same way, it predicted MY25 at 1,660 Nm/deg. The finished frame measured **1,945 Nm/deg**, 17% stiffer than predicted.

{{< todo >}}What you would change in the next frame.{{< /todo >}}
{{< /text >}}
{{< visuals split="2-1" >}}
{{< pimg src="my24-torsion.webp" caption="MY24: torsion tests vs. FEA" >}}
{{< pimg src="my25-stiffness.png" caption="MY25: FEA, scaled prediction, and measured" >}}
{{< /visuals >}}
{{< /slide >}}
