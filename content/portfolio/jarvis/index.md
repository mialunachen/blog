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
contributions:
  - "Worked on the mean-line design that set the engine's design point"
  - "Designed the single-stage radial compressor and checked it with FEA and CFD"
  - "Balanced the rotor and fully manufactured a subscale combustor in house with the team"
---

{{< slide title="Setting the design point and designing the compressor" >}}
{{< text >}}
Every component has to agree on one operating point before any part can be designed.

- The mean-line design set pressure ratio 3 and a 1100 K turbine inlet, for 164 lbf of predicted thrust at ~63,000 rpm
- The single-stage compressor is 3D-printed titanium, 79% efficient, and checked for strength and stall at 65,000 rpm

{{< todo >}}Say which parts of the mean-line design were yours, and add the timeline.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="engine-section.png" caption="Engine flow path: compressor, combustor, turbine" >}}
{{< pimg src="rotor.jpg" caption="Finished rotor: compressor in front" >}}
{{< pimg src="compressor-fea.png" caption="Compressor stress at 65,000 rpm" >}}
{{< pimg src="compressor-cfd.png" caption="Compressor CFD" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Built in house, tested, and what went wrong" >}}
{{< text >}}
We fully manufactured a subscale combustor, which lit on its first fire test, and balanced the rotor ourselves.

In hot-fire tests the engine lit on propane and Jet-A, but the turbine rotor rubbed its stator and locked: part tolerances plus thermal growth used up a 0.05 mm hot clearance.

**Lesson:** design clearances around as-built tolerances, and measure parts before the first run.

{{< todo >}}Put the lesson in your own words.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" fit="cover" >}}
{{< pimg src="subscale-combustor-machining.jpg" caption="Machining the subscale combustor" >}}
{{< pimg src="balancing.jpg" caption="Balancing the rotor" >}}
{{< pimg src="flame.jpg" caption="Propane and Jet-A light-off" >}}
{{< pimg src="test-site.jpg" caption="Test site" >}}
{{< /visuals >}}
{{< /slide >}}
