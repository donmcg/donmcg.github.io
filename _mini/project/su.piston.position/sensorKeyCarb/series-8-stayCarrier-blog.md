---
layout: default
title: Assembly for series 8 stay and carrier PCB
tip: instructions for assembling series 8 stay and carrier PCB
date:   2026-12-15 01:00:00 -0700
binder:
  tome:  project  # a single word common to all levels in the work 
# level: chapter # identifies presentation level of this file.
  level: page # identifies presentation level of this file.
  topics: [ ] # applies to book level
  themes: [ stayCarrier.8 ] # applies to chapter level
---

{% capture image-dir %}
  {{site.url}}/assets/mini/project/su.piston.position/sensorKeyCarb/series-8/stayCarrier/
{% endcapture %}
{% capture key-image-dir %}
  {{site.url}}/assets/mini/project/su.piston.position/guideKey/series-8/
{% endcapture %}

## Series 8 Assembly of Stay and Carrier PCB

The Stay and Carrier PCBs are bonded together with epoxy.
Captive threaded inserts are added.
The connector and sensor are soldered in place. The assembly is bonded to the
flange of the carburettor with epoxy.

<ol>
  {%- include binder_tome_blog_list.html sitecoll=site.mini tome="project" blog="project/su.piston.position/sensorKeyCarb/series-8-stayCarrier" gab=false order='reverse' -%}
</ol>

<br>

{% include figure.html
           img-dir=image-dir
           img-file='assy_pcb8.4_1-comp.png'
           alt='series 8 stay and carrier assembly, top view'
           caption='Series 8 Stay and Carrier Assembly, top view. Sensor not shown.'
%}

{% include figure.html
           img-dir=image-dir
           img-file='assy_pcb8.4_2-comp.png'
           alt='series 8 stay and carrier assembly, bottom view'
           caption='Series 8 Stay and Carrier Assembly, bottom view. Sensor not shown.'
%}

{% include figure.html
           img-dir=image-dir
           img-file='assy_carrier_carb_8.4-comp.png'
           alt='series 8 stay/carrier assembly mounted on carburettor'
           caption='Series 8 stay/carrier assembly mounted on HIF6 carburettor'
%}

<br>

## Here is a breakdown of the components:

1. Carrier

   The carrier provides a mount for the stay board.  The carrier is bonded
   to the stay on one side.  On the other it is bonded to the body of the carburettor.

{% include figure.html
           img-dir=image-dir
           img-file='carrier_8.4_step-comp.png'
           alt='Carrier PCB'
           caption='Carrier PCB'
%}

2. Stay

   The stay provides the electrical interconnect for the sensor.  The sensor is soldered
   directly to pads on the stay which communicate with the pins of the connector.

{% include figure.html
           img-dir=image-dir
           img-file='stay_8.4_step-comp.png'
           alt='Stay PCB'
           caption='Stay PCB'
%}


{% comment %}
{% include figure.html
           img-dir=image-dir
           img-file='assy_stay_connector_8.4-comp.png'
           alt='Stay with connector'
           caption='Stay with connector'
%}
{% endcomment %}

{% include figure.html
           img-dir=image-dir
           img-file='assy_stay_connector_sensor_8.4-comp.png'
           alt='Stay with connector and sensor'
           caption='Stay with connector and sensor. Note sensor is not trimmed in this image.'
%}


3. Clamp

   The clamp is intended to relieve stress from the solder joint between the stay
   and sensor.

{% include figure.html
           img-dir=image-dir
           img-file='clamp_8.4_step-comp.png'
           alt='Clamp PCB'
           caption='Clamp PCB'
%}


<br>

{% comment %}
#### Some interesting links:

[Sherline 5400](https://www.sherline.com/product/54005410-deluxe-mill/#instructions) 12" Deluxe Mill

[]()

{% endcomment %}

