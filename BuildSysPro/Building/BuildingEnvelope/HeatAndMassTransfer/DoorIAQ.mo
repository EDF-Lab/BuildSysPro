within BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer;
model DoorIAQ

   // thermal wall parameters=================================================
  import      Modelica.Units.SI;

  replaceable parameter BuildSysPro.Media.Pure_Air AirType constrainedby
    BuildSysPro.Media.GenericAirType
    "Air quality profile: select the record matching the number/type of pollutants to track"
    annotation (choicesAllMatching=true, Dialog(group="Media"));

  replaceable parameter BuildSysPro.Utilities.Records.GenericWall caracParoi
    "Wall composition"
   annotation (choicesAllMatching=true, Dialog(group="General properties of the wall"));

       parameter Boolean use_C_flow_interaction = false
    "Set to true to enable air/wall interaction for traces"
    annotation(Evaluate=true, Dialog(group="Media"));
            parameter Boolean two_sides_C_flow_interaction = true
       "Set to true to enable two sides air/wall interaction for traces"
       annotation( Dialog(group="Media"));

  // Type of wall
  parameter Integer ParoiActive=1
      annotation (Dialog(group="Type of wall"),
      choices(choice=1 "Conventional wall",
      choice=2 "Water-based heating wall",
      choice=3 "Electric radiant wall",radioButtons=true));

    parameter Boolean ParoiInterne=false
    "Wall position"
    annotation (Dialog(group="Type of wall"),choices(choice=true "Internal wall",
      choice=false "Outer wall", radioButtons=true));

  // Optional parameters
  parameter Boolean RadInterne=false
    "Inclusion of irradiation which is absorbed on the inner face"
    annotation (Dialog(group="Options"),choices(choice=true "yes", choice=false "no", radioButtons=true));
  parameter Boolean RadExterne=false
    "In case of internal wall, inclusion of irradiation which is absorbed on the outer face"
    annotation (Dialog(group="Options"),choices(choice=true "yes", choice=false "no", radioButtons=true));
  parameter Boolean GLOext=false
    "Inclusion of LW radiation (infrared) between the wall, the environment and the sky"
    annotation (Dialog(group="Options"),choices(choice=true "yes", choice=false "no", radioButtons=true));

  // General properties
  parameter Modelica.Units.NonSI.Angle_deg incl=90
    "Tilt of the surface relative to the horizontal - toward the ground=180°, toward the sky=0°, vertical=90°"
    annotation (Dialog(enable=GLOext, group="General properties of the wall"));
  parameter SI.Area S=wOpe*hOpe "Wall surface without windows"
    annotation (Dialog(group="General properties of the wall"));

  parameter SI.CoefficientOfHeatTransfer hs_ext=25
    "Global or convective surface exchange coefficient on the outer face depending on the selected mode (GLOext)"
    annotation (Dialog(group="General properties of the wall"));
  parameter SI.CoefficientOfHeatTransfer hs_int=7.69
    "Surface exchange coefficient on the inner face"
    annotation (Dialog(group="General properties of the wall"));
  parameter Real eps=0.9 "Emissivity of the outer surface of the wall in LWR (concrete 0.9)"
    annotation (Dialog(enable=GLOext, group="General properties of the wall"));
  parameter Real alpha_ext=0.6
    "Absorption coefficient of the outer wall in the visible (around 0.3 for clear walls and 0.9 for dark shades)"
    annotation (Dialog(enable=(not ParoiInterne), group="General properties of the wall"));

  // Initialization
  parameter SI.Temperature Tp=293.15
    "Initial temperature of the wall"
    annotation (Dialog(group="Initialization"));
  parameter BuildSysPro.Utilities.Types.InitCond InitType=BuildSysPro.Utilities.Types.InitCond.SteadyState
    annotation (Dialog(group="Initialization"));

  // Parameter common to resistive and water-based heating walls
  parameter Integer nP=1
    "Number of the layer whose upper border is the site of power injection - must be strictly lower than n"
    annotation (Dialog(enable=not (ParoiActive==1), group="Type of wall"));

  // Parameters specific to a water-based heating wall
  parameter Integer nD=8 "Number of discretization slices of the water floor"
    annotation (Dialog(enable=ParoiActive==2, tab="Water-based heating wall parameters"));
  parameter SI.Distance Ltube=128 "Floor heating coil length"
    annotation (Dialog(enable=ParoiActive==2, tab="Water-based heating wall parameters"));
  parameter SI.Distance DiametreInt=0.013
    "Inside diameter of the tube"
    annotation (Dialog(enable=ParoiActive==2, tab="Water-based heating wall parameters"));
  parameter SI.Distance eT=0.0015 "Tube thickness"
    annotation (Dialog(enable=ParoiActive==2, tab="Water-based heating wall parameters"));
  parameter SI.ThermalConductivity lambdaT=0.35
    "Thermal conductivity of the tube"
    annotation (Dialog(enable=ParoiActive==2, tab="Water-based heating wall parameters"));

    //=======================================================================
 // parameters aeraulic window
 ///////////////////////////////////////////

    replaceable package Medium =
    Modelica.Media.Interfaces.PartialMedium "Medium in the component"
      annotation (choices(
        choice(redeclare package Medium = IBPSA.Media.Air "Moist air")));

  parameter Modelica.Units.SI.Velocity vZer=0.001
    "Minimum velocity to prevent zero flow. Recommended: 0.001";

    parameter Real CDOpe=0.65 "Discharge coefficient of open door"
    annotation (Dialog(group="Open door"));

  parameter Real mOpe = 0.5 "Flow exponent for door of open door"
    annotation (Dialog(group="Open door"));

      parameter Integer nCom=10 "Number of compartments for the discretization";

  parameter Modelica.Units.SI.PressureDifference dp_turbulent(
    min=0,
    displayUnit="Pa") = 0.01
    "Pressure difference where laminar and turbulent flow relation coincide. Recommended: 0.01";

  parameter Modelica.Units.SI.Length hA=2.7/2
    "Height of reference pressure zone A" annotation (Dialog(group="Geometry"));
  parameter Modelica.Units.SI.Length hB=2.7/2
    "Height of reference pressure zone B" annotation (Dialog(group="Geometry"));

  // Diagnostics
  parameter Boolean show_T = false
    "= true, if actual temperature at port is computed"
    annotation (
      Dialog(tab="Advanced", group="Diagnostics"),
      HideResult=true);

   parameter Boolean ForceErrorControlOnFlow = true
    "Flag to force error control on m_flow. Set to true if interested in flow rate"
    annotation(Dialog(tab="Advanced"));

  parameter Modelica.Units.SI.PressureDifference dpCloRat(
    min=0,
    displayUnit="Pa") = 4 "Pressure drop at rating condition of closed door"
    annotation (Dialog(group="Rating conditions"));

  parameter Real CDCloRat(min=0, max=1)=1
    "Discharge coefficient at rating conditions of closed door"
      annotation (Dialog(group="Rating conditions"));

  parameter Modelica.Units.SI.Area LClo(min=0)
    "Effective leakage area of closed door"
    annotation (Dialog(group="Closed door"));

  parameter Real CDClo=0.65 "Discharge coefficient of closed door"
    annotation (Dialog(group="Closed door"));

  parameter Real mClo= 0.65 "Flow exponent for crack of closed door"
    annotation (Dialog(group="Closed door"));

  parameter Modelica.Units.SI.Length wOpe=0.9 "Width of opening"
    annotation (Dialog(group="Geometry"));

  parameter Modelica.Units.SI.Length hOpe=2.1 "Height of opening"
    annotation (Dialog(group="Geometry"));

  //************************************* IAQ Wall parameters ********************************//
  //*************************************************************************************//
  parameter BuildSysPro.Utilities.Data.SolidsIAQ.Materials Mat_int=
      BuildSysPro.Utilities.Data.SolidsIAQ.Concrete()
    "Material used for sorption" annotation (Dialog(tab="General IAQ", group=
          "Wall parameters"), choicesAllMatching=true);
  parameter BuildSysPro.Utilities.Data.SolidsIAQ.Materials Mat_ext=
      BuildSysPro.Utilities.Data.SolidsIAQ.Concrete()
    "Material used for sorption" annotation (Dialog(tab="General IAQ", group=
          "Wall parameters"), choicesAllMatching=true);

   parameter Real nature=0
     "Wall inclination to calculate the particular deposit / 1: horizontal low (floor), 0: vertical, -1: horizontal above (ceiling), No intermediate inclination for the moment" annotation (Dialog(tab="General IAQ",group="Wall parameters"));
   parameter Modelica.Units.SI.Velocity u_fric_int=0.03 "Rate of friction m/s" annotation (Dialog(tab="General IAQ",group="Wall parameters"));
   parameter Modelica.Units.SI.Velocity u_fric_ext=0.03 "Rate of friction m/s" annotation (Dialog(tab="General IAQ",group="Wall parameters"));

  //************************************* Gas traces *************************************//
  //*************************************************************************************//
    parameter Modelica.Units.SI.Velocity ka[6,9]={
    {4.1e-5,4.2e-5,4.3e-5,4.4e-5,4.5e-5,4.6e-5,4.6e-5,4.6e-5,4.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5}}
    "Matrix of the coefficients of adsorption for both the entity i and material, in m.s-1"
    annotation (Dialog(tab="Gazuous Interaction",compact=true));
   parameter Real kd[6,9](each unit="1/s")={
    {4.1e-5,4.2e-5,4.3e-5,4.4e-5,4.5e-5,4.6e-5,4.6e-5,4.6e-5,4.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5}}
    "Matrix of the coefficients of desorption for both the entity i and material, in s-1"
    annotation (Dialog(tab="Gazuous Interaction",compact=true));

  //************************************* Particle traces ********************************//
  //*************************************************************************************//
   parameter Modelica.Units.SI.Density Rhop=2000 "theoric density of all particles kg/m3" annotation (Dialog(tab="Inert Particle Interaction"));
   parameter Boolean use_constant_deposition_rate = false
     "Set to true to use constant deposition velocities VdepPM_ref, false to compute them from nature, u_fric and Rhop"
     annotation(Evaluate=true, Dialog(tab="Inert Particle Interaction"));
   parameter Modelica.Units.SI.Velocity VdepPM_ref[3]={3e-5,5e-5,2e-4}
     "Constant deposition velocities of PM1, PM2.5, PM10, averaged over all room surfaces"
     annotation (Dialog(tab="Inert Particle Interaction",enable=use_constant_deposition_rate));
   parameter Real Vrs[AirType.nb_particles](each unit="1/s")=1.0e-10*fill(1, AirType.nb_particles)
     "Particle resuspension rates, in s-1" annotation (Dialog(tab="Inert Particle Interaction"));
   parameter Modelica.Units.SI.Diameter d[4]={1e-8,1e-6,2.5e-6,1e-5} "Diameter of the particles m" annotation (Dialog(tab="Inert Particle Interaction"));

  //************************************* EMPD model *************************************//
  //*************************************************************************************//
  parameter Modelica.Units.SI.Time tp[2]={24*3600,9*24*3600}
    "1 = short period of hulidity in the volume, default =1 day //2 = long period of humidity in the volume, default = 1 year" annotation (Dialog(tab="Humidity Interaction",compact=true));
  parameter Real Rwater=461.9
    "Specific constants of the water = R/Mwater (m3.Pa/mol)" annotation (Dialog(tab="Humidity Interaction",compact=true));
  parameter Real h_conv=10
    "Coefficient of thermal convection (W.m−2.K−1) of the room" annotation (Dialog(tab="Humidity Interaction",compact=true));

  //===========================================================================================

public
  BuildSysPro.IBPSA.Airflow.Multizone.DoorDiscretizedOperable AeraulicDor(
    show_T=show_T,
    redeclare package Medium = Medium,
    vZer=vZer,
    dpCloRat=dpCloRat,
    CDCloRat=CDCloRat,
    LClo=LClo,
    CDOpe=CDOpe,
    CDClo=CDClo,
    nCom=nCom,
    dp_turbulent(displayUnit="Pa") = dp_turbulent,
    wOpe=wOpe,
    hOpe=hOpe,
    hA=hA,
    hB=hB,
    forceErrorControlOnFlow=ForceErrorControlOnFlow,
    mOpe=mOpe,
    mClo=mClo) "Discretized door" annotation (Placement(transformation(
        extent={{-21,-21},{21,21}},
        rotation=180,
        origin={5,-49})));
  Modelica.Fluid.Interfaces.FluidPort_a port_ext_upper(redeclare final package
      Medium = Medium)
    "Fluid connector a1 (positive design flow direction is from port_a1 to port_b1)"
    annotation (Placement(transformation(extent={{-108,-56},{-88,-36}}),
        iconTransformation(extent={{-98,-64},{-78,-44}})));
  Modelica.Fluid.Interfaces.FluidPort_b port_ext_lower(redeclare final package
      Medium = Medium)
    "Fluid connector b1 (positive design flow direction is from port_a1 to port_b1)"
    annotation (Placement(transformation(extent={{-88,-90},{-108,-70}}),
        iconTransformation(extent={{-80,-102},{-100,-82}})));
  Modelica.Fluid.Interfaces.FluidPort_a port_int_lower(redeclare final package
      Medium = Medium)
    "Fluid connector a1 (positive design flow direction is from port_a1 to port_b1)"
    annotation (Placement(transformation(extent={{92,-92},{112,-72}}),
        iconTransformation(extent={{82,-100},{102,-80}})));
  Modelica.Fluid.Interfaces.FluidPort_b port_int_upper(redeclare final package
      Medium = Medium)
    "Fluid connector b1 (positive design flow direction is from port_a1 to port_b1)"
    annotation (Placement(transformation(extent={{112,-54},{92,-34}}),
        iconTransformation(extent={{102,-58},{82,-38}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_b port_IAQ_ext(
      redeclare package Medium = Medium)
    if two_sides_C_flow_interaction and use_C_flow_interaction annotation (
      Placement(transformation(extent={{-100,38},{-80,60}}), iconTransformation(
          extent={{-100,38},{-80,60}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_a port_IAQ_int(
      redeclare package Medium = Medium) if use_C_flow_interaction annotation (
      Placement(transformation(extent={{78,42},{98,62}}), iconTransformation(
          extent={{78,42},{98,62}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "Outdoor air temperature"
    annotation (Placement(transformation(extent={{-114,-28},{-94,-8}}),
      iconTransformation(extent={{-98,-10},{-78,10}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b T_int
    "Indoor air temperature"
    annotation (Placement(transformation(extent={{98,-28},{118,-8}}),
      iconTransformation(extent={{80,-8},{100,12}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a Ts_ext
    "Outdoor temperature on the wall surface"
    annotation (Placement(transformation(extent={{-56,-36},{-36,-16}}),
      iconTransformation(extent={{-40,-12},{-20,8}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b Ts_int
    "Indoor temperature on the wall surface"
    annotation (Placement(transformation(extent={{18,-28},{38,-8}}),
      iconTransformation(extent={{20,-10},{40,10}})));
  Modelica.Blocks.Interfaces.RealInput Opening "1: open 0: closed"
    annotation (Placement(transformation(extent={{140,44},{100,84}}),
        iconTransformation(extent={{-100,70},{-80,90}})));
  WallIAQ wall_IAQ(
    ParoiActive=ParoiActive,
    ParoiInterne=ParoiInterne,
    RadInterne=RadInterne,
    RadExterne=RadExterne,
    GLOext=GLOext,
    incl=incl,
    S=S,
    AirType=AirType,
    caracParoi(
      n=caracParoi.n,
      m=caracParoi.m,
      e=caracParoi.e,
      mat=caracParoi.mat,
      positionIsolant=caracParoi.positionIsolant),
    hs_ext=hs_ext,
    hs_int=hs_int,
    alpha_ext=alpha_ext,
    eps=eps,
    Tp=Tp,
    InitType=InitType,
    nP=nP,
    nD=nD,
    Ltube=Ltube,
    DiametreInt=DiametreInt,
    eT=eT,
    lambdaT=lambdaT,
    use_C_flow_interaction=use_C_flow_interaction,
    two_sides_C_flow_interaction=two_sides_C_flow_interaction,
    redeclare package Medium = Medium,
    Mat_int=Mat_int,
    Mat_ext=Mat_ext,
    nature=nature,
    u_fric_int=u_fric_int,
    u_fric_ext=u_fric_ext,
    ka=ka,
    kd=kd,
    Rhop=Rhop,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    Vrs=Vrs,
    d=d,
    tp=tp,
    Rwater=Rwater,
    h_conv=h_conv)
    annotation (Placement(transformation(extent={{-30,-18},{32,38}})));
  BuildSysPro.Systems.Controls.Switch switch(valeur_On=false)
    annotation (Placement(transformation(extent={{-80,-10},{-64,2}})));
  Modelica.Blocks.Math.RealToBoolean realToBoolean(threshold=0.1)
    annotation (Placement(transformation(extent={{60,28},{46,42}})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput FluxIncExt[3]
 if not ParoiInterne
    "Surface incident solar flux information 1-Diffuse Flux [W/m2], 2-Direct Flux [W/m2], 3-Cosi"
    annotation (Placement(transformation(extent={{-137,74},{-99,112}}),
        iconTransformation(extent={{-40,80},{-20,100}})));
  Modelica.Blocks.Interfaces.RealInput FluxAbsExt if RadExterne and ParoiInterne
    "Flows (SWR/LWR) absorbed by this wall on its outer face [W]"
    annotation (Placement(transformation(extent={{-138,49},{-98,91}}),
        iconTransformation(extent={{-40,40},{-20,60}})));
  Modelica.Blocks.Interfaces.RealInput WaterIn[2]   if ParoiActive==2
    "Vector containing 1-the fluid temperature (K), 2-the flow [kg/s]"
    annotation (Placement(transformation(extent={{-138,26},{-98,66}}),
        iconTransformation(extent={{-100,20},{-80,40}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_sky if GLOext
    "Sky temperature"
    annotation (Placement(transformation(extent={{-106,-106},{-86,-86}}),
      iconTransformation(extent={{-100,-100},{-80,-80}})));
  Modelica.Blocks.Interfaces.RealInput PelecPRE if ParoiActive==3
    "Electric power injected into the floor"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={0,120}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-90,0})));
  Modelica.Blocks.Interfaces.RealInput FluxAbsInt if RadInterne
    "Flows (SWR/LWR) absorbed by this wall on its inner face [W]"
    annotation (Placement(transformation(extent={{142,78},{102,118}}),
        iconTransformation(extent={{40,40},{20,60}})));
  Modelica.Blocks.Interfaces.RealOutput WaterOut[2]  if ParoiActive==2
    "Vector containing 1-the fluid temperature [K], 2-the flow [kg/s]"
    annotation (Placement(transformation(extent={{100,-110},{120,-90}}),
        iconTransformation(extent={{80,-80},{100,-60}})));
equation
  connect(port_ext_upper, AeraulicDor.port_a2) annotation (Line(points={{-98,-46},
          {-22,-46},{-22,-36.4},{-16,-36.4}}, color={0,127,255}));
  connect(port_ext_lower, AeraulicDor.port_b1) annotation (Line(points={{-98,-80},
          {-24,-80},{-24,-61.6},{-16,-61.6}}, color={0,127,255}));
  connect(AeraulicDor.port_b2, port_int_upper) annotation (Line(points={{26,-36.4},
          {86,-36.4},{86,-44},{102,-44}}, color={0,127,255}));
  connect(AeraulicDor.port_a1, port_int_lower) annotation (Line(points={{26,-61.6},
          {88,-61.6},{88,-82},{102,-82}}, color={0,127,255}));
  connect(Opening, AeraulicDor.y) annotation (Line(points={{120,64},{76,64},{76,
          -49},{28.1,-49}}, color={0,0,127}));
  connect(wall_IAQ.port_IAQ_ext, port_IAQ_ext) annotation (Line(
      points={{-33.1,10.28},{-90,10.28},{-90,49}},
      color={28,108,200},
      thickness=0.5));
  connect(wall_IAQ.port_IAQ_int, port_IAQ_int) annotation (Line(
      points={{33.86,10},{74,10},{74,52},{88,52}},
      color={28,108,200},
      thickness=0.5));
  connect(Ts_ext, wall_IAQ.Ts_ext) annotation (Line(points={{-46,-26},{-24,-26},
          {-24,-22},{-8.3,-22},{-8.3,1.6}}, color={191,0,0}));
  connect(Ts_int, wall_IAQ.Ts_int) annotation (Line(points={{28,-18},{10.3,-18},
          {10.3,1.6}}, color={191,0,0}));
  connect(Opening, realToBoolean.u) annotation (Line(points={{120,64},{76,64},{76,
          54},{66,54},{66,35},{61.4,35}}, color={0,0,127}));
  connect(realToBoolean.y, switch.OnOff) annotation (Line(points={{45.3,35},{36,
          35},{36,50},{-42,50},{-42,4},{-72,4},{-72,0.6}},
                                        color={255,0,255}));
  connect(wall_IAQ.FluxAbsInt, FluxAbsInt) annotation (Line(points={{10.3,24},{60,
          24},{60,98},{122,98}}, color={0,0,127}));
  connect(wall_IAQ.WaterIn, WaterIn) annotation (Line(points={{-26.9,18.4},{-76,
          18.4},{-76,46},{-118,46}}, color={0,0,127}));
  connect(T_sky, wall_IAQ.T_sky) annotation (Line(points={{-96,-96},{-62,-96},{-62,
          -15.2},{-26.9,-15.2}}, color={191,0,0}));
  connect(FluxIncExt, wall_IAQ.FluxIncExt) annotation (Line(points={{-118,93},{-34,
          93},{-34,35.2},{-8.3,35.2}}, color={255,192,1}));
  connect(PelecPRE, wall_IAQ.PelecPRE) annotation (Line(points={{0,120},{0,64},{
          -26.9,64},{-26.9,10}}, color={0,0,127}));
  connect(wall_IAQ.FluxAbsExt, FluxAbsExt) annotation (Line(points={{-8.3,24},{-74,
          24},{-74,70},{-118,70}}, color={0,0,127}));
  connect(wall_IAQ.WaterOut, WaterOut) annotation (Line(points={{28.9,-9.6},{28.9,
          -100},{110,-100}}, color={0,0,127}));
  connect(T_ext, switch.port_a)
    annotation (Line(points={{-104,-18},{-104,-4},{-81,-4}}, color={191,0,0}));
  connect(switch.port_b, wall_IAQ.T_ext) annotation (Line(points={{-63,-4},{-36,
          -4},{-36,1.6},{-26.9,1.6}}, color={191,0,0}));
  connect(wall_IAQ.T_int, T_int) annotation (Line(points={{28.9,1.6},{108,1.6},
          {108,-18}}, color={191,0,0}));
  annotation (
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Door between two zones (two rooms, or a room and the outdoor air), made of:</p>
<ul>
<li><b>Air flow:</b> <code>AeraulicDor</code> (<a href=\"modelica://BuildSysPro.IBPSA.Airflow.Multizone.DoorDiscretizedOperable\">DoorDiscretizedOperable</a>). The opening is divided into <code>nCom</code> horizontal slices. In each slice, the flow is driven by the pressure difference between both sides, which includes the effect of the temperature difference (stack effect). The open door can therefore have a two-way flow: warm air at the top towards the cold side, cold air at the bottom towards the warm side. The closed door only lets air through its leakage area <code>LClo</code>.</li>
<li><b>Heat:</b> conduction through the door leaf, computed by <code>wall_IAQ</code> (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>, based on <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall\">Wall</a>) with the composition <code>caracParoi</code>. When the door is open (<code>Opening &gt; 0.1</code>), the leaf is disconnected from <code>T_ext</code>: heat is then exchanged by the air flow.</li>
<li><b>Surface interactions</b> (optional, <code>use_C_flow_interaction = true</code>): sorption of gases, deposition and resuspension of particles, and moisture buffering on the faces of the door, computed by <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>.</li>
<li>Humidity and pollutants carried by the air pass through the opening unchanged.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>M. Wetter. Multizone Airflow Model in Modelica. Proc. of the 5th International Modelica Conference, p. 431-440, Vienna, Austria, 2006 (IBPSA airflow models).</li>
<li>For the surface interactions, see <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Connect <code>port_int_upper</code> and <code>port_int_lower</code> to two ports of the room (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>), and <code>port_ext_upper</code> and <code>port_ext_lower</code> to two ports of the air on the other side (another room, or the outdoor boundary for an external door). Connect <code>T_int</code> and <code>T_ext</code> to the air of the same sides.</li>
<li><code>Opening</code>: 0 = closed, 1 = fully open; values in between give a partial opening.</li>
<li><code>LClo</code> has no default value: give the leakage area of the closed door.</li>
<li><code>ParoiInterne</code>: <code>true</code> for a door between two rooms, <code>false</code> for an external door (then connect <code>FluxIncExt</code>).</li>
<li>Geometry: <code>wOpe</code> and <code>hOpe</code> give the opening for the air flow; <code>S</code> is the area of the door used for heat conduction and surface interactions (default <code>S = wOpe*hOpe</code>, i.e. 0.9 &times; 2.1 m = 1.89 m&sup2;).</li>
<li><code>hA</code> (side <code>port_int</code>), <code>hB</code> (side <code>port_ext</code>): heights at which the pressure of each side is given, measured from the bottom of the door (default 1.35 m, mid-height of a 2.7 m room).</li>
<li>Surface interactions: set <code>use_C_flow_interaction = true</code>. Keep <code>two_sides_C_flow_interaction = true</code> (default) when both faces are in contact with room air (internal door), and connect <code>port_IAQ_int</code> and <code>port_IAQ_ext</code> to the two rooms; set it to <code>false</code> to compute the interactions on the room face only (<code>port_IAQ_int</code>, e.g. external door).</li>
<li><code>AirType</code> must be the profile used to build <code>Medium</code>: pass it from the model above.</li>
<li>Connect the IAQ port to <code>portC_X_a</code> of the room <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>, with <code>use_C_flow_interaction = true</code> in the volume.</li>
<li>To add the moisture exchanged with the surfaces to the room, set <code>use_mWat_flow_interaction = true</code> in the volume (see the known limits of <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>).</li>
<li>The interaction coefficients (tabs <i>General IAQ</i>, <i>Gazuous Interaction</i>, <i>Inert Particle Interaction</i>, <i>Humidity Interaction</i>) have default values; replace them with values of the material when they are known.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The wind is not taken into account in the air flow.</li>
<li>The surface interactions and the conduction use the area <code>S</code> whatever the opening of the door.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Example of use: <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples.OneRoomDoorIAQ\">OneRoomDoorIAQ</a>.</p>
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
<li>2024, Hasan Sayegh: Initial implementation of the DoorIAQ model.</li>
</ul>
</html>"),Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-18,100},{20,-100}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillColor={162,29,33},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end DoorIAQ;
