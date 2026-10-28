---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "The Lightest, Most Energy-Dense Battery in MIT Motorsports History"
short: "FSAE Battery"
weight: 3
draft: true
context: "MIT Motorsports · Formula SAE"
blurb: "Spearheaded module design for a record energy-density 604 V pack, in the team's first carbon fiber battery box."
outcome: >-
  MY26's 604 V pack of 432 tabless cylindrical cells is the lightest and most energy-dense in team history: 142 Wh/kg
  (up from 131.5) and 2,222 W/kg peak power (up 80%), housed in the team's first carbon fiber battery box. I
  spearheaded the module design and co-developed the predictive endurance spreadsheet we used to plan energy and
  thermals lap by lap.
hero: module.jpg
heroCaption: "One of the pack's six 24s3p modules."
role: "Module design lead, pack team"
team: "7 (5 pack, 2 composites)"
timeline: "Summer 2025 – 2026"
skills: ["Battery module design", "Current-density simulation (Ansys SIWave)", "Cell testing", "Lap simulation", "Composites"]
contributions:
  - "Spearheaded the design of six 24s3p modules, including a branched spanning strip that balances current between cells"
  - "Iterated the strip geometry with current-density simulations until every cell discharged evenly"
  - "Co-developed a predictive endurance spreadsheet projecting energy, cell and inverter temperatures lap by lap"
---

{{< slide title="Module design: equal current through every cell" >}}
{{< text >}}
The pack is six **24s3p** modules (144s3p overall) of Ampace JP40 tabless cells, chosen for low internal resistance.

Current runs through each module in a U, joined at the rear by a nickel spanning strip. A plain strip gives the middle cell the shortest path, so it carries the most current and heats most.

Slits in a **branched strip** gate the current so every cell's path is balanced. We verified it with DC current-density simulations in Ansys SIWave and trimmed area that carried no current.

{{< todo >}}Check this matches your role in the module design; add module mass or any module-level test results.{{< /todo >}}
{{< /text >}}
{{< visuals cols="3" >}}
{{< pimg src="module-cad.png" caption="Module CAD" >}}
{{< pimg src="strip-first-pass.png" caption="First-pass strip: uneven current density" >}}
{{< pimg src="strip-final.png" caption="Final branched strip: balanced current" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="First carbon fiber battery box: half the mass" >}}
{{< text >}}
The box weighs **4.8 kg** against a 5 kg target and **9.93 kg** for the previous year's.

- Flat wet-layup carbon panels, waterjet cut and joined with tab-and-slot features and bonded aluminum L-brackets
- Wire-mesh layer grounds every panel (under 1 Ω across the box); Nomex insulates module from module
- Validated to FSAE rules: self-extinguishing per UL94-V0, stiffness and strength unchanged at 60 °C, bonds tested to 90 °C
{{< /text >}}
{{< visuals cols="2" fit="cover" >}}
{{< pimg src="cf-box.jpg" caption="Carbon fiber box, grounded with copper tape" >}}
{{< pimg src="pack.jpg" caption="All six modules installed" >}}
{{< pimg src="flame-test.jpg" caption="UL94-V0 flame test" >}}
{{< pimg src="tensile-60c.jpg" caption="Tensile test at 60 °C" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Predicting endurance, lap by lap" >}}
{{< text >}}
Cell tests (open-circuit voltage and internal resistance vs. state of charge) fed the lap sim that chose 144s3p and a race strategy worth **278 endurance + efficiency points**, 2nd against 2025 Michigan results.

The spreadsheet turns each lap's power and regen limits into projected energy, cell temperature and inverter temperature. On the car, actual energy use tracked the projection and finished about **4% under** it.

{{< todo >}}Confirm the 4% (read off the chart) and add where the "actual" data came from (endurance run, competition?).{{< /todo >}}
{{< /text >}}
{{< visuals cols="1" >}}
{{< pimg src="endurance-sheet.png" caption="Predictive endurance spreadsheet" >}}
{{< pimg src="energy-projected-vs-actual.png" caption="Projected vs. actual energy used, by lap" >}}
{{< /visuals >}}
{{< /slide >}}
