---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "Making Metal Powder In-House to Prototype Fusion Reactor Alloys"
short: "PSFC Gas Atomizer"
weight: 2
draft: false
context: "MIT Plasma Science and Fusion Center · Research"
blurb: "Helped design and build the lab's first high-pressure gas atomizer, making alloy powder for fusion research at a fraction of commercial cost."
outcome: >-
  I helped design and build the lab's first high-pressure benchtop gas atomization system, which makes 20–100 µm
  alloy powder for additively manufactured fusion reactor parts, saving over $500/kg and the lead times of commercial
  suppliers. I presented the work at two conferences, and a paper is in revision.
hero: content_pics/gas-atomization-pt2/atomizer_assembly_labeled.png
heroFit: contain
thumb: content_pics/gas-atomization-pt2/grcop_powder.png
heroCaption: "The integrated atomizer: tube furnace (red), nozzle block with schlieren viewports (blue), and the green collection tube."
contributions:
  - "Designed the converging–diverging atomization nozzle using compressible-flow analysis and CFD"
  - "Built a schlieren imaging system to see the gas jets in real time"
  - "Machined custom vacuum adapters and integrated the nozzle block with the furnace"
---

{{< slide title="Supersonic nozzles, sized and printed in house" layout="wide" >}}
{{< text >}}
Finding copper alloys that survive in a fusion reactor means testing many compositions, and buying each as commercial powder is slow and costly.

I sized the nozzle's expansion ratio for the target exit Mach number, then SLA-printed it. Schlieren images of the jet's shock structure matched the predicted Mach number.
{{< /text >}}
{{< visuals split="2-1" >}}
{{< pimg src="expansion-ratio.png" caption="Exit Mach number, temperature and pressure vs. expansion ratio" >}}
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
{{< /text >}}
{{< visuals cols="2" >}}
{{< pvideo id="fD5DXWP6z3A" caption="Atomizing GRCop-42" >}}
{{< pimg src="content_pics/gas-atomization-pt2/microscope_powders.png" caption="Sectioned powders of the three new alloys" >}}
{{< pimg src="mass-flow.png" caption="Gas mass flow vs. buffer pressure" >}}
{{< pimg src="powder-size.png" caption="Powder size distribution at 400, 600 and 800 psi" >}}
{{< /visuals >}}
{{< /slide >}}
