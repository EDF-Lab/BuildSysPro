within BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.RE2020;
record Floor =
  BuildSysPro.Utilities.Icons.Floor (
    n=4,
    m={2,2,1,1},
    e={0.2,0.15,0.06,0.01},
    mat={BuildSysPro.Utilities.Data.Solids.SolidConcrete(),
         BuildSysPro.Utilities.Data.Solids.FloorWool(),
         BuildSysPro.Utilities.Data.Solids.Scraped(),
         BuildSysPro.Utilities.Data.Solids.FloorTile10()},
    positionIsolant={1,0,1,0}) "Floor Mozart best available technology RE2020"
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
