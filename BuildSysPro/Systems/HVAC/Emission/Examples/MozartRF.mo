within BuildSysPro.Systems.HVAC.Emission.Examples;
model MozartRF
extends Modelica.Icons.Example;
  Modelica.Units.NonSI.Time_hour hour=time/3600;
  Modelica.Units.NonSI.Time_minute minute=time/60;
  Modelica.Units.SI.Energy ConsoEau;

  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile
    annotation (Placement(transformation(extent={{-100,-20},{-80,0}})));
  Building.Zones.HeatTransfer.ZoneCrawlSpaceGlazedInternalPartitions maison(
    hextv=25,
    hintv=7.7,
    Splaf=100.86,
    hplaf=10,
    hintplaf=10,
    Splanch=100.86,
    hplanch=5.88,
    albedo=0.2,
    alpha=0.6,
    S2nv=18.5,
    S3nv=26.75,
    S4nv=16.5,
    S1v=5,
    S2v=2,
    S3v=4,
    S4v=4,
    U=1.43,
    tau=0.544,
    S1nv=25.75,
    Vair=252.15,
    PlancherActif=2,
    hRef=7.7,
    hCleg=7.7,
    bCombles=0.1,
    bVS=0.1,
    hintplanch=11,
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.Before1974.Door
      CaracParoiVert,
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.Before1974.AtticWall
      CaracPlaf,
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.Before1974.Floor
      CaracPlanch,
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.SupportingWall
      caracRef,
    redeclare
      BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing.PartitionWall
      caracCleg)
    annotation (Placement(transformation(extent={{-42,-36},{24,8}})));
  Modelica.Blocks.Sources.RealExpression ReseauHydraulique[2](y={313.15,if
        maison.T_int.T > 293.15 then 0 else 0.02})
    annotation (Placement(transformation(extent={{-100,-44},{-80,-24}})));
equation
der(ConsoEau) =4180*maison.WaterIn[2]*(maison.WaterIn[1] - maison.WaterOut[1]);

  connect(meteofile.G, maison.G) annotation (Line(
      points={{-81,-12},{-66,-12},{-66,-20},{-26.6,-20},{-26.6,-3}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(meteofile.T_dry, maison.T_ext) annotation (Line(
      points={{-81,-7},{-62,-7},{-62,5.8},{-26.6,5.8}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(ReseauHydraulique.y, maison.WaterIn) annotation (Line(
      points={{-79,-34},{-52,-34},{-52,-36},{-31,-36}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(graphics),
    experiment(StopTime=3.1536e+007, Interval=3600),
    __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p>Use example of the Mozart building with a heated floor.</p>
<p>Note: The use of the b coefficient to calculate the air temperature in the crawl space has an effect on the heat flows passing through the floor.</p>
<p>Model validated - Hubert Blervaque - June 2012</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hubert BLERVAQUE, EDF (2012)<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Aurélie Kaemmerlen 07/2012 - Model modified with the new thermal zones integrating the possibility of integrating a heated floor</p>
<p>Aurélie Kaemmerlen 10/2012 - Modification of the hintplanch value from 5.88 to 11 (more realistic value)</p>
</html>"));
end MozartRF;
