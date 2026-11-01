---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "Mean-Line and Compressor Design for a 3D-Printed Turbojet"
short: "JARVIS Turbojet"
weight: 4
draft: true
context: "MIT JARVIS Challenge · De Florez Award, 1st Prize"
blurb: "Led cycle analysis and compressor design for a clean-sheet turbojet that won 1st prize in MIT's de Florez undergraduate design awards."
outcome: >-
  Our five-person team designed, built and tested a 100 lbf turbojet from a clean sheet in one semester, winning 1st
  prize for undergraduate design at MIT Mechanical Engineering's de Florez Awards. I led the engine's cycle analysis and
  its mean-line and compressor design. The engine started on propane and transitioned to Jet-A before a rotor lock
  ended testing just short of steady state.
hero: hot-fire.jpg
heroCaption: "Hot-fire test of the Fast & Fractured engine."
contributions:
  - "Led the cycle analysis in GasTurb, setting pressure ratio, mass flow and burner temperature"
  - "Designed the centrifugal compressor in Concepts NREC and sized it with FEA and CFD"
  - "Fabricated and tested a subscale combustor and balanced the rotor with the team"
---

{{< slide title="Setting the design point and designing the compressor" >}}
{{< text >}}
Every component has to agree on one operating point before any part can be designed.

- Cycle analysis set a pressure ratio of 3 and a 1100 K turbine inlet to meet the thrust and efficiency targets
- The single-stage centrifugal compressor is 3D-printed titanium, 79% efficient, and checked for strength and stall at 65,000 rpm
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="engine-section.png" caption="Engine flow path: compressor, combustor, turbine" >}}
{{< pimg src="rotor.jpg" caption="Finished rotor: compressor in front" >}}
{{< pimg src="compressor-fea.png" caption="Compressor stress at 65,000 rpm" >}}
{{< pimg src="compressor-cfd.png" caption="Compressor CFD" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Built, tested, and the question it left me" >}}
{{< text >}}
We fabricated and tested a subscale combustor and balanced the rotor ourselves.

The engine started consistently on propane and transitioned to Jet-A, with exhaust temperatures near the predicted 900 K. A rotor lock ended tests just short of steady state; we traced it to thermal expansion closing the labyrinth seal's clearance.

Impeller stress caps tip speed, and with it a single stage's pressure rise. Can additive manufacturing move that limit?
{{< /text >}}
{{< visuals cols="2" fit="cover" >}}
{{< pimg src="subscale-combustor-machining.jpg" caption="Machining the subscale combustor" >}}
{{< pimg src="balancing.jpg" caption="Balancing the rotor" >}}
{{< pimg src="flame.jpg" caption="Propane and Jet-A light-off" >}}
{{< pimg src="test-site.jpg" caption="Test site" >}}
{{< /visuals >}}
{{< /slide >}}
