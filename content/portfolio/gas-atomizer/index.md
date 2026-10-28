---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "Making Metal Powder In-House to Prototype Fusion Reactor Alloys"
short: "PSFC Gas Atomizer"
weight: 2
draft: true
context: "MIT Plasma Science and Fusion Center · Research"
blurb: "Developed nozzles, imaging, and vacuum hardware for a lab-scale gas atomizer that turned GRCop-42 and three new copper alloys into powder."
outcome: >-
  Commercial alloy powder costs thousands of dollars and long lead times per composition, slowing the search for copper
  alloys that can survive inside a fusion reactor. I developed the 3D-printed gas nozzles, schlieren imaging, and vacuum
  hardware for an in-house gas atomizer that powdered GRCop-42 and three new Laves-phase copper alloys.
hero: content_pics/gas-atomization-pt2/atomizer_assembly_labeled.png
heroFit: contain
thumb: content_pics/gas-atomization-pt2/grcop_powder.png
heroCaption: "The integrated atomizer: tube furnace (red), nozzle block with schlieren viewports (blue), and the green collection tube."
role: "Undergraduate researcher (to do: UROP?)"
team: "To do: advisor; labmate Mariabelle built the furnace"
timeline: "Spring 2024 – to do"
skills: ["Supersonic nozzle design", "SLA 3D printing", "Schlieren imaging", "Machining", "Vacuum systems"]
contributions:
  - "Designed and SLA-printed nozzles, comparing expansion ratios and discrete-jet vs. annular geometries"
  - "Built a schlieren imaging system with my labmates to see the gas jets in real time"
  - "Machined custom vacuum adapters and integrated the nozzle block with the furnace"
---

{{< slide title="Nozzle design: breaking up molten metal with supersonic gas" >}}
{{< text >}}
In gas atomization, a supersonic jet of inert gas strikes a stream of molten metal and breaks it into droplets that solidify into powder.

I SLA-printed prototype nozzles to compare expansion ratios and geometries, then built the best into a circular nozzle with discrete jets around a central melt channel. The discrete jets reached higher gas velocities than an annular slit.

{{< todo >}}This project was drafted from your blog posts: check every claim and rewrite in your own voice. Add captions saying what to notice in each video.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="content_pics/gas-atomization-pt1/printed-prototype-nozzles.jpg" caption="SLA-printed prototype nozzles" >}}
{{< pimg src="content_pics/gas-atomization-pt1/schlieren-prototype.jpg" caption="Benchtop test setup on the optical table" >}}
{{< pvideo id="Jp5ZYukhFeg" caption="Over- vs. under-expanded jets under schlieren imaging" >}}
{{< pvideo id="QUnhtcI737s" caption="Circular discrete-jet nozzle" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Seeing the flow and building the system" >}}
{{< text >}}
**Schlieren imaging** reveals density changes in the gas: collimated light crosses the atomization zone, is focused by two mirrors, and is partly blocked by a knife edge before the high-speed camera.

**Vacuum hardware.** The system is evacuated and backfilled with argon before each run to prevent oxidation, so I machined custom adapters to join the components. A graphite tube furnace feeds molten metal into the nozzle block, whose viewports let us image atomization live.
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="content_pics/gas-atomization-pt1/schlieren.png" caption="Schlieren imaging setup" >}}
{{< pimg src="content_pics/gas-atomization-pt2/machined-adapters/461491945_478107785231014_4490424725226002328_n.jpg" caption="Machined vacuum adapter" >}}
{{< pimg src="content_pics/gas-atomization-pt2/nozzle_block.JPG" caption="Nozzle block" >}}
{{< pimg src="content_pics/gas-atomization-pt2/furnace.JPG" caption="Graphite tube furnace" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Results: GRCop-42 and three new alloys atomized" >}}
{{< text >}}
After vacuum testing and many nozzle iterations, we atomized GRCop-42, then Cu-4Cr-2Ta, Cu-4Cr-2Ti, and Cu-4V-2Ta. All three form Laves phases like the Cr–Nb precipitate in GRCop-42; we sectioned the powders to inspect their microstructure.

{{< todo >}}Quantitative results (particle size distribution, yield, sphericity, gas pressure and flow) and what happened after August 2024: sensors, flow and cooling-rate modeling, cold spray. Any papers, posters, or awards?{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" >}}
{{< pvideo id="fD5DXWP6z3A" caption="Atomizing GRCop-42: Mach diamonds in the gas jets; metal ejects at ~8 s" >}}
{{< pvideo id="L89HCRRenpk" caption="Backlight off: glowing copper droplets breaking up in the jets" >}}
{{< pimg src="content_pics/gas-atomization-pt2/grcop_powder.png" caption="Atomized GRCop-42 powder" >}}
{{< pimg src="content_pics/gas-atomization-pt2/microscope_powders.png" caption="Sectioned powders of the three experimental alloys" >}}
{{< /visuals >}}
{{< /slide >}}
