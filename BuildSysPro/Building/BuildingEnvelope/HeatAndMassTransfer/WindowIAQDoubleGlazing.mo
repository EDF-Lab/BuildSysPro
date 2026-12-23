within BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer;
model WindowIAQDoubleGlazing

  // thermal window parameters
  ////////////////////////////////////////////////////
  parameter Boolean useVolet=false  annotation(Dialog(group="Options",compact=true),choices(choice=true
        "With shutter",                                                                                               choice=false
        "Without shutter",                                                                                                  radioButtons=true));
// parameter Boolean useReduction=false
// annotation(Dialog(group="Options",compact=true),choices(choice=true
//         "With masking, frame",                                                             choice=false
//         "Without masking, frame",                                                                                                  radioButtons=true));
parameter Boolean useEclairement=false
annotation(Dialog(group="Options",compact=true),choices(choice=true
        "With calculation of natural lighting",                                                             choice=false
        "Without calculation of natural lighting",                                                                                                  radioButtons=true));
  // General parameters
  parameter Modelica.Units.SI.Area S=1 "Glazing surface"
    annotation (Dialog(group="General parameters"));
  parameter Modelica.Units.SI.Length H=1 "Height of the window"
    annotation (Dialog(group="General parameters"));
  parameter Modelica.Units.SI.Length L=1 "Width of the window"
    annotation (Dialog(group="General parameters"));

// Coefficient of transmission and exchanges such as Uglazing = 3
//   parameter Modelica.Units.SI.CoefficientOfHeatTransfer k=6.06
//     "Surface transmission coefficient k of the glazing - without convective exchanges; by default, k, hs_ext and hs_int lead to a Uvalue = 3 W/m2/K"
//     annotation (Dialog(group="General parameters"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hs_ext=21
    "Global or convective surface exchange coefficient on the outer face depending on the selected mode (GLOext)"
    annotation (Dialog(group="General parameters"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hs_int=8.29
    "Surface exchange coefficient on the inner face"
    annotation (Dialog(group="General parameters"));
  parameter Modelica.Units.SI.ThermalInsulance R_volet=0.2
    "Additional thermal resistance (shutters closed)"
    annotation (Dialog(enable=useVolet, group="General parameters"));
  parameter Modelica.Units.NonSI.Angle_deg incl=90
    "Tilt of the surface relative to the horizontal - toward the ground=180°, toward the sky=0°, vertical=90°"
    annotation (Dialog(group="General parameters"));
// parameter Integer choix=1
//     "Formula to weight the thermal transmission of direct flux depending on the angle of incidence"   annotation(Dialog(group="Optical properties"),choices(
//         choice=1 "Fauconnier",
//         choice=2 "French building regulation (RT)",
//         choice=3 "Cardonnel",
//         choice=4 "Linear with cosi"));

// Optical parameters
// parameter Real TrDir=0.747 "Direct transmission coefficient of the window" annotation(Dialog(group="Optical properties"));
// parameter Real TrDif=0.665 "Diffuse transmission coefficient of the window" annotation(Dialog(group="Optical properties"));
// parameter Real AbsDir=0.100 "Direct absorption coefficient of the window" annotation(Dialog(group="Optical properties"));
// parameter Real AbsDif=0.108 "Diffuse absorption coefficient of the window" annotation(Dialog(group="Optical properties"));

//Manufacturing data
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer U
    "Thermal conductivity of the glazing"
    annotation (Dialog(group="Manufacturer data"));
parameter Real tau "Coefficient of energy transmission" annotation(Dialog(group="Manufacturer data"));
parameter Real g "Solar factor" annotation(Dialog(group="Manufacturer data"));
parameter Real eps=0.9 "Glazing emissivity in LWR" annotation(Dialog(group="Optical properties"));

// Reduction factors of direct and diffuse fluxes (masking, frame, ...)
// parameter Integer TypeFenetrePF=1 "Choice of type of window or French window"
//     annotation (Dialog(tab="Type of glazing",enable=useReduction,group="Parameters"),
//     choices( choice= 1 "I do not know - no frame",
//              choice= 2 "Wood window sashes",
//              choice= 3 "Metal window sashes",
//              choice= 4 "French window sashes with wood bedrock",
//              choice= 5 "French window sashes without wood bedrock",
//              choice= 6 "French window sashes without metal bedrock",
//              choice= 7 "Wood sliding window",
//              choice= 8 "Metal sliding window",
//              choice= 9 "Sliding French window with wood bedrock",
//              choice= 10 "Sliding French window without wood bedrock",
//              choice= 11 "Sliding French window without metal bedrock"));
// parameter Real voilage=0.95
//     "Presence of net curtains : = 0.95 if yes and = 1 if not"
//     annotation (Dialog(tab="Type of glazing",enable=useReduction,group="Parameters"));
// parameter Real position=0.90
//     "Glazing position: = 0.9 if inner and = 1 if outer"
//     annotation (Dialog(tab="Type of glazing",enable=useReduction,group="Parameters"));
// parameter Real rideaux=0.85
//     "Presence of curtains: = 0.85 if yes and = 1 if not"
//     annotation (Dialog(tab="Type of glazing",enable=useReduction,group="Parameters"));
// parameter Real ombrages=0.85
//     "Obstacles shading (vegetation, neighborhood): = 0.85 if yes et = 1 if not"
//     annotation (Dialog(tab="Type of glazing",enable=useReduction,group="Parameters"));
// parameter Real r1=1
//     "Reduction factor for direct radiation if useReduction = false"
//     annotation (Dialog(tab="Type of glazing",enable=not useReduction,group="Reduction factor if useReduction = false"));
// parameter Real r2=1
//     "Reduction factor for diffuse radiation if useReduction = false"
//     annotation (Dialog(tab="Type of glazing",enable=not useReduction,group="Reduction factor if useReduction = false"));

    // Consideration of radiative flux within the window
parameter Boolean RadInterne=false "Consideration of flux absorbed inside"
                                            annotation(Dialog(tab="Advanced parameters",compact=true),choices(choice=true "yes", choice=false "no", radioButtons=true));
parameter Boolean DifDirOut=false
    "Output of direct and diffuse fluxes instead of the total flux" annotation(Dialog(tab="Advanced parameters",compact=true),choices(choice=true "yes", choice=false "no", radioButtons=true));
parameter Boolean GLOext=false
    "Consideration of LW radiation toward the environment and the sky" annotation(Dialog(tab="Advanced parameters",compact=true),choices(choice=true "yes", choice=false "no", radioButtons=true));

 parameter Real e=0.35
    "Thickness of the vertical wall in which the glazing is integrated"                     annotation(Dialog(enable=useEclairement,group="Illumination parameters"));
  parameter Real azimut=0
    "Azimuth (orientation compared to the south) - S=0°, E=-90°, W=90°, N=180°"           annotation(Dialog(enable=useEclairement,group="Illumination parameters"));
  parameter Real TLw=0.5
    "Global light transmission factor of the window without protection" annotation(Dialog(enable=useEclairement,group="Illumination parameters"));
  parameter Real TLw_dif=0
    "Diffuse light transmission factor of the window  without protection" annotation(Dialog(enable=useEclairement,group="Illumination parameters"));
  parameter Real TLws=0
    "Global light transmission factor of the window  with protection" annotation(Dialog(enable=useEclairement,group="Illumination parameters"));
  parameter Real TLws_dif=0
    "Diffuse light transmission factor of the window  with protection" annotation(enable=useEclairement,Dialog(enable=useEclairement,group="Illumination parameters"));
  parameter Boolean MasqueProche=false
    "True if mask model used upstream, false if not"                                    annotation(Dialog(enable=useEclairement,group="Illumination parameters"));
  parameter Boolean Protection=false
    "True if external mobile protection in place, false if not"                                  annotation(Dialog(enable=useEclairement,group="Illumination parameters"));

 //==============================================================================
  // parameters aeraulic window
  ////////////////////////////////////////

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

  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.DoubleGlazingWindow
                                                            ThermalWindow(
    useEclairement=useEclairement,
    U=U,
    tau=tau,
    g=g,
    L=L,
    R_volet=R_volet,
    incl=incl,
    GLOext=GLOext,
    RadInterne=RadInterne,
    useVolet=useVolet,
    useOuverture=true,
    hs_ext=hs_ext,
    hs_int=hs_int,
    eps=eps,
    DifDirOut=DifDirOut,
    S=S,
    H=H,
    e=e,
    azimut=azimut,
    TLw=TLw,
    TLw_dif=TLw_dif,
    TLws=TLws,
    TLws_dif=TLws_dif,
    MasqueProche=MasqueProche,
    Protection=Protection)
    annotation (Placement(transformation(extent={{-25,30},{22,72}})));

  BuildSysPro.IBPSA.Airflow.Multizone.DoorDiscretizedOperable AeraulicWindow(
    show_T=show_T,
    redeclare package Medium = Medium,
    vZer=vZer,
    LClo=1e-9,
    CDOpe=CDOpe,
    nCom=nCom,
    dp_turbulent(displayUnit="Pa") = dp_turbulent,
    wOpe=L,
    hOpe=H,
    hA=hA,
    hB=hB,
    forceErrorControlOnFlow=ForceErrorControlOnFlow,
    mOpe=mOpe) "Discretized door" annotation (Placement(transformation(
        extent={{-19,-19},{19,19}},
        rotation=180,
        origin={1,-57})));

  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput FluxIncExt[3]
    "Incident solar surface flux information 1-Diffuse flux [W/m2], 2-Direct flux [W/m2], 3-Cosi"
    annotation (Placement(transformation(extent={{-142,36},{-102,76}}),
        iconTransformation(extent={{-40,40},{-20,60}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "Outdoor temperature" annotation (Placement(transformation(
          extent={{-116,8},{-96,28}}),    iconTransformation(extent={{-100,-12},
            {-80,8}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_sky  if GLOext
    "Sky temperature" annotation (Placement(transformation(extent={{-114,-10},{-94,
            10}}),       iconTransformation(extent={{-100,-100},{-80,-80}})));
  Modelica.Blocks.Interfaces.RealInput V
    "Wind speed perpendicular to the glazing [m/s]" annotation (Placement(
        transformation(extent={{-142,76},{-102,116}}),iconTransformation(extent={{-100,26},
            {-80,46}})));
  Modelica.Blocks.Interfaces.RealInput Ecl[3] if useEclairement
    "Incident illumination -direct -diffuse -reflected [lumen]"
    annotation (Placement(transformation(extent={{19,-19},{-19,19}},
        rotation=180,
        origin={-157,35}),
        iconTransformation(extent={{10,-10},{-10,10}},
        rotation=180,
        origin={-90,96})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a Ts_ext
    "Outer surface temperature" annotation (Placement(
        transformation(extent={{-66,8},{-46,28}}),
        iconTransformation(extent={{-40,-12},{-20,8}})));
  Modelica.Blocks.Interfaces.RealInput ClosingVolet         if useVolet
    "Shutters closing rate (0 opened, 1 closed)" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={14,122}), iconTransformation(extent={{-100,60},{-80,80}},
          rotation=0)));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxOutput CLOTr if not
    DifDirOut "SW radiation transmitted inside [W]"
    annotation (Placement(transformation(extent={{78,60},{118,100}}),
        iconTransformation(extent={{80,40},{100,60}})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxOutput CLOTr2[3]
 if DifDirOut "SW radiation transmitted inside 1-Diffuse [W], 2-Direct [W], 3-cosi"
    annotation (Placement(transformation(extent={{78,30},{118,70}}),
        iconTransformation(extent={{80,40},{100,60}})));
  Modelica.Blocks.Interfaces.RealInput                            FluxAbsInt
 if RadInterne "Flux (LWR/SWR) absorbed by the glazing on its inner face [W]"
    annotation (Placement(transformation(extent={{138,84},{100,122}}),
        iconTransformation(extent={{40,76},{20,96}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b Ts_int
    "Inner surface temperature" annotation (Placement(
        transformation(extent={{28,8},{48,28}}),    iconTransformation(
          extent={{20,-10},{40,10}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b T_int
    "Indoor temperature" annotation (Placement(transformation(
          extent={{84,8},{104,28}}),    iconTransformation(extent={{80,-10},{100,
            10}})));
  Modelica.Blocks.Interfaces.RealOutput Etp if useEclairement
    "Total incident illumination on the glazing [lumen]"
    annotation (Placement(transformation(extent={{-23,-23},{23,23}},
        rotation=270,
        origin={45,-123}),
        iconTransformation(extent={{-13,-13},{13,13}},
        rotation=270,
        origin={1,-117})));
  Modelica.Blocks.Interfaces.RealOutput Flum[3] if useEclairement
    "Tranmitted luminous fluxes -direct -diffuse -reflected [lumen]"
    annotation (Placement(transformation(extent={{100,-26},{146,20}}),
        iconTransformation(extent={{80,90},{100,110}})));
  BuildSysPro.Systems.Controls.Switch switch(valeur_On=false)
    annotation (Placement(transformation(extent={{46,34},{62,46}})));
  Modelica.Fluid.Interfaces.FluidPort_a port_ext_upper(redeclare final package
      Medium = Medium)
    "Fluid connector a1 (positive design flow direction is from port_a1 to port_b1)"
    annotation (Placement(transformation(extent={{-98,-42},{-78,-22}}),
        iconTransformation(extent={{-98,-42},{-78,-22}})));
  Modelica.Fluid.Interfaces.FluidPort_a port_int_lower(redeclare final package
      Medium = Medium)
    "Fluid connector a1 (positive design flow direction is from port_a1 to port_b1)"
    annotation (Placement(transformation(extent={{80,-78},{100,-58}}),
        iconTransformation(extent={{80,-78},{100,-58}})));
  Modelica.Fluid.Interfaces.FluidPort_b port_int_upper(redeclare final package
      Medium = Medium)
    "Fluid connector b1 (positive design flow direction is from port_a1 to port_b1)"
    annotation (Placement(transformation(extent={{100,-40},{80,-20}}),
        iconTransformation(extent={{100,-40},{80,-20}})));
  Modelica.Fluid.Interfaces.FluidPort_b port_ext_lower(redeclare final package
      Medium = Medium)
    "Fluid connector b1 (positive design flow direction is from port_a1 to port_b1)"
    annotation (Placement(transformation(extent={{-78,-76},{-98,-56}}),
        iconTransformation(extent={{-78,-76},{-98,-56}})));
  Modelica.Blocks.Math.RealToBoolean realToBoolean(threshold=0.1)
    annotation (Placement(transformation(extent={{-52,86},{-38,100}})));
  Modelica.Blocks.Interfaces.RealInput OpeningWindow "1: open 0: closed"
    annotation (Placement(transformation(extent={{-142,110},{-102,150}}),
        iconTransformation(extent={{-100,110},{-80,130}})));
equation
  connect(Ts_ext, ThermalWindow.Ts_ext) annotation (Line(points={{-56,18},{-8.55,
          18},{-8.55,44.7}}, color={191,0,0}));
  connect(T_ext, ThermalWindow.T_ext) annotation (Line(points={{-106,18},{-72,
          18},{-72,44.7},{-22.65,44.7}}, color={191,0,0}));
  connect(T_sky, ThermalWindow.T_sky) annotation (Line(points={{-104,0},{-72,0},
          {-72,16},{-70,16},{-70,32.1},{-22.65,32.1}}, color={191,0,0}));
  connect(V, ThermalWindow.V) annotation (Line(points={{-122,96},{-72,96},{-72,
          51},{-22.65,51}}, color={0,0,127}));
  connect(FluxIncExt, ThermalWindow.FluxIncExt) annotation (Line(points={{-122,
          56},{-66,56},{-66,61.5},{-8.55,61.5}}, color={255,192,1}));
  connect(ThermalWindow.CLOTr, CLOTr) annotation (Line(points={{19.65,61.5},{72,
          61.5},{72,80},{98,80}}, color={255,192,1}));
  connect(ThermalWindow.CLOTr2, CLOTr2);
  connect(FluxAbsInt, ThermalWindow.FluxAbsInt) annotation (Line(points={{119,103},
          {62.5,103},{62.5,57.3},{5.55,57.3}},      color={0,0,127}));
  connect(ThermalWindow.Ts_int, Ts_int) annotation (Line(points={{5.55,44.7},{6,
          44.7},{6,18},{38,18}}, color={191,0,0}));
  connect(ThermalWindow.Etp, Etp) annotation (Line(points={{-1.265,28.11},{-1.265,
          -37.785},{45,-37.785},{45,-123}}, color={0,0,127}));
  connect(Ecl, ThermalWindow.Ecl) annotation (Line(points={{-157,35},{-120,35},{
          -120,32},{-74,32},{-74,56},{-70,56},{-70,70},{-28,70},{-28,57.3},{-22.65,
          57.3}},
                color={0,0,127}));
  connect(ThermalWindow.Flum, Flum) annotation (Line(points={{20.355,31.05},{18,
          31.05},{18,78},{74,78},{74,-3},{123,-3}},
                                             color={0,0,127}));
  connect(switch.port_b, T_int) annotation (Line(points={{63,40},{76,40},{76,18},
          {94,18}}, color={191,0,0}));
  connect(switch.port_a, ThermalWindow.T_int) annotation (Line(points={{45,40},
          {28,40},{28,44.7},{19.65,44.7}}, color={191,0,0}));
  connect(port_ext_upper, AeraulicWindow.port_a2) annotation (Line(points={{-88,
          -32},{-24,-32},{-24,-45.6},{-18,-45.6}}, color={0,127,255}));
  connect(port_ext_lower, AeraulicWindow.port_b1) annotation (Line(points={{-88,
          -66},{-88,-68.4},{-18,-68.4}}, color={0,127,255}));
  connect(AeraulicWindow.port_b2, port_int_upper) annotation (Line(points={{20,
          -45.6},{86,-45.6},{86,-30},{90,-30}}, color={0,127,255}));
  connect(AeraulicWindow.port_a1, port_int_lower) annotation (Line(points={{20,
          -68.4},{88,-68.4},{88,-68},{90,-68}}, color={0,127,255}));
  connect(ClosingVolet, ThermalWindow.fermeture_volet) annotation (Line(points={{14,122},
          {-6,122},{-6,67.8},{-18.89,67.8}},           color={0,0,127}));
  connect(realToBoolean.y, ThermalWindow.ouverture_fenetre) annotation (Line(
        points={{-37.3,93},{-9.49,93},{-9.49,51}}, color={255,0,255}));
  connect(OpeningWindow, realToBoolean.u) annotation (Line(points={{-122,130},{
          -88,130},{-88,93},{-53.4,93}}, color={0,0,127}));
  connect(realToBoolean.y, switch.OnOff) annotation (Line(points={{-37.3,93},{-8,
          93},{-8,76},{34,76},{34,52},{54,52},{54,44.6}}, color={255,0,255}));
  connect(OpeningWindow, AeraulicWindow.y) annotation (Line(points={{-122,130},
          {-122,36},{21.9,36},{21.9,-57}}, color={0,0,127}));
  annotation (
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>WindowIAQDoubleGlazing models an operable double-glazed window, described with the values of the manufacturer&apos;s data sheet. Unlike <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ\">WindowIAQ</a>, which needs detailed optical properties (TrDir, TrDif, AbsDir, AbsDif), it only needs three values:</p>
<ul>
<li><code>U</code>: thermal transmittance [W/(m&sup2;.K)]</li>
<li><code>g</code>: solar factor [-]</li>
<li><code>tau</code>: energy transmission coefficient [-]</li>
</ul>
<p>The model combines:</p>
<ol>
<li><b>Heat and solar gains:</b> <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatTransfer.DoubleGlazingWindow\">DoubleGlazingWindow</a> (BuildSysPro), computed from <code>U</code>, <code>g</code> and <code>tau</code>. See its documentation.</li>
<li><b>Air flow:</b> <a href=\"modelica://BuildSysPro.IBPSA.Airflow.Multizone.DoorDiscretizedOperable\">DoorDiscretizedOperable</a> (IBPSA). When the window is open, the air flow is driven by the pressure difference between indoors and outdoors, including the effect of the temperature difference, which can create a two-way flow.</li>
</ol>
<p>Depending on the opening of the window:</p>
<ul>
<li><b>Closed window</b> (<code>OpeningWindow = 0</code>): air only passes through a leakage area of 10<sup>-9</sup> m&sup2;, so the window is practically airtight.</li>
<li><b>Open window</b> (<code>OpeningWindow &gt; 0.1</code>): the conduction between the glazing and the room air (<code>T_int</code>) is cut; the heat loss through the opening is carried by the air flow. The transmitted solar flux (<code>CLOTr</code>) and the inner surface port (<code>Ts_int</code>) are not affected.</li>
<li>Humidity and pollutants are carried by the air through the opening; there is no sorption or deposition on the window.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>M. Wetter. Multizone Airflow Model in Modelica. Proc. of the 5th International Modelica Conference, p. 431-440, Vienna, Austria, 2006 (IBPSA airflow models).</li>
<li>See <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatTransfer.DoubleGlazingWindow\">DoubleGlazingWindow</a> for the thermal and solar part.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Use this model when only the manufacturer values are known: <code>U</code> (thermal transmittance, W/(m&sup2;.K)), <code>g</code> (solar factor) and <code>tau</code> (energy transmission). They have no default value. For detailed optical properties, use <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ\">WindowIAQ</a>.</li>
<li>The input <code>V</code> (wind speed) is always present and used by the thermal window only.</li>
<li>Connect <code>port_ext_upper</code> and <code>port_ext_lower</code> to the outdoor boundary (e.g. Boundary_pT with the temperature, humidity and pollutant concentrations of the outdoor air), and <code>port_int_upper</code> and <code>port_int_lower</code> to two ports of the room <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>.</li>
<li>Connect <code>T_ext</code> to the outdoor temperature, <code>T_int</code> to the room air (volume <code>heatPort</code>), and <code>FluxIncExt</code> to the solar fluxes of the facade.</li>
<li><code>OpeningWindow</code>: 0 = closed, 1 = fully open; values in between give a partial opening.</li>
<li><code>L</code> and <code>H</code> are the width and height of the opening (used for the air flow). <code>S</code> is the glazing area (used for heat and solar gains).</li>
<li><code>hA</code> (room side), <code>hB</code> (outdoor side): height at which the pressure of each side is taken, measured from the bottom of the opening. The default (1.35 m) is the middle of a 2.7 m high room for an opening that starts at floor level (a door). For a window whose bottom is at a height h above the floor, use 1.35 &minus; h (e.g. 0.35 m for a window 1 m above the floor).</li>
<li>Options: <code>useVolet = true</code> adds the input <code>ClosingVolet</code> (0 = shutter open, 1 = closed); <code>GLOext = true</code> adds <code>T_sky</code>; <code>RadInterne = true</code> adds <code>FluxAbsInt</code>; <code>useEclairement = true</code> adds the daylighting inputs and outputs.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The wind is not taken into account in the air flow through the opening, only the pressure and temperature differences.</li>
<li>The closed window is airtight: infiltration must be modelled separately if needed.</li>
<li>As soon as <code>OpeningWindow &gt; 0.1</code>, the heat exchange through the glazing is cut, even for a small opening.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Example of use: <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples.OneRoomDoubleGlazingWindowIAQ\">OneRoomDoubleGlazingWindowIAQ</a>.</p>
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
<li>2024, Hasan Sayegh: Initial implementation of the WindowIAQDoubleGlazing model.</li>
</ul>
</html>"),Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-20,100},{-8,-100}},
          lineColor={28,108,200},
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-80,0},{-40,0}},
          color={255,0,0},
          thickness=0.5),
        Line(
          points={{38,0},{78,0}},
          color={255,0,0},
          thickness=0.5),
        Line(
          points={{-78,-34},{-22,-34}},
          color={28,108,200},
          thickness=0.5),
        Line(
          points={{-78,-66},{-22,-66}},
          color={28,108,200},
          thickness=0.5),
        Line(
          points={{18,-32},{84,-32}},
          color={28,108,200},
          thickness=0.5),
        Line(
          points={{18,-66},{80,-66}},
          color={28,108,200},
          thickness=0.5),
        Rectangle(
          extent={{8,100},{20,-100}},
          lineColor={28,108,200},
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end WindowIAQDoubleGlazing;
