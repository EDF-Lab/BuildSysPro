within BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions;
function Mati_to_j
  input BuildSysPro.Utilities.Data.SolidsIAQ.Materials Mat1;
      output Integer j;
protected
  constant BuildSysPro.Utilities.Data.SolidsIAQ.Materials TousMat[9]={
      BuildSysPro.Utilities.Data.SolidsIAQ.ExtCoating(),
      BuildSysPro.Utilities.Data.SolidsIAQ.Concrete(),
      BuildSysPro.Utilities.Data.SolidsIAQ.PlasterBoard(),
      BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood(),
      BuildSysPro.Utilities.Data.SolidsIAQ.GalvanizedSteel(),
      BuildSysPro.Utilities.Data.SolidsIAQ.ArgonGlass(),
      BuildSysPro.Utilities.Data.SolidsIAQ.OSB(),
      BuildSysPro.Utilities.Data.SolidsIAQ.PlasticLam(),
      BuildSysPro.Utilities.Data.SolidsIAQ.Carpet()} "Vector of all materials";
algorithm
  j := 0;
  //Calculation of j
  for i in 1:9 loop
    if Mat1.solid.lambda==TousMat[i].solid.lambda and Mat1.solid.rho==TousMat[i].solid.rho and Mat1.solid.c==TousMat[i].solid.c then
      j := i;
      break;
    end if;
  end for;
  assert(j > 0, "Material was not found in the list of 9 reference materials in Mati_to_j (TousMat). Defaulting to PlasterBoard (j=3).", level = AssertionLevel.warning);
  if j == 0 then
    j := 3 "material by default = PlasterBoard";
  end if;
      annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Gives the index <code>j</code> of the material <code>Mat1</code> in the list of the 9 materials below. In <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>, <code>j</code> selects the column of the adsorption and desorption coefficients <code>ka</code> and <code>kd</code> (one column per material).</p>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>j</h4></p></td>
<td><p align=\"center\"><h4>Material (BuildSysPro.Utilities.Data.SolidsIAQ)</h4></p></td>
</tr>
<tr>
<td><p>1</p></td>
<td><pre>ExtCoating()</pre></td>
</tr>
<tr>
<td><p>2</p></td>
<td><pre>Concrete()</pre></td>
</tr>
<tr>
<td><p>3</p></td>
<td><pre>PlasterBoard()</pre></td>
</tr>
<tr>
<td><p>4</p></td>
<td><pre>VarnishedWood()</pre></td>
</tr>
<tr>
<td><p>5</p></td>
<td><pre>GalvanizedSteel()</pre></td>
</tr>
<tr>
<td><p>6</p></td>
<td><pre>ArgonGlass()</pre></td>
</tr>
<tr>
<td><p>7</p></td>
<td><pre>OSB()</pre></td>
</tr>
<tr>
<td><p>8</p></td>
<td><pre>PlasticLam()</pre></td>
</tr>
<tr>
<td><p>9</p></td>
<td><pre>Carpet()</pre></td>
</tr>
</table>
<p><br>The material is identified by comparing its thermal conductivity, density and specific heat with those of the 9 materials. If none matches, a warning is issued and <code>j</code> = 3 (PlasterBoard).</p>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<p>To add a material:</p>
<ol>
<li>create its record in <code>BuildSysPro.Utilities.Data.SolidsIAQ</code>;</li>
<li>add it at the end of the list <code>TousMat</code> in this function (and change the size 9 to 10);</li>
<li>add one column (one value per gas) to <code>ka</code> and <code>kd</code> in <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>, and in the models that pass these matrices (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.FloorOnSlabIAQ\">FloorOnSlabIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>).</li>
</ol>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>A material that is not in the list triggers a warning and gets the coefficients of PlasterBoard.</li>
<li>Two materials with the same conductivity, density and specific heat get the same index (the first one in the list).</li>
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
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the AirWallInteractions model.</li>
</ul>
</html>"));
end Mati_to_j;
