within BuildSysPro.Systems.Solar.Hybrid.BaseClasses;
model PortionPV_T_Covered "slice of covered PV_T (one tube)"

  // PV-T installation parameters

  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "inclination of the PV panel with respect to the horizontal (0° upwards, 180° towards the ground)";
  parameter Modelica.Units.NonSI.Angle_deg azimut=0
    "azimuth of the PV panel - orientation with respect to the South (S=0°, E=-90°, W=90°, N=180°)";

  // PV-T panel characteristics

  parameter Modelica.Units.SI.Length longueur=1.4 "length of the PV-T";
  parameter Modelica.Units.SI.Length largeur=0.7 "width of the PV-T";

    //PV part
  parameter Boolean prod_elec=true
    "true = thermal + elec hybrid; false = thermal only";
  replaceable parameter
    BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    technoPV "choice of PV technology";
  parameter Real eta_STC=0.12
    "(electrical) efficiency under STC conditions (1000W/m², 25°C) of the PV panel";
  parameter Real mu_T=-0.5 "Temperature coefficient on efficiency %/K";
  parameter Integer salete=0
    "0 - Clean panels, 1 - Slightly dirty panels, 2 - Moderately dirty panels, 3 - Very dirty panels";

    //Optical part
  parameter Modelica.Units.SI.RefractiveIndex n=1.526
    "refractive index of glass";

    //Thermal part

  parameter Modelica.Units.SI.Emissivity eps_glass=0.88
    "emissivity of the glass cover";
  parameter Modelica.Units.SI.Length e=0.025
    "distance between the glass cover and the absorber";
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer transfert_PV_plaque=700
    "heat transfer coefficient between the back of the PV and the metal plate";
  parameter Modelica.Units.SI.ThermalConductivity k=400
    "conductivity of the rear metal plate of the PV-T";
  parameter Modelica.Units.SI.Length delta=0.0002
    "thickness of the rear metal plate of the PV-T";
  parameter Integer nb_tubes=8 "number of tubes";
  parameter Modelica.Units.SI.Length d=0.01 "tube diameter";
  parameter Modelica.Units.SI.ThermalInsulance R_isolant=1.13
    "thermal resistance of the insulator";

  // Discretization characteristics

  parameter Integer n_tranches=10
    "number of discretization slices per tube";

  // Advanced fluid mechanics parameters

  parameter Modelica.Units.SI.LinearTemperatureCoefficient beta_air=1/323.15
    "volumetric thermal expansion coefficient of the air gap";
  parameter Modelica.Units.SI.KinematicViscosity nu_air=0.7*2.545*10^(-5)
    "kinematic viscosity coefficient of the air gap";
  parameter Modelica.Units.SI.ThermalDiffusivity alpha_air=2.545*10^(-5)
    "thermal diffusivity coefficient of the air gap";
  parameter Modelica.Units.SI.ThermalConductivity k_air=0.02795
    "thermal conductivity of the air gap";

  parameter Modelica.Units.SI.Density rho_fluide=985 "fluid density";
  parameter Modelica.Units.SI.KinematicViscosity nu_fluide=3.02*1.55*10^(-7)
    "kinematic viscosity coefficient of the fluid";
  parameter Modelica.Units.SI.ThermalDiffusivity alpha_fluide=1.55*10^(-7)
    "thermal diffusivity coefficient of the fluid";
  parameter Modelica.Units.SI.ThermalConductivity k_fluide=0.651
    "thermal conductivity of the fluid";
  parameter Modelica.Units.SI.SpecificHeatCapacity cp_fluide=4184
    "fluid heat capacity";

  // Internal variables
public
  Real flux_transmis;
  Real flux_thermique;
  Real qth "equalization of fluid enthalpy flows";

  constant Real coef36=1.0/3.6e6;

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_cover(T(start=
          293.15)) "glass cover temperature" annotation (
      Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={41,81}), iconTransformation(extent={{52,32},{60,40}})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput G[10]
    "Solar flux" annotation (Placement(transformation(extent={{-116,-16},{-84,
            16}}), iconTransformation(
        extent={{-16,-16},{16,16}},
        rotation=-90,
        origin={0,56})));
  BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.EfficiencyFunctionOfTemp
    rendementFctTemperature(eta_STC=eta_STC, mu_T=mu_T)
    annotation (Placement(transformation(extent={{-38,-10},{-18,10}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor temperatureSensor
    annotation (Placement(transformation(extent={{-2,16},{-10,24}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow2
    annotation (Placement(transformation(extent={{0,-6},{14,8}})));
  Modelica.Blocks.Interfaces.RealOutput Pelec "elec power (W)"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-96,-70}), iconTransformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={-60,-70})));

  BuildSysPro.BaseClasses.HeatTransfer.Components.HeatCapacitor heatCapacitor(C=
        technoPV.cp_surf*longueur*largeur/(n_tranches*nb_tubes))
    annotation (Placement(transformation(extent={{28,-4},{48,16}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_cellule(T(start=
          333.15)) "cells temperature" annotation (Placement(
        transformation(extent={{74,-6},{86,6}}), iconTransformation(extent={{60,
            -10},{80,10}})));
  Modelica.Blocks.Sources.RealExpression realExpression(y=flux_thermique);
  Modelica.Blocks.Interfaces.RealOutput prod_kWh "elec production (kWh)"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-80,-70}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-30,-70})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ControlledThermalConductor
    conductanceCommandee annotation (Placement(transformation(
        extent={{-7,-7},{7,7}},
        rotation=90,
        origin={25,51})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.BodyRadiation bodyRadiation(Gr=
        longueur*largeur/(nb_tubes*n_tranches*(1/technoPV.eps_fg + 1/eps_glass
         - 1))) annotation (Placement(transformation(
        extent={{-7,-7},{7,7}},
        rotation=90,
        origin={55,51})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor temperatureSensor1;
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor temperatureSensor2;
  Modelica.Blocks.Math.MultiSum multiSum(nu=2, k={-1,1});
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalResistance thermalResistance(R=
        R_isolant*n_tranches*nb_tubes/(largeur*longueur)) annotation (Placement(
        transformation(
        extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={39,-37})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int
    "inside temperature - boundary condition" annotation (Placement(
        transformation(extent={{78,-56},{86,-48}}), iconTransformation(extent={
            {-4,-56},{4,-48}})));
  Modelica.Blocks.Interfaces.RealInput WaterIn[2]
    "Vector containing 1-the fluid temperature (K), 2-the flow rate (kg/s)"
    annotation (Placement(transformation(extent={{-28,-94},{0,-66}}),
        iconTransformation(extent={{-100,-34},{-80,-14}})));
  Modelica.Blocks.Interfaces.RealOutput WaterOut[2]
    "Vector containing 1-the fluid temperature (K), 2-the flow rate (kg/s)"
    annotation (Placement(transformation(extent={{66,-86},{78,-74}}),
        iconTransformation(extent={{80,-34},{100,-14}})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.HeatCapacitor heatCapacitor1(C=
        rho_fluide*cp_fluide*Modelica.Constants.pi*(d/2)^2*longueur/n_tranches)
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={56,-66})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow1
    annotation (Placement(transformation(extent={{24,-88},{32,-80}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor temperatureSensor3
    annotation (Placement(transformation(extent={{52,-92},{60,-84}})));
  Modelica.Blocks.Interfaces.RealOutput Pth
    "heat output (W thermal)"                                         annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-60,-70}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={30,-70})));
  Modelica.Blocks.Interfaces.RealOutput kWh_th
    "heat production (kWh thermal)"                                            annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-42,-70}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={58,-70})));
  Modelica.Blocks.Interfaces.RealInput V[2]
    "wind speed (m/s), wind direction (from 0° - North, 90° - East, 180° - South, 270° - West)"
                                                                                                        annotation (Placement(
        transformation(extent={{-114,74},{-86,102}}), iconTransformation(
          extent={{-100,66},{-70,96}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ciel
    "sky temperature" annotation (Placement(transformation(extent={{-100,
            44},{-88,56}}), iconTransformation(extent={{32,70},{52,90}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "outside temperature" annotation (Placement(transformation(extent={{-100,
            62},{-88,74}}), iconTransformation(extent={{-50,70},{-30,90}})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ExtLWR gLOextLinear(
    S=longueur*largeur/(nb_tubes*n_tranches),
    eps=eps_glass,
    incl=incl)
    annotation (Placement(transformation(extent={{-48,62},{-38,72}})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ExtConvection convection_ext(
    n=1,
    S=longueur*largeur/(nb_tubes*n_tranches),
    a=2.56,
    b=8.55) annotation (Placement(transformation(extent={{-52,82},{-40,94}})));
  Modelica.Blocks.Math.MultiSum multiSum1(
                                         nu=2, k={1,-1})     annotation (Placement(transformation(extent={{-2,-96},
            {4,-90}})));
  Modelica.Blocks.Math.MultiProduct multiProduct(nu=2)     annotation (Placement(transformation(extent={{8,-84},
            {14,-78}})));
  Modelica.Blocks.Math.Gain gain1(k=cp_fluide)
    annotation (Placement(transformation(extent={{16,-96},{24,-88}})));
  Thermal.efficacite_ailette efficacite_ailette1(
    k=k,
    delta=delta,
    surface=longueur*largeur/(n_tranches*nb_tubes),
    longueur=largeur/nb_tubes - d)
    annotation (Placement(transformation(extent={{-34,-32},{-20,-16}})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ControlledThermalConductor
    conductanceCommandee2 annotation (Placement(transformation(
        extent={{7,-7},{-7,7}},
        rotation=90,
        origin={23,-51})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor thermalConductor1(G=
        transfert_PV_plaque*longueur*largeur/(nb_tubes*n_tranches)) annotation (
     Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={39,-11})));
  Modelica.Blocks.Math.MultiSum multiSum2(     k={-1,1}, nu=2);
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor temperatureSensor5;
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.HeatFlowSensor heatFlowSensor1
    annotation (Placement(transformation(
        extent={{-5,5},{5,-5}},
        rotation=90,
        origin={39,29})));
  Thermal.ModificationDeFlux modificationDeFlux annotation (Placement(
        transformation(
        extent={{-4,4},{4,-4}},
        rotation=-90,
        origin={22,-34})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor thermalConductor2(G=k*
        longueur*largeur/(nb_tubes*n_tranches*delta)) annotation (Placement(
        transformation(
        extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={39,-23})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.HeatFlowSensor heatFlowSensor2
    annotation (Placement(transformation(
        extent={{5,5},{-5,-5}},
        rotation=90,
        origin={39,-49})));
  Modelica.Blocks.Math.MultiSum multiSum3(nu=2, k={1,1});
  Optics.GlassTransmission transmission_Verre(
    incl=incl,
    azimut=azimut,
    n=n) annotation (Placement(transformation(extent={{-76,10},{-56,30}})));
  BuildSysPro.Systems.Solar.PV.BaseClasses.Optics.PVTransmissionFactors
    facteursTransmission(
    incl=incl,
    azimut=azimut,
    salete=salete)
    annotation (Placement(transformation(extent={{-76,-10},{-56,10}})));
  BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXsurf fLUXsurf(
    azimut=azimut,
    incl=incl,
    diffus_isotrope=1,
    use_Albedo_in=false) annotation (Placement(transformation(
        extent={{7,-7},{-7,7}},
        rotation=180,
        origin={-71,-19})));
  Thermal.convection_lame_air convection_lame_air(
    incl=incl,
    e=e,
    beta=beta_air,
    nu=nu_air,
    alpha=alpha_air,
    k=k_air,
    surface=longueur*largeur/(n_tranches*nb_tubes))
    annotation (Placement(transformation(extent={{-10,40},{10,60}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor temperatureSensor6;
  Thermal.convection_tuyau convection_tuyau(
    longueur=longueur,
    d=d,
    rho=rho_fluide,
    nu=nu_fluide,
    alpha=alpha_fluide,
    k=k_fluide,
    surface=longueur*Modelica.Constants.pi*d/n_tranches)
    annotation (Placement(transformation(extent={{-10,-62},{10,-42}})));
  Modelica.Blocks.Math.Gain gain2(k=(largeur/nb_tubes - d))
    annotation (Placement(transformation(extent={{-16,-28},{-8,-20}})));
  Modelica.Blocks.Math.MultiSum multiSum4(
                                         nu=2, k={1,1})      annotation (Placement(transformation(extent={{-2,-28},
            {4,-22}})));
  Modelica.Blocks.Sources.RealExpression realExpression1(y=d)
    annotation (Placement(transformation(extent={{-16,-42},{-12,-30}})));
  Modelica.Blocks.Math.Gain gain3(k=(nb_tubes/largeur))
    annotation (Placement(transformation(extent={{8,-38},{16,-30}})));
equation
  flux_transmis =1.01*(fLUXsurf.FluxIncExt[2]*facteursTransmission.FT_B*
    transmission_Verre.FT_B + (fLUXsurf.FluxIncExt[1] - fLUXsurf.AzHSol[3])*
    facteursTransmission.FT_D*transmission_Verre.FT_D + fLUXsurf.AzHSol[3]*
    facteursTransmission.FT_A*transmission_Verre.FT_A);
  flux_thermique = (if prod_elec then (technoPV.alpha_tau_n - rendementFctTemperature.eta) else technoPV.alpha_tau_n)*
    longueur*largeur*flux_transmis/(n_tranches*nb_tubes);
  Pelec = if prod_elec then flux_transmis*longueur*largeur*rendementFctTemperature.eta/(n_tranches*nb_tubes) else 0;
  der(prod_kWh)=Pelec/(3600*1000);

  qth=WaterIn[2]*cp_fluide*(WaterIn[1] - temperatureSensor3.T);
  Pth=-qth;
  der(kWh_th)=Pth/coef36;

  connect(temperatureSensor.T, rendementFctTemperature.T) annotation (Line(
      points={{-10,20},{-28,20},{-28,6.2}},
      color={0,0,127},
      smooth=Smooth.None));

  connect(prescribedHeatFlow2.port, heatCapacitor.port) annotation (Line(
      points={{14,1},{27.35,1},{27.35,-2},{38,-2}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(prescribedHeatFlow2.port, temperatureSensor.port) annotation (
      Line(
      points={{14,1},{14,20},{-2,20}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(heatCapacitor.port, T_cellule) annotation (Line(
      points={{38,-2},{59.5,-2},{59.5,0},{80,0}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(realExpression.y, prescribedHeatFlow2.Q_flow);
  connect(bodyRadiation.port_b, T_cover) annotation (Line(
      points={{55,57.3},{55,70},{41,70},{41,81}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(conductanceCommandee.port_b, T_cover) annotation (Line(
      points={{25,57.3},{25,70},{41,70},{41,81}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(T_cover, temperatureSensor1.port);
  connect(T_cellule, temperatureSensor2.port);
  connect(temperatureSensor1.T, multiSum.u[1]);
  connect(temperatureSensor2.T, multiSum.u[2]);
  connect(WaterIn[2], WaterOut[2]) annotation (Line(
      points={{-14,-73},{10,-73},{10,-74},{32,-74},{32,-77},{72,-77}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(prescribedHeatFlow1.port, heatCapacitor1.port) annotation (Line(
      points={{32,-84},{48,-84},{48,-66}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(heatCapacitor1.port, temperatureSensor3.port) annotation (Line(
      points={{48,-66},{48,-76.5},{52,-76.5},{52,-88}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ciel, T_ciel) annotation (Line(
      points={{-94,50},{-94,50}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(gLOextLinear.Ts_ext, T_cover) annotation (Line(
      points={{-38.5,67},{0.75,67},{0.75,81},{41,81}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(T_ext, gLOextLinear.T_ext) annotation (Line(
      points={{-94,68},{-72,68},{-72,69},{-47.5,69}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ciel, gLOextLinear.T_sky) annotation (Line(
      points={{-94,50},{-71,50},{-71,65},{-47.5,65}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, convection_ext.port_a) annotation (Line(
      points={{-94,68},{-68,68},{-68,88},{-51.4,88}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(convection_ext.port_b, T_cover) annotation (Line(
      points={{-40.6,88},{0,88},{0,81},{41,81}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(V[1], convection_ext.v) annotation (Line(
      points={{-100,81},{-76,81},{-76,90.4},{-52,90.4}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(WaterIn[1], multiSum1.u[1]) annotation (Line(
      points={{-14,-87},{-6,-87},{-6,-91.95},{-2,-91.95}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(WaterIn[2], multiProduct.u[1]) annotation (Line(
      points={{-14,-73},{-2,-73},{-2,-79.95},{8,-79.95}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(multiSum1.y, multiProduct.u[2]) annotation (Line(
      points={{4.51,-93},{8,-93},{8,-82.05}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(multiProduct.y, gain1.u) annotation (Line(
      points={{14.51,-81},{14.51,-88.5},{15.2,-88.5},{15.2,-92}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain1.y, prescribedHeatFlow1.Q_flow) annotation (Line(
      points={{24.4,-92},{24.4,-88},{24.4,-84},{24,-84}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(temperatureSensor3.T, multiSum1.u[2]) annotation (Line(
      points={{60,-88},{60,-98},{-14,-98},{-14,-94.05},{-2,-94.05}},
      color={0,0,127},
      smooth=Smooth.None));

  connect(conductanceCommandee2.port_b, heatCapacitor1.port) annotation (
      Line(
      points={{23,-57.3},{34.5,-57.3},{34.5,-66},{48,-66}},
      color={255,0,0},
      smooth=Smooth.None));

  connect(heatCapacitor.port, thermalConductor1.port_a) annotation (Line(
      points={{38,-2},{39,-2},{39,-4},{39,-6.5}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(heatFlowSensor1.port_a, heatCapacitor.port) annotation (Line(
      points={{39,24},{39,12},{39,-2},{38,-2}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(conductanceCommandee.port_a, heatFlowSensor1.port_b) annotation (
      Line(
      points={{25,44.7},{25,38},{39,38},{39,34}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(bodyRadiation.port_a, heatFlowSensor1.port_b) annotation (Line(
      points={{55,44.7},{55,34},{39,34}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(modificationDeFlux.port_b, conductanceCommandee2.port_a) annotation (
      Line(
      points={{22,-37.6},{22,-44.7},{23,-44.7}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(thermalConductor1.port_b, thermalConductor2.port_a) annotation (Line(
      points={{39,-15.5},{39,-18.5}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(thermalConductor2.port_b, thermalResistance.port_a) annotation (Line(
      points={{39,-27.5},{39,-32.5}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(modificationDeFlux.port_a, thermalConductor2.port_b) annotation (Line(
      points={{22,-30.4},{24,-30.4},{24,-27.5},{39,-27.5}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(thermalConductor2.port_b, temperatureSensor5.port);
  connect(heatFlowSensor2.port_b, T_int) annotation (Line(
      points={{39,-54},{60,-54},{60,-52},{82,-52}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(thermalResistance.port_b, heatFlowSensor2.port_a) annotation (Line(
      points={{39,-41.5},{39,-44}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(heatFlowSensor2.Q_flow, multiSum3.u[1]) annotation (Line(
      points={{34,-49},{-64,-49},{-64,-14.1},{-48,-14.1}},
      color={0,0,127},
      smooth=Smooth.None,
      visible=false));
  connect(heatFlowSensor1.Q_flow, multiSum3.u[2]) annotation (Line(
      points={{34,29},{-66,29},{-66,-9.9},{-48,-9.9}},
      color={0,0,127},
      smooth=Smooth.None,
      visible=false));
  connect(temperatureSensor6.T, multiSum2.u[1]);
  connect(temperatureSensor5.T, multiSum2.u[2]) annotation (Line(
      points={{70,-26},{74,-26},{74,-24.1},{78,-24.1}},
      color={0,0,127},
      smooth=Smooth.None,
      visible=false));
  connect(multiSum2.y, efficacite_ailette1.y) annotation (Line(
      points={{91.02,-22},{96,-22},{96,-14},{-26,-14},{-26,-25.6},{-31.2,-25.6}},
      color={0,0,127},
      smooth=Smooth.None,
      visible=false));

  connect(multiSum3.y, efficacite_ailette1.Q) annotation (Line(
      points={{-34.98,-12},{-34,-12},{-34,-10},{-22,-10},{-22,-22.4},{-31.2,-22.4}},
      color={0,0,127},
      smooth=Smooth.None,
      visible=false));

  connect(G, transmission_Verre.G) annotation (Line(
      points={{-100,0},{-92,0},{-92,20},{-74,20}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(G, facteursTransmission.G) annotation (Line(
      points={{-100,0},{-74,0}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(G, fLUXsurf.G) annotation (Line(
      points={{-100,0},{-90,0},{-90,-19},{-78.7,-19}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(convection_lame_air.G, conductanceCommandee.G) annotation (Line(
      points={{10,50},{16,50},{16,51},{19.4,51}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(multiSum.y, convection_lame_air.deltaT);
  connect(T_ext, temperatureSensor6.port);
  connect(convection_tuyau.G, conductanceCommandee2.G) annotation (Line(
      points={{10,-52},{14,-52},{14,-51},{17.4,-51}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(WaterIn[2], convection_tuyau.debit) annotation (Line(
      points={{-14,-73},{-18,-73},{-18,-52},{-10,-52}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(temperatureSensor3.T, WaterOut[1]) annotation (Line(
      points={{60,-88},{66,-88},{66,-82},{72,-82},{72,-83}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(efficacite_ailette1.eff, gain2.u) annotation (Line(
      points={{-22.1,-24},{-16.8,-24}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain2.y, multiSum4.u[1]) annotation (Line(
      points={{-7.6,-24},{-4,-24},{-4,-23.95},{-2,-23.95}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(realExpression1.y, multiSum4.u[2]) annotation (Line(
      points={{-11.8,-36},{-2,-36},{-2,-26.05}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain3.y, modificationDeFlux.facteur) annotation (Line(
      points={{16.4,-34},{18,-34}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(multiSum4.y, gain3.u) annotation (Line(
      points={{4.51,-25},{4.51,-29.5},{7.2,-29.5},{7.2,-34}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
            100}}),      graphics),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}}), graphics={
        Text(
          extent={{-66,-78},{-52,-92}},
          lineColor={0,0,255},
          textString="Pelec"),
        Text(
          extent={{-36,-78},{-22,-92}},
          lineColor={0,0,255},
          textString="kWh"),
        Rectangle(
          extent={{-80,20},{80,-20}},
          lineColor={0,0,0},
          fillPattern=FillPattern.Solid,
          fillColor={95,95,95}),
        Text(
          extent={{-12,10},{14,-4}},
          lineColor={0,0,0},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.CrossDiag,
          textString="PV"),
        Rectangle(
          extent={{-80,-26},{80,-42}},
          lineColor={127,0,0},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.CrossDiag),
        Ellipse(
          extent={{-74,-20},{-68,-26}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255}),
        Ellipse(
          extent={{-56,-20},{-50,-26}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255}),
        Ellipse(
          extent={{-36,-20},{-30,-26}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255}),
        Ellipse(
          extent={{-16,-20},{-10,-26}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255}),
        Ellipse(
          extent={{4,-20},{10,-26}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255}),
        Ellipse(
          extent={{24,-20},{30,-26}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255}),
        Ellipse(
          extent={{44,-20},{50,-26}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255}),
        Ellipse(
          extent={{64,-20},{70,-26}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={0,0,255}),
        Rectangle(
          extent={{-80,40},{80,32}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Rectangle(extent={{-80,32},{80,20}}, lineColor={0,0,0}),
        Text(
          extent={{24,-80},{36,-88}},
          lineColor={0,0,255},
          textString="Pth"),
        Text(
          extent={{52,-78},{66,-92}},
          lineColor={0,0,255},
          textString="kWth")}),
    Documentation(info="<html>
<p><i><b>Glass-covered PV-T slice</b></i></p>
<p><br><u><b>Hypothesis and equations</b></u></p>
<p>This model takes into account:</p>
<ul>
<li>at the glass layer level:</li>
</ul>
<p>- long-wave radiative exchanges between the glass layer and the sky and environment</p>
<p>- wind-induced convective exchanges on the glass layer</p>
<p>- reflection losses</p>
<ul>
<li>at the air gap level:</li>
</ul>
<p>- natural convection</p>
<p>- long-wave exchanges between the two plates</p>
<p>- multiple reflections</p>
<ul>
<li>at the PV level:</li>
</ul>
<p>- reflection losses</p>
<p>- temperature-dependent efficiency</p>
<p>- thermal capacity of the PV</p>
<ul>
<li>at the PV-T exchanger level:</li>
</ul>
<p>- heat transfer coefficient between the back of the PV and the metal plate</p>
<p>- &quot;fin efficiency&quot; of the metal plate between two tubes</p>
<p>- forced convection of the fluid in the tubes</p>
<p>- thermal capacity of the fluid</p>
<p><br><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>Solar Engineering of Thermal processes, Duffie &amp; Beckmann, Wiley, 2006</p>
<p>Experimental development and simulation investigation of a Photovoltaic-Thermal hybrid solar collector, P. Dupeyrat, 2011</p>
<p><br><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 02/2014</p>
<p>Model partially validated experimentally</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>"));
end PortionPV_T_Covered;
