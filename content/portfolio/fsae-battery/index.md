---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "Design of MY26 Battery Pack"
short: "FSAE Battery"
weight: 3
draft: false
context: "MIT Motorsports · Formula SAE"
blurb: "Co-led the team's first 600 V pack: the most energy-dense in team history, in its first carbon fiber battery box."
outcome: >-
  As battery co-lead, I led a team of five through the design and manufacturing of MIT Motorsports' first 600 V pack,
  which delivers the full 80 kW competition limit. It is the most efficient and energy-dense battery in team history
  (142 Wh/kg), the first that needs no liquid cooling, and sits in the team's first carbon fiber battery box.
hero: module.jpg
heroCaption: "One of the pack's six modules."
contributions:
  - "Led sizing, design and manufacturing of the 600 V, 432-cell pack"
  - "Spearheaded the module design and designed the team's first composite battery structure"
  - "Developed thermal and energy models that predicted the pack within 10% over the 22 km endurance race"
---

{{< slide title="Module design: equal current through every cell" >}}
{{< text >}}
A cell that carries more current heats and ages faster, and limits the whole pack.

In a plain nickel strip, the middle cell has the shortest path and takes the most current. Slits in a **branched strip** balance every cell's path; current-density simulations confirmed the fix.
{{< /text >}}
{{< visuals cols="2" >}}
{{< pimg src="module-cad.png" caption="Module CAD" >}}
{{< pimg src="pack.jpg" caption="Six modules in the carbon fiber box" >}}
{{< pimg src="strip-first-pass.png" caption="Plain strip: uneven current" >}}
{{< pimg src="strip-final.png" caption="Branched strip: balanced current" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Predicting endurance, lap by lap" layout="wide" >}}
{{< text >}}
Cell testing fed a lap simulation that chose the pack layout and race strategy.

Our spreadsheet turns each lap's power and regen limits into projected energy and temperatures. At the race, our models predicted the pack's temperature and state of charge **within 10%** over 22 km of racing.
{{< /text >}}
{{< visuals cols="1" >}}
{{< pimg src="endurance-sheet.png" caption="Predictive endurance spreadsheet" >}}
{{< pimg src="energy-projected-vs-actual.png" caption="Projected vs. actual energy used, by lap" >}}
{{< /visuals >}}
{{< /slide >}}
