within BuildSysPro.BuildingStock.Utilities.Records.WallData.TertiaryBuildings.Nursery.Ceilings;
record RT2005 =
  BuildSysPro.Utilities.Icons.Ceiling (
    n=3,
    m={1,2,1},
    e={0.01,0.15,0.01},
    mat={BuildSysPro.Utilities.Data.Solids.Slate(),
         BuildSysPro.Utilities.Data.Solids.MineralWool36(),
         BuildSysPro.Utilities.Data.Solids.GypsumPlastering()},
    positionIsolant={1,0,1}) "Nursery roof"
  annotation (Icon(graphics),
                        Documentation(revisions="<html>
<p>The values are not exact.</p>
</html>", info="<html>
<p><u><b>Assumptions and equations</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>Typical buildings library website</p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>none</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Florian Pichard 07/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Florian PICHARD, EDF (2015)<br>
--------------------------------------------------------------</b></p>
</html>"));
