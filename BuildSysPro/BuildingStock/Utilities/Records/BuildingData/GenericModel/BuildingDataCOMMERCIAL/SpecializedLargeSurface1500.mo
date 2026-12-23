within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingDataCOMMERCIAL;
record SpecializedLargeSurface1500 =
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingType
    (
    NbNiveaux=1,
    hSP=5.0,
    Su=1450,
    renouvAir = 0.8,
    pontsThermiques=184.24,
    MurExtNord=true,
    MurExtEst=true,
    MurExtSud=false,
    MurExtOuest=true,
    PorteEntree=false,
    MurSurLocal=true,
    MurRefend=false,
    SurfacePlancherHaut=1380,
    SurfacePlancherBas=1450,
    SurfacePlancherInt=0.0,
    SurfaceMursNord=133,
    SurfaceMursEst=250,
    SurfaceMursSud=0.0,
    SurfaceMursOuest=250,
    SurfacePorteEntree=0.0,
    SurfaceMursMitoyen=145,
    SurfaceMurslocal=145,
    SurfaceMursRefend=0.0,
    bMurSurLocal=0.1,
    bPlancherHaut=1.0,
    bPlancherBas=0.5,
    VitrToit=true,
    VitrNord=true,
    VitrEst=false,
    VitrSud=false,
    VitrOuest=false,
    SurfaceVitreeToit=70,
    SurfaceVitreeNord=12,
    SurfaceVitreeEst=0.0,
    SurfaceVitreeSud=0.0,
    SurfaceVitreeOuest=0.0) "Specialized large surface 1450 m2"
  annotation (Documentation(revisions="<html>
</html>",
        info="<html>
<p><i><b>Specialized large surface (1450m²) record for the <code>GenericBox</code> building model</b></i></p>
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
