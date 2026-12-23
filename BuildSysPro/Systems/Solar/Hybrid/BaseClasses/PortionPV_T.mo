within BuildSysPro.Systems.Solar.Hybrid.BaseClasses;
model PortionPV_T "slice of PV_T (one tube)"

  // PV-T installation parameters

  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "inclination of the PV panel with respect to the horizontal (0° upwards, 180° towards the ground)";
  parameter Modelica.Units.NonSI.Angle_deg azimut=0
    "azimuth of the PV panel - orientation with respect to the South (S=0°, E=-90°, W=90°, N=180°)";

  // PV-T panel characteristics

  parameter Modelica.Units.SI.Length longueur=1.4 "length of the PV-T";
  parameter Modelica.Units.SI.Length largeur=0.7 "width of the PV-T";

  parameter Boolean couvert=true
    "true = glass cover; false = without cover";

    // PV section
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

    // Optical section
  parameter Modelica.Units.SI.RefractiveIndex n=1.526
    "refractive index of glass";

    // Thermal section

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

  // Discretization parameters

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

  parameter Modelica.Units.SI.Density rho_fluide=if couvert then 985 else 990
    "fluid density";
  parameter Modelica.Units.SI.KinematicViscosity nu_fluide=if couvert then 3.02
      *1.55*10^(-7) else 3.68*1.53*10^(-7)
    "kinematic viscosity coefficient of the fluid";
  parameter Modelica.Units.SI.ThermalDiffusivity alpha_fluide=if couvert then
      1.55*10^(-7) else 1.53*10^(-7)
    "thermal diffusivity coefficient of the fluid";
  parameter Modelica.Units.SI.ThermalConductivity k_fluide=if couvert then
      0.651 else 0.6395 "thermal conductivity of the fluid";
  parameter Modelica.Units.SI.SpecificHeatCapacity cp_fluide=if couvert then
      4184 else 4181 "fluid heat capacity";

public
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput G[10]
    "solar flux" annotation (Placement(transformation(
        extent={{-16,-16},{16,16}},
        rotation=-90,
        origin={0,76}), iconTransformation(
        extent={{-16,-16},{16,16}},
        rotation=-90,
        origin={0,56})));

  Modelica.Blocks.Interfaces.RealOutput Pelec "elec power (W)"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-26,-90}), iconTransformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={-60,-70})));
  Modelica.Blocks.Interfaces.RealOutput prod_kWh "elec production (kWh)"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-10,-90}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-30,-70})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int
    "inside temperature (boundary condition)" annotation (Placement(
        transformation(extent={{-4,-64},{4,-56}}), iconTransformation(extent={{
            -4,-56},{4,-48}})));
  Modelica.Blocks.Interfaces.RealInput WaterIn[2]
    "Vector containing 1-the fluid temperature (K), 2-the flow rate (kg/s)"
    annotation (Placement(transformation(extent={{-108,-34},{-80,-6}}),
        iconTransformation(extent={{-100,-34},{-80,-14}})));
  Modelica.Blocks.Interfaces.RealOutput WaterOut[2]
    "Vector containing 1-the fluid temperature (K), 2-the flow rate (kg/s)"
    annotation (Placement(transformation(extent={{80,-26},{92,-14}}),
        iconTransformation(extent={{80,-34},{100,-14}})));
  Modelica.Blocks.Interfaces.RealOutput Pth
    "heat output (W thermal)"                                         annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={10,-90}),  iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={30,-70})));
  Modelica.Blocks.Interfaces.RealOutput kWh_th
    "heat production (kWh thermal)"                                             annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={28,-90}),  iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={58,-70})));
  Modelica.Blocks.Interfaces.RealInput V[2]
    "wind speed (m/s), wind direction (from 0° - North, 90° - East, 180° - South, 270° - West)"
                                                                                                        annotation (Placement(
        transformation(extent={{-114,74},{-86,102}}), iconTransformation(
          extent={{-100,66},{-70,96}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ciel
    "sky temperature" annotation (Placement(transformation(extent={{54,54},
            {66,66}}), iconTransformation(extent={{32,70},{52,90}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "outside temperature" annotation (Placement(transformation(extent={{-46,
            54},{-34,66}}), iconTransformation(extent={{-50,70},{-30,90}})));
  PortionPV_T_Covered tranche_PV_T_couvert1(
    incl=incl,
    azimut=azimut,
    longueur=longueur,
    largeur=largeur,
    prod_elec=prod_elec,
    technoPV=technoPV,
    eta_STC=eta_STC,
    mu_T=mu_T,
    salete=salete,
    n=n,
    eps_glass=eps_glass,
    e=e,
    transfert_PV_plaque=transfert_PV_plaque,
    k=k,
    delta=delta,
    nb_tubes=nb_tubes,
    d=d,
    R_isolant=R_isolant,
    n_tranches=n_tranches,
    beta_air=beta_air,
    nu_air=nu_air,
    alpha_air=alpha_air,
    k_air=k_air,
    rho_fluide=rho_fluide,
    nu_fluide=nu_fluide,
    alpha_fluide=alpha_fluide,
    k_fluide=k_fluide,
    cp_fluide=cp_fluide)   if couvert
    annotation (Placement(transformation(extent={{-10,10},{10,30}})));
  PortionPV_T_NotCovered tranche_PV_T_non_couvert1(
    incl=incl,
    azimut=azimut,
    longueur=longueur,
    largeur=largeur,
    prod_elec=prod_elec,
    technoPV=technoPV,
    eta_STC=eta_STC,
    mu_T=mu_T,
    salete=salete,
    transfert_PV_plaque=transfert_PV_plaque,
    k=k,
    delta=delta,
    nb_tubes=nb_tubes,
    d=d,
    R_isolant=R_isolant,
    n_tranches=n_tranches,
    rho_fluide=rho_fluide,
    nu_fluide=nu_fluide,
    alpha_fluide=alpha_fluide,
    k_fluide=k_fluide,
    cp_fluide=cp_fluide)   if not couvert
    annotation (Placement(transformation(extent={{-10,-28},{10,-8}})));
equation

  if couvert then
    connect(G,tranche_PV_T_couvert1.G);
    connect(V,tranche_PV_T_couvert1.V);
    connect(T_ext,tranche_PV_T_couvert1.T_ext);
    connect(T_ciel,tranche_PV_T_couvert1.T_ciel);
    connect(T_int,tranche_PV_T_couvert1.T_int);
    connect(WaterIn, tranche_PV_T_couvert1.WaterIn);
    connect(WaterOut, tranche_PV_T_couvert1.WaterOut);
    connect(Pelec,tranche_PV_T_couvert1.Pelec);
    connect(prod_kWh,tranche_PV_T_couvert1.prod_kWh);
    connect(Pth,tranche_PV_T_couvert1.Pth);
    connect(kWh_th,tranche_PV_T_couvert1.kWh_th);
  else
    connect(G,tranche_PV_T_non_couvert1.G);
    connect(V,tranche_PV_T_non_couvert1.V);
    connect(T_ext,tranche_PV_T_non_couvert1.T_ext);
    connect(T_ciel,tranche_PV_T_non_couvert1.T_ciel);
    connect(T_int,tranche_PV_T_non_couvert1.T_int);
    connect(WaterIn, tranche_PV_T_non_couvert1.WaterIn);
    connect(WaterOut, tranche_PV_T_non_couvert1.WaterOut);
    connect(Pelec,tranche_PV_T_non_couvert1.Pelec);
    connect(prod_kWh,tranche_PV_T_non_couvert1.prod_kWh);
    connect(Pth,tranche_PV_T_non_couvert1.Pth);
    connect(kWh_th,tranche_PV_T_non_couvert1.kWh_th);
  end if;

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
<p><i><b>PV-T slice</b></i></p>
<p><br><u><b>Hypothesis and equations</b></u></p>
<p>Depending on the choice of PV-T cover or not, this model connects tranche_PV_T_couvert or tranche_PV_T_non_couvert.</p>
<p><br><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>Solar Engineering of Thermal processes, Duffie &amp; Beckmann, Wiley, 2006</p>
<p>Experimental development and simulation investigation of a Photovoltaic-Thermal hybrid solar collector, P. Dupeyrat, 2011</p>
<p><br><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 02/2014</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>"));
end PortionPV_T;