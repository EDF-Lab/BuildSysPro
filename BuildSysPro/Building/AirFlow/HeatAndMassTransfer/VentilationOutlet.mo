within BuildSysPro.Building.AirFlow.HeatAndMassTransfer;
model VentilationOutlet
  "Extract outlet: self-regulating (Auto) or hygro (Hygro A, Hygro B)"
  extends BuildSysPro.IBPSA.Airflow.Multizone.BaseClasses.PartialOneWayFlowElement(
    m_flow=V_flow*rho,
    V_flow=(if boost > 0.5 then max(Qforce, Q_normal) else Q_normal)/3600,
    final m_flow_nominal=rho_default*max(Q_high, Qforce)/3600);

  // ---------- Choice of the outlet type
  parameter Integer outletType(min=1, max=2) = 1
    "Type of outlet: 1 = self-regulating (used in Auto systems), 2 = hygro (used in Hygro A and Hygro B systems)"
    annotation (Evaluate=false, Dialog(group="Outlet type"),
      choices(choice=1 "Self-regulating (Auto)", choice=2 "Hygro (Hygro A, Hygro B)"));

  // ---------- Self-regulating outlet: used if outletType = 1
  parameter Real Qnom(unit="m3/h", min=0) = 30
    "Flow of the outlet, constant in its operating pressure range, e.g. 15 or 30 (WC, bathroom) or 45 (kitchen) [m3/h]"
    annotation (Dialog(group="Self-regulating outlet (Auto)", enable=outletType == 1));

  // ---------- Hygro outlet: used if outletType = 2
  parameter Real Qb(unit="m3/h", min=0) = 10
    "Minimum flow, outlet at its minimum opening (room RH <= Hrb), e.g. 5 or 10 (bathroom) [m3/h]"
    annotation (Dialog(group="Hygro outlet (Hygro A, Hygro B)", enable=outletType == 2));
  parameter Real Qh(unit="m3/h", min=0) = 40
    "Maximum flow, outlet fully open (room RH >= Hrh), e.g. 40 or 45 (bathroom) [m3/h]"
    annotation (Dialog(group="Hygro outlet (Hygro A, Hygro B)", enable=outletType == 2));
  parameter Real Hrb = 36
    "Room relative humidity below which the outlet gives its minimum flow Qb [%]"
    annotation (Dialog(group="Hygro outlet (Hygro A, Hygro B)", enable=outletType == 2));
  parameter Real Hrh = 76
    "Room relative humidity above which the outlet gives its maximum flow Qh [%]"
    annotation (Dialog(group="Hygro outlet (Hygro A, Hygro B)", enable=outletType == 2));

  // ---------- Boost: used for both outlet types (self-regulating and hygro)
  parameter Real Qforce(unit="m3/h", min=0) = 0
    "Flow during a boost, when boost = 1: kitchen high flow (75 to 135 depending on the dwelling size) or timed WC flow; 0 for an outlet without boost (bathroom) [m3/h]"
    annotation (Dialog(group="Boost"));

  // ---------- Geometry
  parameter Modelica.Units.SI.Area A = 0.004
    "Free area of the outlet, only used to compute the velocity v [m2]"
    annotation (Dialog(group="Geometry"));

  Modelica.Blocks.Interfaces.RealInput boost
    "Boost signal: 0 = normal operation, 1 = boost (flow Qforce)"
    annotation (Placement(transformation(extent={{-140,-80},{-100,-40}}),
        iconTransformation(extent={{-140,-80},{-100,-40}})));
  Modelica.Blocks.Interfaces.RealOutput V_flow_m3h(unit="m3/h")
    "Volume flow rate through the outlet in m3/h (V_flow x 3600), positive when air leaves the room"
    annotation (Placement(transformation(extent={{100,50},{120,70}})));
  Modelica.Units.SI.Velocity v(nominal=1) "Mean air velocity in the free area A";
  Real RH_zone(unit="1") "Relative humidity of the room (0-1)";
  Real Q_normal(unit="m3/h") "Flow in normal operation (no boost), for the current humidity of the room";

protected
  // Values used in the equations, selected by outletType.
  // outletType only changes these numbers, not the equations.
  final parameter Real Q_low(unit="m3/h") = if outletType == 2 then Qb else Qnom
    "Flow in dry air";
  final parameter Real Q_high(unit="m3/h") = if outletType == 2 then Qh else Qnom
    "Flow in humid air (= Q_low for a self-regulating outlet)";
  Medium.MassFraction Xi_room[Medium.nXi] "Mass fractions of the room air";
  Modelica.Units.SI.Temperature T_room "Temperature of the room air";

initial equation
  assert(Hrh > Hrb, getInstanceName() + ": Hrh must be greater than Hrb");
  assert(Qh >= Qb, getInstanceName() + ": Qh must be greater than or equal to Qb");

equation
  // 1. Relative humidity of the room (port_a side)
  Xi_room = inStream(port_a.Xi_outflow);
  T_room = Medium.temperature_phX(p=port_a.p, h=inStream(port_a.h_outflow), X=Xi_room);
  RH_zone = port_a.p/BuildSysPro.BaseClasses.Media.Psychro.AirFunctions.Psat(T_room)
     *Xi_room[1]/(Xi_room[1] + BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.k_mair*(1 - Xi_room[1]));
  // 2. Flow in normal operation (Q_normal) for the current room humidity (Qnom if self-regulating, between Qb and Qh if hygro)
  Q_normal = max(Q_low, min(Q_high, Q_low + (Q_high - Q_low)/(Hrh - Hrb)*(RH_zone*100 - Hrb)));
  // 3. Imposed flow, written in the extends clause: Q_normal, or max(Qforce, Q_normal) in boost (/3600: m3/h to m3/s).
  //    It does not depend on the pressure difference dp.

  v = V_flow/A;
  V_flow_m3h = V_flow*3600;

  annotation (defaultComponentName="out",
    Icon(graphics={
      Rectangle(extent={{-100,8},{100,-8}}, lineColor={0,0,255},
        pattern=LinePattern.None, fillColor={0,127,0}, fillPattern=FillPattern.Solid),
      Rectangle(extent={{-20,100},{20,20}}, lineColor={0,0,255},
        pattern=LinePattern.None, fillColor={0,0,0}, fillPattern=FillPattern.Solid),
      Rectangle(extent={{-20,-20},{20,-100}}, lineColor={0,0,255},
        pattern=LinePattern.None, fillColor={0,0,0}, fillPattern=FillPattern.Solid),
      Text(extent={{24,-24},{100,-100}}, textColor={0,0,255}, textString="OUT")}),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u> </p>
<h4>1. The three ventilation systems</h4>
<p>In a single-flow mechanical ventilation, a fan extracts air from the wet rooms (kitchen, bathroom, WC) through <b>extract outlets. </b>This keeps the dwelling slightly below the outdoor pressure, so outdoor air enters the main rooms (bedrooms, living room) through <b>air inlets</b>.</p>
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
<td><p align=\"center\"><h4>outletType in this model</h4></p></td>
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
<td><p>2</p></td>
</tr>
<tr>
<td><p>Hygro B</p></td>
<td><p>hygro</p></td>
<td><p>hygro</p></td>
<td><p>2</p></td>
</tr>
</table>
<p><br><br><br><br>So the Auto and Hygro A systems use the same inlet, and the Hygro A and Hygro B systems use the same outlet. </p>
<h4>2. What this model does</h4>
<p>This model is the <b>extract outlet</b> only. The air inlet is a separate model, <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet\">VentilationInlet</a>.</p>
<p>Choose the outlet with the parameter <code>outletType</code>:</p>
<ul>
<li><code>outletType = 1</code>: self-regulating outlet, for the Auto system</li>
<li><code>outletType = 2</code>: hygro outlet, for the Hygro A and Hygro B systems</li>
</ul>
<p>The outlet is described with the values of the manufacturer&apos;s data sheet :</p>
<ul>
<li>for a self-regulating outlet: its flow Qnom</li>
<li>for a hygro outlet: the minimum and maximum flows (Qb and Qh), and the relative humidity limits at which they are reached (Hrb and Hrh)</li>
<li>for both types, if the outlet has a boost: the boost flow Qforce</li>
</ul>
<p>The model holds one set of values for each outlet type, and <code>outletType</code> only selects which set is used. The equations are the same for both types, so switching from one system to another only requires changing parameters, for example in a parametric study or in an FMU, without recompiling the model.</p>
<p>The default values describe a bathroom outlet: a self-regulating outlet of 30 m&sup3;/h, or a hygro outlet of 10 to 40 m&sup3;/h, without boost.</p>
<h4>3. How the two outlet types work</h4>
<p><b>The main difference:</b> a self-regulating outlet extracts a <b>constant flow</b>, while the flow of a hygro outlet follows the <b>humidity</b> of the room.</p>
<p><b>Hypothesis: the flow does not depend on &Delta;p.</b> The model assumes that the fan keeps the pressure difference across each outlet within the operating range of its data sheet. In this range, the flow is set only by the outlet type, the room humidity and the boost, and not by &Delta;p.</p>
<h4>3.1 Self-regulating outlet, outletType = 1</h4>
<p><b>Size.</b> Self-regulating outlets are sold by their flow, for example 15 or 30 m&sup3;/h for a WC or a bathroom, and 45 m&sup3;/h for a kitchen. In the model, this flow is Qnom.</p>
<p><b>How it regulates.</b> As in the self-regulating inlet, a flexible element partly covers the air passage and closes it more when &Delta;p increases, so that the flow stays almost constant in the operating range. The flow of a self-regulating outlet does not depend on humidity.</p>
<h4>3.2 Hygro outlet, outletType = 2</h4>
<p><b>How it opens and closes.</b> As in the hygro inlet, a humidity-sensitive element moves a shutter :</p>
<ul>
<li>Below the lower humidity limit Hrb, the shutter is at its minimum opening and the outlet gives its minimum flow Qb.</li>
<li>Above the upper humidity limit Hrh, the shutter is fully open and the outlet gives its maximum flow Qh.</li>
<li>Between Hrb and Hrh, the opening, and therefore the flow, increases in a straight line with humidity.</li>
</ul>
<p>The curve has the same shape as for the hygro inlet (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationInlet\">VentilationInlet</a>, section 3.2). Unlike for the hygro inlet, Qb and Qh are used directly, without correction for &Delta;p, since the flow is imposed.</p>
<h4>3.3 Boost (both outlet types)</h4>
<p>Some outlets can extract a higher flow for a limited time: the kitchen outlet when cooking (high flow, set by a switch, a cord or a timer), or a WC outlet with a timed boost. For the kitchen, the French regulation gives high flows from 75 m&sup3;/h (one main room) to 135 m&sup3;/h (five main rooms or more).</p>
<p>The input <code>boost</code> switches the outlet to boost: 0 = normal operation, 1 = boost. In boost, the flow is Qforce, or the normal flow if it is higher. With Qforce = 0, the boost has no effect: use this value for an outlet without boost (a bathroom outlet, for example).</p>
<h4>4. Equations</h4>
<p>The flow is computed in three steps, with the same equations for both outlet types:</p>
<ol>
<li>the data-sheet values of the outlet type are selected (section 4.1)</li>
<li>the flow in normal operation for the current room humidity, Q_normal, is computed (section 4.2)</li>
<li>the boost is applied and the flow is imposed (section 4.3)</li>
</ol>
<h4>4.1 Values of the outlet type</h4>
<p>The equations use generic names. <code>outletType</code> only selects which data-sheet values they take:</p>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>Name in the equations</h4></p></td>
<td><p align=\"center\"><h4>Meaning</h4></p></td>
<td><p align=\"center\"><h4>Self-regulating (outletType = 1)</h4></p></td>
<td><p align=\"center\"><h4>Hygro (outletType = 2)</h4></p></td>
</tr>
<tr>
<td><p>Q_low</p></td>
<td><p>flow in dry air</p></td>
<td><p>Qnom</p></td>
<td><p>Qb</p></td>
</tr>
<tr>
<td><p>Q_high</p></td>
<td><p>flow in humid air</p></td>
<td><p>Qnom</p></td>
<td><p>Qh</p></td>
</tr>
</table>
<p><br><h4>4.2 Flow in normal operation for the room humidity: Q_normal</h4></p>
<p>Q_normal is the flow the outlet gives in normal operation (no boost) for the current relative humidity of the room, RH (in &percnt;). It is read on the humidity line of section 3.2: Q_low below Hrb, Q_high above Hrh, and a straight line in between:</p>
<p align=\"center\">Q_normal = max( Q_low , min( Q_high , Q_low + (Q_high &minus; Q_low) / (Hrh &minus; Hrb) &middot; (RH &minus; Hrb) ) )</p>
<p>The min keeps the flow at Q_high above Hrh, and the max keeps it at Q_low below Hrb.</p>
<ul>
<li>Self-regulating outlet: Q_low = Q_high = Qnom, so Q_normal = Qnom whatever the humidity.</li>
<li>Hygro outlet: Q_normal is between Qb and Qh. For example, with the default values Qb = 10, Qh = 40 m&sup3;/h, Hrb = 36 &percnt; and Hrh = 76 &percnt;, a room at 56 &percnt; RH gives Q_normal = 25 m&sup3;/h.</li>
</ul>
<p>RH is the relative humidity of the room air (port_a side), computed with the BuildSysPro saturation pressure function Psat, as in VentilationInlet.</p>
<h4>4.3 Imposed flow</h4>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>Operation</h4></p></td>
<td><p align=\"center\"><h4>boost</h4></p></td>
<td><p align=\"center\"><h4>Flow (m&sup3;/h)</h4></p></td>
</tr>
<tr>
<td><p>normal</p></td>
<td><p>0</p></td>
<td><p>Q_normal</p></td>
</tr>
<tr>
<td><p>boost</p></td>
<td><p>1</p></td>
<td><p>max( Qforce , Q_normal )</p></td>
</tr>
</table>
<p><br><br><br><br>The max keeps the normal flow when it is higher than Qforce, for example with Qforce = 0. The flow does not depend on &Delta;p, and it is always positive: the air always leaves the room.</p>
<h4>4.4 Implementation</h4>
<ul>
<li>The flow is imposed in the extends clause of PartialOneWayFlowElement: V_flow is the flow of section 4.3 divided by 3600 (m&sup3;/h to m&sup3;/s), and m_flow = &rho; &middot; V_flow.</li>
<li>No pressure law is used: the pressure difference dp across the outlet results from the rest of the airflow network and has no effect on the flow.</li>
<li>boost is a Real input compared to 0.5: any value above 0.5 gives the boost.</li>
</ul>
<h4>5. What comes from IBPSA</h4>
<p>This model only contains the outlet&apos;s own behaviour and the humidity calculation. The rest comes from the IBPSA library:</p>
<table cellspacing=\"0\" cellpadding=\"3\" border=\"1\"><tr>
<td><p align=\"center\"><h4>IBPSA class</h4></p></td>
<td><p align=\"center\"><h4>What it does here</h4></p></td>
</tr>
<tr>
<td><p><a href=\"modelica://BuildSysPro.IBPSA.Airflow.Multizone.BaseClasses.PartialOneWayFlowElement\">PartialOneWayFlowElement</a></p></td>
<td><p>Base of this model: ports, &Delta;p, air density, error control and balance equations. No air or heat is stored in the outlet; humidity and pollutants pass through unchanged.</p></td>
</tr>
</table>
<p><br><br><br>Unlike VentilationInlet, the outlet does not use PowerLawResistanceParameters and powerLawFixedM: its flow is imposed and does not follow a pressure law.</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>M. Wetter. Multizone Airflow Model in Modelica. Proc. of the 5th International Modelica Conference, p. 431-440, Vienna, Austria, 2006 (IBPSA airflow models).</li>
<li>Arr&ecirc;t&eacute; du 24 mars 1982 relatif &agrave; l&apos;a&eacute;ration des logements (extract flows of dwellings).</li>
<li>Avis Techniques (CSTB) of self-regulating and hygro extract outlets. </li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Connect port_a to the room and port_b to the extract side (duct, or boundary representing the fan). A positive flow leaves the room. The pressure at port_b has no effect on the flow.</li>
<li>Use a medium that contains water vapour, the model computes the humidity of the room air.</li>
<li>Choose outletType (1 = self-regulating, 2 = hygro) and enter the values of the manufacturer&apos;s data sheet, or keep the default values.</li>
<li>Connect boost to the boost signal (0 or 1), or to a constant 0 for an outlet without boost.</li>
<li>The room must have other openings (inlets, leaks) through which the extracted air can enter, otherwise the air balance of the room has no solution. </li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The flow does not depend on &Delta;p: the model assumes that the fan keeps the outlets in their operating range. If it does not (undersized or stopped fan, very long ducts), the real flow is different.</li>
<li>The air always leaves the room through the outlet: a reverse flow cannot occur in the model.</li>
<li>The default values are typical values for a bathroom. Hrb and Hrh are specific to each product: read them on the flow-humidity curve of the data sheet.</li>
<li>The area A only gives the velocity v: it does not change the flow. </li>
</ul>
<p><u><b>Validations</b></u></p>
<ul>
<li>Non-regression tests against the former models OutletAuto (outletType = 1) and OutletHygroAHygroB (outletType = 2).</li>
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
<li>2026, Hiba AJIB: OutletAuto and OutletHygroAHygroB merged into one model (parameter outletType), built on IBPSA PartialOneWayFlowElement. Changes: the flow of the self-regulating outlet is a parameter (Qnom) instead of the input V_flow; the boost (input boost, formerly VentilationType, and parameter Qforce) is available for both outlet types and gives max(Qforce, Q_normal) instead of Qforce; the pressure-law parameters (m, CD), which had no effect on an imposed flow, are removed. Output Vflow renamed V_flow_m3h; V_flow_normal (m3/s) replaced by Q_normal (m3/h).</li>
<li>2024, Hasan Sayegh: first implementation of OutletAuto and OutletHygroAHygroB.</li>
</ul>
</html>"));
end VentilationOutlet;
