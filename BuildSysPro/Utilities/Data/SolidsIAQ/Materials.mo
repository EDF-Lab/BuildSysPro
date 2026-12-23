within BuildSysPro.Utilities.Data.SolidsIAQ;
record Materials

extends Modelica.Icons.Record;
  replaceable parameter BuildSysPro.Utilities.Records.GenericSolid solid annotation (choicesAllMatching=true);

  parameter Real sorpslope=0;
  parameter Real delta=0;
  parameter Real Emission[9] = fill(0, 9);

annotation(Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Materials is the record of the material of a surface in contact with the room air. It is used by the surface interactions <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a> (through <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.FloorOnSlabIAQ\">FloorOnSlabIAQ</a> and <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>):</p>
<ul>
<li><code>solid</code>: BuildSysPro thermal record of the material (&lambda;, &rho;, c). Only the density &rho; is used, for moisture buffering. The record also identifies the material (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Mati_to_j\">Mati_to_j</a>), to select its column in the adsorption and desorption coefficients <code>ka</code> and <code>kd</code>. The thermal behaviour of the wall is given by the wall model, not by this record.</li>
<li><code>sorpslope</code>: slope of the sorption curve du/d&phi; [kg/kg], i.e. water content of the material per unit of relative humidity (linear sorption curve).</li>
<li><code>delta</code>: water vapour permeability &delta; [kg/(m&middot;s&middot;Pa)].</li>
<li><code>Emission[9]</code>: emission of each pollutant by the material (6 gases, then 3 particle fractions). Not used by the models in the current version.</li>
</ul>
<p><code>sorpslope</code> and <code>delta</code> give the depth of the layers that store moisture (EMPD model, see <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>).</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>J. Woods, J. Winkler. Effective moisture penetration depth model for residential buildings: sensitivity analysis and guidance on model inputs. Energy and Buildings, 165, p. 216-232, 2018 (two-layer EMPD model).</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Use one of the materials of this package: ArgonGlass, Carpet, Concrete, ExtCoating, GalvanizedSteel, OSB, PlasterBoard, PlasticLam, VarnishedWood.</li>
<li>To add a material, see <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Mati_to_j\">Mati_to_j</a> (it must also be added to its list, and to <code>ka</code> and <code>kd</code>).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>Only Concrete and PlasterBoard have real hygric values; the other materials use <code>sorpslope = 1</code> and <code>delta = 1</code>, which are placeholder values.</li>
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
<li>2024, Hasan Sayegh: Initial implementation of the Materials base record.</li>
</ul>
</html>"));
end Materials;
