---
layout: default
title: Proposal Rev.1 - Installation of PPSensor and Target into carburettor
tip: assembly of series 8 components into carburettor, rev 1
date:   2026-12-28 01:30:00 -0700
binder:
  tome:  project  # a single word common to all levels in the work 
  level: blog # identifies presentation level of this file.
  topics: [ ] # applies to book level
  themes: [ sensorKeyCarb.8 ] # applies to chapter level
  blog: project/su.piston.position/sensorKeyCarb/series-8-sensorKeyCarb
showimages: false
---
<div style="page-break-after: always"></div>

{% include mathjax.html %}

{% capture image-dir %}
  {{site.url}}/assets/mini/project/su.piston.position/sensorKeyCarb/series-8/sensorKeyCarb/
{% endcapture %}
{% comment %}
  {{site.url}}/assets/mini/project/su.piston.position/assyFixture/series-8/
  use thumbs for actual printing...  saves a lot of paper!
  {{site.url}}/assets/mini/project/su.piston.position/assyFixture/series-8/thumbs.tmp/
{% endcomment %}

Show Image {{ page.showimages }}
{% if page.showimages %}
This content appears when the value matches.
![]({{image-dir}}flange_for_carrier-comp.png)
{% endif %}

Last update {{ page.date | date: "%d %b %Y" }}.

<br>
# Work on this procedure suspended due to realization that series-8 sensor is not drop-in compatible with the HIF44 vent tube.

<br>
Series 8 Carburettor Installation Revision 1:

Instructions for installing series 8 components in carburettor.

Rev. 1. garnered from notebook c.a. 30oct2026 while installing SN3 et.al.

The series-7 and series-8 components and this procedure apply both to
HIF6 and HIF44 carburettors.  Differences encountered may be noted.
Note that these carburettors,
and in particular the HIF6, have many different variations due to
their adaptation to different engines and smog requirements, etc.
The key difference, no pun intended, is that the HIF6 uses British
Standard Fine (BSF and BSW) threads while the HIF44 uses metric threads.

The intent of this project, it that these alterations are more or less
reversible.  There may be some minor blemishing of the carburettor due to
replacing the guide key screw and preparing surfaces for adhesives.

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

1. Remove bell/piston/needle from carb body
   * Remove 3 screws from bell
   * Pull bell assy up and out of carb body
   * Stand bell assy in a (peanut butter) jar and put in safe place along
     with screws

   <br>
2. Remove all fuel from carb body
   ```
   Excess fuel is a mess and somewhat dangerous.  Get rid of it.
   ```
   * Tilt and shake carb body to drain fuel (into safe container)
   * Remove 4 screws in fuel housing cover
   * Remove fuel housing cover. Be careful not to damage gasket.
   * Complete draining of fuel from carb body; allow to dry out
   * Replace housing cover and secure with 4 screws.

   <br>
3. Remove original guide key 
   ```
   There are several varieties of screws holding the guide key in place.
   Some are split-shank, others are self-threading.
   The aluminum carburettor body is soft and requires care to avoid damaging
   screw threads when removing the guide key screw.
   ```
   * Prepare the guide key screw for removal as needed
     - If split-shank then use pliers to compress the split end
       forming a more normal screw profile
     - Use judgment
   * Remove the guide key screw
     - Identify and use the correct screwdriver for the operation
     - Use judgment
     - Both split-shank and self-threading screws may tend to
       remove body thread material as they are removed. Proceed carefully.
   * Remove the guide key and store it, along with it's screw, for future
     reassembly.
   * Clean guide key mounting area with acetone
     - Use pipe cleaner to clean threads in body
      
   <br>
4. Prepare carburettor surfaces for adhesives
   ```
   The cast surface of the flange, where the carrier will attach, is flat
   but not particularly smooth. There are often burrs, dings and dents that
   mar the surface. In this step a very small amount of material is removed
   from the carburettor body.  So, technically, it is not irreversible.
   If such modification is unacceptable then an alternate means must be
   found to attach the carrier.
   ```
{% include figure.html
           img-dir=image-dir
           img-file='flange_for_carrier-comp.png'
           alt='Flange surface for mounting Carrier'
           caption='Flange surface for mounting Carrier'
%}

{% include figure.html
           img-dir=image-dir
           img-file='clean_vent-comp.png'
           alt='Vent surface for routing PPSensor'
           caption='Vent surface for routing PPSensor'
%}

   * Deburr and level side flange
     - Use sanding block with P220 sandpaper
   * Clean fresh flange area with acetone
   * Clean face, throat and upper right hand breather hole of flange with
   * Clean threaded hole for key screw and vent area with acetone
   * Clean all above surfaces with isopropynol

   <br>
### Thread the PPSensor through the Vent

5. Go Fish
   * Cut 10" piece of #30 wire (wire wrap)

   <br>
6. Thread the fish wire
   * Lay sensor with contacts facing upwards
   * Thread fish wire through the holes
   <br>
![]({{image-dir}}fish_holes-comp.png)
   <br>

   <br>
7. Tie off the fish wire
   * Center the fish wire
   * Compress legs of sensor into neat bundle
   * Bend fish wire in half at center to maintain bundle
   * Twist ends of fish wire
   <br>
![]({{image-dir}}fish_bundle-comp.png)
   <br>

   <br>
8. Prepare to pull the ppsensor
   * Thread the fish wire through the top side of the vent hole; keep the contacts facing upwards
   <br>
![]({{image-dir}}fish_vent-comp.png)
   <br>

   <br>
9. Pull the ppsensor
   * Pull the connector end of the ppsensor through the vent tube
     - Note that _3p_sensor_8.4_ is facing upwards
   <br>
![]({{image-dir}}fish_final-comp.png)
   <br>

   <br>
### Install the PPSensor Guide Key

```
A different screw is required for the HIF6 and the HIF44.

Ideally the HIF6 is fitted with a British Standard Whitworth BSW 1/8-40 screw.
Good luck finding one of those.
The substitute shown here is
    316 Stainless Steel Hex-Drive Flat Head Screw
    82 Degree Countersink Angle, 4-40 Thread Size, 3/8" Long
    McMaster Carr 90585A202
The 40tpi pitch matches the BSW and the diameter is only slighty undersized.

The HIF44 is fitted with an M3x0.5 metric screw.
Brulen supplies this as Screw-Guide Key SM103081.  The actual screw provided
is a "Tri Taptite CSK Screw" M3X8MM.  
These screws are wonderful, and they are self-tapping.  This is ideal for
a standard carburettor where the guide key is seldom removed.  
However the quest here is to be non-destructive.
So the chosen substitue is
    316 Stainless Steel Hex-Drive Flat Head Screw
    90 Degree Countersink, M3 x 0.5 mm Thread Size, 8 mm Long
    McMaster Carr 93395A201

In either event the screw is secured in place with a low strength
threadlocker compound such as Permatex Purple 24024.

```

1. Install the key
   * Apply a small amount of threadlocker in the throat side of the 
     guide key screw hole.  The idea is to lock only the tip end of the screw.
   * Position the key in place
   * Insert the screw and tighten barely snug to the key
   * Adjust the orientation of the key such that it is square to the carb
   * Complete gently tightening the screw. (ft-lbs unknown) Don't over tighten.
   <br>
   <br>
   Here is the key end of the ppsensor in an HIF6 installation
   <br>
![]({{image-dir}}key_with_fish-comp.png)
   <br>
   <br>
   Piston-side view of key and sensor cells
   <br>
![]({{image-dir}}key_cells-comp.png)
   <br>
   <br>
2. Secure the PPSensor to the top of the key screw
   ```
   The images shown here are from the prototype of the assembly process.
   Then was used kapton double-sided tape as the adhesive, which works
   beautifully for assembly!
   However experiments revealed that the kapton tape adhesive readily dissolves
   in gasoline and so is not appropriate for installation in a vehicle.
   The instructions that follow are a proposal for an alternative adhesive.
   ```

   <br>
   The [Clamp Block]({{ site.url | append: "/mini/project/su.piston.position/sensorKeyCarb/series-8-sensorKeyCarb/clampBlock/clampBlock.8.1.html" }}) 
   is used in this step to hold the PPSensor in place where the
   adhesive bonds to the carburettor body.

   * Apply a drop of adhesive to the top of the guide key screw
     and the facing area of the ppsensor flex material
     (opposite "SN3" in the image).
   * Allow to air dry for 30 min per label instructions
   * Fold the ppsensor flex over the heel of the key
   * Clamp in place for 24 hours
   <br>
   <br>
These images show the PPSensor being held in position using kapton tape:
![]({{image-dir}}key_folded-comp.png)
![]({{image-dir}}key_vent-comp.png)

### Remove Fish Tabs from PPSensor
1. Use 3M tape to join flex frame and ppsensor for ease of handling.
   * To form a work surface on the face of the carburettor,
   stack a small block and flex frame. Then secure with a clamp.
   * Fold the (floppy) connector/tab end of the ppsensor over to the flex
     frame surface to get an idea of where it lands there.
   * Place strip of wide removable double stick tape on the flex frame
     fully across the area where the contacts land.
   * Fold the connector/tab over and press into contact with the tape
   * Carefully reposition each leg and tab on the tape such that 
     all of the pieces line up and lay flat.
   * Cut a $\approx$ 2" piece of 3M tape and fold over at end to form
     an end that can be handled without sticking to fingers
   * Lay the long edge of this piece of tape along the silkscreen line
     immediately adjacent to the 4 hole row of connector holes. The other
     edge of this piece will fall along the tapered area of the ppsensor.
   <br>
   <br>
![]({{image-dir}}tabs_clamp-comp.png)
   <br>
   <br>
2. Remove the fish tabs from the ppsensor
   * Ensure that the block is well positioned below the tab end of the ppsensor
   * Lay a metal straight edge, such as a 6" ruler, along the long silkscreen
   line adjacent to the 3 hole row of connector holes at the very end of the
   ppsensor. Ideally position such that the straight edge covers the silkscreen
   line
   * Using a razor blade, cut all 4 tabs away from the ppsensor
   * Reposition the straight edge along the remaining short corner
     silkscreen line that is just beyond the single connector hole
   * Using razor blade, cut the little triangle away from the ppsensor.
   <br>
![]({{image-dir}}tabs_cut-comp.png)
   <br>
   <br>
3. Separate the ppsensor from the flex frame work surface.
  * For the steps that follow, leave the 3M tape in place holding the legs
  of the ppsensor in tight alignment
  * Gently peel the ppsensor away from the removable double stick tape

  <br>
### Join the PPSensor to the Carrier

  <br>
### Affix Carrier/PPSensor to Carburettor Body
   
   * don't forget adhesive ot center of lanyard
{% include figure.html
           img-dir=image-dir
           img-file='carrier_sensor_on_flange-comp.png'
           alt='Carrier mounted on Carburettor Flange'
           caption='Carrier mounted on Carburettor Flange'
%}


### Reassemble Carburettor

### Target preparation

### Monitor preparation

### Target alignment

### Install the Target

### Verify Basic System Operation



