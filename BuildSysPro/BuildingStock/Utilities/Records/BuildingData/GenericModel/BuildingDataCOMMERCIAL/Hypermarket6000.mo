within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingDataCOMMERCIAL;
record Hypermarket6000 =
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingType
    (
    NbNiveaux=1,
    hSP=6.0,
    Su=6400,
    renouvAir = 0.8,
    pontsThermiques=2020.36,
    MurExtNord=true,
    MurExtEst=true,
    MurExtSud=false,
    MurExtOuest=true,
    PorteEntree=false,
    MurSurLocal=true,
    MurRefend=false,
    SurfacePlancherHaut=5952,
    SurfacePlancherBas=6400,
    SurfacePlancherInt=0.0,
    SurfaceMursNord=456,
    SurfaceMursEst=480,
    SurfaceMursSud=0.0,
    SurfaceMursOuest=480,
    SurfacePorteEntree=0.0,
    SurfaceMursMitoyen=0.0,
    SurfaceMurslocal=145,
    SurfaceMursRefend=0.0,
    bMurSurLocal=0.1,
    bPlancherHaut=1.0,
    bPlancherBas=1.0,
    VitrToit=true,
    VitrNord=true,
    VitrEst=false,
    VitrSud=false,
    VitrOuest=false,
    SurfaceVitreeToit=448,
    SurfaceVitreeNord=24.0,
    SurfaceVitreeEst=0.0,
    SurfaceVitreeSud=0.0,
    SurfaceVitreeOuest=0.0) "Hypermarket 6400 m2"
  annotation (Documentation(revisions="<html>
</html>",
        info="<html>
<p><i><b>Hypermarket (6400m²) record for the <code>GenericBox</code> building model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E10-1996-02908-FR_Catalogue-batiments-types.pdf\">de Montureux, C., François, C., & Lapenu, L. (1996). <i>Catalogue de logements-types</i>, H-E10-1996-02908-FR, EDF-DER.</a></p>
<p>See also <a href=\"modelica://BuildSysPro.BuildingStock.Utilities.Records.BuildingData.TertiaryBuildings.BuildingDataCOMMERCIAL\">BuildingData.TertiaryBuildings.BuildingDataCOMMERCIAL</a> package.</p>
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
