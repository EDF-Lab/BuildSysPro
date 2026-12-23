within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.IndividualHousing.BuildingDataMOZART;
record Mozart2020 =
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.IndividualHousing.BuildingDataMOZART.BuildingType
    (
    redeclare replaceable parameter
      WallData.IndividualHousing.RE2020.AtticWall ParoiSousCombles,
    redeclare replaceable parameter WallData.IndividualHousing.RE2020.Door
                                                 Porte,
    redeclare replaceable parameter WallData.IndividualHousing.RE2020.Floor
                                                  PlancherBas,
    redeclare replaceable parameter
      WallData.IndividualHousing.RE2020.ExtWall Mur,
    redeclare replaceable parameter WallData.IndividualHousing.PartitionWall
      Cloisons,
    redeclare replaceable parameter WallData.IndividualHousing.RE2020.SupportingWall
      Refends,
    redeclare replaceable parameter WallData.IndividualHousing.InteriorDoor
      PorteInt,
    alphaExt=0.6,
    eps=0.9,
    UvitrageAF=1.2,
    UvitrageSF=1.3,
    transmissionMenuiserieFenetres=0.71,
    transmissionMenuiseriePortesFenetres=0.71,
    eps_vitrage=0.9,
    renouvAir=0.08,
    ValeursK={0.02,0.04,0.07,0.00,0.00,0.05,0.00,0.00,0.15},
    TauPonts={1,1,1,1,1,1,1,1,1},
    bLNC=1,
    bPlancher=1,
    bSousCombles=1)
  "Settings of Mozart individual housing best available technology 2020"
  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>Detail of thermal bridge vectors :</p>
<ul>
<li>TauPonts[1] and ValeursK[1] : exterior wall / exterior wall</li>
<li>TauPonts[2] and ValeursK[2] : exterior wall / supporting wall</li>
<li>TauPonts[3] and ValeursK[3] : exterior wall / floor</li>
<li>TauPonts[4] and ValeursK[4] : floor / crawlspace</li>
<li>TauPonts[5] and ValeursK[5] : supporting wall / floor</li>
<li>TauPonts[6] and ValeursK[6] : exterior wall / attic wall</li>
<li>TauPonts[7] and ValeursK[7] : attic wall / attic</li>
<li>TauPonts[8] and ValeursK[8] : door</li>
<li>TauPonts[9] and ValeursK[9] : windows</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p style=\"color:red\">Warning : There's no internal doors in this description.</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Kods GRISSA NACIB 03/2023</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kods GRISSA NACIB, EDF (2023)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
</html>"));
