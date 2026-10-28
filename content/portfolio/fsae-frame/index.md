---
# Overview slide (built from these fields). `weight` sets the project's order and number.
title: "Welding, Testing, and Redesigning a Formula SAE Space Frame"
short: "FSAE Space Frame"
weight: 1
draft: true
context: "MIT Motorsports · Formula SAE"
blurb: "Welded the MY24 steel space frame, correlated a 1D FEA model to torsion tests, and led the MY25 frame design."
outcome: >-
  I TIG-welded MIT Motorsports' MY24 steel space frame as one of the team's two welders, then led the design of the
  MY25 frame, using a 1D FEA model I correlated to physical torsion tests to compare frame concepts quickly.
hero: images/welding-thumbnail.jpg
heroCaption: "Welding the MY24 frame during MIT's Independent Activities Period (IAP)."
role: "Frame welder (MY24), frame lead (MY25)"
team: "To do"
timeline: "Fall 2023 – to do"
skills: ["TIG welding", "Jigging", "1D beam FEA", "Torsion testing", "Model–test correlation"]
contributions:
  - "Learned TIG welding from scratch, then welded the MY24 frame with one other welder in an eight-day build"
  - "Modeled MY24 in 1D FEA and correlated it to torsion tests in three configurations"
  - "Led the MY25 frame design, using the correlated model for rapid iteration"
---

{{< slide title="Building MY24: from first welds to a rolling frame" >}}
{{< text >}}
I started TIG welding in the fall, progressing from straight beads to butt and lap joints.

By IAP I was one of the team's two frame welders. About four teammates jigged each tube to precise angles and distances, and in eight days we welded every tube in the frame.

{{< todo >}}This project was drafted from your blog posts: check every claim and rewrite in your own voice.{{< /todo >}}
{{< /text >}}
{{< visuals cols="2" fit="cover" >}}
{{< pimg src="content_pics/welding-progression/1weld.jpg" caption="Early practice weld, fall 2023" >}}
{{< pimg src="content_pics/welding-progression/6weld.jpg" caption="After a semester of practice" >}}
{{< pimg src="content_pics/frame-welding/main-hoop-jig.jpg" caption="Main hoop and rear basket jig" >}}
{{< pimg src="content_pics/frame-welding/rolling.jpg" caption="The powder-coated frame at Rolling, with the team" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="A frame model correlated to torsion tests" >}}
{{< text >}}
We measured MY24's torsional stiffness in three configurations: rules minimum, with diagonal braces, and with braces plus the battery. I modeled the same cases with 1D beam elements, representing the battery as its aluminum structural plates.

- Braces and battery raised stiffness from **900 to 2,000 Nm/deg**
- Measured stiffness was **68–83%** of the FEA prediction, since the 1D model ignores tube bending
- The model ranked all three configurations correctly: a fast way to compare frame concepts

{{< todo >}}Fix the chart: the blue "Torsionator" points are labeled with the FEA values.{{< /todo >}}
{{< /text >}}
{{< visuals >}}
{{< pimg src="content_pics/frame-FEA/MY24-Torsion.png" caption="Measured vs. FEA torsional stiffness for the three MY24 configurations, with the 1D model and load case" >}}
{{< /visuals >}}
{{< /slide >}}

{{< slide title="Designing MY25" >}}
{{< text >}}
{{< todo >}}MY25 objectives (stiffness and mass targets, rule changes, battery packaging), the key design decisions and how the model informed them, and how MY25 performed: measured vs. predicted stiffness, mass, competition results, and what you would do differently.{{< /todo >}}
{{< /text >}}
{{< visuals >}}
{{< pimg src="content_pics/frame-FEA/MY25-frame.png" caption="MY25 frame design in progress, fall 2024" >}}
{{< /visuals >}}
{{< /slide >}}
