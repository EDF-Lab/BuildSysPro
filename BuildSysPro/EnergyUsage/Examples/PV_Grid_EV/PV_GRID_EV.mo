within BuildSysPro.EnergyUsage.Examples.PV_Grid_EV;
model PV_GRID_EV

    extends Modelica.Icons.Example;
   Real Cost_EV_borne;
   Real E_VE;
   Real E_Pv_Surplus;
   Real E_house;
   Real Cost_House_grid;
   Real Revenue_PV_grid;
   Real Self_production1;
   Real Self_production2;
  Real t1 "energy savings 1";
  Real t2 "energy savings 2";


protected
  BuildSysPro.EnergyUsage.EV.DetailedModel.EV_Assembled eV_Assembled( Battery_V2H=false)
    annotation (Placement(transformation(extent={{28,-10},{96,30}})));
protected
  BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components.Road road
    annotation (Placement(transformation(extent={{-36,-96},{2,-62}})));
  BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components.Environment
    environment annotation (Placement(transformation(extent={{12,70},{54,98}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile(TypeMeteo=2, pth=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H3.txt"))
    annotation (Placement(transformation(extent={{-108,50},{-84,76}})));
  BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components.Grid grid
    annotation (Placement(transformation(extent={{-110,-98},{-64,-38}})));

protected
  BuildSysPro.Systems.Solar.PV.BasicModels.PVPanelSimplified pVPanelSimplified_1_1(
    incl=30,
    azimut=0,
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.TechnoCrystallineSilicon
      technoPV,
    eta_STC=0.18,
    mu_T=-0.48,
    surface=50)
    annotation (Placement(transformation(origin = {-4, 2}, extent = {{-36, 42}, {-2, 76}})));
public
  BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components.load_curve_house
    courbe_charge_maison(
    Maison_1=true,
    Maison_2=false,
    combiTimeTable2(fileName=
         Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/scenario_courbe_charge_2.txt")),
    combiTimeTable1(fileName=
         Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/scenario_courbe_charge_1.txt")))
    annotation (Placement(transformation(extent={{-132,-42},{-44,18}})));

equation
  Cost_EV_borne=eV_Assembled.battery.Cost_bornes_VE;
  E_VE=eV_Assembled.battery.E_consumption_EV;
  E_Pv_Surplus=eV_Assembled.battery.E_surplus;
  E_house=eV_Assembled.battery.E_grid_used;
  Cost_House_grid=E_house*0.156;
  Revenue_PV_grid=E_Pv_Surplus*0.10;
  Self_production1=eV_Assembled.battery.Self_production_ratio1;
  Self_production2=eV_Assembled.battery.Self_production_ratio2;
  t1=Self_production1*courbe_charge_maison.E_home*0.156;
  t2=Self_production2*(courbe_charge_maison.E_home+eV_Assembled.battery.E_consumption_EV)*0.156;



  connect(eV_Assembled.friction, road.Friction_Crr) annotation (Line(points={{60,-5},
          {60,-70.5},{-3.7,-70.5}},          color={0,0,127}));

  connect(road.Altitude, eV_Assembled.alt) annotation (Line(points={{-3.7,
          -77.3},{68,-77.3},{68,-5}},     color={0,0,127}));
  connect(eV_Assembled.angle, road.Angle_V) annotation (Line(points={{52,-5},
          {52,-84.1},{-3.7,-84.1}},        color={0,0,127}));
  connect(environment.Density, eV_Assembled.density) annotation (Line(
        points={{43.5,88.2},{72,88.2},{72,25}},       color={0,0,127}));
  connect(environment.Temperature_T, eV_Assembled.Temp) annotation (Line(
        points={{43.5,82.6},{64,82.6},{64,25}},       color={0,0,127}));
  connect(grid.P_grid, eV_Assembled.Grid_power) annotation (Line(points={{-70.9,
          -53},{28,-53},{28,36},{56,36},{56,25}},                 color={0,
          0,127}));
  connect(pVPanelSimplified_1_1.prod_kWh, eV_Assembled.prod_pv) annotation (
     Line(points={{-8,47},{-8,25},{48,25}},       color={0,0,127}));
  connect(pVPanelSimplified_1_1.Pelec, eV_Assembled.pv_power) annotation (
      Line(points={{-8,52.5},{-8,25},{40,25}},       color={0,0,127}));
  connect(meteofile.T_sky, pVPanelSimplified_1_1.T_ciel) annotation (Line(
        points={{-85.2,74.7},{-50,74.7},{-50,73},{-20,73}},
        color={191,0,0}));
  connect(meteofile.T_dry, pVPanelSimplified_1_1.T_ext) annotation (Line(
        points={{-85.2,66.9},{-46,66.9},{-46,73},{-27,73}},
        color={191,0,0}));
  connect(meteofile.G, pVPanelSimplified_1_1.G) annotation (Line(points={{-85.2,
          60.4},{-56,60.4},{-56,61},{-37,61}},       color={0,0,127}));
  connect(meteofile.V, pVPanelSimplified_1_1.Vit) annotation (Line(points={{-85.2,
          56.5},{-38,56.5},{-38,68},{-39,68}},        color={0,0,127}));
  connect(pVPanelSimplified_1_1.Pelec, courbe_charge_maison.Pv_power)
    annotation (Line(points={{-8,52.5},{-8,30},{-96.8,30},{
          -96.8,15}}, color={0,0,127}));
  connect(pVPanelSimplified_1_1.prod_kWh, courbe_charge_maison.Prod_pv)
    annotation (Line(points={{-8,47},{-8,24},{-79.2,24},{-79.2,
          15}}, color={0,0,127}));
  connect(courbe_charge_maison.Home_power, eV_Assembled.House_load)
    annotation (Line(points={{-63.8,-17.1},{-44,-17.1},{-44,14},{22,14},{22,
          34},{32,34},{32,25}},       color={0,0,127}));
      annotation(Dialog(group="General"),
      choices(choice=true "V2H battery", choice=false "Usage battery", radioButtons=true),
              Icon(coordinateSystem(preserveAspectRatio=false, extent={{
            -140,-100},{100,100}})),                             Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-140,-100},{
            100,100}})),
    experiment(
      StopTime=864000,
      Interval=3600, StartTime = 0, Tolerance = 1e-06));
end PV_GRID_EV;
