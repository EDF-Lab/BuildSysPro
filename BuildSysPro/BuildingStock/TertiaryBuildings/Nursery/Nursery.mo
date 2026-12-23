within BuildSysPro.BuildingStock.TertiaryBuildings.Nursery;
model Nursery "Nursery model with scenarios"

  //Choice of building dimensions
  replaceable parameter
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.TertiaryBuildings.BuildingDataNURSERY.BuildingType
                                                                                                        paraCreche
    constrainedby BuildSysPro.BuildingStock.Utilities.Records.BuildingData.TertiaryBuildings.BuildingDataNURSERY.BuildingType
    "Dimensions of the building to choose"
                                        annotation (choicesAllMatching=true,
      Dialog(group="Choice of dimensions",tab="General"));

       parameter Boolean UseScenario=true
    "Whether or not to take scenarios into account"
                                          annotation (choicesAllMatching=true,
      Dialog(group="Choice of scenario"));

  replaceable parameter BuildSysPro.Utilities.Records.GenericWall paraToiture=
     paraCreche.Toiture
     constrainedby BuildSysPro.Utilities.Records.GenericWall
     "Roof parameters" annotation (
      choicesAllMatching=true, Dialog(tab="Walls", group="Roof"));

  replaceable parameter BuildSysPro.Utilities.Records.GenericWall paraMur=
      paraCreche.Mur
      constrainedby BuildSysPro.Utilities.Records.GenericWall
      "Vertical wall parameters" annotation (
      choicesAllMatching=true, Dialog(tab="Walls", group=
          "Vertical Walls"));

  replaceable parameter BuildSysPro.Utilities.Records.GenericWall
    paraPlancher=paraCreche.Plancher
    constrainedby BuildSysPro.Utilities.Records.GenericWall
    "Floor parameters" annotation (
      choicesAllMatching=true, Dialog(tab="Walls", group="Floor"));

    parameter Real k_vitre=paraCreche.k_vitre
    "Thermal conductivity of the windows"
    annotation (choicesAllMatching=true, Dialog(tab="Glazing",group="Windows"));

  parameter Modelica.Units.SI.ThermalInsulance R_volet=paraCreche.R_volet
    "Thermal resistance of the shutters" annotation (Dialog(group="Windows"));

    parameter Real tau_volet=paraCreche.tau_volet "Shutters opening rate"
                                  annotation(Dialog(group="Windows"));

  parameter Modelica.Units.SI.Volume Vair=paraCreche.Vair "Volume of the building"
    annotation (choicesAllMatching=true, Dialog(group="Volume", tab=
          "Dimensions"));
  parameter Modelica.Units.SI.Area SH=paraCreche.SH "Area of the building"
    annotation (choicesAllMatching=true, Dialog(group="Area", tab="Dimensions"));
  parameter Modelica.Units.SI.Area[4] Smur=paraCreche.Smur "Wall areas"
    annotation (choicesAllMatching=true, Dialog(group="Walls", tab="Dimensions"));
  parameter Modelica.Units.SI.Area[4] Svitre=paraCreche.Svitre
    "Glazed areas" annotation (choicesAllMatching=true, Dialog(group=
          "Glazing", tab="Dimensions"));

      // Internal Gains
 parameter Real renouvAir=paraCreche.renouvAir
    "Air renewal value in vol/h"
    annotation(Dialog(tab="Internal Gains"));

 parameter Real Occ=paraCreche.Occ "Number of occupants"
   annotation(Dialog(tab="Internal Gains"));

 parameter Real Ecl=paraCreche.Ecl "Lighting power (in W)"
 annotation(Dialog(tab="Internal Gains"));

    parameter Real Info=paraCreche.Info
    "IT equipment power (in W)"
   annotation(Dialog(tab="Internal Gains"));

   parameter Real Div=paraCreche.Div
    "Power relating to various electrical and other uses (in W)"
   annotation(Dialog(tab="Internal Gains"));

   parameter Real Pnom=paraCreche.Pnom
    "Nominal power of the convector (in W)"
      annotation(Dialog(tab="Internal Gains"));

   //Losses

     parameter Real Inf=paraCreche.Inf "Infiltration value in vol/h"
     annotation(Dialog(tab="Losses", group="Infiltrations"));

  parameter Modelica.Units.SI.ThermalConductance G=paraCreche.G
    "Equivalent thermal bridge conductance" annotation (
      choicesAllMatching=true, Dialog(group="Thermal bridges", tab=
          "Losses"));

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_sky
    "Sky temperature for taking GLO radiation into account"
    annotation (Placement(transformation(extent={{-226,170},{-206,190}}),
        iconTransformation(extent={{-60,142},{-40,162}})));
public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext annotation (
      Placement(transformation(extent={{-228,-128},{-208,-108}}),
        iconTransformation(extent={{-68,-134},{-48,-114}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.DoubleGlazingWindow
    VitrageNord(
    incl=90,
    hs_ext=25,
    hs_int=1/0.13,
    GLOext=true,
    U=k_vitre,
    S=Svitre[1],
    tau=1,
    g=1,
    useVolet=true,
    R_volet=R_volet)
    annotation (Placement(transformation(extent={{30,122},{50,142}})));
protected
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall paroiNord(
    RadInterne=false,
    ParoiInterne=false,
    RadExterne=false,
    hs_ext=25,
    hs_int=1/0.13,
    alpha_ext=0.2,
    eps=0.7,
    GLOext=true,
    caracParoi(
      n=paraMur.n,
      mat=paraMur.mat,
      m=paraMur.m,
      e=paraMur.e),
    S=Smur[1],
    Tp=293.15) "North exterior wall"
    annotation (Placement(transformation(extent={{-10,100},{10,120}})));
protected
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall plafond(
    RadInterne=false,
    ParoiInterne=false,
    RadExterne=false,
    hs_ext=25,
    alpha_ext=0.2,
    eps=0.7,
    GLOext=true,
    hs_int=10,
    caracParoi(
      n=paraToiture.n,
      mat=paraToiture.mat,
      m=paraToiture.m,
      e=paraToiture.e),
    S=SH,
    Tp=293.15) "Ceiling"
    annotation (Placement(transformation(extent={{-10,140},{10,160}})));
protected
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall paroiSud(
    RadInterne=false,
    ParoiInterne=false,
    RadExterne=false,
    hs_ext=25,
    hs_int=1/0.13,
    alpha_ext=0.2,
    eps=0.7,
    GLOext=true,
    caracParoi(
      n=paraMur.n,
      mat=paraMur.mat,
      m=paraMur.m,
      e=paraMur.e),
    S=Smur[2],
    Tp=293.15) "South exterior wall"
    annotation (Placement(transformation(extent={{-8,56},{12,76}})));
protected
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall paroiEst(
    RadInterne=false,
    ParoiInterne=false,
    RadExterne=false,
    hs_ext=25,
    hs_int=1/0.13,
    alpha_ext=0.2,
    eps=0.7,
    GLOext=true,
    caracParoi(
      n=paraMur.n,
      mat=paraMur.mat,
      m=paraMur.m,
      e=paraMur.e),
    S=Smur[3],
    Tp=293.15) "East exterior wall"
    annotation (Placement(transformation(extent={{-10,0},{10,20}})));
protected
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall paroiOuest(
    RadInterne=false,
    ParoiInterne=false,
    RadExterne=false,
    hs_ext=25,
    hs_int=1/0.13,
    alpha_ext=0.2,
    eps=0.7,
    GLOext=true,
    caracParoi(
      n=paraMur.n,
      mat=paraMur.mat,
      m=paraMur.m,
      e=paraMur.e),
    S=Smur[4],
    Tp=293.15) "West exterior wall"
    annotation (Placement(transformation(extent={{-8,-48},{12,-28}})));
public
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.DoubleGlazingWindow
    VitrageSud(
    incl=90,
    hs_ext=25,
    hs_int=1/0.13,
    GLOext=true,
    U=k_vitre,
    S=Svitre[2],
    tau=1,
    g=1,
    useVolet=true,
    R_volet=R_volet)
    annotation (Placement(transformation(extent={{30,82},{50,102}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.DoubleGlazingWindow
    VitrageEst(
    incl=90,
    hs_ext=25,
    hs_int=1/0.13,
    GLOext=true,
    U=k_vitre,
    S=Svitre[3],
    tau=1,
    g=1,
    useVolet=true,
    R_volet=R_volet)
    annotation (Placement(transformation(extent={{28,26},{48,46}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.DoubleGlazingWindow
    VitrageOuest(
    incl=90,
    hs_ext=25,
    hs_int=1/0.13,
    GLOext=true,
    U=k_vitre,
    S=Svitre[4],
    tau=1,
    g=1,
    useVolet=true,
    R_volet=R_volet)
    annotation (Placement(transformation(extent={{30,-24},{50,-4}})));
protected
  Modelica.Blocks.Math.MultiSum multiSum(nu=4, k=fill(1, 4))
                                               annotation (Placement(
        transformation(
        extent={{-6,-6},{6,6}},
        rotation=270,
        origin={62,-30})));
  BuildSysPro.Building.AirFlow.HeatTransfer.AirNode noeudAir(V=Vair, Tair(
        displayUnit="degC") = 293.15)
    annotation (Placement(transformation(extent={{90,34},{110,54}})));
public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int annotation (
      Placement(transformation(extent={{120,80},{140,100}}), iconTransformation(
          extent={{-4,-100},{16,-80}})));
public
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor
    thermalConductor1(G=G)
    annotation (Placement(transformation(extent={{48,-128},{68,-108}})));
protected
  BuildSysPro.Building.AirFlow.HeatTransfer.AirRenewal Infiltrations(
      use_Qv_in=false, Qv=Inf*Vair)
    annotation (Placement(transformation(extent={{-22,-112},{-2,-92}})));
public
  Modelica.Thermal.HeatTransfer.Celsius.TemperatureSensor
    temperatureSensor   if UseScenario                                      annotation (Placement(
        transformation(
        origin={168,90},
        extent={{10,-10},{-10,10}},
        rotation=180)));
  BuildSysPro.Utilities.Analysis.TimeIntegral ConsoChauffage(Dt=3600)        if UseScenario
    annotation (Placement(transformation(extent={{192,18},{214,30}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.HeatFlowSensor mesureFlux if UseScenario
    annotation (Placement(transformation(
        extent={{11,-11},{-11,11}},
        rotation=0,
        origin={167,43})));
public
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow if UseScenario
    annotation (Placement(transformation(extent={{12,-12},{-12,12}},
        rotation=90,
        origin={248,104})));
  BuildSysPro.Systems.HVAC.Emission.ElectricHeater.JouleHeatingPIControlled
    convThermPI(Pnom(displayUnit="W") = Pnom)
                                 if UseScenario
    annotation (Placement(transformation(extent={{212,134},{236,160}})));
  Modelica.Blocks.Math.UnitConversions.To_degC to_degC if UseScenario
    annotation (Placement(transformation(extent={{120,174},{146,200}})));
  BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXzone fLUXzone(
      ChoixAzimuth=false, beta=30)
    annotation (Placement(transformation(extent={{-162,-78},{-124,-40}})));
  Modelica.Blocks.Interfaces.RealInput fluxSol[10]
    annotation (Placement(transformation(extent={{-254,-76},{-202,-24}}),
        iconTransformation(extent={{-158,120},{-118,160}})));
  Modelica.Blocks.Interfaces.RealInput ScenApportTHocc  if UseScenario
    "Thermal gains from occupants"
    annotation (Placement(transformation(extent={{-250,84},{-210,124}}),
        iconTransformation(extent={{-122,-30},{-82,10}})));
  Modelica.Blocks.Math.Gain gainOccup(k=80*Occ) if UseScenario
    annotation (Placement(transformation(extent={{-188,98},{-174,112}})));
  Modelica.Blocks.Interfaces.RealInput ScenApportTHInfo  if UseScenario
    "Thermal gains from IT equipment"
    annotation (Placement(transformation(extent={{-250,44},{-210,84}}),
        iconTransformation(extent={{-122,-72},{-82,-32}})));
  Modelica.Blocks.Math.Gain gainInfo(k=Info) if UseScenario
    annotation (Placement(transformation(extent={{-188,58},{-174,72}})));
  Modelica.Blocks.Interfaces.RealInput ScenApportTHEcl  if UseScenario
    "Thermal gains from lighting"
    annotation (Placement(transformation(extent={{-250,4},{-210,44}}),
        iconTransformation(extent={{-122,16},{-82,56}})));
  Modelica.Blocks.Math.Gain gainEcl(k=Ecl) if UseScenario
    annotation (Placement(transformation(extent={{-190,16},{-176,30}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow
    prescribedHeatFlow1(
                       alpha=0) if UseScenario
    annotation (Placement(transformation(extent={{-162,96},{-142,116}})));
  Modelica.Blocks.Interfaces.RealInput ScenTconsigneCH if UseScenario
    annotation (Placement(transformation(extent={{-248,122},{-206,164}}),
        iconTransformation(extent={{-122,60},{-82,100}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.HeatFlowSensor mesureFlux1 if UseScenario
    annotation (Placement(transformation(
        extent={{-11,11},{11,-11}},
        rotation=0,
        origin={-119,107})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow
    prescribedHeatFlow2(
                       alpha=0) if UseScenario
    annotation (Placement(transformation(extent={{-162,54},{-142,74}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow
    prescribedHeatFlow3(
                       alpha=0) if UseScenario
    annotation (Placement(transformation(extent={{-164,12},{-144,32}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow
    prescribedHeatFlow4(
                       alpha=0) if UseScenario
    annotation (Placement(transformation(extent={{-164,-28},{-144,-8}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.HeatFlowSensor mesureFlux2 if UseScenario
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=0,
        origin={-118,64})));
  BuildSysPro.Utilities.Analysis.TimeIntegral ConsoInformatique(Dt=3600)        if UseScenario
    annotation (Placement(transformation(extent={{-130,80},{-146,88}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.HeatFlowSensor mesureFlux3 if UseScenario
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=0,
        origin={-122,22})));
  BuildSysPro.Utilities.Analysis.TimeIntegral ConsoEclairage(Dt=3600)        if UseScenario
    annotation (Placement(transformation(extent={{-136,38},{-152,46}})));
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.HeatFlowSensor mesureFlux4 if UseScenario
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=0,
        origin={-116,-16})));
  BuildSysPro.Utilities.Analysis.TimeIntegral ConsoDiversElec(Dt=3600)        if UseScenario
    annotation (Placement(transformation(extent={{-134,-4},{-150,4}})));
  BuildSysPro.Utilities.Analysis.ThDiscomfort inconfortTh(SeuilInconfort=2)
                                                                           if UseScenario
    annotation (Placement(transformation(extent={{138,122},{170,152}})));
  Modelica.Blocks.Interfaces.RealInput ScenVentilation if UseScenario
    "Thermal gains from ventilation" annotation (Placement(
        transformation(extent={{-254,-110},{-204,-60}}),iconTransformation(
          extent={{-122,-114},{-82,-74}})));
  Modelica.Blocks.Math.Gain gainVentil(k=renouvAir*Vair) if UseScenario
    annotation (Placement(transformation(extent={{-186,-92},{-172,-78}})));
  Modelica.Blocks.Sources.BooleanExpression booleanExpression(y=true) if UseScenario
    annotation (Placement(transformation(extent={{-178,-134},{-164,-120}})));
  Building.AirFlow.HeatTransfer.HeatRecoveryVentilation
                                 Ventilation(use_Qv_in=true, use_Pelec=true)
                                                             if UseScenario
    annotation (Placement(transformation(extent={{-146,-156},{-120,-130}})));
  BuildSysPro.Utilities.Analysis.TimeIntegral ConsoVentil(Dt=3600)       if UseScenario
    annotation (Placement(transformation(extent={{-102,-138},{-84,-128}})));
  Modelica.Blocks.Sources.Constant DiversElec(k=Div)
                                                 if UseScenario
    annotation (Placement(transformation(extent={{-212,-28},{-192,-8}})));
  Modelica.Blocks.Sources.Constant OuvertureVolet(k=tau_volet)
    annotation (Placement(transformation(extent={{-132,132},{-112,152}})));
  Building.BuildingEnvelope.HeatTransfer.FloorOnSlab paroiTerrePleinSolNEW(
    caracParoi(
      n=paraPlancher.n,
      mat=paraPlancher.mat,
      m=paraPlancher.m,
      e=paraPlancher.e),
    S=SH,
    hs_int=1/0.17,
    mSol=30,
    eSol=3,
    caracTerre=BuildSysPro.Utilities.Data.Solids.SoilClaySilt(),
    Ts=283.15,
    Tp=293.15) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={68,-80})));

initial equation
  T_int.T = 293.15;

equation
  connect(noeudAir.port_a, T_int) annotation (Line(
      points={{100,40},{100,90},{130,90}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiOuest.T_ext, T_ext) annotation (Line(
      points={{-7,-41},{-40,-41},{-40,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiEst.T_ext, T_ext) annotation (Line(
      points={{-9,7},{-40,7},{-40,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiSud.T_ext, T_ext) annotation (Line(
      points={{-7,63},{-40,63},{-40,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiNord.T_ext, T_ext) annotation (Line(
      points={{-9,107},{-40,107},{-40,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(plafond.T_ext, T_ext) annotation (Line(
      points={{-9,147},{-40,147},{-40,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiEst.T_int, noeudAir.port_a) annotation (Line(
      points={{9,7},{100,7},{100,40}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(paroiOuest.T_int, noeudAir.port_a) annotation (Line(
      points={{11,-41},{100,-41},{100,40}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(Infiltrations.port_b, noeudAir.port_a) annotation (Line(
      points={{-3,-102},{100,-102},{100,40}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(Infiltrations.port_a, T_ext) annotation (Line(
      points={{-21,-102},{-40,-102},{-40,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(thermalConductor1.port_a, T_ext) annotation (Line(
      points={{49,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(thermalConductor1.port_b, noeudAir.port_a) annotation (Line(
      points={{67,-118},{100,-118},{100,40}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(VitrageOuest.T_int, noeudAir.port_a) annotation (Line(
      points={{49,-17},{100,-17},{100,40}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(T_sky, plafond.T_sky) annotation (Line(
      points={{-216,180},{-28,180},{-28,141},{-9,141}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiNord.T_sky, plafond.T_sky) annotation (Line(
      points={{-9,101},{-28,101},{-28,141},{-9,141}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiSud.T_sky, plafond.T_sky) annotation (Line(
      points={{-7,57},{-28,57},{-28,141},{-9,141}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiEst.T_sky, plafond.T_sky) annotation (Line(
      points={{-9,1},{-28,1},{-28,141},{-9,141}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiOuest.T_sky, plafond.T_sky) annotation (Line(
      points={{-7,-47},{-28,-47},{-28,141},{-9,141}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageOuest.CLOTr, multiSum.u[1]) annotation (Line(
      points={{49,-9},{65.15,-9},{65.15,-24}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(VitrageEst.CLOTr, multiSum.u[2]) annotation (Line(
      points={{47,41},{63.05,41},{63.05,-24}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(VitrageSud.CLOTr, multiSum.u[3]) annotation (Line(
      points={{49,97},{60.95,97},{60.95,-24}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(VitrageNord.CLOTr, multiSum.u[4]) annotation (Line(
      points={{49,137},{58.85,137},{58.85,-24}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(VitrageOuest.T_ext, T_ext) annotation (Line(
      points={{31,-17},{-40,-17},{-40,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageOuest.T_sky, plafond.T_sky) annotation (Line(
      points={{31,-23},{-28,-23},{-28,141},{-9,141}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageEst.T_ext, T_ext) annotation (Line(
      points={{29,33},{-40,33},{-40,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageEst.T_sky, plafond.T_sky) annotation (Line(
      points={{29,27},{-28,27},{-28,141},{-9,141}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageSud.T_ext, T_ext) annotation (Line(
      points={{31,89},{-40,89},{-40,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageSud.T_sky, plafond.T_sky) annotation (Line(
      points={{31,83},{-28,83},{-28,141},{-9,141}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageNord.T_ext, T_ext) annotation (Line(
      points={{31,129},{-40,129},{-40,-118},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageNord.T_sky, plafond.T_sky) annotation (Line(
      points={{31,123},{-28,123},{-28,141},{-9,141}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_int, temperatureSensor.port) annotation (Line(
      points={{130,90},{158,90}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(to_degC.y, convThermPI.T_sp) annotation (Line(
      points={{147.3,187},{190.35,187},{190.35,149.6},{210.8,149.6}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(convThermPI.Pelec, prescribedHeatFlow.Q_flow) annotation (Line(
      points={{237.2,147},{248,147},{248,116}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(prescribedHeatFlow.port, mesureFlux.port_a) annotation (Line(
      points={{248,92},{248,43},{178,43}},
      color={191,0,0},
      smooth=Smooth.None));

  connect(mesureFlux.port_b, noeudAir.port_a) annotation (Line(
      points={{156,43},{156,42},{100,42},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(ScenApportTHocc, gainOccup.u) annotation (Line(
      points={{-230,104},{-210,104},{-210,105},{-189.4,105}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(ScenApportTHInfo, gainInfo.u) annotation (Line(
      points={{-230,64},{-210,64},{-210,65},{-189.4,65}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(ScenApportTHEcl, gainEcl.u) annotation (Line(
      points={{-230,24},{-211,24},{-211,23},{-191.4,23}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(temperatureSensor.T, convThermPI.T_int) annotation (Line(
      points={{178,90},{192,90},{192,144.4},{210.8,144.4}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(mesureFlux.Q_flow, ConsoChauffage.u) annotation (Line(
      points={{167,32},{178,32},{178,24},{189.8,24}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(ScenTconsigneCH, to_degC.u) annotation (Line(
      points={{-227,143},{-140,143},{-140,187},{117.4,187}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(fluxSol, fLUXzone.G) annotation (Line(
      points={{-228,-50},{-194,-50},{-194,-58.05},{-162.57,-58.05}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtRoof, plafond.FluxIncExt) annotation (Line(
      points={{-122.1,-43.04},{-98,-43.04},{-98,159},{-3,159}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtNorth, VitrageNord.FluxIncExt) annotation (Line(
      points={{-122.1,-51.02},{-92,-51.02},{-92,137},{37,137}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtNorth, paroiNord.FluxIncExt) annotation (Line(
      points={{-122.1,-51.02},{-92,-51.02},{-92,119},{-3,119}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtSouth, VitrageSud.FluxIncExt) annotation (Line(
      points={{-122.1,-58.24},{-84,-58.24},{-84,97},{37,97}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtSouth, paroiSud.FluxIncExt) annotation (Line(
      points={{-122.1,-58.24},{-84,-58.24},{-84,75},{-1,75}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtEast, VitrageEst.FluxIncExt) annotation (Line(
      points={{-122.1,-65.84},{-76,-65.84},{-76,41},{35,41}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtEast, paroiEst.FluxIncExt) annotation (Line(
      points={{-122.1,-65.84},{-76,-65.84},{-76,19},{-3,19}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtWest, VitrageOuest.FluxIncExt) annotation (Line(
      points={{-122.1,-73.44},{-70,-73.44},{-70,-9},{37,-9}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtWest, paroiOuest.FluxIncExt) annotation (Line(
      points={{-122.1,-73.44},{-70,-73.44},{-70,-29},{-1,-29}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(gainOccup.y, prescribedHeatFlow1.Q_flow) annotation (Line(
      points={{-173.3,105},{-166.65,105},{-166.65,106},{-162,106}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gainInfo.y, prescribedHeatFlow2.Q_flow) annotation (Line(
      points={{-173.3,65},{-167.65,65},{-167.65,64},{-162,64}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gainEcl.y, prescribedHeatFlow3.Q_flow) annotation (Line(
      points={{-175.3,23},{-168.65,23},{-168.65,22},{-164,22}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(prescribedHeatFlow1.port, mesureFlux1.port_a) annotation (Line(
      points={{-142,106},{-136,106},{-136,107},{-130,107}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(prescribedHeatFlow2.port, mesureFlux2.port_a) annotation (Line(
      points={{-142,64},{-128,64}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(mesureFlux2.Q_flow, ConsoInformatique.u) annotation (Line(
      points={{-118,74},{-118,84},{-128.4,84}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(prescribedHeatFlow3.port, mesureFlux3.port_a) annotation (Line(
      points={{-144,22},{-132,22}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(mesureFlux3.Q_flow, ConsoEclairage.u) annotation (Line(
      points={{-122,32},{-122,42},{-134.4,42}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(prescribedHeatFlow4.port, mesureFlux4.port_a) annotation (Line(
      points={{-144,-18},{-136,-18},{-136,-16},{-126,-16}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(mesureFlux4.Q_flow, ConsoDiversElec.u) annotation (Line(
      points={{-116,-6},{-118,-6},{-118,0},{-132.4,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(mesureFlux4.port_b, noeudAir.port_a) annotation (Line(
      points={{-106,-16},{-102,-16},{-102,170},{100,170},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(mesureFlux3.port_b, noeudAir.port_a) annotation (Line(
      points={{-112,22},{-102,22},{-102,170},{100,170},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(mesureFlux2.port_b, noeudAir.port_a) annotation (Line(
      points={{-108,64},{-102,64},{-102,170},{100,170},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(mesureFlux1.port_b, noeudAir.port_a) annotation (Line(
      points={{-108,107},{-106,107},{-106,108},{-102,108},{-102,170},{100,
          170},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(ScenTconsigneCH, inconfortTh.TconsigneRef) annotation (Line(
      points={{-227,143},{-140,143},{-140,172},{108,172},{108,146.9},{
          140.24,146.9}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(ScenTconsigneCH, inconfortTh.TconsigneChauf) annotation (Line(
      points={{-227,143},{-140,143},{-140,172},{108,172},{108,127.1},{
          140.24,127.1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(inconfortTh.Tint, T_int) annotation (Line(
      points={{139.6,137},{130,137},{130,90}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(ScenVentilation, gainVentil.u) annotation (Line(
      points={{-229,-85},{-187.4,-85}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gainVentil.y, Ventilation.Qv_in) annotation (Line(
      points={{-171.3,-85},{-123.9,-85},{-123.9,-131.3}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(booleanExpression.y, Ventilation.Bypass) annotation (Line(
      points={{-163.3,-127},{-142.1,-127},{-142.1,-131.3}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(Ventilation.port_a, T_ext) annotation (Line(
      points={{-144.7,-143},{-218,-143},{-218,-118}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(Ventilation.port_b, noeudAir.port_a) annotation (Line(
      points={{-121.3,-143},{100,-143},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(Ventilation.PelecVentil, ConsoVentil.u) annotation (Line(
      points={{-120.26,-136.5},{-112.285,-136.5},{-112.285,-133},{-103.8,-133}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(DiversElec.y, prescribedHeatFlow4.Q_flow) annotation (Line(
      points={{-191,-18},{-164,-18}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(OuvertureVolet.y, VitrageNord.fermeture_volet) annotation (Line(
      points={{-111,142},{-56,142},{-56,140},{32.6,140}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(OuvertureVolet.y, VitrageSud.fermeture_volet) annotation (Line(
      points={{-111,142},{-56,142},{-56,100},{32.6,100}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(OuvertureVolet.y, VitrageOuest.fermeture_volet) annotation (Line(
      points={{-111,142},{-56,142},{-56,-6},{32.6,-6}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(OuvertureVolet.y, VitrageEst.fermeture_volet) annotation (Line(
      points={{-111,142},{-56,142},{-56,44},{30.6,44}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(paroiTerrePleinSolNEW.T_int, noeudAir.port_a) annotation (Line(
      points={{68,-71},{68,-54},{100,-54},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageEst.T_int, noeudAir.port_a) annotation (Line(
      points={{47,33},{100,33},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiSud.T_int, noeudAir.port_a) annotation (Line(
      points={{11,63},{100,63},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageSud.T_int, noeudAir.port_a) annotation (Line(
      points={{49,89},{100,89},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(paroiNord.T_int, noeudAir.port_a) annotation (Line(
      points={{9,107},{100,107},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageNord.T_int, noeudAir.port_a) annotation (Line(
      points={{49,129},{100,129},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(plafond.T_int, noeudAir.port_a) annotation (Line(
      points={{9,147},{100,147},{100,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(multiSum.y, paroiTerrePleinSolNEW.FluxAbsInt) annotation (Line(
      points={{62,-37.02},{62,-77},{63,-77}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(extent={{-240,-140},{260,200}},
          preserveAspectRatio=false)),           Icon(coordinateSystem(
          extent={{-240,-140},{260,200}}, preserveAspectRatio=false),
        graphics={
        Rectangle(
          extent={{-80,80},{100,-100}},
          lineColor={95,95,95},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{32,-100},{94,28}},
          lineColor={95,95,95},
          fillColor={181,123,57},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-18,14},{26,-30}},
          lineColor={95,95,95},
          fillColor={0,128,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{100,-100},{160,-80},{160,100},{100,82},{100,-100}},
          lineColor={95,95,95},
          smooth=Smooth.None,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-80,80},{100,80},{160,100},{-20,100},{-80,80}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={153,0,0},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{120,70},{120,70}},
          lineColor={95,95,95},
          smooth=Smooth.None,
          fillColor={0,128,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{114,24},{114,-22},{152,-8},{152,36},{114,24}},
          lineColor={95,95,95},
          smooth=Smooth.None,
          fillColor={0,128,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-174,170},{-114,108}},
          lineColor={0,0,0},
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-70,14},{-26,-30}},
          lineColor={95,95,95},
          fillColor={0,128,255},
          fillPattern=FillPattern.Solid)}),
    Documentation(info="<html>
    <p><i><b>Monozone model of a typical nursery with variable parameters</b></i></p>
    <p>This model allows the representation of a typical monozone nursery. The modeling is detailed, and walls and glazing are distinguished according to their orientation.</p>
    <p>The thermal regulation needs to be set.</p>
    <p>Available sub-models:</p>
    <p>- Nursery according to RT2005</p>
<p><u><b>Assumptions and equations</b></u></p>
<p><h4>Geometry</h4></p>
<p>Monozone 0D-1D parallelepipedal model with rectangular section. The building is oriented according to the 4 cardinal directions. Glazing is defined on each facade.</p>
<p><h4>Constructive typology</h4></p>
<p>Constructive typologies (materials and layer thicknesses) are taken into account in a detailed manner.</p>
<p>Inertia is adjustable by choosing the construction mode via the wall type. Inertia due to internal walls, excluding floors, is neglected.</p>
<p><h4>Physics</h4></p>
<p>The lower floor is a slab-on-grade. The totality of the solar flux transmitted by the glazing is absorbed on the floor surface. The ceiling/roof is subjected to CLO and GLO radiation in the same way as the vertical external walls.</p>
<p><h4>Scenarios</h4></p>
<p>The scenarios are filled in the BuildingData record of the chosen sub-model. The nominal power of the convector, the maximum number of occupants, the maximum air renewal rate, the gains related to lighting and IT are filled in dedicated records.</p> 
<p><u><b>Bibliography</b></u></p>
<p>See the modeling assumptions for BuildSysPro <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall\">walls</a> and <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Window\">glazing</a>.</p>
<p><u><b>Instructions for use</b></u></p>
<p>Connection of the different solar flux ports using a <a href=\"modelica://BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXzone\">FLUXzone</a> model. The outdoor temperature port must be connected to a weather block.</p>
<p>Connection of scenario ports to a dedicated scenario reader.</p>
<p>Connection of the humidity port to a weather file.</p>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Florian Pichard 07/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Florian PICHARD, EDF (2015)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>

</html>"));
end Nursery;
