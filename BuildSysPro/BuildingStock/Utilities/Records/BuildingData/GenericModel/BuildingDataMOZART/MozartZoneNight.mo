within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingDataMOZART;
record MozartZoneNight =
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingType
    (
    NbNiveaux=1,
    hSP=2.5,
    Su=32.2,
    renouvAir = 2.4,
    pontsThermiques=7.14,
    MurExtNord=true,
    MurExtEst=true,
    MurExtSud=true,
    MurExtOuest=false,
    PorteEntree=false,
    MurSurLocal=false,
    MurRefend=false,
    SurfacePlancherHaut=32.2,
    SurfacePlancherBas=32.2,
    SurfacePlancherInt=0.0,
    SurfaceMursNord=12.25,
    SurfaceMursEst=14.50,
    SurfaceMursSud=6.8,
    SurfaceMursOuest=0.0,
    SurfacePorteEntree=0.0,
    SurfaceMursMitoyen=37.63,
    SurfaceMurslocal=1.0,
    SurfaceMursRefend=0.0,
    bMurSurLocal=0.75,
    bPlancherHaut=1.0,
    bPlancherBas=0.5,
    VitrToit=false,
    VitrNord=true,
    VitrEst=true,
    VitrSud=true,
    VitrOuest=false,
    SurfaceVitreeToit=0.0,
    SurfaceVitreeNord=1.38,
    SurfaceVitreeEst=3.88,
    SurfaceVitreeSud=2.58,
    SurfaceVitreeOuest=0.0) "Zone nuit Mozart"
                     annotation (
    Documentation(revisions="<html>
</html>",
        info="<html>
<p><i><b>Mozart (individual housing) night zone record for the <code>GenericBox</code> building model</b></i></p>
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
