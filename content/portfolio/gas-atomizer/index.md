---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "Making Metal Powder In-House to Prototype Fusion Reactor Alloys"
short: "PSFC Gas Atomizer"
weight: 2
draft: true
context: "MIT Plasma Science and Fusion Center · Research"
blurb: "Developed nozzles, imaging and vacuum hardware for a lab-scale gas atomizer that turned GRCop-42 and three new copper alloys into powder."
outcome: >-
  I developed the gas nozzles, schlieren imaging and vacuum hardware for an in-house gas atomizer at the MIT Plasma
  Science and Fusion Center. It turns small batches of molten copper alloy into powder in place of slow, expensive
  commercial orders, and has produced GRCop-42 and three new alloys for fusion reactor research.
hero: content_pics/gas-atomization-pt2/atomizer_assembly_labeled.png
heroFit: contain
thumb: content_pics/gas-atomization-pt2/grcop_powder.png
heroCaption: "The integrated atomizer: tube furnace (red), nozzle block with schlieren viewports (blue), and the green collection tube."
contributions:
  - "Designed and SLA-printed supersonic gas nozzles, sizing them with compressible-flow analysis"
  - "Built a schlieren imaging system to see the gas jets in real time"
  - "Machined custom vacuum adapters and integrated the nozzle block with the furnace"
---

{{< slide title="Supersonic nozzles, sized and printed in house" layout="wide" >}}
{{< text >}}
Finding copper alloys that survive in a fusion reactor means testing many compositions, and buying each as commercial powder is slow and costly.

I sized the nozzle's expansion ratio for the target exit Mach number, then SLA-printed discrete-jet nozzles. Schlieren images of the jet confirmed the predicted Mach number.

{{< todo >}}This project was drafted from your blog posts: check every claim.{{< /todo >}}
{{< /text >}}
{{< visuals split="2-1" >}}
{{< pimg src="expansion-ratio.webp" caption="Exit Mach number, temperature and pressure vs. expansion ratio" >}}
{{< pimg src="printed-nozzles.png" caption="SLA-printed nozzles" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Seeing the flow and building the system" layout="wide" >}}
{{< text >}}
A schlieren system makes the supersonic jets visible so each nozzle can be checked in real time.

I machined vacuum adapters so the system can be evacuated and filled with argon. A graphite tube furnace feeds molten metal into the nozzle block.
{{< /text >}}
{{< visuals cols="3" >}}
{{< pimg src="schlieren-setup.png" caption="Schlieren imaging setup" wide="true" >}}
{{< pimg src="vacuum-adapter.jpg" caption="Machined vacuum adapter" >}}
{{< pimg src="nozzle-block.jpg" caption="Nozzle block" >}}
{{< pimg src="furnace.jpg" caption="Graphite tube furnace" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Results: powder from four copper alloys" layout="wide" >}}
{{< text >}}
We atomized GRCop-42 and three new niobium-free copper alloys.

Raising gas pressure from 400 to 800 psi doubled gas flow (21 to 45 g/s) and made the powder finer: the most common particle size fell from about 60 to 40 µm.

{{< todo >}}Check the numbers I read off your figures, and add where the project stands now.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" >}}
{{< pvideo id="fD5DXWP6z3A" caption="Atomizing GRCop-42" >}}
{{< pimg src="content_pics/gas-atomization-pt2/microscope_powders.png" caption="Sectioned powders of the three new alloys" >}}
{{< pimg src="mass-flow.png" caption="Gas mass flow vs. buffer pressure" >}}
{{< pimg src="powder-size.png" caption="Powder size distribution at 400, 600 and 800 psi" >}}
{{< /visuals >}}
{{< /slide >}}
