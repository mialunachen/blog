---
title: "Welding, Testing, and Redesigning a Formula SAE Space Frame"
weight: 1
draft: true
context: "MIT Motorsports · Formula SAE"
blurb: "Welded the MY24 steel space frame, correlated a 1D FEA model to torsion tests, and led the MY25 frame design."
outcome: >-
  I TIG-welded MIT Motorsports' MY24 steel space frame as one of the team's two welders, then led the design of the
  MY25 frame. To compare frame concepts quickly, I built a 1D FEA model of MY24 and correlated it to physical torsion
  tests: braces and a structural battery more than doubled stiffness, from 900 to 2,000 Nm/deg, and the model ranked
  every configuration correctly.
hero: images/welding-thumbnail.jpg
heroCaption: "Welding the MY24 frame during MIT's Independent Activities Period (IAP)."
role: "Frame welder (MY24), frame lead (MY25)"
team: "To do"
timeline: "Fall 2023 – to do"
tools: ["To do: CAD / FEA software"]
skills: ["TIG welding", "Jig & fixture design", "1D beam FEA", "Torsion testing", "Model–test correlation", "Design for manufacturing"]
contributions:
  - "Learned TIG welding from scratch, then welded the MY24 frame with one other welder in an eight-day IAP build"
  - "Modeled MY24 in 1D FEA and correlated it to torsion tests in three configurations"
  - "Led the MY25 frame design, using the correlated model for rapid design iteration"
---

{{< todo >}}This page was drafted from your blog posts. Check every claim, rewrite in your own voice, and fill in the items marked "To do". Fix the chart labels in the torsion figure first: the blue "Torsionator" points are labeled with the FEA values.{{< /todo >}}

## Why it matters

The frame is the backbone of the car. Every subsystem mounts to it, and its torsional stiffness sets how predictably the suspension can be tuned. A useful frame model lets the team trade stiffness against weight and manufacturability before cutting any tube.

{{< todo >}}MY25 objectives and constraints: stiffness and mass targets, rule changes, battery packaging, budget, timeline.{{< /todo >}}

## Building MY24

I started TIG welding in the fall, progressing from straight beads to butt and lap joints. By IAP I was one of the team's two frame welders, working with about four teammates who jigged each tube to precise angles and distances before we welded it.

{{< prow >}}
{{< pimg src="content_pics/welding-progression/1weld.jpg" caption="Early practice weld, fall 2023." >}}
{{< pimg src="content_pics/welding-progression/6weld.jpg" caption="After a semester of practice." >}}
{{< /prow >}}

{{< prow >}}
{{< pimg src="content_pics/frame-welding/front-hoop-jig.jpg" caption="Front hoop jig." >}}
{{< pimg src="content_pics/frame-welding/main-hoop-jig.jpg" caption="Main hoop and rear basket jig." >}}
{{< pimg src="content_pics/frame-welding/tubes-done.jpg" caption="Every tube welded after eight days." >}}
{{< /prow >}}

{{< pimg src="content_pics/frame-welding/rolling.jpg" caption="The powder-coated MY24 frame on wheels at Rolling, with the team." >}}

## Correlating a frame model to torsion tests

We measured MY24's torsional stiffness in three configurations: a rules-minimum frame, with added diagonal braces, and with braces plus the battery. I modeled the same three cases with 1D beam elements, representing the battery as its top and bottom aluminum structural plates rigidly mounted to the frame.

{{< pimg src="content_pics/frame-FEA/MY24-Torsion.png" caption="Measured vs. FEA torsional stiffness for the three MY24 configurations, with the 1D model and load case." >}}

Measured stiffness was 68–83% of the FEA prediction (about 78% on average), and the model ranked all three configurations in the right order. The 1D model is stiffer than reality because it neglects tube bending, which adds compliance. That makes it a fast, trustworthy way to compare frame concepts by relative stiffness.

## Designing MY25

{{< pimg src="content_pics/frame-FEA/MY25-frame.png" caption="MY25 frame design in progress, fall 2024." >}}

{{< todo >}}Key MY25 design decisions and how the model informed them (tube sizes, triangulation, battery mounting). Add 1–2 design-iteration images.{{< /todo >}}

## Results

{{< todo >}}How MY25 performed against its objectives: measured vs. predicted stiffness, mass, build time, competition results. What you would do differently next time.{{< /todo >}}
