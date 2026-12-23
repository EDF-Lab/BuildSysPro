within BuildSysPro.BaseClasses.HeatAndMassTransfer.Components;
model PartialMixingVolume_C_X
  "Partial mixing volume with inlet and outlet ports (flow reversal is allowed)"

  extends BuildSysPro.IBPSA.Fluid.Interfaces.LumpedVolumeDeclarations;
  parameter Boolean initialize_p = not Medium.singleState
    "= true to set up initial equations for pressure"
    annotation(HideResult=true, Evaluate=true, Dialog(tab="Advanced"));

  // We set prescribedHeatFlowRate=false so that the
  // volume works without the user having to set this advanced parameter,
  // but to get high robustness, a user can set it to the appropriate value
  // as described in the info section.
  constant Boolean prescribedHeatFlowRate = false
    "Set to true if the model has a prescribed heat flow at its heatPort. If the heat flow rate at the heatPort is only based on temperature difference, then set to false";

  constant Boolean simplify_mWat_flow = true
    "Set to true to cause port_a.m_flow + port_b.m_flow = 0 even if mWat_flow is non-zero";

  parameter Modelica.Units.SI.MassFlowRate m_flow_nominal(min=0)
    "Nominal mass flow rate" annotation (Dialog(group="Nominal condition"));
  // Port definitions
  parameter Integer nPorts=2 "Number of ports"
    annotation(Evaluate=true, Dialog(connectorSizing=true, tab="General",group="Ports"));
  parameter Modelica.Units.SI.MassFlowRate m_flow_small(min=0) = 1E-4*abs(
    m_flow_nominal) "Small mass flow rate for regularization of zero flow"
    annotation (Dialog(tab="Advanced"));
  parameter Boolean allowFlowReversal = true
    "= false to simplify equations, assuming, but not enforcing, no flow reversal. Used only if model has two ports."
    annotation(Dialog(tab="Assumptions"), Evaluate=true);
  parameter Modelica.Units.SI.Volume V "Volume";
  Modelica.Fluid.Vessels.BaseClasses.VesselFluidPorts_b ports[nPorts](
      redeclare each package Medium = Medium)
    "Fluid inlets and outlets"
    annotation (Placement(transformation(extent={{-40,-10},{40,10}},
      origin={0,-100})));

  Medium.Temperature T = Medium.temperature_phX(p=p, h=hOut_internal, X=cat(1,Xi,{1-sum(Xi)}))
    "Temperature of the fluid";
  Modelica.Blocks.Interfaces.RealOutput U(unit="J")
    "Internal energy of the component";
  Modelica.Units.SI.Pressure p=if nPorts > 0 then ports[1].p else p_start
    "Pressure of the fluid";
  Modelica.Blocks.Interfaces.RealOutput m(unit="kg") "Mass of the component";

  Modelica.Blocks.Interfaces.RealOutput mXi[Medium.nXi](each unit="kg/m3")
    "Species mass of the component";

  Modelica.Blocks.Interfaces.RealOutput mC[Medium.nC]( each unit="kg/m3")
    "Trace substance mass of the component";

protected
    Modelica.Units.SI.MassFraction Xi[Medium.nXi]=XiOut_internal
    "Species concentration of the fluid";
      Medium.ExtraProperty C[Medium.nC](nominal=C_nominal) = COut_internal
    "Trace substance mixture content";
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.StaticTwoPortConservationEquation
    steBal(
    final simplify_mWat_flow=simplify_mWat_flow,
    redeclare final package Medium = Medium,
    final m_flow_nominal=m_flow_nominal,
    final allowFlowReversal=allowFlowReversal,
    final m_flow_small=m_flow_small,
    final prescribedHeatFlowRate=prescribedHeatFlowRate)
    if useSteadyStateTwoPort "Model for steady-state balance if nPorts=2"
    annotation (Placement(transformation(extent={{20,0},{40,20}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.ConservationEquation dynBal(
    final simplify_mWat_flow=simplify_mWat_flow,
    redeclare final package Medium = Medium,
    final energyDynamics=energyDynamics,
    final massDynamics=massDynamics,
    final p_start=p_start,
    final T_start=T_start,
    final X_start=X_start,
    final C_start=C_start,
    final C_nominal=C_nominal,
    final fluidVolume=V,
    final initialize_p=initialize_p,
    m(start=V*rho_start),
    nPorts=nPorts,
    final mSenFac=mSenFac) if not useSteadyStateTwoPort
    "Model for dynamic energy balance"
    annotation (Placement(transformation(extent={{60,0},{80,20}})));

  // Density at start values, used to compute initial values and start guesses
  parameter Modelica.Units.SI.Density rho_start=Medium.density(state=
      state_start) "Density, used to compute start and guess values";
  final parameter Medium.ThermodynamicState state_default = Medium.setState_pTX(
      T=Medium.T_default,
      p=Medium.p_default,
      X=Medium.X_default[1:Medium.nXi]) "Medium state at default values";
  // Density at medium default values, used to compute the size of control volumes
  final parameter Modelica.Units.SI.Density rho_default=Medium.density(state=
      state_default) "Density, used to compute fluid mass";
  final parameter Medium.ThermodynamicState state_start = Medium.setState_pTX(
      T=T_start,
      p=p_start,
      X=X_start[1:Medium.nXi]) "Medium state at start values";
  // See info section for why prescribedHeatFlowRate is used here.
  // The condition below may only be changed if StaticTwoPortConservationEquation
  // contains a correct solution for all foreseeable parameters/inputs.
  // See Buildings, issue 282 for a discussion.
  final parameter Boolean useSteadyStateTwoPort=(nPorts == 2) and
      (prescribedHeatFlowRate or (not allowFlowReversal)) and (
      energyDynamics == Modelica.Fluid.Types.Dynamics.SteadyState) and (
      massDynamics == Modelica.Fluid.Types.Dynamics.SteadyState) and (
      substanceDynamics == Modelica.Fluid.Types.Dynamics.SteadyState) and (
      traceDynamics == Modelica.Fluid.Types.Dynamics.SteadyState)
    "Flag, true if the model has two ports only and uses a steady state balance"
    annotation (Evaluate=true);
  // Outputs that are needed to assign the medium properties
  Modelica.Blocks.Interfaces.RealOutput hOut_internal(unit="J/kg")
    "Internal connector for leaving temperature of the component";
  Modelica.Blocks.Interfaces.RealOutput XiOut_internal[Medium.nXi](each unit="1")
    "Internal connector for leaving species concentration of the component";
  Modelica.Blocks.Interfaces.RealOutput COut_internal[Medium.nC](each unit="1")
    "Internal connector for leaving trace substances of the component";

  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature preTem
    "Port temperature"
    annotation (Placement(transformation(extent={{-40,-10},{-60,10}})));
  Modelica.Blocks.Sources.RealExpression portT(y=T) "Port temperature"
    annotation (Placement(transformation(extent={{-10,-10},{-30,10}})));
  Modelica.Thermal.HeatTransfer.Sensors.HeatFlowSensor heaFloSen
    "Heat flow sensor"
    annotation (Placement(transformation(extent={{-90,-10},{-70,10}})));

  Modelica.Blocks.Sources.RealExpression portX[Medium.nXi](y=mXi)
                                                                if Medium.nXi > 0
    "Port vapor mass fraction"
    annotation (Placement(transformation(extent={{-6,48},{-26,68}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.CXFlowSensor cX_FlowSensor(
      redeclare final package Medium = Medium, fluidVolume=V) if Medium.nC > 0
    "Traces and vapor flow sensor"
    annotation (Placement(transformation(extent={{-88,34},{-68,54}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.Prescribed_CX prescribed_CX(
      redeclare final package Medium = Medium) if Medium.nC > 0
    "Port trace and vapor concentrations" annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-48,46})));
  Modelica.Blocks.Sources.RealExpression portC[Medium.nC](y=mC) if Medium.nC > 0
    "Port trace concentration"
    annotation (Placement(transformation(extent={{-6,30},{-26,50}})));
equation
  ///////////////////////////////////////////////////////////////////////////
  // asserts
  if not allowFlowReversal then
    assert(ports[1].m_flow > -m_flow_small,
"Model has flow reversal, but the parameter allowFlowReversal is set to false.
  m_flow_small    = " + String(m_flow_small) + "
  ports[1].m_flow = " + String(ports[1].m_flow) + "
");
  end if;
  // Actual definition of port variables.
  //
  // If the model computes the energy and mass balances as steady-state,
  // and if it has only two ports,
  // then we use the same base class as for all other steady state models.
  if useSteadyStateTwoPort then
  connect(steBal.port_a, ports[1]) annotation (Line(
      points={{20,10},{10,10},{10,-20},{0,-20},{0,-100},{-10,-100}},
      color={0,127,255}));

  connect(steBal.port_b, ports[2]) annotation (Line(
      points={{40,10},{46,10},{46,-20},{10,-20},{10,-100}},
      color={0,127,255}));
    U=0;
    mXi=zeros(Medium.nXi);
    m=0;
    mC=zeros(Medium.nC);
    connect(hOut_internal,  steBal.hOut);
    connect(XiOut_internal, steBal.XiOut);
    connect(COut_internal,  steBal.COut);
  else
      connect(dynBal.ports, ports) annotation (Line(
      points={{70,0},{70,-80},{62,-80},{2.22045e-15,-80},{2.22045e-15,-90},{2.22045e-15,
            -100}},
      color={0,127,255}));
    connect(U,dynBal.UOut);
    connect(mXi,dynBal.mXiOut);
    connect(m,dynBal.mOut);
    connect(mC,dynBal.mCOut);
    connect(hOut_internal,  dynBal.hOut);
    connect(XiOut_internal, dynBal.XiOut);
    connect(COut_internal,  dynBal.COut);
  end if;

  connect(portT.y, preTem.T)
    annotation (Line(points={{-31,0},{-38,0}},   color={0,0,127}));
  connect(heaFloSen.port_b, preTem.port)
    annotation (Line(points={{-70,0},{-65,0},{-60,0}},    color={191,0,0}));
  connect(heaFloSen.Q_flow, steBal.Q_flow) annotation (Line(points={{-80,-11},
          {-80,-16},{6,-16},{6,19},{18,19}},
                                     color={0,0,127}));
  connect(heaFloSen.Q_flow, dynBal.Q_flow) annotation (Line(points={{-80,-11},
          {-80,-11},{-80,-16},{6,-16},{6,24},{50,24},{50,18},{58,18}},
                                                               color={0,0,127}));
  connect(portC.y, prescribed_CX.mC)
    annotation (Line(points={{-27,40},{-32,40},{-32,52},{-36,52}},
                                                 color={0,0,127}));
  connect(portX.y, prescribed_CX.mX)
    annotation (Line(points={{-27,58},{-30,58},{-30,40},{-36,40}},
                                                 color={0,0,127}));
  connect(prescribed_CX.port, cX_FlowSensor.portC_X_b1) annotation (Line(
      points={{-58,46},{-64,46},{-64,44},{-68,44}},
      color={28,108,200},
      thickness=0.5));
  annotation (
defaultComponentName="vol",
Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Base class of <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>. It is a copy of the IBPSA model <a href=\"modelica://BuildSysPro.IBPSA.Fluid.MixingVolumes.BaseClasses.PartialMixingVolume\">PartialMixingVolume</a> (see its documentation), with the parameters of IBPSA <a href=\"modelica://BuildSysPro.IBPSA.Fluid.Interfaces.LumpedVolumeDeclarations\">LumpedVolumeDeclarations</a>, adapted to indoor air quality:</p>
<ul>
<li>the balances are computed by <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.ConservationEquation\">ConservationEquation</a> (dynamic, <code>dynBal</code>) or <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.StaticTwoPortConservationEquation\">StaticTwoPortConservationEquation</a> (steady-state, <code>steBal</code>), which can receive the pollutant and moisture sources and the exchanges with the surfaces;</li>
<li>the components <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.CXFlowSensor\">CXFlowSensor</a> and <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.Prescribed_CX\">Prescribed_CX</a> (only if the medium has at least one pollutant, <code>Medium.nC &gt; 0</code>) give the room concentrations and vapour density to the surface models and return the exchanged flows to the balances. In <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>, they are connected to the port <code>portC_X_a</code>;</li>
<li>outputs <code>m</code> (mass of air), <code>U</code> (internal energy), <code>mXi</code> and <code>mC</code> (vapour and pollutant densities [kg/m&sup3;]);</li>
<li>default <code>nPorts = 2</code>; <code>prescribedHeatFlowRate</code> (false) and <code>simplify_mWat_flow</code> (true) are constants.</li>
</ul><p>As in IBPSA, the steady-state balance is used only if <code>nPorts = 2</code>, <code>allowFlowReversal = false</code> and all the dynamics are steady-state; otherwise the dynamic balance is used.</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>M. Wetter, W. Zuo, T. S. Nouidui, X. Pang. Modelica Buildings library. Journal of Building Performance Simulation, 7(4), p. 253-270, 2014 (origin of the IBPSA models).</li>
<li>See IBPSA <a href=\"modelica://BuildSysPro.IBPSA.Fluid.MixingVolumes.BaseClasses.PartialMixingVolume\">PartialMixingVolume</a>.</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<p>Partial model: it is not meant to be used directly. Use <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>Perfect mixing, as in IBPSA.</li>
<li>Without pollutant in the medium (<code>Medium.nC = 0</code>), the exchanges with the surfaces are not computed.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>none</p>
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
<li>2024, Hasan Sayegh: Initial implementation of the PartialMixingVolume_C_X model.</li>
</ul>
</html>"),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
            100}}), graphics={Ellipse(
          extent={{-100,98},{100,-102}},
          lineColor={0,0,0},
          fillPattern=FillPattern.Sphere,
          fillColor={170,213,255}), Text(
          extent={{-58,14},{58,-18}},
          lineColor={0,0,0},
          textString="V=%V"),         Text(
          extent={{-152,126},{148,166}},
          textString="%name",
          lineColor={0,0,255})}));
end PartialMixingVolume_C_X;
