within BuildSysPro.EnergyUsage.Examples.PV_Grid_EV;
model PV_GRID_EV_reve

    extends Modelica.Icons.Example;

 Real a;
 Real V_real;
 Real V_ther;
 Real SOC_VE;
 Real P_V2H;
 Real E;
 Real T;
 Real X;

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
  BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components.Road road
    annotation (Placement(transformation(extent={{-46,-88},{-8,-54}})));
  BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components.Environment
    environment annotation (Placement(transformation(extent={{24,64},{66,92}})));
  BuildSysPro.BoundaryConditions.Weather.Meteofile meteofile(TypeMeteo=2, pth=
        ModelicaServices.ExternalReferences.loadResource(
        "modelica://BuildSysPro/Resources/Donnees/Meteos/RT2012/H3.txt"))
    annotation (Placement(transformation(extent={{-140,56},{-116,82}})));
  BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components.Grid grid
    annotation (Placement(transformation(extent={{-136,-80},{-100,-48}})));
  BuildSysPro.EnergyUsage.EV.DetailedModel.EV_Assembled eV_Assembled_reverse( Battery_V2H=true)
    annotation (Placement(transformation(extent={{28,-10},{96,30}})));
protected
  BuildSysPro.Systems.Solar.PV.BasicModels.PVPanelSimplified pVPanelSimplified_1_1(
    incl=30,
    azimut=0,
    redeclare
      BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.TechnoCrystallineSilicon
      technoPV,
    eta_STC=0.18,
    mu_T=-0.48,
    surface=6) annotation (Placement(transformation(extent={{-32,40},{-2,72}})));
  BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components.load_curve_house
    courbe_charge_maison(
    Maison_1=false,
    Maison_2=true,
    combiTimeTable1(fileName=
         Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/scenario_courbe_charge_1.txt")),
    combiTimeTable2(fileName=
         Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/scenario_courbe_charge_2.txt")))
    annotation (Placement(transformation(extent={{-124,-22},{-54,32}})));

equation
  if eV_Assembled_reverse.SOC>0.2 then
    V_real=eV_Assembled_reverse.velocity_Scenarios.Velocity;
    a=0;
  else
    V_real=0;
    a=1;
  end if;
  V_ther=eV_Assembled_reverse.velocity_Scenarios.Velocity;
  SOC_VE=eV_Assembled_reverse.SOC;
  P_V2H=eV_Assembled_reverse.battery_reverse1.P_ev_House;
 der(E)=P_V2H/3600/1000;
 T=eV_Assembled_reverse.battery_reverse1.Self_consumption_ratio;
 X=eV_Assembled_reverse.battery_reverse1.E_house;

  Cost_EV_borne=eV_Assembled_reverse.battery_reverse1.Cost_bornes_VE;
  E_VE=eV_Assembled_reverse.battery_reverse1.E_consumption_EV;
  E_Pv_Surplus=eV_Assembled_reverse.battery_reverse1.E_surplus;
  E_house=eV_Assembled_reverse.battery_reverse1.E_grid_used;
  Cost_House_grid=E_house*0.156;
  Revenue_PV_grid=E_Pv_Surplus*0.10;
  Self_production1=eV_Assembled_reverse.battery_reverse1.Self_production_ratio1;
  Self_production2=eV_Assembled_reverse.battery_reverse1.Self_production_ratio2;
  t1=Self_production1*eV_Assembled_reverse.battery_reverse1.E_house*0.156;
  t2=Self_production2*(eV_Assembled_reverse.battery_reverse1.E_house+E_VE)*0.156;

 connect( environment.Density,eV_Assembled_reverse. density) annotation (
      Line(points={{55.5,82.2},{72,82.2},{72,25}},         color={0,0,127}));

  connect(environment.Temperature_T,eV_Assembled_reverse. Temp) annotation (
     Line(points={{55.5,76.6},{64,76.6},{64,25}},         color={0,0,127}));
  connect(grid.P_grid,eV_Assembled_reverse. Grid_power) annotation (Line(
        points={{-105.4,-56},{-10,-56},{-10,36},{56,36},{56,25}},
        color={0,0,127}));
  connect(road.Angle_V,eV_Assembled_reverse. angle) annotation (Line(points={{-13.7,
          -76.1},{52,-76.1},{52,-5}},               color={0,0,127}));
  connect(road.Altitude,eV_Assembled_reverse. alt) annotation (Line(points={{-13.7,
          -69.3},{68,-69.3},{68,-5}},                color={0,0,127}));
  connect(road.Friction_Crr,eV_Assembled_reverse. friction) annotation (
      Line(points={{-13.7,-62.5},{60,-62.5},{60,-5}},  color={0,0,127}));
  connect(pVPanelSimplified_1_1.Pelec,eV_Assembled_reverse. pv_power)
    annotation (Line(points={{-3.5,48},{40,48},{40,25}},         color={0,0,
          127}));
  connect(pVPanelSimplified_1_1.prod_kWh,eV_Assembled_reverse. prod_pv)
    annotation (Line(points={{-3.5,43.2},{48,43.2},{48,25}},         color=
          {0,0,127}));
  connect(meteofile.T_sky, pVPanelSimplified_1_1.T_ciel) annotation (Line(
        points={{-117.2,80.7},{-58,80.7},{-58,84},{-14,84},{-14,67.2}},
        color={191,0,0}));
  connect(meteofile.T_dry, pVPanelSimplified_1_1.T_ext) annotation (Line(
        points={{-117.2,72.9},{-54,72.9},{-54,78},{-20.3,78},{-20.3,67.2}},
        color={191,0,0}));
  connect(meteofile.G, pVPanelSimplified_1_1.G) annotation (Line(points={{-117.2,
          66.4},{-52,66.4},{-52,56},{-29.6,56}},       color={0,0,127}));
  connect(meteofile.V, pVPanelSimplified_1_1.Vit) annotation (Line(points={{-117.2,
          62.5},{-42,62.5},{-42,62.4},{-30.8,62.4}},        color={0,0,127}));
  connect(pVPanelSimplified_1_1.Pelec, courbe_charge_maison.Pv_power)
    annotation (Line(points={{-3.5,48},{6,48},{6,38},{-96,38},{-96,29.3}},
        color={0,0,127}));
  connect(pVPanelSimplified_1_1.prod_kWh, courbe_charge_maison.Prod_pv)
    annotation (Line(points={{-3.5,43.2},{16,43.2},{16,34},{-82,34},{-82,
          29.3}}, color={0,0,127}));
  connect(courbe_charge_maison.Home_power,eV_Assembled_reverse. House_load)
    annotation (Line(points={{-69.75,0.41},{22,0.41},{22,34},{32,34},{32,25}},
                      color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{
            -160,-100},{100,100}})),                             Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-160,-100},{
            100,100}})));
end PV_GRID_EV_reve;
