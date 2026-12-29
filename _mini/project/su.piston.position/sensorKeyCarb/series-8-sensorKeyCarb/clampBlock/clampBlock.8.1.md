---
layout: default
title: Clamp Block for bonding PPSensor Key End to Carburettor
tip: Clamp Block for bonding PPSensor Key End to Carburettor
date:   2026-12-28 01:00:00 -0700
binder:
  tome:  project  # a single word common to all levels in the work 
  level: blog # identifies presentation level of this file.
  topics: [ ] # applies to book level
  themes: [ sensorKeyCarb.8 ] # applies to chapter level
  blog: project/su.piston.position/sensorKeyCarb/series-8-sensorKeyCarb
---
<div style="page-break-after: always"></div>

{% include mathjax.html %}

{% capture image-dir %}
  {{site.url}}/assets/mini/project/su.piston.position/sensorKeyCarb/series-8/sensorKeyCarb/clampBlock/
{% endcapture %}
{% comment %}
  {{site.url}}/assets/mini/project/su.piston.position/assyFixture/series-8/
  use thumbs for actual printing...  saves a lot of paper!
  {{site.url}}/assets/mini/project/su.piston.position/assyFixture/series-8/thumbs.tmp/
{% endcomment %}

Last update {{ page.date | date: "%d %b %Y" }}.

Adhesive Clamp Block Details:

Rev. 1. 

A clamping block is required to bond the PPSensor to the top of
the guide key screw and also to bond the PPSensor in the vent
area of the carburettor body.

Measurements of the mounting holes were most easily made by
approaching the carburettor from the intake throat. However
the 3" by 6" material available for the block did not readily
fit that orientation.  It was necessary to rotate the coordinates
of the holes as well as those of the key and vent so as to fit
on the material.

A series of gnu octave scripts were used to determine the desired
coordinates.  Kicad was then used to sketch the desired block.

Here is the gnu octave script [blockRotateIterate_3.m ]({{ site.url | append: "/mini/project/su.piston.position/sensorKeyCarb/series-8-sensorKeyCarb/clampBlock/blockRotateIterate_3.m" }})

{% include figure.html
           img-dir=image-dir
           img-file='rotation_1-comp.png'
           alt='initial and rotated coordinates'
           caption='Initial and rotated coordinates of HIF6 body'
%}

{% include figure.html
           img-dir=image-dir
           img-file='block_1-comp.png'
           alt='rotated coordinates repositioned on block'
           caption='Rotated coordinates repositioned on block'
%}

Output of script:
``` bash
$ octave -q  blockRotateIterate_3.m
```

```
28dec2026
Various point positions on guideBlock as computed by blockRotateIterate_3.m

center in
   2.0000   1.5000
rotated_mounts in
   1.9408   3.1988
   3.6340   1.0315
   0.3656   1.0315
rotated_key in
   2.8687   2.1787
rotated_vent in
   2.2286   2.5759

 offset0 mm
    9.2864   26.1998
 offsetE in
   0.4375   0.4163
 shifted_center in
   2.0719   0.8848
 shifted_mounts in
   2.0127   2.5837
   3.7059   0.4163
   0.4375   0.4163
 shifted_key in
   2.9406   1.5635
 shifted_vent in
   2.3005   1.9607
```

<br>
With the above coordinates a KiCad model could be produced:

{% include figure.html
           img-dir=image-dir
           img-file='clampBlock-comp.png'
           alt='clamp block for ppsensor'
           caption='Clamp Block for PPSensor'
%}

{% include figure.html
           img-dir=image-dir
           img-file='adhesiveClampBlockOnBody.2-comp.png'
           alt='clamp block positioned on carburettor'
           caption='Clamp Block for PPSensor Positioned on Carburettor'
%}

## Verification

Measurements, in inches, of distance between mounting holes of three
carburettor bodies compared with model:

| __BODY__ | __Left-Right__ | __Left-Back__ | __Back-Right__ |
| -------- |:--------------:|:-------------:| ------------:|
clampBlock.3 model | 2.643 | 2.7151 | 3.2684 
HIF6-body | 2.72 | 2.68 | 3.23
HIF6-proto | 2.73 | 2.68 | 3.23
HIF44 | 2.73 | 2.68 | 3.23

It is seen that the three physical bodies are all the same dimensions.
The model has some (minor) errors which can be corrected in a future 
iteration.

One clampBlock will be sufficient for both HIF6 and HIF44 bodies.

Also, it was noted that the screws securing the bell to the body are
also interchangable between HIF6 and HIF44.  This is a surprising
result leading to wonder just what is the specification for these screws?

__What was unexpected, at this point, is that it is now seen that the
vent tube used for routing the PPSensor-8 from key to carrier, is closed
on the HIF44 and cannot be used without modifying the carburettor.  This
is unacceptable and makes PPSensor series-8 obsolete.  And with that, 
this Clamp Block is also obsolete.__



{% comment %}
### Tools

| __TOOL__ | __FIXTURE__ | __DESCRIPTION__ |
| ----------- |:----------:| ----------:|
oven | bench | gravity oven and thermometer capable of sustaining 130$^{\circ}$C
plate | bench, oven | metal plate(s) for ferrying components in and out of oven
epoxy | | MG Chemicals 9310, 100$^{\circ}$C, 30min; 120$^{\circ}$C, 10min
iron | | soldering iron
rzrb | |  razor blade
uscope | | stereo microscope and stage
marker | | fine permanent marking pen
cal8 | | calibration fixture and monitor board for series 8 with o'scope
assyFix | PanVise | [assembly fixture]({{ site.url | append: "/mini/project/su.piston.position/assyFixture/series-8-assyFix-blog.html" }}) for sensor and key

## Procedure:

### Carburettor preparation
{% endcomment %}
