within BuildSysPro.Utilities.Data.SolidsIAQ;
record PlasterBoard =
                Materials (
                        solid= BuildSysPro.Utilities.Data.Solids.PlasterBoard(), sorpslope=0.0661, delta=3E-11) annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>PlasterBoard: Record <a href=\"modelica://BuildSysPro.Utilities.Data.SolidsIAQ.Materials\">Materials</a> used by the surface interactions.</p>
<ul>
<li><code>solid</code>: <code>BuildSysPro.Utilities.Data.Solids.PlasterBoard()</code> (only its density is used);</li>
<li><code>sorpslope</code> = 0.0661 kg/kg, <code>delta</code> = 3&middot;10<sup>-11</sup> kg/(m&middot;s&middot;Pa).</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Select it in <code>Mat</code> of <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>, or in <code>Mat_int</code> / <code>Mat_ext</code> of <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>, <code>Mat_int</code> of <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.FloorOnSlabIAQ\">FloorOnSlabIAQ</a> and <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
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
<li>2024, Hasan Sayegh: Initial implementation of the PlasterBoard material record.</li>
</ul>
</html>"));
