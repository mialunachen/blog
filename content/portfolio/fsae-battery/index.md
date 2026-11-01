---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "MY26 Battery"
short: "FSAE Battery"
weight: 3
draft: true
context: "MIT Motorsports · Formula SAE"
blurb: "Spearheaded module design for the team's lightest, most energy-dense pack, in its first carbon fiber battery box."
outcome: >-
  The MY26 pack is the lightest and most energy-dense battery in MIT Motorsports history: 142 Wh/kg (up from 131.5) and
  80% more peak power per kilogram, in the team's first carbon fiber battery box at half the previous box's weight. I
  spearheaded the module design and co-developed the predictive endurance spreadsheet we used to plan each lap.
hero: module.jpg
heroCaption: "One of the pack's six modules."
contributions:
  - "Spearheaded the module design, including a branched current-collector strip that loads every cell evenly"
  - "Co-developed a predictive endurance spreadsheet that projects energy and temperatures lap by lap"
---

{{< slide title="Module design: equal current through every cell" >}}
{{< text >}}
A cell that carries more current heats and ages faster, and limits the whole pack.

In a plain nickel strip, the middle cell has the shortest path and takes the most current. Slits in a **branched strip** balance every cell's path; current-density simulations confirmed the fix.

{{< todo >}}Check this matches your role in the module design.{{< /todo >}}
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

Our spreadsheet turns each lap's power and regen limits into projected energy and temperatures. On the car, actual energy use stayed **within 10%** of the projection.

{{< todo >}}Add where the "actual" data came from (endurance run, competition?).{{< /todo >}}
{{< /text >}}
{{< visuals cols="1" >}}
{{< pimg src="endurance-sheet.png" caption="Predictive endurance spreadsheet" >}}
{{< pimg src="energy-projected-vs-actual.png" caption="Projected vs. actual energy used, by lap" >}}
{{< /visuals >}}
{{< /slide >}}
