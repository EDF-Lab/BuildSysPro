within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingDataGAUGUIN;
record GauguinInterZoneDay =
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingType
    (
    NbNiveaux=1,
    hSP=2.5,
    Su=54.78,
    renouvAir = 2.4,
    pontsThermiques=15.58,
    MurExtNord=false,
    MurExtEst=false,
    MurExtSud=true,
    MurExtOuest=true,
    PorteEntree=false,
    MurSurLocal=true,
    MurRefend=false,
    SurfacePlancherHaut=54.78,
    SurfacePlancherBas=54.78,
    SurfacePlancherInt=0.0,
    SurfaceMursNord=0.0,
    SurfaceMursEst=0.0,
    SurfaceMursSud=17.01,
    SurfaceMursOuest=14.5,
    SurfacePorteEntree=0.0,
    SurfaceMursMitoyen=15.75,
    SurfaceMurslocal=14.5,
    SurfaceMursRefend=0.0,
    bMurSurLocal=0.1,
    bPlancherHaut=0.1,
    bPlancherBas=0.1,
    VitrToit=false,
    VitrNord=false,
    VitrEst=false,
    VitrSud=true,
    VitrOuest=false,
    SurfaceVitreeToit=0.0,
    SurfaceVitreeNord=0.0,
    SurfaceVitreeEst=0.0,
    SurfaceVitreeSud=7.05,
    SurfaceVitreeOuest=0.0) "Gauguin day zone intermediate floor"
                                            annotation (Documentation(revisions="<html>
</html>",
        info="<html>
<p><i><b>Gauguin (apartment) day zone on intermediate floor record for the <code>GenericBox</code> building model</b></i></p>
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
