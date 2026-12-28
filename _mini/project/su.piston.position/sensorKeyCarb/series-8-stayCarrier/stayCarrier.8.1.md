---
layout: default
title: Proposal Rev.1 - Stay and Carrier PCB Assembly
tip: assembly of stay and carrier, rev 1
date:   2026-12-15 01:00:00 -0700
binder:
  tome:  project  # a single word common to all levels in the work 
  level: blog # identifies presentation level of this file.
  topics: [ ] # applies to book level
  themes: [ stayCarrier.8 ] # applies to chapter level
  blog: project/su.piston.position/sensorKeyCarb/series-8-stayCarrier
---
<div style="page-break-after: always"></div>

{% include mathjax.html %}

{% capture image-dir %}
  {{site.url}}/assets/mini/project/su.piston.position/sensorKeyCarb/series-8/stayCarrier/
{% endcapture %}
{% comment %}
  {{site.url}}/assets/mini/project/su.piston.position/sensorKeyCarb/series-8/stayCarrier/
  use thumbs for actual printing...  saves a lot of paper!
  {{site.url}}/assets/mini/project/su.piston.position/sensorKeyCarb/series-8/stayCarrier/thumbs.tmp
{% endcomment %}

Last update {{ page.date | date: "%d %b %Y" }}.

Series 8 Stay and Carrier PCB assembly, Revision 1:

Instructions for assembling stay and carrier.

This Rev.1. instruction is based on the 19sep2026 notebook entry which states
in its entirety:
```
- Assembled STAY/EPOXY/CARRIER
      oven -> looks good
```

{% comment %}
Proposal 8.1 based on
    [Rev.7 Guide Key 8 Machining Proposal]({{ site.url | append: "/mini/project/su.piston.position/guideKey/series-7-guidekey/newKeyMachining.7.7.html" }})
{% endcomment %}

### Tools

| __TOOL__ | __FIXTURE__ | __DESCRIPTION__ |
| ----------- |:----------:| ----------:|
oven | bench | gravity oven and thermometer capable of sustaining 130$^{\circ}$C
plate | bench, oven | metal plate(s) for ferrying components in and out of oven
epoxy | | MG Chemicals 9310, 100$^{\circ}$C, 30min; 120$^{\circ}$C, 10min
bclip | | binder clip, small size
9/64sd | drill press | 9/64" short drill bit
stud | | flat end stud punch 
2hammer | | 2oz hammer
iron | | soldering iron

## Procedure:

1. 9/64sd: Enlarge holes for threaded inserts in the Stay board
   ```
   The dimension for these holes is too small for the inserts
   to fit.  The spec for these holes perhaps apply to a soft
   plastic rather than the stiff FR4 of the stay board.
   The inserts 'want' a 150mil diameter hole. 
   ```

    * Clamp stay board at drill press
    * Drill through both holes to enlarge them

    <br>
2. stud / 2hammer: Install threaded inserts

    * Orient stay board with "STAY 8.4" silkscreen facing down.  
    * Position stay board hole over 3/16" backplate hole
    * Position threaded insert in hole
    * Drive insert home using stud/hammer
 
    <br>
3. oven: Preheat oven

    * Set oven to 110$^{\circ}$C
    * Allow to preheat for 30 minutes
    ```
    The oven temperature is a few degrees higher than the schedule
    because it's regulation isn't that great.
    ```

    <br>
4. epoxy: Apply epoxy to carrier board

    * Verify oven temperature is stabilized
    * Take careful note of the long silkscreen edge guide line,
     just above "Carrier 8.4", and avoid adding epoxy that could
     spread across the line.
    * Epoxy is applied, sparingly, to the carrier board side with the
    "Carrier 8.4" silkscreen.  

    <br>
5. clip/plate: mate carrier and stay boards

   Here is the proper alignment of silkscreen marks on the two boards:
   ![]({{image-dir}}assy_carrier_stay_align_8.4-comp.png)

    * Align stay board with silkscreen marks on carrier
    * Clamp together with clip
    * Verify and adjust alignment once clip is in place
    * Place on plate

    <br>
6. plate/oven: cure the epoxy

    * Place plate with clipped pcb's into oven
    * Set timer for 30min
    * Remove from oven after timer expires
    * Allow to cool

    <br>
7. iron: solder the connector

    * Install connector in holes of stay board. Note orientation.
    * Solder each of the seven pins

    <br>
8. Final assembly of clamp 

   These steps are delayed until later in the process

    * Epoxy stay/carrier to carburettor
    * Solder sensor to stay
    * Assemble clamp

<br>

---

### Notes:

{% comment %}
[markdown cheatsheet](https://github.com/adam-p/markdown-here/wiki/Markdown-Cheatsheet)

[markdown syntax](https://learn-markdown.github.io/assets/markdown-cheatsheet.pdf)
{% endcomment %}

