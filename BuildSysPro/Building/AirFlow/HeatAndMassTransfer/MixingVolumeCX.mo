within BuildSysPro.Building.AirFlow.HeatAndMassTransfer;
model MixingVolumeCX
  "Mixing volume with inlet and outlet ports (flow reversal is allowed)"
  extends BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.PartialMixingVolume_C_X(
    final initialize_p=not Medium.singleState,
    dynBal(
      use_mWat_flow=use_mWat_flow_interaction,
      final use_C_flow=use_C_flow,
      final use_C_flow_interaction=use_C_flow_interaction,
      use_mX_flow=use_mX_flow),
    steBal(
      use_mWat_flow=use_mWat_flow_interaction,
      use_C_flow=use_C_flow,
      use_C_flow_interaction=use_C_flow_interaction,
      use_mX_flow=use_mX_flow));

  parameter Boolean use_C_flow = false
    "Set to true to enable input connector for trace substance"
    annotation(Evaluate=true, Dialog(tab="Advanced"));
  parameter Boolean use_mX_flow = false
    "Set to true to enable input connector for moisture"
    annotation(Evaluate=true, Dialog(tab="Advanced"));

   parameter Boolean use_C_flow_interaction = false
    "Set to true to enable air/wall interaction for traces"
    annotation(Evaluate=true, Dialog(tab="Advanced"));
  parameter Boolean use_mWat_flow_interaction = false
    "Set to true to enable air/wall interaction for moisture"
    annotation(Evaluate=true, Dialog(tab="Advanced"));

  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a heatPort(
    T(start=T_start)) "Heat port for heat exchange with the control volume"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));

  Modelica.Blocks.Interfaces.RealInput[Medium.nC] C_flow if use_C_flow
    "Trace substance mass flow rate added to the medium [kg/s]"
    annotation (Placement(transformation(extent={{-140,80},{-100,120}})));

  Modelica.Blocks.Interfaces.RealInput[Medium.nXi] X_flow if use_mX_flow
    "Vapor mass flow rate added to the medium [kg/s]"
    annotation (Placement(transformation(extent={{-140,50},{-100,90}})));

  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_a portC_X_a(
      redeclare each package Medium = Medium) if use_C_flow_interaction
    "Traces and vapor port" annotation (Placement(transformation(extent={{-114,
            32},{-90,54}}), iconTransformation(extent={{-114,32},{-90,54}})));

  Real RH_zone[nPorts];

protected
  Modelica.Blocks.Interfaces.RealInput X_flow_internal(unit="kg/s")
    "Vapour emitted in the room (copy of X_flow), needed for conditional connector 'use_mX_flow'";
  Modelica.Blocks.Interfaces.RealInput mWat_flow_interaction_internal(unit="kg/s")
    "Vapour exchanged with the surfaces (copy of cX_FlowSensor.mX_flow[1]), needed for conditional connector 'use_mWat_flow_interaction'";
  Modelica.Blocks.Sources.RealExpression QVap_flow(
    y=(X_flow_internal + mWat_flow_interaction_internal)
      *(BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.h_fg
        + BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpSte*(T - Medium.reference_T)))
    "Enthalpy flow of the added water vapour [W]"
    annotation (Placement(transformation(extent={{-20,-40},{-40,-20}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow heaLat
    "Enthalpy of the added water vapour (latent heat)"
    annotation (Placement(transformation(extent={{-60,-40},{-80,-20}})));

equation

  RH_zone=ports.p/BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(T)*Xi[1]/(Xi[1] + BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.k_mair
    *(1 - Xi[1]));

  // Vapour flow rates (0 if the corresponding option is disabled)
  connect(X_flow[1], X_flow_internal);
  if not use_mX_flow then
    X_flow_internal = 0;
  end if;
  if use_mWat_flow_interaction and Medium.nC > 0 then
    connect(cX_FlowSensor.mX_flow[1], mWat_flow_interaction_internal);
  else
    mWat_flow_interaction_internal = 0;
  end if;

  // The balances (as in IBPSA) do not include the enthalpy of the added vapour: it is added here as a heat flow (QVap_flow -> heaLat -> heatPort node).
  // The vapour is assumed to be at room temperature, so only its latent heat changes the air temperature.
  connect(QVap_flow.y, heaLat.Q_flow)
    annotation (Line(points={{-41,-30},{-60,-30}}, color={0,0,127}));
  connect(heaLat.port, heaFloSen.port_a)
    annotation (Line(points={{-80,-30},{-90,-30},{-90,0}}, color={191,0,0}));

  connect(heaFloSen.port_a, heatPort)
    annotation (Line(points={{-90,0},{-96,0},{-100,0}}, color={191,0,0}));
  connect(C_flow, steBal.C_flow) annotation (Line(points={{-120,100},{50,100},{50,
          6},{44,6},{44,-4},{16,-4},{16,2},{18,2},{18,6}},
                                   color={0,0,127}));
  connect(C_flow, dynBal.C_flow) annotation (Line(points={{-120,100},{50,100},{50,
          6},{58,6}},              color={0,0,127}));
  connect(cX_FlowSensor.portC_X_a1, portC_X_a) annotation (Line(
      points={{-88,44},{-92,44},{-92,43},{-102,43}},
      color={28,108,200},
      thickness=0.5));
  connect(cX_FlowSensor.mC_flow, steBal.C_flow_interaction) annotation (Line(
        points={{-84,33},{-84,14},{12,14},{12,2},{18,2},{18,1.7}}, color={0,0,127}));
  connect(cX_FlowSensor.mC_flow, dynBal.mC_flow_interaction) annotation (Line(
        points={{-84,33},{-84,14},{6,14},{6,24},{50,24},{50,2},{58,2},{58,
          2.1}},
        color={0,0,127}));
  connect(cX_FlowSensor.mX_flow[1], steBal.mWat_flow) annotation (Line(points={{-72,33},
          {-72,24},{12,24},{12,16},{18,16}},         color={0,0,127}));
  connect(cX_FlowSensor.mX_flow[1], dynBal.mWat_flow) annotation (Line(points={{-72,33},
          {-72,24},{50,24},{50,14},{58,14}},         color={0,0,127}));
  connect(X_flow[1], dynBal.mX_flow) annotation (Line(points={{-120,70},{52,70},
          {52,10},{58,10}}, color={0,0,127}));
  connect(X_flow[1], steBal.mX_flow) annotation (Line(points={{-120,70},{12,70},
          {12,13.2},{18,13.2}}, color={0,0,127}));
  annotation (
defaultComponentName="vol",
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>MixingVolumeCX represents the air of a room in models that compute air flows and indoor air quality. Purely thermal models do not need it. The air is assumed perfectly mixed: temperature, pressure, humidity and pollutant concentrations are the same everywhere in the room. The model solves at the same time:</p>
<ol>
<li><b>Air mass and pressure:</b> balance of the air flows through all the connections of the room (inlets, outlets, doors, windows, leaks).</li>
<li><b>Energy:</b> heat brought or removed by the air flows, exchanged through <code>heatPort</code> (walls, windows, heating, internal gains), and enthalpy of the water vapour added to the room (<code>X_flow</code> and moisture exchanged with the surfaces).</li>
<li><b>Humidity:</b> water vapour brought or removed by the air flows, emitted in the room (occupants, cooking, showers) and exchanged with the materials (moisture buffering).</li>
<li><b>Pollutants</b> (gases and particles): brought or removed by the air flows, emitted in the room, and taken up or released by the surfaces (sorption, deposition).</li>
</ol>
<p>The model is adapted from the IBPSA mixing volume: its base class <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.PartialMixingVolume_C_X\">PartialMixingVolume_C_X</a> reproduces the IBPSA model <a href=\"modelica://BuildSysPro.IBPSA.Fluid.MixingVolumes.BaseClasses.PartialMixingVolume\">PartialMixingVolume</a>, with the parameters of IBPSA <a href=\"modelica://BuildSysPro.IBPSA.Fluid.Interfaces.LumpedVolumeDeclarations\">LumpedVolumeDeclarations</a> (initial values, dynamics). The balances are those of IBPSA, rewritten in BuildSysProIAQ so that they can receive the sources and the exchanges with the surfaces. BuildSysProIAQ adds:</p>
<ul>
<li>the input <code>C_flow</code> (if <code>use_C_flow = true</code>): mass flow rate of each pollutant emitted in the room [kg/s];</li>
<li>the input <code>X_flow</code> (if <code>use_mX_flow = true</code>): water vapour flow rate emitted in the room [kg/s]; The enthalpy of this vapour (mainly its latent heat) is added automatically to the energy balance, the vapour being assumed at room temperature;</li>
<li>the port <code>portC_X_a</code> (if <code>use_C_flow_interaction = true</code>): exchanges of pollutants, and of moisture if <code>use_mWat_flow_interaction = true</code>, with the walls, floor or doors (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.FloorOnSlabIAQ\">FloorOnSlabIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>);</li>
<li>the relative humidity of the room, <code>RH_zone</code> (between 0 and 1).</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>M. Wetter, W. Zuo, T. S. Nouidui, X. Pang. Modelica Buildings library. Journal of Building Performance Simulation, 7(4), p. 253-270, 2014 (origin of the IBPSA mixing volume).</li>
<li>See <a href=\"modelica://BuildSysPro.IBPSA.Fluid.MixingVolumes.BaseClasses.PartialMixingVolume\">PartialMixingVolume</a> (IBPSA) for the balance equations and the choice between dynamic and steady-state balances.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Medium: redeclare the medium with the pollutants of the study, built from an air profile (<a href=\"modelica://BuildSysPro.Media.GenericAirType\">GenericAirType</a>): <code>package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames = AirType.pollutants_list)</code>. All the components connected to the room must use the same medium.</li>
<li><code>V</code>: volume of the room [m&sup3;].</li>
<li><code>nPorts</code> (default 2): number of fluid connections of the room (inlets <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet\">VentilationInlet</a>, outlets <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationOutlet\">VentilationOutlet</a>, doors, windows, leaks). Each port takes one connection; a door or a window takes two (upper and lower).</li>
<li><code>m_flow_nominal</code>: typical air flow of the room [kg/s], used for numerical scaling. It is about 1.2 &times; the flow in m&sup3;/h / 3600, e.g. 0.01 kg/s for 30 m&sup3;/h.</li>
<li><code>heatPort</code>: connect it to the convective heat exchanges of the room (walls, windows, heating, internal gains). If it is not connected, the room is adiabatic. Connect only sensible heat flows: the latent heat of the vapour emitted through <code>X_flow</code> is already taken into account by the model.</li>
<li>Booleans (tab <i>Advanced</i>), all <code>false</code> by default: </li>
<ul>
<li><code>use_C_flow</code>: <code>true</code> if pollutants are emitted in the room; connect <code>C_flow</code> (one value per pollutant, in the order of <code>AirType.pollutants_list</code>). </li>
<li><code>use_mX_flow</code>: <code>true</code> if water vapour is emitted in the room; connect <code>X_flow</code>. </li>
<li><code>use_C_flow_interaction</code>: <code>true</code> if walls, floor or doors with surface interactions are connected to the room; connect them to <code>portC_X_a</code>. </li>
<li><code>use_mWat_flow_interaction</code>: <code>true</code> to add to the room the moisture exchanged with the surfaces (moisture buffering). This moisture arrives through <code>portC_X_a</code>, so it requires <code>use_C_flow_interaction = true</code> and an air profile with at least one pollutant (see Known limits). </li>
</ul></li>
<li>Initial values (<code>T_start</code>, <code>p_start</code>, <code>X_start</code>, <code>C_start</code>) and dynamics (<code>energyDynamics</code>, <code>massDynamics</code>): see IBPSA <a href=\"modelica://BuildSysPro.IBPSA.Fluid.Interfaces.LumpedVolumeDeclarations\">LumpedVolumeDeclarations</a>.</li>
<li>Room relative humidity: <code>RH_zone[1]</code> (all elements of the vector have the same value).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>Perfect mixing: the model cannot represent differences inside the room (stratification, zone near a source). If needed, split the room into several connected volumes.</li>
<li>Moisture buffering: in the current version, the moisture exchanged with the surfaces does not reach the room (see the known limits of <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>). It also requires an air profile with at least one pollutant (e.g. <code>Air_CO2</code>): with <code>Pure_Air</code>, no exchange with the surfaces is computed.</li>
<li>The room must have at least one fluid connection (to a boundary or another volume) to fix its pressure.</li>
<li><code>RH_zone</code> has one value per port: it does not exist if <code>nPorts = 0</code>.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Examples of use: <a href=\"modelica://BuildSysPro.Building.Examples.HeatAndMassTransfer.AutoVentilation\">AutoVentilation</a>, <a href=\"modelica://BuildSysPro.Building.Examples.HeatAndMassTransfer.HygroAVentilation\">HygroAVentilation</a>, <a href=\"modelica://BuildSysPro.Building.Examples.HeatAndMassTransfer.HygroBVentilation\">HygroBVentilation</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples.OneRoomWallIAQ\">OneRoomWallIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples.OneRoomDoorIAQ\">OneRoomDoorIAQ</a>.</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: enthalpy of the water vapour added by <code>X_flow</code> and by the surfaces added to the energy balance (<code>QVap_flow</code>, <code>heaLat</code>). Before, a vapour source cooled the room air.</li>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the MixingVolumeCX model.</li>
</ul>
</html>"),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,120}}),
                    graphics={Ellipse(
          extent={{-100,98},{100,-102}},
          lineColor={0,0,0},
          fillPattern=FillPattern.Sphere,
          fillColor={170,213,255}), Text(
          extent={{-58,14},{58,-18}},
          lineColor={0,0,0},
          textString="V=%V")}),
    Diagram(coordinateSystem(extent={{-100,-100},{100,120}})));
end MixingVolumeCX;
