within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingDataHOTEL;
record Hotel2000 =
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingType
    (
    NbNiveaux=3,
    hSP=2.5,
    Su=1994,
    renouvAir = 2.64,
    pontsThermiques=0.0,
    MurExtNord=true,
    MurExtEst=true,
    MurExtSud=true,
    MurExtOuest=true,
    PorteEntree=false,
    MurSurLocal=false,
    MurRefend=true,
    SurfacePlancherHaut=665,
    SurfacePlancherBas=665,
    SurfacePlancherInt=1329,
    SurfaceMursNord=67,
    SurfaceMursEst=300,
    SurfaceMursSud=107,
    SurfaceMursOuest=343,
    SurfacePorteEntree=0.0,
    SurfaceMursMitoyen=0.0,
    SurfaceMurslocal=1.0,
    SurfaceMursRefend=300,
    bMurSurLocal=0.75,
    bPlancherHaut=1.0,
    bPlancherBas=0.55,
    VitrToit=false,
    VitrNord=false,
    VitrEst=true,
    VitrSud=false,
    VitrOuest=true,
    SurfaceVitreeToit=0.0,
    SurfaceVitreeNord=0.0,
    SurfaceVitreeEst=141,
    SurfaceVitreeSud=0.0,
    SurfaceVitreeOuest=135) "Hotel/Accommodation of 2000 m2"
  annotation (Documentation(revisions="<html>
</html>",
        info="<html>
<p><i><b>Hotel/Lodging (2000m²) record for the <code>GenericBox</code> building model</b></i></p>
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
