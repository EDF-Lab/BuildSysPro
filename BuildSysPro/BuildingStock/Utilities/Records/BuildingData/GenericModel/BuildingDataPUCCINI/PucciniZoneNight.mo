within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingDataPUCCINI;
record PucciniZoneNight =
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingType
    (
    NbNiveaux=1,
    hSP=2.5,
    Su=30.39,
    renouvAir = 1.0,
    pontsThermiques=10.79,
    MurExtNord=true,
    MurExtEst=false,
    MurExtSud=true,
    MurExtOuest=false,
    PorteEntree=false,
    MurSurLocal=true,
    MurRefend=false,
    SurfacePlancherHaut=30.39,
    SurfacePlancherBas=30.39,
    SurfacePlancherInt=0.0,
    SurfaceMursNord=13.25,
    SurfaceMursEst=0.0,
    SurfaceMursSud=8.1,
    SurfaceMursOuest=0.0,
    SurfacePorteEntree=0.0,
    SurfaceMursMitoyen=30.39,
    SurfaceMurslocal=66.72,
    SurfaceMursRefend=0.0,
    bMurSurLocal=0.01,
    bPlancherHaut=1.0,
    bPlancherBas=0.5,
    VitrToit=false,
    VitrNord=true,
    VitrEst=false,
    VitrSud=true,
    VitrOuest=false,
    SurfaceVitreeToit=0.0,
    SurfaceVitreeNord=2.7,
    SurfaceVitreeEst=0.0,
    SurfaceVitreeSud=1.35,
    SurfaceVitreeOuest=0.0) "Zone nuit Puccini"
  annotation (Documentation(revisions="<html>
</html>",
        info="<html>
<p><i><b>Puccini (apartment) night zone record for the <code>GenericBox</code> building model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-07623-FR_Etude_des_gisements_d_efficacite_energetique_active.pdf\">Gastiger, F. (2015). <i>Étude des gisements d'efficacité énergétique active: Potentiel de gains des solutions de gestion d'énergie dans le résidentiel</i> (Report No. <a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-07623-FR_Etude_des_gisements_d_efficacite_energetique_active.pdf\">H-E13-2014-07623-FR</a>). Moret-sur-Loing, FR: EDF R&D.</a></p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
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
