within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingDataEDUCATION;
record Education1500 =
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingType
    (
    NbNiveaux=2,
    hSP=2.7,
    Su=1521,
    renouvAir = 2.64,
    pontsThermiques=0.0,
    MurExtNord=true,
    MurExtEst=true,
    MurExtSud=true,
    MurExtOuest=true,
    PorteEntree=false,
    MurSurLocal=false,
    MurRefend=true,
    SurfacePlancherHaut=760.5,
    SurfacePlancherBas=760.5,
    SurfacePlancherInt=760.5,
    SurfaceMursNord=68,
    SurfaceMursEst=111,
    SurfaceMursSud=121,
    SurfaceMursOuest=108,
    SurfacePorteEntree=0.0,
    SurfaceMursMitoyen=0.0,
    SurfaceMurslocal=0.0,
    SurfaceMursRefend=100,
    bMurSurLocal=0.75,
    bPlancherHaut=1.0,
    bPlancherBas=0.5,
    VitrToit=false,
    VitrNord=true,
    VitrEst=false,
    VitrSud=true,
    VitrOuest=false,
    SurfaceVitreeToit=0.0,
    SurfaceVitreeNord=185,
    SurfaceVitreeEst=0,
    SurfaceVitreeSud=154,
    SurfaceVitreeOuest=0) "Education building of 1500 m2"
  annotation (Documentation(revisions="<html>
</html>",
        info="<html>
<p><i><b>Education building (1500m²) record for the <code>GenericBox</code> building model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Source: GT applicateur RT 2012, BET Champagne.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2009-03993-FR_Etude_du_coefficient_Bbio_pour_le_tertiaire.pdf\">Magnaudeix, V. (2010). <i>Étude du coefficient Bbio pour le tertiaire: Usages enseignement, hébergement, bureaux - GT applicateurs RT 2012</i> (Report No. <a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2009-03993-FR_Etude_du_coefficient_Bbio_pour_le_tertiaire.pdf\">H-E14-2009-03993-FR</a>). Moret-sur-Loing, FR: EDF R&D.</a></p>
<p><u><b>Instructions for use</b></u></p>
<p>Parameterization of the generic building model or thermal zone <code>BoiteGenerique</code> (GenericBox).</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Vincent Magnaudeix 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Vincent MAGNAUDEIX, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>"));
