---
layout: default
title: Proposal Rev.1 - Sensor and Key Assembly
tip: assembly of sensor and key, rev 1
date:   2026-12-18 01:00:00 -0700
binder:
  tome:  project  # a single word common to all levels in the work 
  level: blog # identifies presentation level of this file.
  topics: [ ] # applies to book level
  themes: [ sensorKey.8 ] # applies to chapter level
  blog: project/su.piston.position/sensorKeyCarb/series-8-sensorKey
---
<div style="page-break-after: always"></div>

{% include mathjax.html %}

{% capture image-dir %}
  {{site.url}}/assets/mini/project/su.piston.position/sensorKeyCarb/series-8/sensorKey/
{% endcapture %}
{% comment %}
  {{site.url}}/assets/mini/project/su.piston.position/sensorKeyCarb/series-8/sensorKey/
  use thumbs for actual printing...  saves a lot of paper!
  {{site.url}}/assets/mini/project/su.piston.position/sensorKeyCarb/series-8/sensorKey/thumbs.tmp
{% endcomment %}

Last update {{ page.date | date: "%d %b %Y" }}.

Series 8 Sensor and Key Assembly Revision 1:

Rev 1. instructions for mating the sensor and key to produce the PistonPositionSensor (aka PPSensor).
Based on notebook entries starting 14sep2026.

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
iron | | soldering iron
rzrb | |  razor blade
uscope | | stereo microscope and stage
marker | | fine permanent marking pen
cal8 | | calibration fixture and monitor board for series 8 with o'scope
assyFix | PanVise | [assembly fixture]({{ site.url | append: "/mini/project/su.piston.position/assyFixture/series-8-assyFix-blog.html" }}) for sensor and key
ccoat || MG Chemicals 4223F, 

4223F: Full cure will take up to 30 days to fully cross link at room
temperature in order to reach its optimum properties, however, the
coating will be dry to handle 30 minutes after coating application.
Faster curing can be achieved by allowing the coating a minimum
of 15 minutes at ambient temperature prior to any heat curing,
this is necessary to allow the solvent to evaporate.
The following curing schedules can then be used:
Temperature 65 °C 80 °C 100 °C
Time 21 hours 16 hours 2 hours

## Procedure:

### Sensor preparation

1. marker: Identify sensor
   * Select next 3p_sensor_8.4 flex panel from stack.
   * Mark serial number "SN"n to identify. Marks at key and lanyard ends.

   <br>
2. cal8: Verify sensor 
   ```
   Here is assumed that the calibration fixture is connected to the
   monitor board and that the muted tia channels are being monitored.
   It is further assumed that the monitor board is roughly calibrated
   for _some_ functional sensor.  It is not necessary to calibrate
   further for verifying a new sensor is operational.
   ```
   * Install sensor in calibration fixture
   * Activate monitor and scope
   * Observe scope while manually moving the calibration target
   * All three cells of the sensor should show normal activity;
     rising and falling in sequence as the target moves.

   <br>
3. rzrb, uscope: Separate sensor end from flex frame.a

   ```
   Half of the flex pcb frame is cut away from the cell end of
   the sensor.  The remaining half of the frame remains in place
   to retain the sensor connector and leg integrity. 
   ```

   * See below for an image showing the separated sensor and remaining frame__
   * Place sensor on stage under microscope
   * Using razor blade, cut the component end of the sensor free
     from the flex frame, about halfway along the lanyard.  This is
     done by locating and carefully cutting the small tabs holding
     the sensor in place on the frame.
   * Just below the halfway point just freed, _CAREFULLY_ cut
     the frame at right angle to the sensor.  This leaves the
     component end of the sensor free and the connector end of
     the sensor still surrounded by the remaining half of the frame.


### Bond Key to Sensor
```
What follows is taken from notebook 24oct2026 page 2
```

1. notebook:
   * Pre-fit sensor and determine if pack washers are needed.
     They probably are. (Needs expansion of detail here)
     - Packing is to go above the key.

    <br>
2. oven: Preheat oven

   * Set oven to 110$^{\circ}$C
   * Allow to preheat for 30 minutes

   ```
   The oven temperature is set a few degrees higher than the schedule
   because it's temperature regulation isn't that great.
   ```

   <br>
3. 24oct2026 notebook: (with some edits)
   * See drawing, below, showing where epoxy is applied
   * Clean sensor and key with isopropanol
   * Prepare bolster with pad
   * Mount sensor on center stud
     - Sensor must not be too far forward on the stud or its tip,
     when bent into position, will interfere with the fixture anvil.
   * Place assembly under microscope
   * Using toothpick, sparingly apply epoxy to sensor
   * Place key under microscope
   * Using toothpick, sparingly apply epoxy to key
   * Mount key on stud, add pack washers if needed. 
   * Press key into place, bringing epoxy layers into contact and
     bending sensor $\approx$ 90$^{\circ}$
   * Mount ram, washer, wingnut & gently tighten
   * Press tip end of sensor into place at anvil lip
   * Gently ensure that key and sensor are aligned using tweezers.  
     (wingnut may need to be slightly loosened, temporarily)
   * Prepare 1" thin tape & bolster
   * Mount tape and bolster, press firmly to sensor
   * Secure bolster with clamp
   * Place assembly on carrier plate
   * Verify oven temperature $\approx$ 110$^{\circ}$C
   * Place into oven, start 30 minute timer, record temperature
   * When timer expires, remove from oven and allow to cool. Do not disassemble.

   <br>
   Detail for applying epoxy to the sensor and the key as described above.
   ![]({{image-dir}}epoxySensorKey.8.1-comp.png)

   <br>
   Here is PPSensor SN3 showing the bonded sensor and key after epoxy cure.
   In practice the PPSensor is _NOT_ removed from the assembly fixture at
   this stage.
   ![]({{image-dir}}sk_bonded-comp.png)


   <br>
### Apply Conformal Coating

1. 25oct2026 notebook:
(with significant edits - the documented procedure failed)

   ```
   The Bulwark, faced with various plastic films, was intended to create a
   flat surface of conformal coating above the cells. But the CC stuck to
   the film instead of the cells. Teflon tape and anti-static bag were tried
   as film materials. For SN3, ultimately used for the prototype full assembly,
   the Bolster-sans-pad was substituted for the Bulwark. This produced
   a truly conformal rather than flat surface of CC.  It was also noted
   that the resulting CC was still rather soft and easily damaged.
   ```

   ```
   Here is a Bulwark-free procedure. As long as the CC is well applied
   and works in situ, then there is no need to achieve a flat surface.
   ```

   * Set oven to 110$^{\circ}$C
     - Allow to preheat for 30 minutes
   * Fixture with sensor and key are as prepared in previous procedure.
   * Remove clamp and bolster from fixture
   * Prepare bolster by removing its pad
     - clean with acetone
   * Prepare fork with teflon tape
   * Stand assembly fixture on end, guides upwards, and clamp in small vise
     - cells will be facing upwards
   * Place a small ball of putty on end of center stud to temporarily hold
     fork in place
     - about 1/2 raisin size ball
   * Install fork/tape in position, firm against anvil
   *  _GENTLY_ blow cell area clear with dry air.
   * Inspect: 
     - cells now surrounded by wall on four sides
     - ready for application of ccoat 4223F
   * Move assembly under microscope and focus on cell area
   * Don gloves
   * Using toothpick cover the cells with ccoat.
     - _AVOID BUBBLES_
     - It is not necessary to fill the well. Just ensure that all cells
       are coated fully down to the flex board surface.
   * Insert bolster between guides
     - slide down to make contact and press fork firmly
     - retain position with binder clip
   * Remove putty
   * Place on carrier plate
   * Per 4223F instructions, allow solvent to evaporate at ambient temperature
     for a minimum of 15 minutes.
     - It's not clear that with this layer thickness of ccoat that
       15 minutes is the proper duration.
     - Consider a longer period, such as over night.
   * Verify oven temperature $\approx$ 110$^{\circ}$C
   * Place into oven, start 3 hour timer, record temperature
   * When timer expires, remove from oven and allow to cool.

   <br>
   Here is the assembly prior to baking.
   Following this image, are notes regarding disassembly.
   ![]({{image-dir}}cc_prebake-comp.png)

2. disassembly 27oct2026 page 3 notebook:

   ```
   These notes are to be refined into a procedure for Rev 2.
   ```

   * Removing fork: teflon tape is holding on to the ccoat & ripped off
   * Removing ram: No problem, came off freely.
   * Separating key/sensor from anvil/tape
     - Key/sensor came off still on stud: stud came free of base.
     - Tape is still very involved.
     - Stud came free easily
     - Thick teflon tape was 'close' to sensor flex but peeled away
       easily up to cell area. Finally was just adhering to tongue tip
       but let go without much complaint. 
     - Now just thin tape (from fork) involved.
     - Mounted key/sensor in small vise under uscope for better manipulation.
     - CC coating looks good.  Main issue is that it extends a bit beyond 
       edge of sensor. (Due to fork opening a bit too wide?)
     - Using tweezers and fingers I was able to completely remove remaining
       tape.  It took a bit of yanking.
     - This just leaves the edges of the sensor with a bit of excess CC.
       Is it enough to prevent installation in the carb body? _Probably_
   * Using hand-held razor blade I wa able to clean up most of sideC
     of the key and sensor.
     - _MUST BE CAREFUL TO CUT AWAY FROM SENSOR_ in case of razor blade slips.
     - One slip occurred and I perforated the CC over the center
       phototransistor.
     - The coating is delicate and soft.
   * Cutting along SideC is difficult for a right-handed person. I laid
     the vise over on its side such that SideA was facing up with the
     sensor to the left.  This allowed me to cut from right to left using
     the key as a guide surface.
   * Then freehand I cleaned up the sensor tip a bit.
   * The final result looks pretty good.  More or less the CC is now in place
     and the key/sensor is ready to be fit into the carb body.

   <br>
### Produce PPSensor

6. cal8: Verify PPSensor function after baking
   * Install connector end of ppsensor into calibration fixture at pogo pins
     and clamp for connection.
   * Activate monitor and scope
   * Hand hold the sensor/key against the calibration target
   * Observe scope while manually moving the calibration target
   * All three cells of the sensor should show normal activity;
     rising and falling in sequence as the target moves.
   * Remove ppsensor from cal fixture

   <br>
7. uscope: Free the PPSensor from the remaining flex pcb frame

   ```
   The ppsensor is designed with a peculiar shape to better facilitate
   installation in the carb body.  In particular, there are four 'legs'
   that separate the contacts at the end.
   ```
   * Place sensor on stage under microscope
   * Using razor blade as previously, cut the connector end of the sensor
     free from the flex frame.
     - there are tabs to cut around the periphery
     - there are tabs to cut between the legs
   * Pull the flex frame away for the ppsensor
   * Verify that all legs are fully separated from each other
   * Set aside the flex pcb frame for later use

