within BuildSysPro.Utilities.Data.SolidsIAQ;
record ExtCoating = Materials (
                            solid= BuildSysPro.Utilities.Data.Solids.WallCoating(),  sorpslope=1, delta=1,Emission={0,0,0,0,0,0,0,0,0})
                            annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>ExtCoating: exterior wall coating (render). Record <a href=\"modelica://BuildSysPro.Utilities.Data.SolidsIAQ.Materials\">Materials</a> used by the surface interactions.</p>
<ul>
<li><code>solid</code>: <code>BuildSysPro.Utilities.Data.Solids.WallCoating()</code> (only its density is used);</li>
<li><code>sorpslope</code> = 1, <code>delta</code> = 1 (placeholder values).</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Select it in <code>Mat</code> of <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>, or in <code>Mat_int</code> / <code>Mat_ext</code> of <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>, <code>Mat_int</code> of <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.FloorOnSlabIAQ\">FloorOnSlabIAQ</a> and <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The hygric properties (<code>sorpslope = 1</code>, <code>delta = 1</code>) are placeholder values, not measured: do not use this material for moisture buffering studies until real values are given.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>none</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Céline TOURREILLES, EDF (2013)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the ExtCoating material record.</li>
</ul>
</html>"));
