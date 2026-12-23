within BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ;
model MozartMultizoneMEV
  "Mozart multizone house with single-flow mechanical ventilation: Auto, Hygro A or Hygro B"
  import BuildSysPro;

  extends
    MozartMultizoneBase(
    Bathroom(nPorts=7),
    Room3(nPorts=8),
    Room2(nPorts=6),
    Room1(nPorts=6),
    Kitchen(nPorts=6),
    Living(nPorts=9),
    ZoneEntrance(AirType=AirType, use_C_flow_interaction=
          use_C_flow_interaction),
    ZoneBathroom(AirType=AirType, use_C_flow_interaction=
          use_C_flow_interaction),
    ZoneLiving(AirType=AirType, use_C_flow_interaction=
          use_C_flow_interaction),
    ZoneKitchen(AirType=AirType, use_C_flow_interaction=
          use_C_flow_interaction),
    ZoneRoom1(AirType=AirType, use_C_flow_interaction=
          use_C_flow_interaction),
    ZoneRoom2(AirType=AirType, use_C_flow_interaction=
          use_C_flow_interaction),
    ZoneRoom3(AirType=AirType, use_C_flow_interaction=
          use_C_flow_interaction),
    Entrance(nPorts=13)
                    );

  // ---------- Choice of the ventilation system
  // Single-flow mechanical ventilation (VMC simple flux) of the house. This one parameter sets the type of all the inlets and outlets:
  //   1 = Auto   : self-regulating inlets + self-regulating outlets
  //   2 = Hygro A: self-regulating inlets + hygro outlets
  //   3 = Hygro B: hygro inlets + hygro outlets
  // It only changes parameter values, not the equations, so the system can be changed in a parametric study or in an FMU without recompiling.
  parameter Integer ventilationSystem(min=1, max=3) = 1
    "Ventilation system: 1 = Auto, 2 = Hygro A, 3 = Hygro B"
    annotation (Evaluate=false, Dialog(group="Ventilation system"),
      choices(choice=1 "Auto", choice=2 "Hygro A", choice=3 "Hygro B"));

// Self-regulating inlets (used in Auto and Hygro A; not used in Hygro B, where the inlets are hygro)

//Room 1
     parameter Real Qinf_room1=30 "Lower flow limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 1",enable=ventilationSystem <> 3));
     parameter Real Qsup_room1=40 "Upper flow limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 1",enable=ventilationSystem <> 3));
     parameter Real dPinf_room1=20 "Lower pressure limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 1",enable=ventilationSystem <> 3));
     parameter Real dPsup_room1=100 "Upper pressure limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 1",enable=ventilationSystem <> 3));
     //=======
//Room 2
     parameter Real Qinf_room2=30 "Lower flow limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 2",enable=ventilationSystem <> 3));
     parameter Real Qsup_room2=40 "Upper flow limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 2",enable=ventilationSystem <> 3));
     parameter Real dPinf_room2=20 "Lower pressure limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 2",enable=ventilationSystem <> 3));
     parameter Real dPsup_room2=100 "Upper pressure limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 2",enable=ventilationSystem <> 3));
     //=======
//Room 3
     parameter Real Qinf_room3=30 "Lower flow limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 3",enable=ventilationSystem <> 3));
     parameter Real Qsup_room3=40 "Upper flow limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 3",enable=ventilationSystem <> 3));
     parameter Real dPinf_room3=20 "Lower pressure limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 3",enable=ventilationSystem <> 3));
     parameter Real dPsup_room3=100 "Upper pressure limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Room 3",enable=ventilationSystem <> 3));
     //=======
//Living
     parameter Real Qinf_living1=22 "First Inlet Lower flow limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Living Room",enable=ventilationSystem <> 3));
     parameter Real Qsup_living1=30 "First Inlet Upper flow limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Living Room",enable=ventilationSystem <> 3));
     parameter Real dPinf_living1=20 "First Inlet Lower pressure limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Living Room",enable=ventilationSystem <> 3));
     parameter Real dPsup_living1=100 "First Inlet Upper pressure limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Living Room",enable=ventilationSystem <> 3));

     parameter Real Qinf_living2=22 "Second Inlet Lower flow limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Living Room",enable=ventilationSystem <> 3));
     parameter Real Qsup_living2=30 "Second Inlet Upper flow limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Living Room",enable=ventilationSystem <> 3));
     parameter Real dPinf_living2=20 "Second Inlet Lower pressure limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Living Room",enable=ventilationSystem <> 3));
     parameter Real dPsup_living2=100 "Second Inlet Upper pressure limit of characteristic curve" annotation (Dialog(tab="Self-regulating inlets",group="Living Room",enable=ventilationSystem <> 3));
     //=======

  // Hygro inlets (used in Hygro B only): same values for the 5 inlets
  parameter Real Qb_hygroInlet(unit="m3/h") = 5
    "Minimum flow of each hygro inlet (room RH <= Hrb), at dP_ref [m3/h]"
    annotation (Dialog(tab="Hygro inlets", group="All inlets (Hygro B)", enable=ventilationSystem == 3));
  parameter Real Qh_hygroInlet(unit="m3/h") = 45
    "Maximum flow of each hygro inlet (room RH >= Hrh), at dP_ref [m3/h]"
    annotation (Dialog(tab="Hygro inlets", group="All inlets (Hygro B)", enable=ventilationSystem == 3));
  parameter Real Hrb_hygroInlet = 50
    "Room RH below which the hygro inlets give Qb [%]"
    annotation (Dialog(tab="Hygro inlets", group="All inlets (Hygro B)", enable=ventilationSystem == 3));
  parameter Real Hrh_hygroInlet = 60
    "Room RH above which the hygro inlets give Qh [%]"
    annotation (Dialog(tab="Hygro inlets", group="All inlets (Hygro B)", enable=ventilationSystem == 3));
  parameter Modelica.Units.SI.PressureDifference dP_ref_hygroInlet(displayUnit="Pa") = 20
    "Pressure difference at which Qb and Qh are given [Pa]"
    annotation (Dialog(tab="Hygro inlets", group="All inlets (Hygro B)", enable=ventilationSystem == 3));

public
  Modelica.Blocks.Interfaces.RealInput boost[3]
    "Boost signals, 0 = normal operation, 1 = boost: [1] kitchen, [2] bathroom, [3] WC"
    annotation (Placement(transformation(extent={{176,82},{136,122}}),
      iconTransformation(extent={{132,50},{112,70}})));

  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet ori_room1(
    redeclare package Medium = Medium,
    inletType=if ventilationSystem == 3 then 2 else 1,
    Qinf=Qinf_room1,
    Qsup=Qsup_room1,
    dPsup=dPsup_room1,
    dPinf=dPinf_room1,
    Qb=Qb_hygroInlet,
    Qh=Qh_hygroInlet,
    Hrb=Hrb_hygroInlet,
    Hrh=Hrh_hygroInlet,
    dP_ref=dP_ref_hygroInlet,
    A=0.011) annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={30,78})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet ori_room2(
    redeclare package Medium = Medium,
    inletType=if ventilationSystem == 3 then 2 else 1,
    Qinf=Qinf_room2,
    Qsup=Qsup_room2,
    dPsup=dPsup_room2,
    dPinf=dPinf_room2,
    Qb=Qb_hygroInlet,
    Qh=Qh_hygroInlet,
    Hrb=Hrb_hygroInlet,
    Hrh=Hrh_hygroInlet,
    dP_ref=dP_ref_hygroInlet,
    A=0.011) annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={52,78})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet ori_room3(
    redeclare package Medium = Medium,
    inletType=if ventilationSystem == 3 then 2 else 1,
    Qinf=Qinf_room3,
    Qsup=Qsup_room3,
    dPsup=dPsup_room3,
    dPinf=dPinf_room3,
    Qb=Qb_hygroInlet,
    Qh=Qh_hygroInlet,
    Hrb=Hrb_hygroInlet,
    Hrh=Hrh_hygroInlet,
    dP_ref=dP_ref_hygroInlet,
    A=0.011) annotation (Placement(transformation(
        extent={{6,-6},{-6,6}},
        rotation=0,
        origin={104,-80})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet ori_living1(
    redeclare package Medium = Medium,
    inletType=if ventilationSystem == 3 then 2 else 1,
    Qinf=Qinf_living1,
    Qsup=Qsup_living1,
    dPsup=dPsup_living1,
    dPinf=dPinf_living1,
    Qb=Qb_hygroInlet,
    Qh=Qh_hygroInlet,
    Hrb=Hrb_hygroInlet,
    Hrh=Hrh_hygroInlet,
    dP_ref=dP_ref_hygroInlet,
    A=0.011) annotation (Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-171,-99})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationOutlet
    ori_outlet_kitchen(
    redeclare package Medium = Medium,
    outletType=if ventilationSystem == 1 then 1 else 2,
    Qnom=45,
    Qb=10,
    Qh=45,
    Hrb=20,
    Hrh=55,
    Qforce=120,
    A=0.011) annotation (Placement(transformation(
        extent={{5,-5.5},{-5,5.5}},
        rotation=-90,
        origin={-74.5,79})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationOutlet
    ori_outlet_SDB_bathroom(
    redeclare package Medium = Medium,
    outletType=if ventilationSystem == 1 then 1 else 2,
    Qnom=30,
    Qb=10,
    Qh=40,
    Hrb=50,
    Hrh=80,
    Qforce=0,
    A=0.011) annotation (Placement(transformation(
        extent={{-6,-5.5},{6,5.5}},
        rotation=-90,
        origin={-17.5,-106})));

  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet ori_living2(
    redeclare package Medium = Medium,
    inletType=if ventilationSystem == 3 then 2 else 1,
    Qinf=Qinf_living2,
    Qsup=Qsup_living2,
    dPsup=dPsup_living2,
    dPinf=dPinf_living2,
    Qb=Qb_hygroInlet,
    Qh=Qh_hygroInlet,
    Hrb=Hrb_hygroInlet,
    Hrh=Hrh_hygroInlet,
    dP_ref=dP_ref_hygroInlet,
    A=0.011) annotation (Placement(transformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-171,-79})));

  // WC outlet: self-regulating in all three systems
  // Auto: 30 m3/h. Hygro A and Hygro B: 5 m3/h with a timed boost to 30 m3/h
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationOutlet
    ori_outlet_SDB_WC(
    redeclare package Medium = Medium,
    outletType=1,
    Qnom=if ventilationSystem == 1 then 30 else 5,
    Qforce=30,
    A=0.011) annotation (Placement(transformation(
        extent={{-6,-5.5},{6,5.5}},
        rotation=-90,
        origin={-1.5,-106})));

protected
   BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT boundary(
    redeclare package Medium = Medium,
    use_T_in=true,
    use_Xi_in=true,
    use_C_in=true,
    nPorts=24)
    annotation (Placement(transformation(extent={{98,98},{78,118}})));

   Modelica.Blocks.Math.Add add
    annotation (Placement(transformation(extent={{-160,-92},{-156,-88}})));

  Modelica.Blocks.Sources.RealExpression renewal(y=0) "m3/h"
    annotation (Placement(transformation(extent={{78,-22},{86,-6}})));
  Modelica.Blocks.Math.Gain VFlow_In_R1(k=1)
    annotation (Placement(transformation(extent={{32,62},{36,66}})));
  Modelica.Blocks.Math.Gain VFlow_In_R2(k=1)
    annotation (Placement(transformation(extent={{56,62},{60,66}})));
  Modelica.Blocks.Math.Gain VFlow_In_Entrance(k=1)
    annotation (Placement(transformation(extent={{92,-16},{96,-12}})));
  Modelica.Blocks.Math.Gain VFlow_In_R3(k=1)
    annotation (Placement(transformation(extent={{88,-78},{92,-74}})));
  Modelica.Blocks.Math.Gain VFlow_In_Living(k=1)
    annotation (Placement(transformation(extent={{-152,-92},{-148,-88}})));

public
  BuildSysPro.BaseClasses.HeatTransfer.Sensors.TemperatureSensor
    temperatureSensor
    annotation (Placement(transformation(extent={{50,100},{62,112}})));
  Modelica.Blocks.Interfaces.RealInput X_ext[Medium.nX]
    "Mass fraction of vapor (kg/kg)"
                                   annotation (Placement(transformation(
          extent={{178,-98},{138,-58}}),   iconTransformation(extent={{136,-36},
            {116,-16}})));
  Modelica.Blocks.Interfaces.RealInput C_ext[Medium.nC]
    "Mass fraction of traces (kg/kg)"
                              annotation (Placement(transformation(extent={{178,
            -120},{138,-80}}),        iconTransformation(extent={{136,-58},
            {116,-38}})));
  Modelica.Blocks.Math.Sum VFlowExtracted(nin=3)
    annotation (Placement(transformation(extent={{132,18},{142,28}})));
  Modelica.Blocks.Math.Sum VFlowInjected(nin=5)
    annotation (Placement(transformation(extent={{134,0},{144,10}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.IAQSensor QAISensorLiving(
      redeclare package Medium = Medium, AirType=AirType)
    annotation (Placement(transformation(extent={{-110,-30},{-100,-20}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.IAQSensor
    QAISensorEntrance(redeclare package Medium = Medium, AirType=AirType)
    annotation (Placement(transformation(extent={{-52,-10},{-42,0}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.IAQSensor
    QAISensorKitchen(redeclare package Medium = Medium, AirType=AirType)
    annotation (Placement(transformation(extent={{-42,34},{-32,44}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.IAQSensor QAISensorR1(
      redeclare package Medium = Medium, AirType=AirType)
    annotation (Placement(transformation(extent={{-14,30},{-4,40}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.IAQSensor QAISensorR2(
      redeclare package Medium = Medium, AirType=AirType)
    annotation (Placement(transformation(extent={{44,30},{54,40}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.IAQSensor QAISensorR3(
      redeclare package Medium = Medium, AirType=AirType)
    annotation (Placement(transformation(extent={{76,-68},{86,-58}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.IAQSensor QAISensorWC(
      redeclare package Medium = Medium, AirType=AirType)
    annotation (Placement(transformation(extent={{20,-76},{30,-66}})));
equation

  connect(boundary.ports[1], ori_outlet_kitchen.port_b);

  connect(boundary.ports[2], ori_room1.port_a);
  connect(boundary.ports[3], ori_room2.port_a);
  connect(boundary.ports[4], ori_room3.port_a);
  connect(boundary.ports[5], ori_outlet_SDB_WC.port_b);
  connect(boundary.ports[6], ori_outlet_SDB_bathroom.port_b);
  connect(boundary.ports[7], ori_living2.port_a);
  connect(boundary.ports[8], ori_living1.port_a);

  connect(add.y, VFlow_In_Living.u);

  connect(renewal.y, VFlow_In_Entrance.u);

  connect(X_ext[1], boundary.Xi_in[1]);
  connect(C_ext, boundary.C_in);
  connect(temperatureSensor.T, boundary.T_in);

  connect(T_ext, temperatureSensor.port);
  connect(ori_living2.port_b, Living.ports[7]);
  connect(ori_living1.port_b, Living.ports[8]);
  connect(ori_outlet_kitchen.port_a, Kitchen.ports[5]);
  connect(ori_room1.port_b, Room1.ports[5]);
  connect(ori_room2.port_b, Room2.ports[5]);
  connect(ori_room3.port_b, Room3.ports[7]);
  connect(ori_outlet_SDB_WC.port_a, Bathroom.ports[5]);
  connect(ori_outlet_SDB_bathroom.port_a, Bathroom.ports[6]);

  connect(boost[1], ori_outlet_kitchen.boost);
  connect(boost[2], ori_outlet_SDB_bathroom.boost);
  connect(boost[3], ori_outlet_SDB_WC.boost);

  // Injected flows [m3/h]
  connect(ori_living2.V_flow_m3h, add.u1);
  connect(ori_living1.V_flow_m3h, add.u2);
  connect(ori_room1.V_flow_m3h, VFlow_In_R1.u);
  connect(ori_room2.V_flow_m3h, VFlow_In_R2.u);
  connect(ori_room3.V_flow_m3h, VFlow_In_R3.u);

  // Extracted flows [m3/h]
  connect(ori_outlet_kitchen.V_flow_m3h, VFlowExtracted.u[1]);
  connect(ori_outlet_SDB_bathroom.V_flow_m3h, VFlowExtracted.u[2]);
  connect(ori_outlet_SDB_WC.V_flow_m3h, VFlowExtracted.u[3]);

  connect(VFlow_In_R1.y, VFlowInjected.u[1]);
  connect(VFlow_In_R2.y, VFlowInjected.u[2]);
  connect(VFlow_In_Entrance.y, VFlowInjected.u[3]);
  connect(VFlow_In_R3.y, VFlowInjected.u[4]);
  connect(VFlow_In_Living.y, VFlowInjected.u[5]);

  connect(VitrageSejourOuest.port_ext_lower, boundary.ports[9]);
  connect(VitrageSejourOuest.port_ext_upper, boundary.ports[10]);
  connect(VitrageSejourOuest.T_ext, temperatureSensor.port);
  connect(VitrageSejourSudAF.T_ext, temperatureSensor.port);
  connect(VitrageSejourSudAF.port_ext_upper, boundary.ports[11]);
  connect(VitrageSejourSudAF.port_ext_lower, boundary.ports[12]);
  connect(VitrageCuisineNord.port_ext_upper, boundary.ports[13]);
  connect(VitrageCuisineNord.port_ext_lower, boundary.ports[14]);
  connect(VitrageCuisineNord.T_ext, temperatureSensor.port);
  connect(VitrageR1Nord.port_ext_upper, boundary.ports[15]);
  connect(VitrageR1Nord.port_ext_lower, boundary.ports[16]);
  connect(VitrageR1Nord.T_ext, temperatureSensor.port);
  connect(VitrageR2Est.port_ext_upper, boundary.ports[17]);
  connect(VitrageR2Est.port_ext_lower, boundary.ports[18]);
  connect(VitrageR2Est.T_ext, temperatureSensor.port);
  connect(VitrageR3Est.port_ext_lower, boundary.ports[19]);
  connect(VitrageR3Est.port_ext_upper, boundary.ports[20]);
  connect(VitrageR3Est.T_ext, temperatureSensor.port);
  connect(VitrageR3Sud.port_ext_lower, boundary.ports[21]);
  connect(VitrageR3Sud.port_ext_upper, boundary.ports[22]);
  connect(temperatureSensor.port, VitrageR3Sud.T_ext);
  connect(VitrageSDBSud.port_ext_lower, boundary.ports[23]);
  connect(VitrageSDBSud.port_ext_upper, boundary.ports[24]);
  connect(VitrageSDBSud.T_ext, temperatureSensor.port);
  connect(QAISensorLiving.port, Living.ports[9]);
  connect(QAISensorEntrance.port, Entrance.ports[13]);
  connect(QAISensorKitchen.port, Kitchen.ports[6]);
  connect(QAISensorR1.port, Room1.ports[6]);
  connect(QAISensorR2.port, Room2.ports[6]);
  connect(QAISensorR3.port, Room3.ports[8]);
  connect(QAISensorWC.port, Bathroom.ports[7]);
annotation (Placement(transformation(extent={{-12,-50},{8,-25}})),
Icon(coordinateSystem(preserveAspectRatio=false, extent={{-220,-140},{140,
            120}}),
graphics={
        Bitmap(extent={{172,116},{-172,-116}},
                                             fileName=
              "modelica://BuildSysPro/Resources/Images/Batiments/Batiments_types/Mozart/Mozart.png",
          origin={-42,-1.42109e-14},
          rotation=180),
        Text(
          extent={{-117,-113},{74,-137}},
          lineColor={0,0,0},
          textString="Mozart Multizone"),
        Ellipse(
          extent={{-219,143},{-159,87}},
          lineColor={255,255,0},
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid)}),
           Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-220,
            -140},{140,120}})),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>MozartMultizoneMEV is the Mozart house of BuildSysPro (single-storey detached house) divided into <b>7 zones</b>, with a single-flow mechanical ventilation. Each zone has its own air volume, so the temperature, the humidity and the pollutant concentrations are computed room by room.</p>
<p><b>Zones:</b> <code>Living</code> (living room), <code>Kitchen</code>, <code>Room1</code>, <code>Room2</code>, <code>Room3</code> (bedrooms), <code>Bathroom</code> (bathroom and WC together) and <code>Entrance</code> (hall). The envelope of each zone (ceiling, floor, exterior walls, thermal bridges) is modelled in the zone models of <code>MozartZones</code>, with the same building data and geometry as the BuildSysPro Mozart house. The windows, internal walls, internal doors and air volumes are in the base model <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneBase\">MozartMultizoneBase</a>.</p>
<p><b>Path of the air:</b></p>
<ul>
<li>outdoor air enters the living room and the bedrooms through the air inlets (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet\">VentilationInlet</a>);</li>
<li>it crosses the internal doors to the hall (each room is connected to the hall), then to the kitchen and the bathroom;</li>
<li>it is extracted by the outlets (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationOutlet\">VentilationOutlet</a>) of the kitchen, the bathroom and the WC. The bathroom and WC outlets are both on the <code>Bathroom</code> volume.</li>
<li>The internal doors are open between <code>hourDoorsOpen</code> and <code>hourDoorsClosed</code> (default 6:00 to 23:00, tab <i>Internal doors</i>) and closed otherwise (leak of 20 cm&sup2; per door). The variable <code>doorsOpen</code> (1 = open, 0 = closed) gives the state of the doors.</li>
<li>The windows are closed (small leak) or open (large opening), following their opening inputs.</li>
</ul><p>The outdoor air (<code>boundary</code>) has the outdoor temperature, humidity and pollutant concentrations, at constant pressure.</p>
<p><b>Ventilation system.</b> One parameter, <code>ventilationSystem</code>, sets the type of all the inlets and outlets:</p>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\">
<tr><td><p><b>ventilationSystem</b></p></td><td><p><b>Air inlets</b> (living room: 2, each bedroom: 1)</p></td><td><p><b>Kitchen outlet</b></p></td><td><p><b>Bathroom outlet</b></p></td><td><p><b>WC outlet</b></p></td></tr>
<tr><td><p>1 = Auto</p></td><td><p>self-regulating: 30 m&sup3;/h per bedroom, 2 &times; 22 m&sup3;/h in the living room</p></td><td><p>45 m&sup3;/h</p></td><td><p>30 m&sup3;/h</p></td><td><p>30 m&sup3;/h</p></td></tr>
<tr><td><p>2 = Hygro A</p></td><td><p>self-regulating, as Auto</p></td><td><p>hygro: 10 to 45 m&sup3;/h (RH 20 to 55 &percnt;)</p></td><td><p>hygro: 10 to 40 m&sup3;/h (RH 50 to 80 &percnt;)</p></td><td><p>5 m&sup3;/h</p></td></tr>
<tr><td><p>3 = Hygro B</p></td><td><p>hygro: 5 to 45 m&sup3;/h at 20 Pa (RH 50 to 60 &percnt;)</p></td><td><p>as Hygro A</p></td><td><p>as Hygro A</p></td><td><p>5 m&sup3;/h</p></td></tr>
</table>
<p><b>Boost:</b> the input <code>boost</code> is an on/off signal: 0 = normal operation, 1 = boost. During the boost, the outlet extracts the flow <code>Qforce</code> (kitchen: 120 m&sup3;/h, WC: 30 m&sup3;/h; the bathroom has no boost).</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>Arr&ecirc;t&eacute; du 24 mars 1982 relatif &agrave; l&apos;a&eacute;ration des logements (extract flows of dwellings).</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<p>The parameters are organised in tabs in the Dymola dialog. Only the parameters that need a choice are described below; the others are explained by their description in the dialog. Inputs that appear when an option is set to true must be connected.</p>

<p><b>1. Inputs that are always present</b></p>
<ul>
<li><code>G</code> (solar data), <code>T_ext</code> (outdoor temperature, heat port) and <code>X_ext</code> (outdoor water vapour mass fraction, kg/kg): from <code>MeteofileIAQ</code> (<code>G</code>, <code>T_dry</code>, <code>X</code>).</li>
<li><code>C_ext</code>: outdoor concentration of each pollutant of <code>AirType</code> [kg/kg], from <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.ReadExternalConcentration\">ReadExternalConcentration</a>.</li>
<li><code>boost[3]</code>: boost of the outlets, [1] kitchen, [2] bathroom, [3] WC: 0 = normal operation, 1 = boost (see <i>Boost</i> above).</li>
<li>Window opening, 0 = closed, 1 = open: <code>FenetreSejourOuest</code>, <code>FenetreSejourSud</code> (living room), <code>FenetreCuisineNord</code> (kitchen), <code>FenetreR1Nord</code> (bedroom 1), <code>FenetreR2Est</code> (bedroom 2), <code>FenetreR3Est</code>, <code>FenetreR3Sud</code> (bedroom 3). The bathroom window is always closed.</li>
<li><code>T_int_living</code>, ..., <code>T_int_entrance</code>: heat ports of the zones. The house has no heating: connect here the heating of each zone (e.g. <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.Components.JouleHeatingPIControlledMozart\">JouleHeatingPIControlledMozart</a>) or a fixed temperature. If they are not connected, the temperatures change freely.</li>
</ul>

<p><b>2. Tab <i>General</i></b></p>
<ul>
<li><code>paraMaisonRT</code>: building regulation record (e.g. <code>Mozart2020</code>): walls, windows, thermal bridges.</li>
<li><code>AirType</code>: air profile, i.e. the pollutants followed (<code>Pure_Air</code>: humidity only). <code>use_C_flow_interaction</code> = true computes the exchanges of pollutants with the walls and doors: only with a profile that has pollutants, keep false with <code>Pure_Air</code>.</li>
<li><code>ventilationSystem</code>: 1 = Auto, 2 = Hygro A, 3 = Hygro B (table above). The flows of the outlets are fixed in the model.</li>
</ul>

<p><b>3. Tabs <i>Self-regulating inlets</i> and <i>Hygro inlets</i></b>: the tab used depends on <code>ventilationSystem</code>; the other one is greyed out.</p>
<ul>
<li><i>Self-regulating inlets</i> (Auto and Hygro A), one group per room: <code>Qinf</code> = module (flow at <code>dPinf</code>, usually 20 Pa) and <code>Qsup</code> = flow at <code>dPsup</code> (usually 100 Pa) [m&sup3;/h]. Defaults: bedrooms module 30, living room 2 &times; module 22. See <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet\">VentilationInlet</a>.</li>
<li><i>Hygro inlets</i> (Hygro B), same values for the 5 inlets: <code>Qb_hygroInlet</code> and <code>Qh_hygroInlet</code> = minimum and maximum flows [m&sup3;/h, at <code>dP_ref_hygroInlet</code>], reached below <code>Hrb_hygroInlet</code> and above <code>Hrh_hygroInlet</code> [&percnt; RH]. Defaults: 5 to 45 m&sup3;/h at 20 Pa, between 50 and 60 &percnt; RH. Without envelope leaks, <code>Qb_hygroInlet</code> = 5 m&sup3;/h can lead to a strong depressurization of the house and make the simulation fail: the example <a href=\"modelica://BuildSysPro.BuildingStock.Examples.MozartAeraulicMEV\">MozartAeraulicMEV</a> uses 10 m&sup3;/h (see Known limits).</li>
</ul>

<p><b>4. Tab <i>Internal Sources</i></b>: what is produced inside the house (occupants, cooking, showers). By default, nothing. Each input has 7 rows, one per zone: 1 Living, 2 Kitchen, 3 Bathroom, 4 Room1, 5 Room2, 6 Room3, 7 Entrance.</p>
<ul>
<li><b>Pollutants:</b> <code>use_traces_source_file</code> = true. The inputs <code>internal_prod_gas</code> and <code>internal_prod_part</code> [kg/s] appear: connect them to <code>GasProduction</code> and <code>ParticleProduction</code> of <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.Components.internalSourcesMozart\">internalSourcesMozart</a>.</li>
<li><b>Water vapour:</b> <code>use_Vapor_source</code> = true, with one or both origins:
<ul>
<li><code>use_Vapor_source_file</code> = true (default): input <code>internal_prod_vap</code> [kg/s], to connect to <code>VaporProduction</code> of internalSourcesMozart;</li>
<li><code>use_AirAir_HP</code> = true: input <code>RR_HP_condensation</code> [kg/s], vapour from the condensates of an air-to-air heat pump (from your own heat pump model).</li>
</ul></li>
<li>With internalSourcesMozart (vapour and pollutants in the same file): <code>use_traces_source_file</code> and <code>use_Vapor_source</code> = true.</li>
</ul>

<p><b>5. Tabs <i>Windows</i> and <i>French windows</i></b>: as in BuildSysPro, the house has two kinds of windows: windows (kitchen, bedroom 1, bathroom) and French windows, i.e. glazed doors down to the floor (living room, bedrooms 2 and 3). The parameters ending with PF or 1 are those of the French windows.</p>
<ul>
<li>Shutters: the inputs Volet...  give the closing fraction of the shutter (0 = open, 1 = closed). They appear, and must be connected, when the option is true:
<ul>
<li><code>useVolet</code> = true (windows): <code>VoletCuisineNord</code>, <code>VoletR1Nord</code>, <code>VoletSDBSud</code>;</li>
<li><code>useVoletPF</code> = true (French windows): <code>VoletSejourSud</code>, <code>VoletSejourOuest</code>, <code>VoletR2Est</code>, <code>VoletR3Est</code>, <code>VoletR3Sud</code>.</li>
</ul>
For shutters always open, connect a <code>Modelica.Blocks.Sources.Constant</code> with k = 0.</li>
<li>Thermal opening: <code>useOuverture</code>, <code>useOuverturePF</code> add the extra heat loss of the open windows computed by the thermal window model (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Window\">Window</a>), which depends on the wind (input <code>V</code>, to connect to <code>MeteofileIAQ.V</code>). They do not change the air flow through the window. Keep them false (default): the air flow through the open window already carries the heat, humidity and pollutants.</li>
<li>Solar reduction factors: <code>useReduction</code> and its parameters (tab <i>Windows</i>) for the windows; <code>useReduction1</code> and its parameters (tab <i>French windows</i>) for the French windows.</li></ul>

<p><b>6. Other tabs</b></p>
<ul>
<li><i>Thermal flows</i>, <i>Walls</i>, <i>Envelope</i>: usually left at their default values. Keep <code>CLOintPlancher</code> = true; with <code>GLOEXT</code> = true, connect <code>T_sky</code>.</li>
</ul>

<p><b>7. Main results</b></p>
<ul>
<li>Each zone: <code>Living.T</code>, ..., and the sensors <code>QAISensorLiving</code>, <code>QAISensorKitchen</code>, ...: relative humidity <code>phi</code>, <code>GasConcentration</code>, <code>ParticleConcentration</code> [kg/m&sup3;]. The sensor of the bathroom is called <code>QAISensorWC</code>.</li>
<li>Ventilation: <code>VFlowInjected.y</code> and <code>VFlowExtracted.y</code> (total flows of the inlets and outlets) [m&sup3;/h]; each inlet or outlet: <code>V_flow_m3h</code> (e.g. <code>ori_room1.V_flow_m3h</code>).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>All the openings to the outdoors (inlets, outlets, windows) are connected to the same outdoor boundary, at constant pressure: the wind is not taken into account. The temperature difference between indoor and outdoor air is taken into account through the open windows (warm air leaves at the top, cold air enters at the bottom).</li>
<li>Apart from the windows and doors, the envelope has no leaks: the outdoor air enters only through the inlets and the windows.</li>
<li>The parameters of the outlets (kitchen, bathroom, WC) are fixed in the model and are not in the dialog: extracted flows, humidity limits of the hygro outlets and boost flows (values in the table of the ventilation systems). To use other values, modify the outlets <code>ori_outlet_kitchen</code>, <code>ori_outlet_SDB_bathroom</code> and <code>ori_outlet_SDB_WC</code> in the model.</li>
<li>The bathroom and the WC are one zone.</li>
<li>Internal doors: they all open and close at the same time, every day (same schedule all week). <code>hourDoorsOpen</code> must be smaller than <code>hourDoorsClosed</code> (no opening across midnight); otherwise the schedule is wrong. When closed, each door has a leak of 20 cm&sup2;, small compared to a usual door undercut: at night, the air extracted in the kitchen and the bathroom must pass through these leaks, and these rooms go down to about -45 Pa.</li>
<li>Without envelope leaks, the house can be strongly depressurized when the extraction is high and the inlets let in little air: e.g. in Hygro B, during a kitchen boost with dry rooms (hygro inlets near their minimum flow), the pressure difference can exceed 100 Pa. This happens mostly at the start of the simulation, while the humidity of the rooms settles: the first days of results should be read with care.</li>
<li>Keep <code>CLOintPlancher</code> = true (default): the solar flux transmitted by the windows is absorbed by the floor. The option false (all walls) is not supported yet and the model will not translate.</li>
<li>The windows use the default reference heights of <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ\">WindowIAQ</a> (<code>hA</code> = <code>hB</code> = 1.35 m, i.e. an opening that starts at the floor of a 2.7 m high room). This is close for the French windows, but not for the windows of the kitchen and bedroom 1 (sill at about 1 m): the stack-driven flow through these windows, when open, is approximate.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Example of use: <a href=\"modelica://BuildSysPro.BuildingStock.Examples.MozartAeraulicMEV\">MozartAeraulicMEV</a>.</p>

<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2026, Hiba AJIB: MozartMultizoneAuto, MozartMultizoneHygroA and MozartMultizoneHygroB merged into one model with the parameter ventilationSystem.</li>
<li>2024, Hasan Sayegh: Initial implementation of the MozartMultizoneVMC model (former MozartMultizoneAuto).</li>
</ul>
</html>"));
end MozartMultizoneMEV;
