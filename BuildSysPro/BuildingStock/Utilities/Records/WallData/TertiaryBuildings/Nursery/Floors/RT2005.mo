within BuildSysPro.BuildingStock.Utilities.Records.WallData.TertiaryBuildings.Nursery.Floors;
record RT2005 =
  BuildSysPro.Utilities.Icons.Floor (
    n=4,
    m={3,2,1,1},
    e={0.20,0.10,0.0125,0.05},
    mat={BuildSysPro.Utilities.Data.Solids.Concrete(),
         BuildSysPro.Utilities.Data.Solids.ExtrudedPolystyrene30(),
         BuildSysPro.Utilities.Data.Solids.MineralFibre(),
         BuildSysPro.Utilities.Data.Solids.AeratedConcreteBlock()},
    positionIsolant={0,1,0,1}) "Nursery floor according to RT2005"
  annotation (Icon(graphics), Documentation(info="<html>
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
