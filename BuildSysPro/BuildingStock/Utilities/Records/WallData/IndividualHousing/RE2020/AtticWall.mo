within BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.RE2020;
record AtticWall =
  BuildSysPro.Utilities.Icons.Ceiling (
    n=2,
    m={3,1},
    e={0.33,0.013},
    mat={BuildSysPro.Utilities.Data.Solids.GlassWool40(),
         BuildSysPro.Utilities.Data.Solids.PlasterBoard13()},
    positionIsolant={1,0}) "Attic wall Mozart best available technology RE2020"
                                                        annotation (
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Kods GRISSA NACIB (2023)</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kods GRISSA NACIB, EDF (2023)<br>
--------------------------------------------------------------</b></p>
</html>"));
