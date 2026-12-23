within BuildSysPro.BoundaryConditions.Scenarios;
block SemaineSched8IntervalsC
   "Schedule of up to 8 time windows (e.g. pollutant or moisture source), optionally repeated every day or week"

  parameter Real time1=9 "Start of window 1 (h)";
  parameter Real time2=12 "End of window 1 (h)";
  parameter Real NbrH1=1 "Value of y during window 1 (unit of the connected input, e.g. kg/s)";

  parameter Real time3=13 "Start of window 2 (h)";
  parameter Real time4=18 "End of window 2 (h)";
  parameter Real NbrH2=1 "Value of y during window 2 (unit of the connected input, e.g. kg/s)";

  parameter Real time5=9 "Start of window 3 (h)";
  parameter Real time6=12 "End of window 3 (h)";
  parameter Real NbrH3=1 "Value of y during window 3 (unit of the connected input, e.g. kg/s)";

  parameter Real time7=13 "Start of window 4 (h)";
  parameter Real time8=18 "End of window 4 (h)";
  parameter Real NbrH4=1 "Value of y during window 4 (unit of the connected input, e.g. kg/s)";

  parameter Real time9=9 "Start of window 5 (h)";
  parameter Real time10=12 "End of window 5 (h)";
  parameter Real NbrH5=1 "Value of y during window 5 (unit of the connected input, e.g. kg/s)";

  parameter Real time11=13 "Start of window 6 (h)";
  parameter Real time12=18 "End of window 6 (h)";
  parameter Real NbrH6=1 "Value of y during window 6 (unit of the connected input, e.g. kg/s)";

  parameter Real time13=9 "Start of window 7 (h)";
  parameter Real time14=12 "End of window 7 (h)";
  parameter Real NbrH7=1 "Value of y during window 7 (unit of the connected input, e.g. kg/s)";

  parameter Real time15=13 "Start of window 8 (h)";
  parameter Real time16=18 "End of window 8 (h)";
  parameter Real NbrH8=1 "Value of y during window 8 (unit of the connected input, e.g. kg/s)";

  parameter Modelica.Units.SI.Time period=0
    "Repetition period of the schedule (0 = no repetition, 86400 = daily, 604800 = weekly)"
    annotation (Evaluate=true);
  Modelica.Units.SI.Time t
    "Simulation time if period = 0, time of day (period = 86400) or time of week (period = 604800) otherwise";

extends Modelica.Blocks.Interfaces.SignalSource;
equation
    // t restarts from 0 at the start of each period:
    // period = 86400  -> t = time of day (0 to 24 h)
    // period = 604800 -> t = time since Monday 0 h (0 to 168 h), if the simulation starts on a Monday at 0 h
    // period = 0      -> t = time (no repetition)
    t = if period > 0 then mod(time, period) else time;

    y =(if (t>time1*3600 and t<time2*3600) then NbrH1 else
        if (t>time2*3600 and t<time3*3600) then 0 else
        if (t>time3*3600 and t<time4*3600) then NbrH2 else
        if (t>time4*3600 and t<time5*3600) then 0 else
        if (t>time5*3600 and t<time6*3600) then NbrH3 else
        if (t>time6*3600 and t<time7*3600) then 0 else
        if (t>time7*3600 and t<time8*3600) then NbrH4 else
        if (t>time8*3600 and t<time9*3600) then 0 else
        if (t>time9*3600 and t<time10*3600) then NbrH5 else
        if (t>time10*3600 and t<time11*3600) then 0 else
        if (t>time11*3600 and t<time12*3600) then NbrH6 else
        if (t>time12*3600 and t<time13*3600) then 0 else
        if (t>time13*3600 and t<time14*3600) then NbrH7 else
        if (t>time14*3600 and t<time15*3600) then 0 else
        if (t>time15*3600 and t<time16*3600) then NbrH8 else 0);

  annotation (
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Signal made of up to 8 time windows, typically used as a pollutant or moisture emission schedule (e.g. occupant presence, cooking).</p>
<p>The output <code>y</code> equals <code>NbrHk</code> between the start and end of window k, and 0 otherwise.</p>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr><td><p align=\"center\"><h4>Window</h4></p></td><td><p align=\"center\"><h4>Start [h]</h4></p></td><td><p align=\"center\"><h4>End [h]</h4></p></td><td><p align=\"center\"><h4>Value of y</h4></p></td></tr>
<tr><td><p>1</p></td><td><p><code>time1</code></p></td><td><p><code>time2</code></p></td><td><p><code>NbrH1</code></p></td></tr>
<tr><td><p>2</p></td><td><p><code>time3</code></p></td><td><p><code>time4</code></p></td><td><p><code>NbrH2</code></p></td></tr>
<tr><td><p>3</p></td><td><p><code>time5</code></p></td><td><p><code>time6</code></p></td><td><p><code>NbrH3</code></p></td></tr>
<tr><td><p>4</p></td><td><p><code>time7</code></p></td><td><p><code>time8</code></p></td><td><p><code>NbrH4</code></p></td></tr>
<tr><td><p>5</p></td><td><p><code>time9</code></p></td><td><p><code>time10</code></p></td><td><p><code>NbrH5</code></p></td></tr>
<tr><td><p>6</p></td><td><p><code>time11</code></p></td><td><p><code>time12</code></p></td><td><p><code>NbrH6</code></p></td></tr>
<tr><td><p>7</p></td><td><p><code>time13</code></p></td><td><p><code>time14</code></p></td><td><p><code>NbrH7</code></p></td></tr>
<tr><td><p>8</p></td><td><p><code>time15</code></p></td><td><p><code>time16</code></p></td><td><p><code>NbrH8</code></p></td></tr>
</table>
<p>With <code>period = 0</code> (default), times are in hours counted from the start of the simulation (time = 0) and the schedule is not repeated. With <code>period &gt; 0</code>, times are counted from the start of each period and the schedule is repeated: <code>period = 86400</code> (1 day) repeats it every day, <code>period = 604800</code> (1 week) every week.</p><p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Each window k is active from <code>time(2k-1)</code> to <code>time(2k)</code>, in <b>hours</b>: window 1 from <code>time1</code> to <code>time2</code>, window 2 from <code>time3</code> to <code>time4</code>, etc. During window k, <code>y = NbrHk</code>.</li>
<li><code>period</code> (in <b>seconds</b>) sets whether the windows repeat:
<ul>
<li><code>period = 0</code> (default): no repetition. Times are counted from the start of the simulation. Example: 9 h to 12 h on the second day is <code>time1 = 33</code>, <code>time2 = 36</code>.</li>
<li><code>period = 86400</code>: every day. Times are hours of the day (0 to 24). Example: <code>time1 = 9</code>, <code>time2 = 12</code> gives 9 h to 12 h every day.</li>
<li><code>period = 604800</code>: every week. Times are hours from Monday 0 h (0 to 168), assuming the simulation starts on a Monday at 0 h. Example: Tuesday 9 h to 12 h is <code>time1 = 33</code>, <code>time2 = 36</code>.</li>
</ul></li>
<li>The times must be increasing (<code>time1 &lt; time2 &le; time3 &lt; time4</code>...).</li>
<li><code>NbrH1</code>...<code>NbrH8</code> are in the unit of the input connected to <code>y</code> (e.g. kg/s for the input <code>C_flow</code> of <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>).</li>
<li>To use fewer than 8 windows, set the value of the unused windows to 0.</li>
<li>Default values: 1 between 9 h and 12 h and between 13 h and 18 h (windows 3 to 8 repeat the same times and have no effect). With <code>period = 0</code> this happens on the first day only; with <code>period = 86400</code> it happens every day.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The schedule is periodic only if <code>period &gt; 0</code> (default 0, for compatibility with existing models).</li>
<li>At most 8 windows. With <code>period = 0</code>, these are the only 8 windows of the whole simulation; with <code>period = 86400</code> or <code>604800</code>, the same 8 windows are repeated every day or every week.</li>
<li>At the exact start and end times of a window, <code>y = 0</code>.</li>
<li>With <code>period = 604800</code> (weekly), hour 0 of the week is the day of time = 0, which is not always a Monday. Example: if time = 0 is 1 January and 1 January is a Thursday, <code>time1 = 9</code> means Thursday 9 h. Shift the times by the right number of days (24 h per day) if needed.</li>
<li>The parameters <code>offset</code> and <code>startTime</code> (inherited from SignalSource) are not used.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>none</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Parameter <code>period</code> added to repeat the schedule every day or every week (default 0: no repetition, same behavior as before); commented-out weekly loop removed; descriptions corrected (block, windows, values); diagram text translated.</li>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the SemaineSched8IntervalsC block.</li>
</ul>
</html>"),Diagram(graphics={
        Rectangle(extent={{-10,2},{100,-2}}, lineColor={255,0,0}),
        Text(
          extent={{-72,114},{78,22}},
          lineColor={28,108,200},
          textString="Parameterized source schedule"),
        Ellipse(
          extent={{-78,20},{-52,-2}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-64,24},{-38,2}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-46,24},{-20,2}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-30,20},{-4,-2}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-26,10},{0,-12}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-38,4},{-12,-18}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-52,-2},{-26,-24}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-68,0},{-42,-22}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-80,6},{-54,-16}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-72,20},{-6,-18}},
          lineColor={255,255,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}), Icon(graphics={
        Rectangle(extent={{-8,2},{102,-2}}, lineColor={255,0,0}),
        Ellipse(
          extent={{-76,20},{-50,-2}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-62,24},{-36,2}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-44,24},{-18,2}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-28,20},{-2,-2}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-24,10},{2,-12}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-36,4},{-10,-18}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-50,-2},{-24,-24}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-66,0},{-40,-22}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-78,6},{-52,-16}},
          lineColor={255,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-70,20},{-4,-18}},
          lineColor={255,255,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}));
end SemaineSched8IntervalsC;
