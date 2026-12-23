within BuildSysPro.Building.AirFlow.HeatAndMassTransfer;
model VentilationInlet
  "Air inlet: self-regulating (Auto, Hygro A) or hygro (Hygro B)"
  extends BuildSysPro.IBPSA.Airflow.Multizone.BaseClasses.PartialOneWayFlowElement(
    redeclare replaceable package Medium = BuildSysPro.IBPSA.Media.Air constrainedby
      Modelica.Media.Interfaces.PartialMedium "Medium in the component",
    m_flow=V_flow*rho,
    V_flow=BuildSysPro.IBPSA.Airflow.Multizone.BaseClasses.powerLawFixedM(
      C=k,
      dp=dp,
      m=m,
      a=a,
      b=b,
      c=c,
      d=d,
      dp_turbulent=dp_turbulent),
    final m_flow_nominal=rho_default*k_nominal*dp_turbulent);
  extends BuildSysPro.IBPSA.Airflow.Multizone.BaseClasses.PowerLawResistanceParameters(
    final m=0.5);

  // ---------- Choice of the inlet type
  parameter Integer inletType(min=1, max=2) = 1
    "Type of inlet: 1 = self-regulating (used in Auto and Hygro A systems), 2 = hygro (used in Hygro B systems)"
    annotation (Evaluate=false, Dialog(group="Inlet type"),
      choices(choice=1 "Self-regulating (Auto, Hygro A)", choice=2 "Hygro (Hygro B)"));

   // ---------- Self-regulating inlet: used if inletType = 1
  parameter Real Qinf(unit="m3/h", min=0) = 30
    "Nominal flow (module) of the inlet, given at dPinf, e.g. 15, 22, 30 or 45 [m3/h]"
    annotation (Dialog(group="Self-regulating inlet (Auto, Hygro A)", enable=inletType == 1));
  parameter Real Qsup(unit="m3/h", min=0) = 30
    "Flow at dPsup, end of the regulation range [m3/h]: equal to Qinf, unless the manufacturer's data sheet gives another value"
    annotation (Dialog(group="Self-regulating inlet (Auto, Hygro A)", enable=inletType == 1));
  parameter Modelica.Units.SI.PressureDifference dPinf(displayUnit="Pa") = 20
    "Start of the regulation range: pressure difference from which the flow stays almost constant, usually 20 Pa [Pa]"
    annotation (Dialog(group="Self-regulating inlet (Auto, Hygro A)", enable=inletType == 1));
  parameter Modelica.Units.SI.PressureDifference dPsup(displayUnit="Pa") = 100
    "End of the regulation range: pressure difference above which the flow increases again, usually 100 Pa [Pa]"
    annotation (Dialog(group="Self-regulating inlet (Auto, Hygro A)", enable=inletType == 1));

  // ---------- Hygro inlet: used if inletType = 2
  parameter Real Qb(unit="m3/h", min=0) = 5
    "Minimum flow, inlet at its minimum opening (room RH <= Hrb), given at dP_ref [m3/h]"
    annotation (Dialog(group="Hygro inlet (Hygro B)", enable=inletType == 2));
  parameter Real Qh(unit="m3/h",min=0) = 45
    "Maximum flow, inlet fully open (room RH >= Hrh), given at dP_ref [m3/h]"
    annotation (Dialog(group="Hygro inlet (Hygro B)", enable=inletType == 2));
  parameter Real Hrb = 50
    "Room relative humidity below which the inlet gives its minimum flow Qb [%]"
    annotation (Dialog(group="Hygro inlet (Hygro B)", enable=inletType == 2));
  parameter Real Hrh = 60
    "Room relative humidity above which the inlet gives its maximum flow Qh [%]"
    annotation (Dialog(group="Hygro inlet (Hygro B)", enable=inletType == 2));
  parameter Modelica.Units.SI.PressureDifference dP_ref(displayUnit="Pa") = 20
    "Pressure difference at which the manufacturer gives Qb and Qh, usually 20 Pa (10 Pa for some manufacturers) [Pa]"
    annotation (Dialog(group="Hygro inlet (Hygro B)", enable=inletType == 2));

  // ---------- Geometry
  parameter Modelica.Units.SI.Area A = 0.004
    "Free area of the inlet, only used to compute the velocity v [m2]"
    annotation (Dialog(group="Geometry"));

  Modelica.Blocks.Interfaces.RealOutput V_flow_m3h(unit="m3/h")
    "Volume flow rate through the inlet in m3/h (V_flow x 3600), positive when air enters the room"
    annotation (Placement(transformation(extent={{100,50},{120,70}})));
  Modelica.Units.SI.Velocity v(nominal=1) "Mean air velocity in the free area A";
  Real RH_zone(unit="1") "Relative humidity of the room (0-1)";
  Real Q_start(unit="m3/h") "Flow at dP_start (dPinf for a self-regulating inlet, dP_ref for a hygro inlet), for the current humidity of the room";
  Real Q_end(unit="m3/h") "Flow at dP_end (Qsup for a self-regulating inlet, Q_start for a hygro inlet)";
  Real k "Opening coefficient, V_flow = k*|dp|^m (always >= 0; powerLawFixedM gives the direction)";

protected
  // Values used in the equations, selected by inletType.
  // inletType only changes these numbers, not the equations.
  final parameter Real Q_low(unit="m3/h") = if inletType == 2 then Qb else Qinf
    "Flow at dP_start in dry air";
  final parameter Real Q_high(unit="m3/h") = if inletType == 2 then Qh else Qinf
    "Flow at dP_start in humid air (= Q_low for a self-regulating inlet)";
  final parameter Real r_end = if inletType == 2 then 1 else Qsup/Qinf
    "Q_end divided by Q_start";
  final parameter Modelica.Units.SI.PressureDifference dP_start = if inletType == 2 then dP_ref else dPinf
    "Pressure difference at which Q_start is given: dPinf for a self-regulating inlet, dP_ref for a hygro inlet";
  final parameter Modelica.Units.SI.PressureDifference dP_end = if inletType == 2 then dP_ref else dPsup
    "End of the regulation range: dPsup (self-regulating) or dP_ref (hygro, no regulation range)";
  final parameter Real k_nominal = max(Q_low, Q_high)/3600/dP_start^m
    "Opening coefficient of the fully open inlet";
  Medium.MassFraction Xi_room[Medium.nXi] "Mass fractions of the room air";
  Modelica.Units.SI.Temperature T_room "Temperature of the room air";

initial equation
  assert(Hrh > Hrb, getInstanceName() + ": Hrh must be greater than Hrb");
  assert(dPsup > dPinf, getInstanceName() + ": dPsup must be greater than dPinf");
  assert(Qh >= Qb, getInstanceName() + ": Qh must be greater than or equal to Qb");

equation
  // 1. Relative humidity of the room
  Xi_room = inStream(port_b.Xi_outflow);
  T_room = Medium.temperature_phX(p=port_b.p, h=inStream(port_b.h_outflow), X=Xi_room);
  RH_zone = port_b.p/BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(T_room)
     *Xi_room[1]/(Xi_room[1] + BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.k_mair*(1 - Xi_room[1]));
  // 2. Flow (Q_start) at dP_start for the current room humidity (Qinf if self-regulating, between Qb and Qh if hygro)
  Q_start = max(Q_low, min(Q_high, Q_low + (Q_high - Q_low)/(Hrh - Hrb)*(RH_zone*100 - Hrb)));
  Q_end = r_end*Q_start;

  // 3. Opening coefficient k in the 3 pressure zones (no zone 2 for a hygro inlet, since dP_start = dP_end)
  //    k is needed to calculate the flow in each zone with powerLawFixedM: V_flow = k*|dp|^m (/3600: m3/h to m3/s)
  if abs(dp) < dP_start then
    // zone 1: the opening does not change yet, the flow grows with |dp|^0.5 and reaches Q_start at dP_start
    k = Q_start/3600/dP_start^m;
  elseif abs(dp) < dP_end then
    // zone 2: the flap closes, the flow follows the straight line from Q_start (at dP_start) to Q_end (at dP_end)
    //         max(..., 1E-6) avoids a division by zero when dP_start = dP_end (hygro inlet, zone 2 never used)
    k = (Q_start + (Q_end - Q_start)/max(dP_end - dP_start, 1E-6)*(abs(dp) - dP_start))/3600/abs(dp)^m;
  else
    // zone 3: the opening no longer changes (flap at its limit), the flow grows again with |dp|^0.5 from Q_end at dP_end
    k = Q_end/3600/dP_end^m;
  end if;

  v = V_flow/A;
  V_flow_m3h = V_flow*3600;

  annotation (defaultComponentName="inl",
    Icon(graphics={
      Rectangle(extent={{-100,8},{100,-8}}, lineColor={0,0,255},
        pattern=LinePattern.None, fillColor={0,127,0}, fillPattern=FillPattern.Solid),
      Rectangle(extent={{-20,100},{20,20}}, lineColor={0,0,255},
        pattern=LinePattern.None, fillColor={0,0,0}, fillPattern=FillPattern.Solid),
      Rectangle(extent={{-20,-20},{20,-100}}, lineColor={0,0,255},
        pattern=LinePattern.None, fillColor={0,0,0}, fillPattern=FillPattern.Solid),
      Text(extent={{24,-24},{100,-100}}, textColor={0,0,255}, textString="IN")}),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u> </p>
<h4>1. The three ventilation systems</h4>
<p>In a single-flow mechanical ventilation a fan extracts air from the wet rooms (kitchen, bathroom, WC) through <b>extract outlets.</b> This keeps the dwelling slightly below the outdoor pressure, so outdoor air enters the main rooms (bedrooms, living room) through <b>air inlets.</b></p>
<p>Inlets and outlets each exist in two types: <b>self-regulating</b> or <b>humidity-controlled</b> (called hygro here). A ventilation system is one inlet type combined with one outlet type:</p>
<ul>
<li><b>Self-regulating system</b> = self-regulating inlets + self-regulating outlets</li>
<li><b>Hygro A system</b> = self-regulating inlets + hygro outlets</li>
<li><b>Hygro B system</b> = hygro inlets + hygro outlets</li>
</ul>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>System</h4></p></td>
<td><p align=\"center\"><h4>Inlet</h4></p></td>
<td><p align=\"center\"><h4>Outlet</h4></p></td>
<td><p align=\"center\"><h4>inletType in this model</h4></p></td>
</tr>
<tr>
<td><p>Self-regulating</p></td>
<td><p>self-regulating</p></td>
<td><p>self-regulating</p></td>
<td><p>1</p></td>
</tr>
<tr>
<td><p>Hygro A</p></td>
<td><p>self-regulating</p></td>
<td><p>hygro</p></td>
<td><p>1</p></td>
</tr>
<tr>
<td><p>Hygro B</p></td>
<td><p>hygro</p></td>
<td><p>hygro</p></td>
<td><p>2</p></td>
</tr>
</table>
<p><br><br><br><br><br>So the Auto and Hygro A systems use the same inlet, and the Hygro A and Hygro B systems use the same outlet. </p>
<h4>2. What this model does</h4>
<p>This model is the <b>air inlet</b> only. The extract outlet is a separate model, <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationOutlet\">VentilationOutlet</a>.</p>
<p>Choose the inlet with the parameter <code>inletType</code>:</p>
<ul>
<li><code>inletType = 1</code>: self-regulating inlet, for the Auto and Hygro A systems</li>
<li><code>inletType = 2</code>: hygro inlet, for the Hygro B system</li>
</ul>
<p>The inlet is described with the values of the manufacturer&apos;s data sheet :</p>
<ul>
<li>for a self-regulating inlet: the pressure differences at the start and at the end of the regulation range (dPinf and dPsup), and the flows at these pressure differences (Qinf, which is the module of the inlet, and Qsup)</li>
<li>for a hygro inlet: the minimum and maximum flows (Qb and Qh), the relative humidity limits at which they are reached (Hrb and Hrh), and the reference pressure difference at which these flows are given (dP_ref)</li>
</ul>
<p>The model holds one set of values for each inlet type, and <code>inletType</code> only selects which set is used. The equations are the same for both types, so switching from one system to another only requires changing parameters, for example in a parametric study or in an FMU, without recompiling the model.</p>
<h4>3. How the two inlet types work</h4>
<p><b>The main difference:</b> a self-regulating inlet reacts to the <b>pressure difference</b> across it, while a hygro inlet reacts to the <b>humidity</b> of the room.</p>
<p><b>What is the pressure difference &Delta;p?</b> The fan keeps the room slightly below the outdoor pressure. The difference &Delta;p between the outdoor pressure and the room pressure pushes outdoor air through the inlet: the larger &Delta;p, the harder the air is pushed. Wind and temperature differences also change &Delta;p. This is why inlet flows are always given for a stated &Delta;p, usually 20 Pa. </p>
<h4>3.1 Self-regulating inlet, inletType = 1</h4>
<p><b>Size.</b> Self-regulating inlets are sold by their <b>module</b>: the flow they let in at a pressure difference of 20 Pa, or at another pressure difference if the manufacturer specifies one. Common modules are 15, 22, 30 and 45 m&sup3;/h. For example, a &quot;module 30&quot; inlet lets in 30 m&sup3;/h at 20 Pa. In the model, the module is Qinf and its pressure difference is dPinf.</p>
<p><b>How it regulates.</b> Inside the inlet, a flexible flap (lame souple) partly covers the air passage. The air pushes on this flap: the harder the push, the more the flap bends and closes the passage. This keeps the flow almost constant when &Delta;p increases, for example on a windy day. The inlet has three zones of behaviour:</p>
<ul>
<li><b>Zone 1, &Delta;p below dPinf (about 20 Pa):</b> the push is too weak to bend the flap, so the passage stays fully open. The inlet behaves like a fixed opening: the flow increases with &Delta;p and reaches Qinf, the module, at dPinf</li>
<li><b>Zone 2, &Delta;p between dPinf and dPsup (about 20 to 100 Pa):</b> the flap bends more and more and closes the passage just enough to keep the flow almost constant. The flow goes from Qinf at dPinf to Qsup at dPsup</li>
<li><b>Zone 3, &Delta;p above dPsup:</b> the flap has reached its stop. The passage is at its smallest size but never fully closed, so the inlet behaves again like a fixed opening, smaller than in zone 1. Because the pressure difference is much higher, the flow is higher than in zone 1 and increases again with &Delta;p.</li>
</ul>
<p><img src=\"modelica://BuildSysPro/Resources/IAQ/Images/VentilationInletOutlet/SelfRegulatingInlet.png\"/></p>
<p>The dotted line shows what a simple hole of the same size would let in: without the flap, the flow would keep increasing. </p>
<p>The figure shows Qsup slightly above Qinf so that both values are visible. Most data sheets only give the module: then Qsup = Qinf (the default in the model), and the flow stays flat in zone 2. The flow of a self-regulating inlet does not depend on humidity. </p>
<h4>3.2 Hygro inlet,  inletType = 2</h4>
<p><b>How it opens and closes.</b> A hygro inlet adapts its opening to the humidity of the room: a humidity-sensitive element moves a shutter (volet).</p>
<ul>
<li>Below the lower humidity limit Hrb, the shutter is at its minimum opening and the inlet gives its minimum flow Qb.</li>
<li>Above the upper humidity limit Hrh, the shutter is fully open and the inlet gives its maximum flow Qh.</li>
<li>Between Hrb and Hrh, the opening, and therefore the flow, increases in a straight line with humidity.</li>
</ul>
<p><img src=\"modelica://BuildSysPro/Resources/IAQ/Images/VentilationInletOutlet/HygroInlet_humidity.png\"/></p>
<p><b>Effect of the pressure difference.</b> The flow of a hygro inlet also depends on &Delta;p: the humidity sets how open the inlet is, and &Delta;p sets how much air is pushed through that opening. Unlike the self-regulating inlet, nothing in a hygro inlet compensates for a change of pressure. For this reason, the manufacturer gives Qb and Qh at one stated pressure difference, called dP_ref in this model (20 Pa, or 10 Pa for some manufacturers).</p>
<p>To obtain the flow at another pressure difference &Delta;p:</p>
<ol>
<li>read the flow at dP_ref on the humidity line, for the current room humidity. This flow is called Q_start: Qb in dry air, Qh in humid air, a value in between otherwise</li>
<li>compute the opening coefficient: k = Q_start / dP_ref<sup>0.5</sup></li>
<li>compute the flow at the new pressure difference: Q = k &middot; &Delta;p<sup>0.5</sup></li>
</ol>
<p>For example, with Qb = 5, Qh = 45 m&sup3;/h, Hrb = 50 &percnt;, Hrh = 60 &percnt;, dP_ref = 20 Pa and a room at 55 &percnt; RH: Q_start = 25 m&sup3;/h, k = 25 / 20<sup>0.5</sup> = 5.59, and at 40 Pa, Q = 5.59 &middot; 40<sup>0.5</sup> = 35.4 m&sup3;/h.</p>
<h4>4. Equations</h4>
<p>The flow is computed in three steps, with the same equations for both inlet types:</p>
<ol>
<li>the data-sheet values of the inlet type are selected (section 4.1)</li>
<li>the flow at dP_start for the current room humidity, Q_start, is computed (section 4.2)</li>
<li>the flow at the current pressure difference &Delta;p is computed from Q_start (section 4.3)</li>
</ol>
<h4>4.1 Values of the inlet type</h4>
<p>The equations use generic names. <code>inletType</code> only selects which data-sheet values they take:</p>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>Name in the equations</h4></p></td>
<td><p align=\"center\"><h4>Meaning</h4></p></td>
<td><p align=\"center\"><h4>Self-regulating (inletType = 1)</h4></p></td>
<td><p align=\"center\"><h4>Hygro (inletType = 2)</h4></p></td>
</tr>
<tr>
<td><p>Q_low</p></td>
<td><p>flow at dP_start in dry air</p></td>
<td><p>Qinf</p></td>
<td><p>Qb</p></td>
</tr>
<tr>
<td><p>Q_high</p></td>
<td><p>flow at dP_start in humid air</p></td>
<td><p>Qinf</p></td>
<td><p>Qh</p></td>
</tr>
<tr>
<td><p>dP_start</p></td>
<td><p>pressure difference at which Q_low and Q_high are given (start of zone 2)</p></td>
<td><p>dPinf</p></td>
<td><p>dP_ref</p></td>
</tr>
<tr>
<td><p>dP_end</p></td>
<td><p>end of zone 2</p></td>
<td><p>dPsup</p></td>
<td><p>dP_ref (no zone 2)</p></td>
</tr>
<tr>
<td><p>r_end</p></td>
<td><p>flow at dP_end divided by flow at dP_start</p></td>
<td><p>Qsup / Qinf</p></td>
<td><p>1</p></td>
</tr>
</table>
<h4>4.2 Flow at dP_start for the room humidity: Q_start</h4>
<p>Q_start is the flow the inlet gives at dP_start for the current relative humidity of the room, RH (in &percnt;). It is read on the humidity line of section 3.2: Q_low below Hrb, Q_high above Hrh, and a straight line in between:</p>
<p align=\"center\">Q_start = max( Q_low , min( Q_high , Q_low + (Q_high &minus; Q_low) / (Hrh &minus; Hrb) &middot; (RH &minus; Hrb) ) )</p>
<p>The min keeps the flow at Q_high above Hrh, and the max keeps it at Q_low below Hrb.</p>
<ul>
<li>Self-regulating inlet: Q_low = Q_high = Qinf, so Q_start = Qinf whatever the humidity.</li>
<li>Hygro inlet: Q_start is between Qb and Qh. For example, with Qb = 5, Qh = 45 m&sup3;/h, Hrb = 50 &percnt; and Hrh = 60 &percnt;, a room at 55 &percnt; RH gives Q_start = 25 m&sup3;/h.</li>
</ul>
<p>Q_start is not the actual flow: it is the flow the inlet would give if &Delta;p were equal to dP_start. The actual flow depends on the actual &Delta;p (section 4.3).</p>
<p>RH is the relative humidity of the room air (port_b side), computed with the BuildSysPro saturation pressure function Psat. </p>
<h4>4.3 Flow at the current pressure difference</h4>
<p>&Delta;p is the outdoor pressure minus the room pressure. It is not a parameter: it results from the whole airflow network (fan, wind, temperature differences, other openings). The flow at this &Delta;p is computed from Q_start and from Q_end = r_end &middot; Q_start, the flow at dP_end:</p>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>Zone</h4></p></td>
<td><p align=\"center\"><h4>When</h4></p></td>
<td><p align=\"center\"><h4>Flow (m&sup3;/h)</h4></p></td>
<td><p align=\"center\"><h4>Description</h4></p></td>
</tr>
<tr>
<td><p>1</p></td>
<td><p>|&Delta;p| &lt; dP_start</p></td>
<td><p>Q_start &middot; (|&Delta;p| / dP_start)<sup>0.5</sup></p></td>
<td><p>fixed opening: the flow grows with &Delta;p and equals Q_start at dP_start</p></td>
</tr>
<tr>
<td><p>2</p></td>
<td><p>dP_start &le; |&Delta;p| &lt; dP_end</p></td>
<td><p>Q_start + (Q_end &minus; Q_start) &middot; (|&Delta;p| &minus; dP_start) / (dP_end &minus; dP_start)</p></td>
<td><p>regulation: straight line from Q_start to Q_end</p></td>
</tr>
<tr>
<td><p>3</p></td>
<td><p>|&Delta;p| &ge; dP_end</p></td>
<td><p>Q_end &middot; (|&Delta;p| / dP_end)<sup>0.5</sup></p></td>
<td><p>fixed opening again, starting from Q_end at dP_end</p></td>
</tr>
</table>
<p><br><br><br><br><br>What this gives for each inlet type:</p>
<ul>
<li><b>Self-regulating inlet:</b> the three zones apply, with Q_start = Qinf at dPinf and Q_end = Qsup at dPsup (graph of section 3.1).</li>
<li><b>Hygro inlet:</b> dP_start = dP_end = dP_ref, so zone 2 does not exist and zones 1 and 3 give the same formula: V = Q_start &middot; (|&Delta;p| / dP_ref)<sup>0.5</sup>. The flow follows the humidity through Q_start and the pressure difference through &Delta;p (section 3.2).</li>
</ul>
<p>When &Delta;p is negative (room at a higher pressure than outdoors), the same formulas are applied to |&Delta;p| and the flow is negative: air leaves the room through the inlet. </p>
<h4>4.4 Implementation</h4>
<p>The flow is computed by the IBPSA function powerLawFixedM, which applies the power law of an opening:</p>
<p align=\"center\">V_flow = k &middot; sign(&Delta;p) &middot; |&Delta;p|<sup>0.5</sup></p>
<ul>
<li>V_flow is the volume flow rate in m&sup3;/s, and k is the opening coefficient (always positive). The sign of &Delta;p gives the direction of the flow.</li>
<li>In each zone, k is the flow of that zone (section 4.3) divided by 3600 and by |&Delta;p|<sup>0.5</sup>, so that the law V_flow = k &middot; |&Delta;p|<sup>0.5</sup> gives back exactly this flow (3600 converts m&sup3;/h into m&sup3;/s).</li>
<li>Very close to &Delta;p = 0 (|&Delta;p| &lt; 0.1 Pa), powerLawFixedM replaces the square root by a smooth curve, so that the solver stays robust when the flow is almost zero.</li>
<li>The exponent 0.5 is the law of a short opening, where the pressure difference accelerates the air into a jet (Bernoulli). </li>
</ul>
<h4>5. What comes from IBPSA</h4>
<p>This model only contains the inlet&apos;s own behaviour and the humidity calculation. The rest comes from the IBPSA library, included in BuildSysPro as BuildSysPro.IBPSA:</p>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>IBPSA class</h4></p></td>
<td><p align=\"center\"><h4>What it does here</h4></p></td>
</tr>
<tr>
<td><p><a href=\"modelica://BuildSysPro.IBPSA.Airflow.Multizone.BaseClasses.PartialOneWayFlowElement\">PartialOneWayFlowElement</a></p></td>
<td><p>Base of this model: ports, &Delta;p, air density, error control and balance equations. No air or heat is stored in the inlet; humidity and pollutants pass through unchanged.</p></td>
</tr>
<tr>
<td><p><a href=\"modelica://BuildSysPro.IBPSA.Airflow.Multizone.BaseClasses.PowerLawResistanceParameters\">PowerLawResistanceParameters</a></p></td>
<td><p>Flow exponent m = 0.5 and the coefficients a, b, c, d of the smooth curve near zero flow</p></td>
</tr>
<tr>
<td><p><a href=\"modelica://BuildSysPro.IBPSA.Airflow.Multizone.BaseClasses.powerLawFixedM\">powerLawFixedM</a></p></td>
<td><p>Computes V_flow = k &middot; sign(&Delta;p) &middot; |&Delta;p|<sup>m</sup></p></td>
</tr>
</table>
<p><br><br><br><br><u><b>Bibliography</b></u></p>
<ul>
<li>M. Wetter. Multizone Airflow Model in Modelica. Proc. of the 5th International Modelica Conference, p. 431-440, Vienna, Austria, 2006 (IBPSA airflow models).</li>
<li>Avis Techniques (CSTB) of self-regulating and hygro air inlets. </li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Connect port_a to the outdoor air and port_b to the room. A positive flow enters the room.</li>
<li>Use a medium that contains water vapour, the model computes the humidity of the room air.</li>
<li>Choose inletType (1 = self-regulating, 2 = hygro) and enter the values of the manufacturer&apos;s data sheet, or keep the default values. </li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The default values are typical values; Hrb and Hrh are specific to each product and should be replaced by the values of the product.</li>
<li>The area A only gives the velocity v: it does not change the flow. </li>
</ul>
<p><u><b>Validations</b></u></p>
<ul>
<li>Non-regression test against the former models InletAutoHygroA and InletHygroB: with parameters reproducing the former formulas, the flows are identical, except when &Delta;p &lt; 0, where the former self-regulating inlet applied the flow direction twice.</li>
</ul>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: InletAutoHygroA and InletHygroB merged into one model (parameter inletType), built on IBPSA PartialOneWayFlowElement. Corrections: no factor 1.2 on the flow; no sign(dp) in the opening coefficient; hygro flows given at the reference pressure difference dP_ref; self-regulating default values set to a module 30 between 20 and 100 Pa. Output Vflow renamed V_flow_m3h; internal values renamed Q_start, Q_end, dP_start, dP_end.</li>
<li>2024, Hasan Sayegh: first implementation of InletAutoHygroA and InletHygroB.</li>
</ul>
</html>"));
end VentilationInlet;
