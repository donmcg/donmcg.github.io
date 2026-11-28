---
layout: default
title: Proposal Rev.3 - Series 8 Guide Key Machining 
tip: machining brassKey.10, rev 3
date:   2026-11-27 01:00:00 -0700
binder:
  tome:  project  # a single word common to all levels in the work 
  level: blog # identifies presentation level of this file.
  topics: [ ] # applies to book level
  themes: [ guideKey.8 ] # applies to chapter level
  blog: project/su.piston.position/guideKey/series-8-guidekey
---

{% include mathjax.html %}

{% capture image-dir %}
  {{site.url}}/assets/mini/project/su.piston.position/guideKey/series-8/
{% endcapture %}
{% comment %}
  {{site.url}}/assets/mini/project/su.piston.position/guideKey/series-8/
  use thumbs for actual printing...  saves a lot of paper!
  {{site.url}}/assets/mini/project/su.piston.position/guideKey/series-8/thumbs.tmp/
{% endcomment %}

Last update {{ page.date | date: "%d %b %Y" }}.

Series 8 Brass Key Machining Proposal Revision 3:
* Proposal 8.3 based on
    [Rev.2 Guide Key 8 Machining Proposal]({{ site.url | append: "/mini/project/su.piston.position/guideKey/series-8-guidekey/brassKeyMachining.8.2.html" }})

* Produces physical guide key, suitable for series 8, in the form of brassKey.10.4
  - Updated based on notes taken when using the previous proposal 8.2
  - Step 4, setting key anchor width, updated for simplicity and greater accuracy.

* Use drawing brassKey.10.4
{% include figure.html
           img-dir=image-dir
           img-file='guideKey-8-comp.png'
           alt='series 8 brass key finished'
           caption='Series 8 Guide Key'
%}

<br>
* Primary changes from series 7 
  - 5/16" starting material
  - Tongue with fillet extends above upper surface of key
  - Sensor bonded to back side of tongue with adhesive

<br>
{% comment %}
<div style="page-break-after: always;"></div>
{% endcomment %}
### Tools

| __TOOL__ | __FIXTURE__ | __DESCRIPTION__ |
| ----------- |:----------:| ----------:|
caliper | Handheld | Micrometer Gauge
di | diBase | Dial Indicator Gauge
tram | Chuck | Dial Tram Gauge
4hblk | 4" x 10" Mill Tooling Plate | 4 hole block 1/4" x 1-1/2" x 4"
hd | 4" x 10" Mill Tooling Plate | hold-down  
hdRest | 4" x 10" Mill Tooling Plate | hold-down back rest (Stanley #61 ruler) 
vise | 4" x 10" Mill Tooling Plate | milling vise, Sherline 3551
ef | End Mill Holder | edge finder, Starrett 827A
3/8em | End Mill Holder | 3/8" end mill
1/4em | End Mill Holder | 1/4" end mill
1/8em | 1/8" collet | 1/8" end mill
1/8rem | 1/8" collet | 1/8" radius 0.01" end mill
050em | End Mill Holder | 0.05" end mill
7/64sd | chuck | 7/64" short drill
1/8sd | 1/8" collet | 1/8" short drill
1/8cd | 1/4" collet | 1/8" center drill
3/16hs | 3/16" collet | 3/16" hole starting bit
1/4cs | 1/4" collet | 1/4" countersink (1-flute 60$^{\circ}$)
5/16cs | 1/4" collet | 5/16" countersink (6-flute 60$^{\circ}$)

## Procedure:

```
In the following steps:

From X,Y,Z = 0,0,0 "Advance" moves into the workpiece
Advance also means a clockwise turn of handwheel.

The X,Y,Z = 0,0,0 position varies from step to step as the
procedure evolves.  Often the nominal zero position of an end-mill
places the X,Y,Z contact point for cutting to the left, behind,
and above the left end of the workpiece. The word 'cut' is 
used to emphasize that the 0 positon is set with respect to 
where the cutting edge of the tool touches the surface.

From a Z-down top view the tool rotates in a clockwise direction.

From a Z-down top view, for standard milling, an end-mill cutter
should follow a counter-clockwise path around the periphery of
the workpiece.  Climb milling follows a clockwise path.  As a
novice these instructions seek to avoid climb milling operations.

Hence an outside cut around the part would start on sideA, continue
around endB, and finish along sideC.
```

In the following steps:  
_`SC:`_ Standard Cut  
_`CC:`_ Climb Cut   
_`NCC:`_ No Climb Cut, No cut made despite climb direction motion

```
Definitions (standard orientation):
  * N rot or N rotations means N turns of knob or N * 50mil
    - typically one rotation is from the 0 mark to 0 mark
  * topZ is the upper surface of the workpiece: the standard orientation.
  * endB is the exposed end of the workpiece that faces to the operator's left.
  * sideA is the surface of the workpiece bar opposite the operator.
  * sideC is the surface of the workpiece bar closest to the operator.  
    (The sideC surface is against the mounting block.)
  * botZ is the bottom surface of the workpiece.
    (The botZ surface is initially against the table.)
  * tongueA is the side of the tongue offset from sideA
  * tongueB is the tip of the tongue offset from endB
  * tongueC is the side of the tongue offset from sideC
  * topT is the upper surface of the tongue
  * botT is the bottom surface of the tongue
  * topK is the upper surface of the key anchor
  * botK is the bottom surface of the key anchor
```

   <br>
1. tram / 4hblk: Mount and tram block as straight edge for workpiece 

   * Mount block along front edge of tooling plate, exposing two rows of holes.
   * Mount block in extreme right position to leave room for the dial indicator
     to the left of the workpiece.
   * Tram align block parallel to X axis.

   <br>
2. hd: Mount workpiece  

   * Workpiece: 5/16" Brass Square Bar 360-H02 Extruded, minimum 4.5" long.
   * Determine $\Delta_B$, the amount that topZ exceeds the ideal tickness
     * Measure actual workpiece thickness $T_B$: topZ to botZ (near endB) 
        - Expected to be greater than 312.5mil (5/16")
        - Measured $T_B$: <ins>...     ...</ins> mil
     * Compute $\Delta_B$: amount that $T_B$ exceeds 5/16"
        - Computed $\Delta_B$ = $T_B$ - 312.5 = <ins>...     ...</ins> mil
     * There may be variation in the stock dimensions.  One bar 
     measures 312.5 by 313.0 mil, another measures 310.0 by 310.0. 
     As a result the value of $\Delta_B$ may range between slightly positive
     for thick material and slightly negative for thin material.
     This set of procedures _assumes the point of view_ that $\Delta_B$ is slightly positive:
     on the order of a few mils. Material that is thin to begin with will
     be biased in the opposite direction.  If you have the choice then
     choose the orientation that sets $\Delta_B$ nearest to zero.

   * Position workpiece against block with 1" exposed left (operator pov)
   * Add hold-downs using >5/16" rear support block (do not use step-blocks) 
     - sideC is facing up.
     - topZ is facing away from operator.
     - endB (raw) is facing to left.

   ![]({{image-dir}}pocket1-comp.png)
   Workpiece on table. 
   Arrow always points toward topZ surface.
 
   <br>
3. 3/8em: Square off end of workpiece to establish endB

   Rigid 3/8em required to achieve suitable results.  
   This step leaves an $\approx$ 1/16" lip, at botZ, beyond the endB surface
   depending on the initial quality of the workpiece end.

   ``` 
   Examine the 3/8em cutting edges under the microscope.
   Any burrs or metal adhesions must be removed.
   ```

   * Retract Z and change tool.
   * Gross center X Y at exposed end of workpiece
   * Set Z=0 at sideC using ohmmeter
   * Retract Z to -15mil from 0
   * Gross adjust Y for cutter centered, X cut just beyond uncut endB
   * Advance Z to 50mil from -15mil
   * Set X=0 at uncut endB using ohmmeter
   * Retract X to -15mil from 0
   * Retract Gross adjust Y beyond topZ
   * Advance X to 250mil from -15mil (15mil & 5rot)
   * Set Y=0 at topZ using ohmmeter
   * Retract Y to -50mil from 0
   * Disconnect ohmmeter
   * Retract Z to -15mil from 50mil
   * Retract X to -15mil from 250mil (5rot & 15mil)
   * Advance Z to 260mil from -15mil (15mil & 5rot & 10mil)
   * Advance X to 0 from -15mil
   * Turn on mill
   * Repeat to goal of squared workpiece endB (total depth of cut depends on roughness of endB)
     - Advance X in 5mil steps for $\approx$10mil total depth of cut and visually smooth.
     - Full Sweep Y: advance to Y=700mil (12rot) (_SC_), retract to Y=-50mil (12rot) (_NCC_) 
   * Turn off mill

   ![]({{image-dir}}pocket2-comp.png)
   Squared endB with remaining lip

   <br>
4. 3/8em: Reduce to 1/4" width of anchor to establish sideA

   ```
   Note: This procedure yielded good results but may
   be overly cautious. Consider future simplification.
   ```
   * Retract Z
   * Remove workpiece and deburr edge at endB / sideC
     - it must be able to lay flat on table
   * Measure $\delta$, sideA to sideC near endB using caliper
     - It should be damn close to 5/16" = 312.5mil; expect undersize maybe 310mil
     - Measured $\delta$: <ins>...  &nbsp; &nbsp; &nbsp; &nbsp;    ...</ins> mil
     - Appearance: <ins>...  &nbsp; &nbsp; &nbsp; &nbsp;   ...</ins>
   * Advance Y fully to bring table close to operator and provide clearance for dial indicator.
   * Clean table and workpiece surfaces
   * Rotate and mount workpiece 180$^{\circ}$, endB lip is uppermost. 1" exposed.
     - use 1-1/2" studs for hold-downs
     - use hdRest for hold-down rear bar
     - sideA is facing up.
     - endB is facing to left.
     - botZ is facing away from operator.
     - end of hdRest bar for hold-downs shall be aligned with end of tram bar
     in order to clear tool when advancing Y to edge of table.
   * Measure $\eta$, height from table to sideA near endB using dial indicator
     - It should be damn close to $\delta$ as measured above. If not then there
       is probably a chip on the table somewhere.
     - Measured $\eta$: <ins>...  &nbsp; &nbsp; &nbsp; &nbsp;    ...</ins> mil
     - Appearance: <ins>...  &nbsp; &nbsp; &nbsp; &nbsp;   ...</ins>
   * Gross set X,Y,Z cut near endB
   * Gross center Y, tool overlaps both sides of workpiece (above surface of sideA)
   * Set Y=0
   * Adjust X to overlap endB by $\approx$50mil
   * Set Z=0 at sideA using ohmmeter
   * Retract Z to -15mil from 0
   * Retract X beyond endB
   * Advance Z to 50mil from -15mil
   * Set X=0 at endB using ohmmeter (edge of the lip)

   * Retract X to -15mil from 0 (9rot)
   * Disconnect ohmmeter
   * Retract Y to gross -50mil beyond botZ
   * Advance Z to 60mil from 50mil
   * Advance X to -5mil from -15mil
   * Turn on mill
   * Repeat to goal of X=55mil in order to remove lip:
     - Advance X in 10mil steps to goal of 55mil (stop early once lip is removed)
     - Full Sweep Y: (advance to Y=600mil, retract to Y=-50mil)  (14rot)

     | X | X | X | X | X | X |
     |---|---|---|---|---|---|
     |  5| 15| 25| 35| 45| 55|

   * Turn off mill
   * Retract X to -50mil from 55mil (10mil & 2rot)
   * Retract Z to -50mil from 60mil

   * Gross center Y, tool overlaps both sides of workpiece (above surface of sideA)
   * Set Y=0 (gross)
   * Advance Z to 100mil from -50mil (3rot)
   * Set X=0 using ohmmeter
   * Retract X to -50mil from 0
   * Disconnect ohmmeter
   * Retract Z to -50mil from 100mil (3rot)
   * Advance Z to 5mil from -50mil
   * Add cutting oil
   * Turn on mill
   * Establish a level surface for reference to table:
     - Full Sweep X: (advance to X=750mil, retract to X=-50mil) (16rot) 
   * Turn off mill
     - Appearance of fresh surface should be very smooth.  Else there is a problem with 3/8em. 
   * X is at -50mil; do not disturb
   * Z is at 5mil; do not disturb
   * $Z_{now}$ is 5mil

   <br>
   
   __This begins the penultimate sub-procedure__. Here the goal is to reduce the
   thickness of the workpiece to 260mil, which is 10mil shy of the final goal of 250mil.

   * Retract Y fully to make room for dial indicator. ($\approx$53rot)
     - Do not move X or Z.
   * Clean area then measure $\eta$, height from table to fresh cut using dial indicator
     - Measure $\eta$ at $\approx$ 1/8" intervals starting near endB

       |1/8|2/8|3/8|4/8|
       |---|---|---|---|
       | $\eta$ | $\eta$ | $\eta$ | $\eta$ |
       |   |   |   |   |

     - Appearance: <ins>...  &nbsp; &nbsp; &nbsp; &nbsp;   ...</ins>
     - Evaluate planarity; is it level across entire cut?
   * Compute new $Z_{goal}$ = $Z_{now}$ + $\eta$ - **260**mil
     - $Z_{goal}$: <ins>...  &nbsp; &nbsp; &nbsp; &nbsp;   ...</ins>
   * Remove dial indicator
   * Advance Y to -50mil from full extent ($\approx$54rot)
   * Retract Y to 0 (gross centered on workpiece) (_this is difficult to verify_)
   * X, Y, Z is now -50, 0, $Z_{now}$ mil

   * Incrementally lower Z, in 10mil increments, to goal of $Z_{goal}$ mil
     - Add cutting oil
     - Turn on mill
     - Full Sweep X: (advance to X=750mil, retract to X=-50mil) (16rot)

       | Z | Z | Z | Z |
       |---|---|---|---|
       |$Z_{now}$+10| ... |$Z_{goal}$-5|$Z_{goal}$|

     - Turn off mill
     - Brush tool cutting edge and surrounding area to clear debris
     - Visually inspect quality of fresh surface of sideA

   __This ends the penultimate sub-procedure__.

   <br>
   
   __This begins the ultimate sub-procedure__. Here the goal is to reduce the
   thickness of the workpiece to 250mil, which is final goal for key anchor width.

   * Retract Y, from 0, fully to make room for dial indicator. ($\approx$53rot)
     - Do not move X or Z.
   * Clean area then measure $\eta$, height from table to fresh cut using dial indicator
     - Measure $\eta$ at $\approx$ 1/8" intervals starting near endB

       |1/8|2/8|3/8|4/8|
       |---|---|---|---|
       | $\eta$ | $\eta$ | $\eta$ | $\eta$ |
       |   |   |   |   |
     - Evaluate planarity; is it level across entire cut?
     - The value of $\eta$ should be very close to 260mil.  Else something is wrong.
     - Appearance: <ins>...  &nbsp; &nbsp; &nbsp; &nbsp;   ...</ins>

   * Compute new $Z_{goal}$ = $Z_{now}$ + $\eta$ - **250**mil
     - $Z_{goal}$: <ins>...  &nbsp; &nbsp; &nbsp; &nbsp;   ...</ins>
   * Remove dial indicator
   * Advance Y to -50mil from full extent ($\approx$54rot)
   * Retract Y to 0 (gross centered on workpiece)
   * X, Y, Z is now -50, 0, $Z_{now}$ mil

   * Incrementally lower Z, in 5mil increments, to goal of $Z_{goal}$ mil
     - Add cutting oil
     - Turn on mill
     - Full Sweep X: (advance to X=750mil, retract to X=-50mil) (16rot)

       | Z | Z | Z | Z |
       |---|---|---|---|
       |$Z_{now}$+5| ... |$Z_{goal}$-2|$Z_{goal}$|

     - Turn off mill
     - Brush tool cutting edge and surrounding area to clear debris
     - Visually inspect quality of fresh surface of sideA
     - Extra credit: go back and verify thickness (sideA to table) as 250mil using dial indicator.

   __This ends the ultimate sub-procedure__.

   <br>

   At this point there is a crescent remaining on sideA at the far end of
   the previous cuts. There is no real reason to remove it.  And doing so 
   puts the freshly cut surface at risk.  So this next set of steps is 
   directed to deburr the crescent and not to interfere with the fresh cut.
   There will be a small vestage of the cresent remaining.

   * X, Y, Z is now -50, 0, $Z_{goal}$ mil
   * Retract Y to $\approx$ -50mil beyond botZ. ($\approx$9rot)
   * Retract Z by 15mil (well above fresh sideA)
     - Retract Z 50mil (1rot) to $Z_{goal}$ - 50mil
     - Advance Z 35mil to $Z_{goal}$ - 15mil
   * Advance X to 660mil from -50mil (just shy of crescent) (14rot & 10mil) 
   * Turn on mill 
     - Incrementally advance X, in 10mil increments to goal of 770mil (just beyond crescent)
     - Full Sweep Y: (advance to Y=600mil, retract to Y=-50mil) (14rot) 

       | X | X | X | X | X | X | X | X | X | X |
       |---|---|---|---|---|---|---|---|---|---|
       |670|680|690|700|710|720|730|740|750|760|

   * Turn off mill
   * Retract X to -50mil from 760mil (10mil & 16rot)
   * Retract Y,Z

     <br>
   * Remove workpiece from table
   * Measure $\delta$: sideA to sideC; should be 250mil +5 -0
     - Measure at $\approx$ 1/4" intervals starting near endB

       | 0 |1/4|2/4|
       |---|---|---|
       | $\delta$ | $\delta$ | $\delta$ |
       |   |   |   |
     - Measured $\delta$: <ins>... &nbsp; &nbsp; &nbsp; &nbsp;  ...</ins> mil
     - Appearance: <ins>...    ...</ins>

   * Deburr edge at crescent on sideA
   * Restore ink markings as needed
   <br>

   ![]({{image-dir}}pocket3-comp.png)
   SideA is facing upwards.

   <br>
5. ef: Locate hole for adhesive arch

   Much of the area around this hole will be cut away in subsequent steps.


   * Retract Z and change tool
   * Rotate workpiece 180$^{\circ}$
     - use 2" studs for hold-downs. (1-3/4" would be better)
     - hdRest stacked on 1" x 7-1/2" x 1/8" Al bar from kit
     - hole center is 95mil from endB so align hdRest end with end of tram bar
     - lay 1/8" x 1/2" spacer against tram (protect table from drill tip)
     - stack workpiece on spacer
     - expose 1" workpiece beyond tram bar
     - sideA is facing downwards.
     - sideC is facing upwards.
     - botZ is facing operator.
     - endB is facing to left.
   * Gross adjust Y for tool centered on sideC, X for tool beyond endB
   * Gross set Z=0 at sideC
   * Advance Z to 150mil from 0 (3rot)
   * Turn on mill
   * Jog X so as to advance X to indicate endB edge via ef
   * Set X=0
   * Retract X to -15mil from 0
   * Turn off mill
   * Advance Y beyond botZ
   * Advance X to 195mil from -15mil (15mil & 3rot & 45mil)
   * Turn on mill
   * Jog Y so as to retract Y to indicate botZ edge via ef
   * Set Y=0
     - Note: this sets the hole height wrt botZ
   * Advance Y to +15mil from 0
   * Turn off mill
   * Retract Z to -50mil from 150mil (4rot)
   * Retract Y to -210mil from +15mil (15mil & 4rot & 10mil)
   * X,Y are now centered on screw hole
   <br>
```
WATCH OUT!
Be careful to avoid hand hitting the Y knob in what follows.
```
6. 3/16hs: Cut guide divot for drill in topZ
    * Retract Z and change tool
    * Advance Z and locate Z=0 with ohmmeter
    * Retract Z to -15mil from 0
    * Disconnect ohmmeter
    * Add cutting oil
    * Turn on mill
    * Advance Z to 20mil cutting divot for drill
    * Retract Z to -15mil from 20mil
    * Turn off mill

    <br>
7. 7/64sd: Drill hole to form arch behind tongue  
    * Retract Z and change tool
    * Verify X,Y at (195,-210) (to remove backlash)
    * Advance Z and locate Z$\approx$0
    * Set Z=0
      - Use ohmmeter contact with divot as Z=0 
      - Drill bit point is inside divot, outer corner at sideC 
    * Retract Z to -15mil from 0
    * Disconnect ohmmeter
    * Add cutting oil
    * Double check that Y is at -210mil (tic at 40)
    * Turn on mill
    * Drill pocket by advancing Z to 250mil, 50mil at a time,
      - clear chips and add oil each thrust
      - be careful not to hit the Y knob with hand!

      | Z | Z | Z | Z | Z |
      |---|---|---|---|---|
      | 50|100|150|200|250|

    * Retract Z to -15mil from 250mil
    * Turn off mill

    ```
    Note: Since sideA was cantilevered here it was not in contact with
          the underlying spacer. So the 250mil deep arch hole may not
          break through. Instead it forms a dimple, which is OK.
    ```

   <br>
    ![]({{image-dir}}pocket4-comp.png)
    Hole for arch. SideA facing down, sideC facing up. Spacer not shown.

   <br>

8. 1/4em: Gross Cut tongueA (10mil oversize)  
   Gross cut of tongueA and tongueC yields gross tongue width 140 + 10 + 10 = 160mil

    * Retract Z and change tool.
    * Rotate workpiece 90$^{\circ}$ such that sideA is facing away from operator
      - 1-1/2" studs for hold-downs (1-5/8" ideal)
      - remove spacer
      - expose 1" workpiece beyond tram bar
      - sideA is facing away from operator.
      - sideC is facing operator.
      - topZ is facing up.
      - endB is facing to left.
    * Using ohmmeter establish Z=0 @topZ, X=0 @endB and Y=0 @sideA
      - Gross center X Y at exposed endB of workpiece
      - Set Z=0 at topZ using ohmmeter
      - Retract Z to -15mil from 0
      - Gross adjust X for cut beyond endB
      - Advance Z to 50mil from -15mil
      - Set X=0 cut at endB using ohmmeter
      - Retract X to -15mil from 0
      - Gross retract Y for cut beyond sideA
      - Advance X to 250mil from -15mil (15mil & 5rot)
      - Advance Y to set Y=0 cut at sideA using ohmmeter
      - Retract Y to -50mil from 0 (1rot)
      - Retract X to 150mil from 250mil (2rot)
      - Advance X to 170mil from 150mil (20mil)
    * X is at 170mil, Z at 50mil
    * Disconnect ohmmeter
    * Advance Z to 280mil from 50mil (4rot & 30mil)

    * Turn on mill
    * Advance Y to -5mil from -50mil (45mil)
      - this encroaches on dimple at $\approx$-15mil
    * Turn off mill

    * Advance Y to -20mil from -50mil (30mil)
    * Turn on mill
    * Repeat to goal of Y=-5mil:
      - Advance Y in 5mil steps to goal of -5mil
      - Full Sweep X: retract to X=120mil (20mil & 1rot) (_SC_), advance to X=170mil(_NCC_) (1rot & 20mil)
      - This encroaches on dimple at Y $\approx$-15mil

      | Y | Y | Y | Y |
      |---|---|---|---|
      |-20|-15|-10| -5|

    * Turn off mill

    * Turn on mill
    * Repeat to goal of Y=45mil:
      - Advance Y in 5mil steps to goal of 45mil
      - Full Sweep X: retract to X=-50mil (_SC_), advance to X=170mil(_NCC_) (4rot & 20mil)

      | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y |
      |---|---|---|---|---|---|---|---|---|---|---|
      | -5|  0|  5| 10| 15| 20| 25| 30| 35| 40| 45|

    * Turn off mill
    * Retract Y to -15mil from 45mil
    * Retract X to -15mil from 170mil (20mil & 3rot & 15mil)
    * Retract Z to -15mil from 280mil (30mil & 5rot & 15mil)

    <br>

9. 1/4em: Gross Cut tongueC (10mil oversize)  
   Gross cut of tongueA and tongueC yield gross tongue width 140 + 10 + 10 = 160mil

    * Advance Y to 550mil from -15mil (cut beyond sideC) (15mil & 11rot)
    * Advance X to 250mil from -15mil (15mil & 5rot)
    * Advance Z to 50mil from -15mil
    * Set Y=0 cut at sideC using ohmmeter (retraction bias)
    * Advance Y to +15mil from 0
    * Disconnect ohmmeter
    * Advance Z to 280mil from 50mil (4rot & 30mil)
    * Retract X to -50mil from 250mil (6rot)
    * Retract Y to +5mil from +15mil (remove backlash)
    * Advance X to 50mil from -50mil (2rot)
    * Turn on mill
    * Repeat to goal of Y=-45mil:
      - Retract Y in 5mil steps to goal of -45mil
      - Full Sweep X: advance to X=170mil (2rot & 20mil) (_SC_), retract to X=50mil(_NCC_) (20mil & 2rot)  

      | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y |
      |---|---|---|---|---|---|---|---|---|---|---|
      | +5|  0| -5|-10|-15|-20|-25|-30|-35|-40|-45|

    * Turn off mill
    * Retract X to -50mil from 50mil (2rot)
    * Advance Y to +15mil from -45mil (45mil & 15mil)
    * Retract Z to -15mil from 280mil (30mil & 5rot & 15mil)

    ![]({{image-dir}}pocket6-comp.png)
    Gross tongueA and tongueC. Note lip at endB and botZ corner.
    <br>
    * Measure: tongueA to tongueC (at tip) should be 160mil
      - Measured: <ins>...     ...</ins> mil
      - Appearance: <ins>...    ...</ins>

    <br>
10. 1/4em: Establish botT, the lower surface of the tongue

    * Rotate workpiece 180$^{\circ}$
      - use 1-1/2" studs for hold-downs
      - sideA is facing operator.
      - sideC is facing away from operator.
      - botZ is facing up.
      - endB is facing to left.
    * Gross center X,Y
    * Set Z=0 at botZ using ohmmeter
      - Note: this sets botT wrt botZ
    * Retract Z to -15mil
    * Adjust X to just beyond endB of workpiece
    * Advance Z to 50mil from -15mil 
    * Set X=0 cut at endB using ohmmeter
    * Retract X to -15mil from 0
    * Retract Y just beyond sideC
    * Advance X to 300mil from -15mil (15mil & 6rot) 
    * Set Y=0 @cut using ohmmeter
    * Retract Y to -50mil from 0
    * Disconnect ohmmeter
    * Retract Z to -15mil from 50mil (1rot & 15mil)
    * Retract X to 0 from 300mil (6rot)
    * Advance X to 60mil from 0 (1rot & 10mil)
    * Advance Z to 0 from -15mil
    * Turn on mill (this step is where botT is established)
      - Arch hole breakthrough at Z$\approx$70mil
      - Incrementally advance Z, in 10mil increments to goal of 80mil
      - Full Sweep Y: (advance to Y=500mil (11rot), retract to Y=-50mil) (11rot)  

      | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|
      |  0| 10| 20| 30| 40| 50|
      | 60| 70| 75| 80|

    * Turn off mill
    * Retract Z to -15mil from 80mil (30mil & 1rot & 15mil)
    * Y is at -50mil
    * Advance X to 175mil from 60mil (40mil & 1rot & 25mil)
    * Turn on mill (this step is to remove excess material)
      - Stop at 80$^-$mil, just short of botT
      - Arch hole fully exposed at Z$\approx$60mil
      - Incrementally advance Z, in 10mil increments to goal of 80$^-$mil
      - Full Sweep Y: (advance to Y=450mil, retract to Y=-50mil) (10rot)  

      | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|
      |  0| 10| 20| 30| 40| 50|
      | 60| 70| 75| 80$^-$|

    * Turn off mill
    * Retract Z to -15mil from 80mil (30mil & 1rot & 15mil)

    ![]({{image-dir}}pocket7-comp.png)
    Lower surface of tongue tip

    <br>
11. 1/8em: Establish cantilever at lower end of tongue

    * Retract Z and change tool
    * Gross center X,Y
    * Set Z=0 at botZ using ohmmeter
    * Retract Z to -15mil from 0
    * Adjust X to just beyond endB of workpiece
    * Advance Z to 150mil from -15mil (15mil & 3rot) 
    * Set X=0 cut at endB using ohmmeter
    * Retract X to -15mil from 0
    * Retract Y just beyond sideC
    * Set Y=0 cut (gross)
    * Retract Y to -50mil from 0
    * Retract Z to 50mil from 150mil (2rot)
    * Advance Z to 70mil from 50mil 
    * Advance X to 165mil from -15mil (15mil & 3rot & 15mil)
    * Turn on mill
      - Incrementally advance Z, in 10mil increments to goal of 110mil
      - Full Sweep Y: (advance to Y=450mil, retract to Y=-50mil) (10rot) 

      | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|
      | 70| 80| 90|100|105|110|

    * Turn off mill
    * Retract Z to -15mil from 110mil (10mil & 2rot & 15mil)

    ```
    Note that the ideal of setting the cantilever surface
    tangent to the hole assumes the 1/8em tool is actually
    125mil diameter.  In practice it may be less than that.
    This will leave a small step at the hole. This step,
    which indicates that the cantilever is slightly thick,
    is desirable and should be left as is.
    ```

    ![]({{image-dir}}pocket8-comp.png)
    Cantilever at lower end of tongue

    <br>
12. 3/8em: Establish topT, the upper surface of the tongue

    * Retract Z and change tool
    * Rotate workpiece 180$^{\circ}$
      - sideA is facing away from operator.
      - sideC is facing operator.
      - topZ is facing up.
      - endB is facing to left.
    * Gross center X,Y
    * Set Z=0 at topZ using ohmmeter
    * Retract Z to -50mil (knob indicates 0)
    * Reset Z=0 by $\Delta_b$ (see step 2)
      - Reset knob to indicate -$\Delta_B$ (watch the sign!)
      - Advance Z by $\Delta_B$ to 50mil indication
        * (Z=0 is now $\Delta_B$ **below** topZ; watch out!)
    * Adjust X to just beyond endB of workpiece
    * Advance Z to 50mil from -50mil (2rot) 
    * Set X=0 cut at endB using ohmmeter
    * Retract X to -15mil from 0
    * Retract Y just beyond sideA
    * Set Y=0 cut (gross)
    * Retract Y to -50mil from 0
    * Retract Z to -50mil from 50mil (2rot)
    * Disconnect ohmmeter
    * Advance X to 150mil from -15mil (15mil & 3rot)
    * Advance Z to +2.5mil from -50mil (1rot & 2.5mil)
    * Turn on mill
    * Full Sweep Y: (advance to Y=400mil (9rot), retract to Y=-50mil) (9rot)
    * Turn off mill
    * Retract Z to -50mil from 2.5mil (2.5mil & 1rot)
    * Y is at -50mil (gross)
    * X is at 150mil

    ![]({{image-dir}}pocket9-comp.png)
    Upper surface of tongue is topT

    <br>
13. 3/8em: Establish topK, the upper surface of the key anchor

    * X,Y,Z is 150,-50,-50 mil
      - Z=0 @topT is already biased by $\Delta_B$ 
    * Advance X to 475mil from 150mil (6rot & 25mil)
    * Advance Z to 0 from -50mil (1rot)
    * Turn on mill
      - Incrementally advance Z, in 10mil increments to goal of 80mil
      - Full Sweep Y: (advance to Y=700mil (15rot), retract to Y=-50mil (15rot)) 

      | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|
      |  0| 10| 20| 30| 40| 50|
      | 60| 70| 75| 80|

    * Turn off mill
    * Retract Z to -50mil from 80mil (30mil & 2rot)
    * Advance X to 600mil from 475mil (25mil & 2rot)
    * Advance Z to 0 from -50mil
    * Turn on mill
      - Incrementally advance Z, in 10mil increments to goal of 80mil
      - Full Sweep Y: (advance to Y=700mil (15rot), retract to Y=-50mil (15rot)) 

      | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|
      |  0| 10| 20| 30| 40| 50|
      | 60| 70| 75| 80|

    * Turn off mill
    * Retract Z to -50mil from 80mil (30mil & 2rot)
    * Advance X to 750mil from 600mil (3rot)
    * Advance Z to 0 from -50mil
    * Turn on mill
      - Incrementally advance Z, in 10mil increments to goal of 80mil
      - Full Sweep Y: (advance to Y=700mil (15rot), retract to Y=-50mil (15rot)) 

      | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|
      |  0| 10| 20| 30| 40| 50|
      | 60| 70| 75| 80|

    * Turn off mill
    * Retract Z to -50mil from 80mil (30mil & 2rot)

    ![]({{image-dir}}pocket10-comp.png)
    Upper surface of anchor is topK

    <br>
14. 1/8rem: Fillet on rear of tongue

    ```
    1/8rem bit has 10thou radius.

    Beware of bolt on hold-down next to tool.
    ```

    * Retract Z and change tool
    * Gross center X,Y over top of tongue
    * Set Z=0 at topK using ohmmeter
    * Retract Z to -15mil from 0
    * Adjust X to just beyond endB of workpiece
    * Advance Z to 50mil from -15mil (15mil & 1rot)
    * Set X=0 cut at endB using ohmmeter
    * Retract X to -15mil from 0
    * Retract Y just beyond sideA
    * Set Y=0 cut (gross)
    * Retract Y to -50mil from 0
    * Retract Z to -15mil from 50mil (1rot & 15mil)
    * Advance X to 210mil from -15mil (15mil & 4rot & 10mil)
    * Advance Z to 0 from -15mil
    * Disconnect ohmmeter 
    * Turn on mill
      - Incrementally advance Z, in 10mil increments to goal of 80$^-$mil
      - Watch carefully for fillet at Z contact with upper surface of anchor
      - Full Sweep Y: (advance to Y=450mil (10rot), retract to Y=-50mil (10rot)) 

      | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|
      |  0| 10| 20| 30| 40| 50|
      | 60| 70| 75| 80$^-$| visual|

    * Turn off mill
    * Retract Z to -15mil from 80mil (30mil & 1rot & 15mil)

    ![]({{image-dir}}fillet0-comp.png)
    Rear of tongue with fillet at topK

    <br>
15. ef: Locate screw hole center 

    * Retract Z and change tool
    * Gross adjust X,Y for tool just beyond tongue at endB
    * Gross set Z=0 at topT
    * Advance Z to 50mil from 0 (1rot)
    * Turn on mill (reduce speed)
    * Jog X so as to advance X to indicate endB position via ef
    * Turn off mill
    * Set X=0
    * Retract X to -15mil from 0
    * Retract Z to -15mil from 50mil (1rot & 15mil)
    * Retract Y beyond sideA
    * Advance X to 100 + 285 = 385mil from -15mil (15mil & 7rot & 35mil)
    * Gross center Y
    * Gross set Z=0 at topK
    * Retract Z to -15mil from 0
    * Retract Y beyond sideA
    * Advance Z to 50mil from -15mil (15mil & 1rot)
    * Turn on mill
    * Jog Y so as to advance Y to indicate sideA position via ef
    * Turn off mill
    * Set Y=0
    * Retract Y to -15mil from 0
    * Retract Z to -50mil from 50mil (2rot)
    * Advance Y to 100 + 125 = 225mil from -15mil (15mil & 4rot & 25mil)
      - X,Y are now centered on screw hole

    <br>
16. 3/16hs: Cut guide divot for drill in topZ
    * Retract Z and change tool
    * Advance Z to topK using ohmmeter
      - use ohmmeter contact with divot as 0
    * Set Z=0
    * Retract Z to -15mil from 0
    * Verify X and Y at 385, 225 mil
      -remove backlash if adjustment needed
    * Disconnect ohmmeter
    * Add cutting oil
    * Turn on mill
    * Advance Z to 20mil cutting divot for drill
    * Retract Z to -15mil from 20mil
    * Turn off mill

    <br>
17. 1/8sd: Drill pocket for screw hole
    * Retract Z and change tool
    * Advance Z to topK divot using ohmmeter
      (Use ohmmeter contact with divot as Z=0)
    * Set Z=0
    * Retract Z to -15mil from 0
    * Verify X and Y at 385, 225 mil
      -remove backlash if adjustment needed
    * Disconnect ohmmeter
    * Add cutting oil
    * Turn on mill
    * Drill 180mil pocket by advancing Z to 180mil, 50mil at a time, adding oil each thrust

      _In my kit there is a 4-40 flathead screw whose shank has been shortened.
      The resulting screw is 179mil head to toe. It can be used to test the
      depth of the hole chamfer to be produced in the subsequent step.
      In this step the pocket has been extended from 100mil to 180mil in depth._

      | Z(1rot) | Z(2rot) | Z(3rot) | Z(3rot & 30mil) |
      |---|---|---|---|
      | 50|100|150|180|

    * Retract Z to -15mil from 180mil (30mil & 3rot & 15mil)
    * Turn off mill

    ![]({{image-dir}}pocket12-comp.png)
    Pocket for screw hole

    <br>
18. 1/4cs (1-flute 82$^{\circ}$): Countersink the screw hole  
    __These dimensions are suitable for all variations of HIF6, the standard HIF44 screw and its substitue #4-40 screw.__
    * The top diameter of the chamfer target is 225mil.  It should not exceed 230mil and
      must be less than the 250mil width of the key.

    <br>
    __/This step is the result of experimental procedure to 
    establish the countersink for the screw.
    See [Countersink experiment 7.5]({{ site.url | append: "/mini/project/su.piston.position/guideKey/series-7-guidekey/countersink.7.5.html" }})
    for details.
    /__

    For $S$=diameter of screw hole, $D$=diameter of cs, $H$=depth of cs, $\theta$=angle of countersink:  

    <p style="text-align: center;">
      $H = \frac{D-S}{2 tan(\frac{\theta}{2})}$
    </p>

    <p style="text-align: center;">
      $D = S + {2 H tan(\frac{\theta}{2})}$
    </p>

    For #4-40 to be flush with key: $S$=125mil, $D$=250mil, $\theta$=82$^{\circ}$:  

    <p style="text-align: center;">
      $H = \frac{250-125}{2 tan(\frac{82}{2})} \approx 72mil$
    </p>

    In practice setting $D$ to be equal to the width of the key is an inappropriate target
    and results in the edges of the key being subject to deformation induced by 
    tightening the screw.  Fortunately, in situ, there is adequate room for the top of 
    the screw to be proud of the key by 20 to 30mil.  Empirical results with the
    actual tooling and hardware suggests a value of $H$ on the order of 50mil.
    The foreshortened indicator screw head should be proud of the key by no less than 20mil. 

    * Retract Z and change tool
    * Minimally deburr screw hole entry without enlarging hole using hand held 82$^{\circ}$6-flute cs.
    * Verify X and Y at 385, 225 mil
      -remove backlash if adjustment needed
    * Advance Z to ohmmeter contact at topK 

      _The tip of cs will be inside the screw hole.  
      The contact will be at the rim of the screw hole.  
      It may help to manually jog tool rotation as Z is advanced.  
      Try to avoid cutting the rim of the screw hole at this time._

      _In my kit there is a #4-40 flathead screw whose shank has been shortened.
      The resulting screw is 179mil head to toe. It can be used to test the
      depth of the hole chamfer produced here.
      Note that in the final assembly the top of the screw will be proud of the 
      top of the guide key by 20mil or so. If the chamfer is too deep then
      it will extend beyond the edge of the key.  This is not desirable._
    * Set Z=0
    * Retract Z to -100mil from 0 (2rot)
    * Disconnect ohmmeter
    * Turn on mill
    * Advance Z to 0 from -100mil
    * Repeat to goal of Z=50mil (or screw head proud by no less than 20mil):
      - __Experience indicates that 50mil final depth is correct__
      - Advance Z towards 50mil from -100mil 
      - Retract Z to -100mil 
      - Check depth progress with foreshortened #4-40 screw and 20mil feeler gauge.
      - Apply some judgement
      - Leave Z at -100mil once depth is established  

    * Turn off mill

    ![]({{image-dir}}chamfer0-comp.png)
    Countersink for screw hole

    * Measure: large diameter of cs should be $\approx$225mil
      + Diameter Measured: <ins>...     ...</ins> mil
    * Test fit with #4-40 flathead screw should be proud $\approx$25mil
      + Proud Measured: <ins>...     ...</ins> mil

    <br>
19. 3/8em: Establish botK, the lower surface of the key anchor

    * Retract Z and change tool
    * Rotate workpiece 180$^{\circ}$
      - sideA is facing operator.
      - sideC is facing away from operator.
      - botT, botZ is facing up.
      - endB is facing to left.
    * Gross center X,Y for cutting edge above tongue botT
    * Set Z=0 at botT using ohmmeter
      - Z=0 is referenced to the bottom of the tongue!
    * Retract Z to -15mil from 0
    * Adjust X to just beyond endB of workpiece
    * Advance Z to 50mil from -15mil (15mil & 1rot) 
    * Set X=0 cut at endB using ohmmeter
    * Retract X to -15mil from 0
    * Retract Y just beyond sideC
    * Set Y=0 cut (gross)
    * Retract Y to -50mil from 0
    * Retract Z to -100mil from 50mil (3rot)
    * Advance X to 460mil from -15mil (15mil & 9rot & 10mil)
    * Advance Z to -80mil from -100mil (20mil)
    * Disconnect ohmmeter
    * Turn on mill
      - Screw hole breakthrough at Z$\approx$-40mil
      - Incrementally advance Z, in 10mil increments to goal of 80mil
      - Full Sweep Y: (advance to Y=700mil (15rot), retract to Y=-50mil (15rot)) 

      | Z | Z | Z | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|---|---|---|
      |-80|-70|-60|-50|-40|-30|-20|-10|  0|
      | 10| 20| 30| 40| 50| 60| 70| 75| 80|

    * Turn off mill
    * Retract Z to -100mil from 80mil (30mil & 3rot)
    * Advance X to 600mil from 460mil (40mil & 2rot)
    * Advance Z to -80 from -100mil (20mil)
    * Turn on mill
      - Incrementally advance Z, in 10mil increments to goal of 80mil
      - Full Sweep Y: (advance to Y=700mil, retract to Y=-50mil) (14rot) 

      | Z | Z | Z | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|---|---|---|
      |-80|-70|-60|-50|-40|-30|-20|-10|  0|
      | 10| 20| 30| 40| 50| 60| 70| 75| 80|

    * Turn off mill
    * Retract Z to -100mil from 80mil (30mil & 3rot)

    ![]({{image-dir}}pocket13-comp.png)
    Bottom surface of anchor at botK

    <br>
20. 1/8em: Final Cut tongueA

    Final cut of tongueA and tongueC yields tongue width 140mil
    ```
    Alternative: For final tongue width of 150mil
      use delta Y = 50 instead of 55mil.
    ```

    * Retract Z and change tool.
    * Dismount workpiece
    * Deburr
    * Measure tongue height: topT to botT, should be 230mil
      - Measured: <ins>...     ...</ins> mil
      - Appearance: <ins>...    ...</ins>
    * Measure anchor thickness: topK to botK, should be 70mil
      - Measured: <ins>...     ...</ins> mil
      - Appearance: <ins>...    ...</ins>
    * Rotate workpiece 180$^{\circ}$
      - sideA is facing away from operator.
      - sideC is facing operator.
      - topZ is facing up.
      - endB is facing to left.
    * Gross center X Y at exposed endB of workpiece
    * Set Z=0 at topT using ohmmeter
    * Retract Z to -15mil from 0
    * Gross adjust X for cut beyond endB
    * Advance Z to 50mil from -15mil
    * Set X=0 cut at endB using ohmmeter
    * Retract X to -15mil from 0
    * Gross adjust Y for cut beyond sideA
    * Advance X to 250mil from -15mil (15mil & 5rot)
    * Advance Z to 100mil from 50mil (1rot)
    * Set Y=0 cut at sideA using ohmmeter
    * Retract Y to -15mil from 0
      - Now have establish Z=0 @topT, X=0 @endB and Y=0 @sideA
    * Retract X to 100mil from 250mil (3rot)
    * Advance X to 148mil from 100mil (48mil)
    * Advance Z to 275mil from 100mil (3rot & 25mil)
    * Advance Y to -5mil from -15mil (10mil)
    * Disconnect ohmmeter
    * Turn on mill
    * Advance Y to 35mil from -5m (5mil & 35mil) (with mill running)
    * Repeat to goal of Y=55mil:
      - There will be a screech!
      - Advance Y in 5mil steps to goal of 55mil
      - Full Sweep X: retract to X=-50mil (48mil & 3rot) (_SC_), advance to X=148mil (3rot & 48mil) (_NCC_) 

      | Y | Y | Y | Y | Y |
      |---|---|---|---|---|
      | 40| 45| 50| 53| 55|

    * Turn off mill
    * Retract Y to -15mil from 55mil (5mil & 1rot & 15mil)
    * Retract X to -15mil from 148mil (48mil & 2rot & 15mil)
      - or Advance X to -15mil from -50mil (35mil)
    * Retract Z to -15mil from 275mil (25mil & 5rot & 15mil)

    <br>
21. 1/8em: Final Cut tongueC 

    Final cut of tongueA and tongueC yield tongue width 140mil

    * Advance Y to 450mil from -15mil (cut beyond sideC) (15mil & 9rot)
    * Advance X to 250mil from -15mil (15mil & 5rot)
    * Advance Z to 100mil from -15mil (15mil & 2rot)
    * Set Y=0 retraction cut at sideC using ohmmeter
    * Advance Y to +15mil from 0
    * Advance Z to 275mil from 100mil (3rot & 25mil)
    * Retract X to 100mil from 250mil (3rot)
    * Advance X to 148mil from 100mil (48mil)
    * Disconnect ohmmeter
    * Turn on mill
    * Retract Y to -35mil from 15mil (tic at 15)
    * Retract X to -50mil from 148mil (48mil & 3rot)
    * Repeat to goal of Y=-55mil:
      - There will be a screech!
      - Retract Y in 5mil steps to goal of -55mil
      - Full Sweep X: advance to X=148mil (3rot & 48mil) (_SC_), retract to X=-50mil (48mil & 3rot) (_NCC_)

      | Y[tic 10] | Y[tic 5] | Y[tic 0] | Y[tic 47] | Y[tic 45] |
      |---|---|---|---|---|
      |-40|-45|-50|-53|-55|

    * Turn off mill
    * X is at -50mil
    * Advance Y to +15mil from -55mil (5mil & 35mil)
    * Retract Z to -15mil from 275mil (25mil & 5rot & 15mil)

    ![]({{image-dir}}pocket15-comp.png)
    Final tongueA and tongueC

    <br>
    * Measure: tongueA to tongueC (at tip) should be 140mil
      - Measured: <ins>...     ...</ins> mil
      - Appearance: <ins>...    ...</ins>

    <br>
22. 050em: Adhesive overflow channel

    ```
    This step is intentionally delayed to this point to minimize
    the material removed by this small tool.
    ```
    * Retract Z and change tool
    * Rotate workpiece 180$^{\circ}$
      - use 1-1/2" studs for hold-downs
      - sideA is facing operator.
      - sideC is facing away from operator.
      - botZ is facing up.
      - endB is facing to left; 1-1/2" offset from tram bar end.
    * Gross center X,Y over botT
    * Adjust X to just beyond endB of workpiece
    * Advance Z to just above botT
    * Set Z=0 
    * Advance Z to 50mil from 0
    * Set X=0 cut at endB using ohmmeter
    * Retract X to -15mil from 0
    * Retract Z to -50mil from 50mil (2rot)
    * Advance X to 200mil from -15mil (15mil & 4rot)
    * Gross center Y
    * Set Z=0 at botK using ohmmeter
    * Retract Z to -15mil from 0
    * Retract Y just beyond sideC
    * Set Y=0 cut (gross)
    * Retract Y to -50mil from 0
    * Disconnect ohmmeter
    * Retract Z to -50mil from -15mil (35mil)
    * Retract X to 100mil from 200mil (2rot)
    * Advance X to 130mil from 100mil (30mil)
    * Advance Z to -2mil from -50mil  (48mil)
    * Turn on mill
      - Incrementally advance Z, in 2mil increments to goal of 10mil
      - Full Sweep Y: (advance to Y=400mil (9rot), retract to Y=-50mil (9rot) )

      | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|
      |  0|  2|  4|  6|  8| 10|

    * Turn off mill
    * Retract Z to -15mil from 10mil (10mil & 15mil)

    ![]({{image-dir}}pocket16-comp.png)
    Adhesive overflow channel

    <br>
23. 1/8em: Preliminary dado for key cut off.

    Goal is 20mil deep dado in botK surface

    * Retract Z and change tool.
    * Gross center X,Y over botK
    * Advance Z to just above botT
    * Set Z=0 (gross)
    * Adjust X to just beyond endB of workpiece
    * Advance Z to 50mil from 0
    * Set X=0 cut at endB using ohmmeter
    * Retract X to -15mil from 0
    * Retract Z to -50mil from 50mil (2rot)
    * Advance X to 500mil from -15mil (15mil & 10rot)
    * Gross center Y over botK
    * Set Z=0 at botK using ohmmeter
    * Retract Z to -15mil from 0
    * Retract Y just beyond sideC
    * Set Y=0 cut (gross)
    * Retract Y to -50mil from 0 (1rot)
    * Advance X to 560mil from 500mil (1rot & 10mil)
    * Disconnect ohmmeter
    * Advance Z to -5mil from -15mil 
    * Turn on mill
      - Incrementally advance Z, in 5mil increments to goal of 20mil
      - Full Sweep Y: (advance to Y=400mil (9rot), retract to Y=-50mil (9rot) )

      | Z | Z | Z | Z | Z |
      |---|---|---|---|---|
      |  0|  5| 10| 15| 20|

    * Turn off mill
    * Retract Z to -15mil from 20mil

    ![]({{image-dir}}pocket17-comp.png)
    Preliminary dado for cut off

    <br>
24. 1/8em: Penultimate dado for key cut off.

    Goal is 40mil deep dado in topK surface

    * Dismount workpiece; deburr prior to final separation
    * Rotate workpiece 180$^{\circ}$
      - sideA is facing away from operator.
      - sideC is facing operator.
      - topZ is facing up.
      - endB is facing to left; 1-1/2" offset from tram bar end.
    * Gross center X,Y over topK
    * Advance Z to just above topT
    * Set Z=0 (gross)
    * Adjust X to just beyond endB of workpiece
    * Advance Z to 50mil from 0
    * Set X=0 cut at endB using ohmmeter
    * Retract X to -15mil from 0
    * Retract Z to -50mil from 50mil (2rot)
    * Advance X to 500mil from -15mil (15mil & 10rot)
    * Gross center Y over topK
    * Set Z=0 at topK using ohmmeter
    * Retract Z to -50mil from 0 (1rot)
    * Retract Y just beyond sideC
    * Set Y=0 cut (gross)
    * Retract Y to -50mil from 0
    * Disconnect ohmmeter
    * Advance X to 560mil from 500mil (1rot & 10mil)
    * Advance Z to -5mil from -50mil (45mil) 
    * Add a blob of putty between tongue and table 
      - to provide support and containment of key after cutoff
      - clean table with acetone to promote stickiness
    * Turn on mill
      - Incrementally advance Z, in 5mil increments to goal of 35mil
      - Full Sweep Y: (advance to Y=400mil (9rot), retract to Y=-50mil (9rot) )

      | Z | Z | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|---|---|
      |  0|  5| 10| 15| 20| 25| 30| 35|

    * Turn off mill
    * Z is at 35mil

    ![]({{image-dir}}pocket18-comp.png)
    Penultimate dado for cut off

    <br>
25. 1/8em: Ultimate dado for key cut off.

    Goal is additional 15mil deep dado in topK surface to separate guide key from workpiece.
    Putty should prevent key from falling into tool or elsewhere.

    * Z is at 35mil
    * Turn on mill
      - Incrementally advance Z, in 5mil increments to goal of $\approx$50mil
      - Full Sweep Y: (advance to Y=400mil (9rot), retract to Y=-50mil (9rot) )
      - Expect breakoff at Z$\approx$48 but watch for early separation. Stop halfway
        through cut if obvious breakthrough and danger of misalignment.
        Key can be separated later by work-hardening, although 5mil of brass
        is quite tough and this takes some effort!

      | Z | Z | Z | Z |
      |---|---|---|---|
      | 40| 45| 48| 50|

    * Turn off mill
    * Retract Z to -15mil from 50mil (1rot & 15mil)
    * Retrtact Y to -100mil from last position
    * Remove putty
    * Break off key by hand if it hasn't separated yet.

    * Heel of key can be cleaned up with fine file or by mounting key
      in a vise and milling it.

    <br>
    * Lower Z from 35mil to clean up end of workpiece
    * Turn on mill
      - Incrementally advance Z, in 5mil increments to goal of $\approx$75mil
      - Full Sweep Y: (advance to Y=400mil (9rot), retract to Y=-50mil (9rot) )

      | Z | Z | Z | Z | Z | Z |
      |---|---|---|---|---|---|
      | 50| 55| 60| 65| 70| 75|

    * Turn off mill

    ![]({{image-dir}}pocket19-comp.png)
    Ultimate dado for cut off: ta-da! brassKey is separated

<br>

---

<br>

### Final dimensions, mil

| __FEATURE__ | __TARGET, mil__ | __ACTUAL__ |
| ----------- |:----------:| ----------:|
tongue width | 140 | ...     ... 
tongue height | 230 | ...     ...
upper tongue thickness | 85 | ...     ...
lower tongue thickness | 40 | ...     ...
endB to heel | 435 | ...     ...
heel to hole edge | 87.5 | ...     ...
endB to hole edge | 222.5 | ...     ...
hole diameter | 125 | ...     ...
side 1 to hole | 62.5 | ...     ...
side 2 to hole | 62.5 | ...     ...
side 1 to side 2 | 250 | ...     ...
key thickness | 70 | ...     ...

### Notes:


{% comment %}
[markdown cheatsheet](https://github.com/adam-p/markdown-here/wiki/Markdown-Cheatsheet)

[markdown syntax](https://learn-markdown.github.io/assets/markdown-cheatsheet.pdf)
``` bash 
$ site assets/mini/project/su.piston.position/guideKey/series-8/
$ mkdir thumbs.tmp
$ cd thumbs.tmp
$ cp ../*.png .
$ magick mogrify -format png -thumbnail 200x200 *.png
-or-
$ mkdir thumbs.tmp
$ magick mogrify  -format gif -path thumbs.tmp -thumbnail 200x200 *.jpg
```
{% endcomment %}

See post: [preparing images update]({{ site.url | append: "/2026/04/07/notebook.html" }})

``` bash 
$ site assets/mini/project/su.piston.position/guideKey
$ mkdir dirty.tmp
$ # copy directories of dirty png files to dirty.tmp, i.e. myPart
$ cd dirty.tmp/myPart
$ # create new clean files, they will have -comp added to name 
$ for f in `ls -1 *.png`; do echo $f; compPNG $f; done
$ # create the clean directory
$ mkdir series-8
$ # move the clean files to the clean directory
$ mv *-comp.png series-8
$ # now create thumbnail files
$ mkdir thumbs
$ cd thumbs
$ cp ../*-comp.png .
$ magick mogrify -format png -thumbnail 200x200 *.png
$ # check the work
$ cd ../.. # back to dirty.tmp/myPart/ 
$ tree
$ # put the files in place 
$ mkdir ../../series-8/thumbs.tmp
$ mv myPart/thumbs/*.png ../../series-8/thumbs.tmp
$ rmdir myPart/thumbs
$ mv *.png ../../series-8/
```
