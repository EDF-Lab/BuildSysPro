within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingDataOFFICE;
record Office3000 =
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingType
    (
    NbNiveaux=3,
    hSP=3.0,
    Su=3300,
    renouvAir=0.75,
    pontsThermiques=345.66,
    MurExtNord=true,
    MurExtEst=true,
    MurExtSud=true,
    MurExtOuest=true,
    PorteEntree=false,
    MurSurLocal=true,
    MurRefend=false,
    SurfacePlancherHaut=1100,
    SurfacePlancherBas=1100,
    SurfacePlancherInt=1100,
    SurfaceMursNord=90.0,
    SurfaceMursEst=320.4,
    SurfaceMursSud=76,
    SurfaceMursOuest=320.4,
    SurfacePorteEntree=0.0,
    SurfaceMursMitoyen=0.0,
    SurfaceMurslocal=54,
    SurfaceMursRefend=0.0,
    bMurSurLocal=0.1,
    bPlancherHaut=1.0,
    bPlancherBas=0.8,
    VitrToit=false,
    VitrNord=true,
    VitrEst=true,
    VitrSud=true,
    VitrOuest=true,
    SurfaceVitreeToit=0.0,
    SurfaceVitreeNord=72,
    SurfaceVitreeEst=229.5,
    SurfaceVitreeSud=32,
    SurfaceVitreeOuest=229.5) "Office building of 3000 m2"
  annotation (Documentation(revisions="<html>
</html>",
        info="<html>
<p><i><b>Office building (3300m²) record for the <code>GenericBox</code> building model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E10-1996-02908-FR_Catalogue-batiments-types.pdf\">de Montureux, C., François, C., & Lapenu, L. (1996). <i>Catalogue de logements-types</i>, H-E10-1996-02908-FR, EDF-DER.</a></p>
<p>See also <a href=\"modelica://BuildSysPro.BuildingStock.Utilities.Records.BuildingData.TertiaryBuildings.BuildingDataOFFICE\">BuildingData.TertiaryBuildings.BuildingDataOFFICE</a> package.</p>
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
