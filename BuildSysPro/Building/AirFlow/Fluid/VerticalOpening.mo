within BuildSysPro.Building.AirFlow.Fluid;
model VerticalOpening "Door model"
  //extends BuildSysPro.ModelesDeBase.ThermoHygroAeraulique.Interfaces.dipole;
  package Medium = Modelica.Media.Air.MoistAir;

  Medium.MassFlowRate m_flow
    "Mass flow rate from port_a to port_b (m_flow > 0 is design flow direction)";
  Modelica.Units.SI.AbsolutePressure dp "Pressure drop from port_a to port_b";
  //Real dp "Pressure drop from port_a to port_b";

  // Definition of the flow-pressure law parameters
  parameter Real n=0.5 "Exponent of the flow-pressure law";
  parameter Real ha1 = 2 "Top of the opening / zone1";
  parameter Real ha2 = 2 "Top of the opening / zone2";
  parameter Real hb1 = 0 "Bottom of the opening zone2";
  parameter Real hb2 = 0 "Bottom of the opening / zone2";
  parameter Real Cd = 0.61 "Discharge coefficient";
  parameter Real L = 1 "width of the opening";
  parameter Real g= 9.81 "Gravitational constant";
  Real Pha1 "Static pressure in zone 1 at the height of point A";
  Real Pha2 "Static pressure in zone 2 at the height of point A";
  Real Phb1 "Static pressure in zone 1 at the height of point B";
  Real Phb2 "Static pressure in zone 2 at the height of point B";
  Real dPha "Pressure difference between zone 1 and zone 2 at height A";
  Real dPhb "Pressure difference between zone 1 and zone 2 at height B";
  parameter Real dPct = 1e-3;
  parameter Real droct= 1e-3 "Density difference";
  parameter Real Touvr = 1 "Door opening rate indicator";
  Real qah12 "Moist air mass flow between zones 1 and 2";
  Real qah21 "Moist air mass flow between zones 2 and 1";
  Real lambda(start=0);

  Real drho12;
  //Modelica.Media.Air.MoistAir.BaseProperties medium1,medium2;
protected
  Medium.ThermodynamicState state1,state2 "Thermodynamic state";
  Real roah1,roah2;

public
  BuildSysPro.BaseClasses.Fluid.Interfaces.FluidPort_a port_a(redeclare package
              Medium =                                                                 Medium) annotation (
      Placement(transformation(extent={{-120,-10},{-100,12}}),
        iconTransformation(extent={{-120,-10},{-100,12}})));
  BuildSysPro.BaseClasses.Fluid.Interfaces.FluidPort_b port_b(redeclare package
              Medium =                                                                 Medium) annotation (
      Placement(transformation(extent={{100,-10},{120,10}}), iconTransformation(
          extent={{100,-10},{120,10}})));
equation
  state1= Medium.setState_phX(port_a.p,port_a.h,port_a.Xi);
  state2= Medium.setState_phX(port_b.p,port_b.h,port_b.Xi);
  roah1 = Medium.density(state1);
  roah2 = Medium.density(state2);
  drho12=roah1-roah2;

  Pha1 = port_a.p - roah1*g*ha1;
  Phb1 = port_a.p - roah1*g*hb1;

  Pha2 = port_b.p - roah2*g*ha2;
  Phb2 = port_b.p - roah2*g*hb2;

  dPha = (Pha1-Pha2);
  dPhb = (Phb1-Phb2);
  lambda=1/(1+exp(-1e5*(abs(drho12)-1e-3)));

  qah12 = Cd*sqrt(2*1.2)*BuildSysPro.Utilities.Math.f_Pow(
    max(dPha, 0.),
    1e-2,
    0.5)*(1 - lambda) + Cd*(2/3)*sqrt(2*1.2)/max(1e-6, abs(drho12)*g)*abs((max(
    dPhb, 0.)^1.5 - max(dPha, 0.)^1.5))*lambda;                                                          //(x=max( dPha,0.),a=0.5,delta=1e-4);
  qah21 = Cd*sqrt(2*1.2)*BuildSysPro.Utilities.Math.f_Pow(
    max(-dPha, 0.),
    1e-2,
    0.5)*(1 - lambda) + Cd*(2/3)*sqrt(2*1.2)/max(1e-6, abs(drho12)*g)*abs((max(
    -dPhb, 0.)^1.5 - max(-dPha, 0.)^1.5))*lambda;

  //Handle reverse and zero flow
  port_a.H_flow   = semiLinear(qah12, port_a.h,   port_b.h)-semiLinear(qah21, port_b.h,   port_a.h);
  port_a.mXi_flow = semiLinear(qah12, port_a.Xi, port_b.Xi)-semiLinear(qah21, port_b.Xi, port_a.Xi);

  //Energy, mass and substance mass balance
  port_a.H_flow + port_b.H_flow = 0;
  port_a.m_flow + port_b.m_flow = 0;
  port_a.mXi_flow + port_b.mXi_flow = zeros(Medium.nXi);

  // Design direction of mass flow rate
  m_flow = port_a.m_flow;
  m_flow = qah12-qah21;

  // Pressure drop
  dp = port_a.p - port_b.p;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}),
                   graphics={
        Rectangle(
          extent={{-40,80},{40,-80}},
          lineColor={0,0,255},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={175,175,175}),
        Line(
          points={{40,0},{100,0}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None),
        Text(
          extent={{-94,-102},{106,-130}},
          lineColor={0,0,255},
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,255,255},
          textString="Door"),
        Ellipse(extent={{-24,2},{-34,12}},  lineColor={85,170,255},
          fillPattern=FillPattern.Sphere),
        Rectangle(
          extent={{-20,60},{20,-60}},
          lineColor={0,0,255},
          fillColor={170,255,255},
          fillPattern=FillPattern.HorizontalCylinder),
        Line(
          points={{-100,0},{-40,0}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None)}),Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}}),
                                        graphics),
    Documentation(info="<html>
<p>This model calculates the air flows passing through a vertical opening, simulating a door, between two stable moist air zones characterized by a homogeneous temperature and pressure.</p>
<p><br>The opening of the door is not parameterizable; it is considered fully open if the height h is significant (2m by default).</p>
<p><br><u>Use and limits of use</u></p>
<p>This opening model must be connected, for each of its ports, to a moist air zone.</p>
<p>This model assumes the pressure and temperature of the two zones separated by the vertical opening to be homogeneous.</p>
<p>This model is generally used assuming that the floor heights of the two zones are identical. However, it can be used for zones at different levels.</p>
<p>For the opening considered in the model, the discharge coefficient (Cd) is estimated at 0.61. See &quot;<i>A Guide to Energy Efficient Ventilation</i>&quot; (Liddament, AIVC - 1996)</p>
<p><u>Origin of the model</u> :</p>
<p>CLIM2000, standard model TF89 (vertical opening) used in the ANR MinInfiL project (Minimize air infiltrations in dwellings).</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Benedicte Wall-Ribot 04/2014 : model modification for adaptation to the new ThermoHygroAeraulic ports (FluidPort)</p>
<p>Gilles Plessis 10/2015 : Redeclaration of the `MoistAir` package because now the `PartialCondensingGases` package is declared by default in the `FluidPort`.</p>
<p>Benoît Charrier 05/2016 : Replacement of the `BuildSysPro.BaseClasses.Media.OLD_THERMHYGAERO.f_Puiss` function with the `BuildSysPro.Utilities.Math.f_Pow` function</p>
<p>Stéphanie Froidurot 01/2021 : Correction of Medium redeclaration</p>
</html>"));
end VerticalOpening;
