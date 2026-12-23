within BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.RE2020;
record SupportingWall =
  BuildSysPro.Utilities.Icons.VerticalInternalWall (
    n=3,
    m={1,2,1},
    e={0.013,0.20,0.013},
    mat={BuildSysPro.Utilities.Data.Solids.PlasterBoard13(),
         BuildSysPro.Utilities.Data.Solids.SolidConcrete(),
         BuildSysPro.Utilities.Data.Solids.PlasterBoard13()},
    positionIsolant={0,0,0}) "Supporting wall Mozart RE2020"
                                                     annotation (
    Icon(graphics), Documentation(info="<html>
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
