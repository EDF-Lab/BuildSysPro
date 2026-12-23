within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.CollectiveHousing.BuildingDataGAUGUIN;
record Gauguin1974to1982 =
BuildingDataGAUGUIN.BuildingType(
    UvitrageAF=4.1,
    UvitrageSF=4.1,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.IntermediateFloor
      PlafondMitoyen,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.IntermediateFloor
      PlancherMitoyen,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.From1974to1982.Door
      Porte,
    redeclare parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.IntDoor
      PorteInt,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.From1974to1982.ExtWall
      MurExt,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.PartitionWall
      Cloisons,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.SupportingWall
      Refends,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.From1974to1982.LandingWall
      MurPalier,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.From1974to1982.ExtWall
      MurCage,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.From1974to1982.Ceiling
      PlafondImmeuble,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.From1974to1982.Floor
      PlancherImmeuble,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.CommonWall
      MurMitoyen,
    bLNC=0.10,
    bPlancher=0.80,
    bPlafond=1,
    ValeursK={0,0.28,0.28,0.12,0.25,0.25,0.27,0.27,0.27,0.27,0,0},
    TauPonts={1,1,1,0.1,1,1,0.4,0.1,0.4,0.1,0.1,1},
    ValeursKPlafond={0.23,0.04,0.04,0.04},
    ValeursKPlancher={0.22,0.35,0.35,0.27},
    TauPontsPlafond={1,1,1,1},
    TauPontsPlancher={1,0.80,0.80,0.8},
    PontsTh_Generique=18.39,
    PontsTh_Bas=13.58,
    PontsTh_Haut=8.01,
    renouvAir=0.703,
    hsExtVert=25,
    hsIntVert=7.69,
    hsExtHor=25,
    hsIntHorHaut=10)
  "Settings of Gauguin collective housing from 1974 to 1982" annotation (
    Documentation(info="<html>
<p><i><b>Record of Gauguin collective housing settings according to the date of construction</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>Site of the building stock library</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E10-1996-02908-FR_Catalogue-batiments-types.pdf\">de Montureux, C., François, C., & Lapenu, L. (1996). <i>Catalogue de logements-types</i>, H-E10-1996-02908-FR, EDF-DER.</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-00591-FR_Modelisation_d_un_batiment_collectif_type_sous_Modelica.pdf\">Gastiger, F. (2014). <i>Modélisation d'un bâtiment collectif type sous Modelica</i>, H-E13-2014-00591-FR, EDF R&D.</a></p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Frédéric Gastiger 01/2014</p>
<p>Validated model - Frédéric Gastiger 01/2014</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2014)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<p>Hasan Sayegh 06/2022 : adding parameters to be used in GauguinMulizone</p>
</html>"));
