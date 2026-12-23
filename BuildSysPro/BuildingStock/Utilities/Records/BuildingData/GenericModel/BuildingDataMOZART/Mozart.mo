within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingDataMOZART;
record Mozart =
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingType
    (
    NbNiveaux=1,
    hSP=2.5,
    Su=99.84,
    renouvAir = 2.4,
    pontsThermiques=22.16,
    MurExtNord=true,
    MurExtEst=true,
    MurExtSud=true,
    MurExtOuest=true,
    PorteEntree=true,
    MurSurLocal=true,
    MurRefend=true,
    SurfacePlancherHaut=99.84,
    SurfacePlancherBas=99.84,
    SurfacePlancherInt=0.0,
    SurfaceMursNord=28.33,
    SurfaceMursEst=16.37,
    SurfaceMursSud=22.79,
    SurfaceMursOuest=3.5,
    SurfacePorteEntree=2.04,
    SurfaceMursMitoyen=0.0,
    SurfaceMurslocal=14.25,
    SurfaceMursRefend=19.0,
    bMurSurLocal=0.75,
    bPlancherHaut=1.0,
    bPlancherBas=0.55,
    VitrToit=false,
    VitrNord=true,
    VitrEst=true,
    VitrSud=true,
    VitrOuest=true,
    SurfaceVitreeToit=0.0,
    SurfaceVitreeNord=2.42,
    SurfaceVitreeEst=3.88,
    SurfaceVitreeSud=5.92,
    SurfaceVitreeOuest=2.8) "Mozart"
           annotation (
    Documentation(revisions="<html>
</html>",
        info="<html>
<p><i><b>Mozart (individual housing) record for the <code>GenericBox</code> building model</b></i></p>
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
