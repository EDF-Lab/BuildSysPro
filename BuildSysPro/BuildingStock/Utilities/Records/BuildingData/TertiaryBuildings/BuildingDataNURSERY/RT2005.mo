within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.TertiaryBuildings.BuildingDataNURSERY;
record RT2005 =
BuildSysPro.BuildingStock.Utilities.Records.BuildingData.TertiaryBuildings.BuildingDataNURSERY.BuildingType
    (
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.TertiaryBuildings.Nursery.Ceilings.RT2005
      Toiture,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.TertiaryBuildings.Nursery.Floors.RT2005
      Plancher,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.TertiaryBuildings.Nursery.ExtWalls.RT2005
      Mur,
    SH=365.2,
    Vair=1095.2,
    Smur={48,46.3,73.9,61.4},
    Svitre={6.3,8.0,2.0,14.5},
    k_vitre=2.092,
    R_volet=0.19,
    tau_volet=1,
    renouvAir=1.04,
    Inf=0.2,
    Occ=52,
    Info=9861,
    Ecl=5479,
    Div=0,
    Pnom=22700,
    G=95.02) "Parameters characterizing a nursery RT2005"   annotation (
    Documentation(info="<html>
<p><u><b>Assumptions and equations</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>Typical buildings library website</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E10-1996-02908-FR_Catalogue-batiments-types.pdf\">de Montureux, C., François, C., & Lapenu, L. (1996). <i>Catalogue de logements-types</i>, H-E10-1996-02908-FR, EDF-DER.</a></p>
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
