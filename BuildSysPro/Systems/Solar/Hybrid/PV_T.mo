within BuildSysPro.Systems.Solar.Hybrid;
model PV_T

  //Model of a photovoltaic thermal panel (PV-T)

  // PV-T installation parameters

  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "inclination of the PVT panel with respect to the horizontal (0° upwards, 180° towards the ground)"
    annotation (Dialog(tab="The PVT installation"));
  parameter Modelica.Units.NonSI.Angle_deg azimut=0
    "azimuth of the PVT panel - orientation with respect to the South (S=0°, E=-90°, W=90°, N=180°)"
    annotation (Dialog(tab="The PVT installation"));
  parameter Integer nb_panneaux_serie=3
    "number of PV-T panels in series from the point of view of the water circulating at the back of the panels"
    annotation (Dialog(tab="The PVT installation"));
  parameter Integer nb_panneaux_para=2
    "number of parallel PV-T panel strings from the point of view of the water circulating at the back of the panels"
    annotation (Dialog(tab="The PVT installation"));

  // PV-T panel characteristics

  parameter Modelica.Units.SI.Length longueur=1.4 "length of the PV-T"
    annotation (Dialog(tab="PVT panels", group=
          "Characteristics of PVT panels"));
  parameter Modelica.Units.SI.Length largeur=0.7 "width of the PV-T" annotation (
      Dialog(tab="PVT panels", group="Characteristics of PVT panels"));

  parameter Boolean couvert=true
    "true = glass cover; false = without cover"     annotation (Dialog(tab="PVT panels", group="Characteristics of PVT panels"));

    //PV part
  parameter Boolean prod_elec=true
    "true = thermal + elec hybrid; false = thermal only"   annotation (Dialog(tab="PVT panels", group="PVT Electrical"));
  replaceable parameter
    BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    technoPV constrainedby BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    "choice of PV technology" annotation (
      choicesAllMatching=true, Dialog(
      compact=true,
      tab="PVT panels",
      group="PVT Electrical"));
  parameter Real eta_STC=0.12
    "(electrical) efficiency under STC conditions (1000W/m², 25°C) of the PVT panel"
  annotation (Dialog(tab="PVT panels", group="PVT Electrical", enable=prod_elec==true));
  parameter Real mu_T=-0.5 "Temperature coefficient on efficiency %/K"
  annotation (Dialog(tab="PVT panels", group="PVT Electrical", enable=prod_elec==true));
  parameter Integer salete=0
    "0 - Clean panels, 1 - Slightly dirty panels, 2 - Moderately dirty panels, 3 - Very dirty panels"
    annotation (Dialog(
      compact=true,
      tab="PVT panels",
      group="Characteristics of PVT panels"), choices(
      choice=0 "Clean panels",
      choice=1 "Slightly dirty panels",
      choice=2 "Moderately dirty panels",
      choice=3 "Very dirty panels",
      radioButtons=true));

  //Optical part
  parameter Modelica.Units.SI.RefractiveIndex n=1.526
    "refractive index of glass" annotation (Dialog(
      tab="PVT panels",
      group="PVT Optics",
      enable=couvert == true));

    //Thermal part
  parameter Modelica.Units.SI.Emissivity eps_glass=0.88
    "emissivity of the glass cover" annotation (Dialog(
      tab="PVT panels - continued",
      group="PVT Thermal",
      enable=couvert == true));
  parameter Modelica.Units.SI.Length e=0.025
    "distance between the glass cover and the absorber" annotation (Dialog(
      tab="PVT panels - continued",
      group="PVT Thermal",
      enable=couvert == true));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer transfert_PV_plaque=700
    "heat transfer coefficient between the back of the PV and the metal plate"
    annotation (Dialog(tab="PVT panels - continued", group="PVT Thermal"));
  parameter Modelica.Units.SI.ThermalConductivity k=400
    "conductivity of the rear metal plate of the PV-T"
    annotation (Dialog(tab="PVT panels - continued", group="PVT Thermal"));
  parameter Modelica.Units.SI.Length delta=0.0002
    "thickness of the rear metal plate of the PV-T"
    annotation (Dialog(tab="PVT panels - continued", group="PVT Thermal"));
  parameter Integer nb_tubes=8
    "number of parallel fluid circulation tubes on the rear face of the PVT panel"
  annotation (Dialog(tab="PVT panels - continued", group="PVT Thermal"));
  parameter Modelica.Units.SI.Length d=0.01 "tube diameter"
    annotation (Dialog(tab="PVT panels - continued", group="PVT Thermal"));
  parameter Modelica.Units.SI.ThermalInsulance R_isolant=1.13
    "thermal resistance of the insulator"
    annotation (Dialog(tab="PVT panels - continued", group="PVT Thermal"));
  parameter Modelica.Units.SI.MassFlowRate Q_eau=0.05
    "water flow in the entire PV installation (then divided between parallel panels and between parallel tubes)"
    annotation (Dialog(tab="PVT panels - continued", group="PVT Thermal"));

  // Discretization characteristics

  parameter Integer n_tranches=10
    "number of discretization slices per tube"
    annotation (Dialog(tab="PVT panels - continued", group="Discretization for temperature calculation"));

  // Advanced fluid mechanics parameters

  parameter Modelica.Units.SI.LinearTemperatureCoefficient beta_air=1/323.15
    "volumetric thermal expansion coefficient of the air gap" annotation (
      Dialog(
      tab="Advanced parameters - fluid mechanics",
      group="Air gap",
      enable=couvert == true));
  parameter Modelica.Units.SI.KinematicViscosity nu_air=0.7*2.545*10^(-5)
    "kinematic viscosity coefficient of the air gap" annotation (Dialog(
      tab="Advanced parameters - fluid mechanics",
      group="Air gap",
      enable=couvert == true));
  parameter Modelica.Units.SI.ThermalDiffusivity alpha_air=2.545*10^(-5)
    "thermal diffusivity coefficient of the air gap" annotation (Dialog(
      tab="Advanced parameters - fluid mechanics",
      group="Air gap",
      enable=couvert == true));
  parameter Modelica.Units.SI.ThermalConductivity k_air=0.02795
    "thermal conductivity of the air gap" annotation (Dialog(
      tab="Advanced parameters - fluid mechanics",
      group="Air gap",
      enable=couvert == true));

  parameter Modelica.Units.SI.Density rho_fluide=if couvert then 985 else 990
    "fluid density" annotation (Dialog(tab=
          "Advanced parameters - fluid mechanics", group="Fluid in tubes"));
  parameter Modelica.Units.SI.KinematicViscosity nu_fluide=if couvert then 3.02
      *1.55*10^(-7) else 3.68*1.53*10^(-7)
    "kinematic viscosity coefficient of the fluid" annotation (Dialog(tab=
          "Advanced parameters - fluid mechanics", group="Fluid in tubes"));
  parameter Modelica.Units.SI.ThermalDiffusivity alpha_fluide=if couvert then
      1.55*10^(-7) else 1.53*10^(-7)
    "thermal diffusivity coefficient of the fluid" annotation (Dialog(tab=
          "Advanced parameters - fluid mechanics", group="Fluid in tubes"));
  parameter Modelica.Units.SI.ThermalConductivity k_fluide=if couvert then
      0.651 else 0.6395 "thermal conductivity of the fluid" annotation (Dialog(tab=
         "Advanced parameters - fluid mechanics", group="Fluid in tubes"));
  parameter Modelica.Units.SI.SpecificHeatCapacity cp_fluide=if couvert then
      4184 else 4181 "fluid heat capacity" annotation (Dialog(tab=
          "Advanced parameters - fluid mechanics", group="Fluid in tubes"));

  BuildSysPro.Systems.Solar.Hybrid.BaseClasses.PortionPV_T tranche_PV_T[
    n_tranches*nb_panneaux_serie](
    each incl=incl,
    each azimut=azimut,
    each longueur=longueur,
    each largeur=largeur,
    each prod_elec=prod_elec,
    each technoPV=technoPV,
    each eta_STC=eta_STC,
    each mu_T=mu_T,
    each salete=salete,
    each n=n,
    each eps_glass=eps_glass,
    each e=e,
    each transfert_PV_plaque=transfert_PV_plaque,
    each k=k,
    each delta=delta,
    each nb_tubes=nb_tubes,
    each d=d,
    each R_isolant=R_isolant,
    each n_tranches=n_tranches,
    each couvert=couvert,
    each beta_air=beta_air,
    each nu_air=nu_air,
    each alpha_air=alpha_air,
    each k_air=k_air,
    each rho_fluide=rho_fluide,
    each nu_fluide=nu_fluide,
    each alpha_fluide=alpha_fluide,
    each k_fluide=k_fluide,
    each cp_fluide=cp_fluide)
    annotation (Placement(transformation(extent={{-22,-20},{22,26}})));
  Modelica.Blocks.Interfaces.RealInput WaterIn
    "1-the fluid temperature (K)" annotation (Placement(transformation(
          extent={{-112,-12},{-88,12}}), iconTransformation(extent={{-100,-32},
            {-80,-12}})));
  Modelica.Blocks.Interfaces.RealOutput WaterOut[2]
    "Vector containing 1-the fluid temperature (K), 2-the flow rate (kg/s)"
    annotation (Placement(transformation(extent={{60,-10},{80,10}}),
        iconTransformation(extent={{80,-32},{100,-12}})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput FluxSolaire[10]
    "solar flux" annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={0,90}), iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={0,60})));
  Modelica.Blocks.Interfaces.RealInput V[2]
    "wind speed (m/s), wind direction (from 0° - North, 90° - East, 180° - South, 270° - West)"
                                                                                                        annotation (Placement(
        transformation(extent={{-114,66},{-86,94}}),  iconTransformation(
          extent={{-100,66},{-70,96}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "outside temperature" annotation (Placement(transformation(extent={{-46,
            76},{-34,88}}), iconTransformation(extent={{-50,70},{-30,90}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ciel
    "sky temperature" annotation (Placement(transformation(extent={{34,74},
            {46,86}}), iconTransformation(extent={{32,70},{52,90}})));
  Modelica.Blocks.Interfaces.RealOutput Pelec "elec power" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-60,-70}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-60,-70})));
  Modelica.Blocks.Interfaces.RealOutput prod_kWh "elec production" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-40,-70}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-30,-70})));
  Modelica.Blocks.Interfaces.RealOutput Pth
    "heat output (W thermal)"                                         annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={40,-70}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={30,-70})));
  Modelica.Blocks.Interfaces.RealOutput kWh_th
    "heat production (kWh thermal)"                                            annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={60,-70}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={60,-70})));

  Modelica.Blocks.Interfaces.BooleanInput OnOff_circulation_fluide
    "true - if fluid circulates in the PVT false - if fluid does not circulate"
    annotation (Placement(transformation(extent={{-112,8},{-88,32}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b T_int
    "inside temperature [K]" annotation (Placement(transformation(extent={
            {-10,-72},{10,-52}}), iconTransformation(extent={{-10,-120},{10,
            -100}})));
equation

  for i in 1:n_tranches*nb_panneaux_serie - 1 loop
    connect(tranche_PV_T[i].WaterOut, tranche_PV_T[i + 1].WaterIn);
  end for;

  connect(WaterIn, tranche_PV_T[1].WaterIn[1]);
  tranche_PV_T[1].WaterIn[2] = (if OnOff_circulation_fluide == true then 1
     else 0)*Q_eau/(nb_tubes*nb_panneaux_para);
  connect(WaterOut[1], tranche_PV_T[n_tranches*nb_panneaux_serie].WaterOut[1]);
  WaterOut[2] = tranche_PV_T[n_tranches*nb_panneaux_serie].WaterOut[2]*nb_tubes
    *nb_panneaux_para;

  for i in 1:n_tranches*nb_panneaux_serie loop
    connect(tranche_PV_T[i].T_ext, T_ext);
    connect(tranche_PV_T[i].T_ciel, T_ciel);
    connect(tranche_PV_T[i].G, FluxSolaire);
    connect(V[:], tranche_PV_T[i].V[:]);
    connect(T_int, tranche_PV_T[i].T_int);
  end for;

  Pelec=sum(tranche_PV_T[1:n_tranches*nb_panneaux_serie].Pelec)*nb_tubes*nb_panneaux_para;
  prod_kWh=sum(tranche_PV_T[1:n_tranches*nb_panneaux_serie].prod_kWh)*nb_tubes*nb_panneaux_para;
  Pth=sum(tranche_PV_T[1:n_tranches*nb_panneaux_serie].Pth)*nb_tubes*nb_panneaux_para;
  kWh_th=sum(tranche_PV_T[1:n_tranches*nb_panneaux_serie].kWh_th)*nb_tubes*nb_panneaux_para;

  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}})),                Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={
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
        Rectangle(
          extent={{-80,-50},{80,-90}},
          lineColor={0,0,0},
          fillColor={255,170,85},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-28,-52},{30,-60}},
          lineColor={0,0,0},
          fillColor={255,170,85},
          fillPattern=FillPattern.Solid,
          textString="outputs")}),
    Documentation(info="<html>
<p><i><b>PV-T model</b></i></p>
<p><br><u><b>Hypothesis and equations</b></u></p>
<p>Depending on the choice of PV-T cover or not, this model connects tranche_PV_T_couvert or tranche_PV_T_non_couvert.</p>
<p>All modeling hypotheses are in these two models named above.</p>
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
end PV_T;
