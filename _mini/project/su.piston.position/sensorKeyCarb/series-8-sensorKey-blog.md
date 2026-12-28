---
layout: default
title: Assembly for series 8 sensor and guide key
tip: instructions for assembling series 8 sensor and guide key
date:   2026-12-15 01:00:00 -0700
binder:
  tome:  project  # a single word common to all levels in the work 
# level: chapter # identifies presentation level of this file.
  level: page # identifies presentation level of this file.
  topics: [ ] # applies to book level
  themes: [ sensorKey.8 ] # applies to chapter level
---

{% capture image-dir %}
 {{site.url}}/assets/mini/project/su.piston.position/sensorKeyCarb/series-8/sensorKey/
{% endcapture %}
{% capture key-image-dir %}
  {{site.url}}/assets/mini/project/su.piston.position/guideKey/series-8/
{% endcapture %}
{% capture assyfix-image-dir %}
  {{site.url}}/assets/mini/project/su.piston.position/assyFixture/series-8/
{% endcapture %}

## Series 8 Assembly sensor and key

The assembly fixture provides for the bonding of the sensor to the guide key.

<ol>
  {%- include binder_tome_blog_list.html sitecoll=site.mini tome="project" blog="project/su.piston.position/sensorKeyCarb/series-8-sensorKey" gab=false order='reverse' -%}
</ol>

<br>

{% include figure.html
           img-dir=assyfix-image-dir
           img-file='assyFixture.8-comp.png'
           alt='series 8 assembly fixture'
           caption='Series 8 Assembly Fixture'
%}
Here the assembly fixture is shown in its mounted configuration. In practice
the yellow and pink (wooden) mounting blocks are not used.

A series 8 sensor and guide key are bonded with adhesive to form a single unit
for installation in the HIF6/HIF44 carburettor body:

{% include figure.html
           img-dir=key-image-dir
           img-file='KeyAnchorHeel-comp.png'
           alt='series 8 sensor bonded to guide key'
           caption='Series 8 Sensor Bonded to Guide Key'
%}
The sensor's extended lanyard section is not shown in the image above.

The assembly fixture in action:

{% include figure.html
           img-dir=assyfix-image-dir
           img-file='assyAction-comp.png'
           alt='series 8 assembly fixture in use'
           caption='Series 8 Assembly Fixture Close Up'
%}

<br>

## Here is a breakdown of the components:

1. Sensor

   The sensor assembly is a flexible PCB with the transducer cells at one end 
   and a connector at the other. For assembly, the sensor is removed from the flex
   sheet. The sensor lays on top of the pedestal and 
   the anvil and is located by a pin that extends up from the base, through the anvil.

   The peculiar shape of the sensor at the connector end arises from the need to 
   route the wide end through the vent hole of the carburettor body.

   ![]({{assyfix-image-dir}}Sensor/Sensor-comp.png)

2. Key

   The guide key is machined from 5/16" square brass.
   It sits on top of the sensor in the fixture.

   ![]({{key-image-dir}}guideKey-8-comp.png)


<br>

---
<br>

{% comment %}
#### Some interesting links:

[Sherline 5400](https://www.sherline.com/product/54005410-deluxe-mill/#instructions) 12" Deluxe Mill

[]()

{% endcomment %}

