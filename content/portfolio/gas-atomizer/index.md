---
title: "Making Metal Powder In-House to Prototype Fusion Reactor Alloys"
weight: 2
draft: true
context: "MIT Plasma Science and Fusion Center · Research"
blurb: "Developed nozzles, imaging, and vacuum hardware for a lab-scale gas atomizer that turned GRCop-42 and three new copper alloys into powder."
outcome: >-
  Buying each candidate alloy as commercial powder costs thousands of dollars and long lead times, which slows the
  search for copper alloys that can survive inside a fusion reactor. At the MIT Plasma Science and Fusion Center, I
  developed the 3D-printed gas nozzles, schlieren imaging, and vacuum hardware for an in-house gas atomizer. The system
  atomized GRCop-42 and three new Laves-phase copper alloys for microstructural study.
hero: content_pics/gas-atomization-pt2/atomizer_assembly_labeled.png
thumb: content_pics/gas-atomization-pt2/grcop_powder.png
heroCaption: "The integrated atomizer: tube furnace (red), nozzle block with schlieren viewports (blue), and the green collection tube."
role: "Undergraduate researcher (to do: UROP?)"
team: "To do: advisor; labmate Mariabelle built the furnace"
timeline: "Spring 2024 – to do"
tools: ["To do: CAD, printer, camera"]
skills: ["Compressible-flow nozzle design", "SLA 3D printing", "Schlieren imaging", "Machining", "Vacuum systems", "Powder characterization"]
contributions:
  - "Designed and SLA-printed prototype nozzles, comparing expansion ratios and discrete-jet vs. annular-slit geometries"
  - "Built a schlieren imaging system with my labmates to see over- and under-expanded gas jets in real time"
  - "Machined custom vacuum adapters so the system could be evacuated and backfilled with argon"
  - "Integrated the nozzle block with the furnace and ran atomization trials on four copper alloys"
---

{{< todo >}}This page was drafted from your blog posts. Check every claim, rewrite in your own voice, and fill in the items marked "To do".{{< /todo >}}

## Why it matters

Fusion reactor components can be made by laser powder bed fusion, which melts thin layers of metal powder into a solid part. The copper alloy most used for these parts is strengthened by NbCr₂ precipitates, but niobium readily absorbs neutrons and becomes radioactive. Finding a replacement means testing many candidate alloys, and commercial gas-atomized powder is too slow and expensive for that. Our goal was a system that produces small batches of powder in-house.

## Nozzle design

In gas atomization, a supersonic jet of inert gas strikes a stream of molten metal and breaks it into droplets that solidify into powder as they fall. The nozzle has to deliver enough gas velocity and mass flow to break the melt into consistently sized particles.

I SLA-printed prototype nozzles to explore geometries and expansion ratios, then built the best geometry into a circular nozzle with discrete jets around a central melt channel. An annular-slit version could not reach the gas velocities of the discrete jets.

{{< prow >}}
{{< pimg src="content_pics/gas-atomization-pt1/printed-prototype-nozzles.jpg" caption="SLA-printed prototype nozzles." >}}
{{< pimg src="content_pics/gas-atomization-pt1/schlieren-prototype.jpg" caption="A prototype nozzle on the optical table." >}}
{{< /prow >}}

{{< prow >}}
{{< youtube Jp5ZYukhFeg >}}
{{< youtube QUnhtcI737s >}}
{{< /prow >}}

{{< todo >}}Add captions for the two videos (which geometry is shown, and what to notice). Pick the strongest one if space is tight.{{< /todo >}}

## Seeing the flow: schlieren imaging

Schlieren imaging shows changes in a gas's refractive index, which varies with its density, temperature, and pressure. Collimated light passes through the atomization zone, is focused by a pair of mirrors to a thin slit, and is partly blocked by a knife edge in front of a high-speed camera. Where the gas jets bend the light, it slips past the knife edge and shows up on camera.

{{< pimg src="content_pics/gas-atomization-pt1/schlieren.png" caption="Schlieren setup used to image the gas jets." >}}

## Building the system

The whole system is evacuated and backfilled with argon before each run to prevent oxidation, so I machined custom vacuum adapters to join the components. The graphite tube furnace is resistively heated by two water-cooled copper electrodes, with closed-loop control from an optical pyrometer; molten metal flows into the nozzle block, whose clear viewports let us image atomization in real time.

{{< prow >}}
{{< pimg src="content_pics/gas-atomization-pt2/machined-adapters/461491945_478107785231014_4490424725226002328_n.jpg" caption="Machined vacuum adapters." >}}
{{< pimg src="content_pics/gas-atomization-pt2/nozzle_block.JPG" caption="Nozzle block." >}}
{{< pimg src="content_pics/gas-atomization-pt2/furnace.JPG" caption="Tube furnace." >}}
{{< /prow >}}

## Results

After vacuum testing and many nozzle iterations, we atomized GRCop-42: Mach diamonds form in the gas jets, and the molten metal is ejected about 8 seconds into the video. We then atomized Cu-4Cr-2Ta, Cu-4Cr-2Ti, and Cu-4V-2Ta, which all form Laves phases like the chromium–niobium precipitate in GRCop-42, and sectioned the powders to inspect their microstructure.

{{< youtube fD5DXWP6z3A >}}

{{< prow >}}
{{< pimg src="content_pics/gas-atomization-pt2/grcop_powder.png" caption="Atomized GRCop-42 powder." >}}
{{< pimg src="content_pics/gas-atomization-pt2/microscope_powders.png" caption="Sectioned powders of the three experimental alloys." >}}
{{< /prow >}}

{{< todo >}}Quantitative results: particle size distribution, yield, sphericity, gas pressure and flow. What happened after August 2024 (sensors, flow and cooling-rate modeling, cold spray adaptation)? Any papers, posters, or awards?{{< /todo >}}
