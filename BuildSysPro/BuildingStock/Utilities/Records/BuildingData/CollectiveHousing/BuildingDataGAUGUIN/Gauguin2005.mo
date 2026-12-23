within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.CollectiveHousing.BuildingDataGAUGUIN;
record Gauguin2005 =
BuildingDataGAUGUIN.BuildingType(
    UvitrageAF=1.9,
    UvitrageSF=1.9,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.IntermediateFloor
      PlafondMitoyen,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.IntermediateFloor
      PlancherMitoyen,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.RT2005.Door
      Porte,
    redeclare parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.IntDoor
      PorteInt,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.RT2005.ExtWall
      MurExt,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.PartitionWall
      Cloisons,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.SupportingWall
      Refends,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.RT2005.LandingWall
      MurPalier,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.RT2005.ExtWall
      MurCage,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.RT2005.Ceiling
      PlafondImmeuble,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.RT2005.Floor
      PlancherImmeuble,
    redeclare replaceable parameter
      BuildSysPro.BuildingStock.Utilities.Records.WallData.CollectiveHousing.CommonWall
      MurMitoyen,
    bLNC=0.1,
    bPlancher=0.80,
    bPlafond=1,
    ValeursK={0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00,0.00},
    TauPonts={1,1,1,1,1,1,1,1,1,1,1,1},
    ValeursKPlafond={0.00,0.00,0.00,0.00},
    ValeursKPlancher={0.00,0.00,0.00,0.00},
    TauPontsPlafond={1,1,1,1},
    TauPontsPlancher={1,1,1,1},
    PontsTh_Generique=0.00,
    PontsTh_Bas=0.00,
    PontsTh_Haut=0.00,
    renouvAir=0.426,
    hsExtVert=25,
    hsIntVert=7.69,
    hsExtHor=25,
    hsIntHorHaut=10)
  "Settings of Gauguin collective housing RT2005" annotation (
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
<p style=\"color:red\">Warning : thermal bridges have been set to null because of a lack of data, it will be necessary to complete them when more details are available.</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Benoît Charrier, Philippe Petiot 06/2017</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Benoît CHARRIER, Philippe PETIOT, EDF (2017)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<p>Hasan Sayegh 06/2022 : adding parameters to be used in GauguinMulizone</p>
</html>"));
