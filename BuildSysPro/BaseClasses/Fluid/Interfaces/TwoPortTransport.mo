within BuildSysPro.BaseClasses.Fluid.Interfaces;
partial model TwoPortTransport
  "Model for advective fluid transport between two fluid ports, without energy and mass storage"
  replaceable package Medium =
      Modelica.Media.Interfaces.PartialMedium                          annotation (choicesAllMatching=true);

  Medium.MassFlowRate m_flow
    "Mass flow rate from port_a to port_b (m_flow > 0 is design flow direction)";
  Modelica.Units.SI.AbsolutePressure dp "Pressure drop from port_a to port_b";
  //Real dp "Pressure drop from port_a to port_b";

  FluidPort_a port_a(redeclare package Medium=Medium)
    annotation (Placement(transformation(extent={{-120,-10},{-100,10}})));
  FluidPort_b port_b(redeclare package Medium=Medium)
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
equation
  //Handle reverse and zero flow, advection only (no diffusion)
  port_a.H_flow   = semiLinear(port_a.m_flow, port_a.h,   port_b.h);
  //Explicit regularization around zero, see Annex 60 benchmark https://github.com/iea-annex60/modelica-annex60/issues/300
  //port_a.H_flow   = port_a.m_flow*Annex60.Utilities.Math.Functions.regStep(port_a.m_flow, port_a.h,port_b.h,1e-5);

  port_a.mXi_flow = semiLinear(port_a.m_flow, port_a.Xi, port_b.Xi);
  //Explicit regularization around zero, see Annex 60 benchmark https://github.com/iea-annex60/modelica-annex60/issues/300
  //port_a.mXi_flow   = port_a.m_flow*Annex60.Utilities.Math.Functions.regStep(port_a.m_flow,port_a.Xi, port_b.Xi,1e-5);

  //Energy, mass and substance mass balance
  port_a.H_flow + port_b.H_flow = 0;
  port_a.m_flow + port_b.m_flow = 0;
  port_a.mXi_flow + port_b.mXi_flow = zeros(Medium.nXi);

  // Design direction of mass flow rate
  m_flow = port_a.m_flow;

  // Pressure drop
  dp = port_a.p - port_b.p;

                                                                                   annotation (Icon(
        coordinateSystem(preserveAspectRatio=false,extent={{-100,-100},{100,100}}),
                        graphics={
        Text(
          extent={{-150,140},{150,80}},
          lineColor={0,0,0},
          textString="%name")}),           Documentation(info="<html>
<p>This model contains the basic ports of the thermo-hygro-aeraulic family and the variables that allow the circulation of fluids (moist air) without mass and energy storage. The model defines the equations for calculating a pressure drop between the two ports,<b> dP</b>, and the corresponding fluid mass flow rate from one port to another, <b>m_flow</b>.</p>
<p>This basic model can be used, by adding the right equations, to describe the circulation of fluids (moist air) in different components.</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>",
        revisions="<html>
<p>Gilles Plessis 10/2015 : Added the `replaceable` keyword for the choice of the `Medium` package and `choicesAllMatching=true` annotation, with the `PartialCondensingGases` package as the default choice.</p>
<p>Gilles Plessis 05/2016 : Changed the default `Medium` package from `PartialCondensingGases` to `PartialMedium` as it is more generic (e.g., modeling dry air or liquid).</p>
</html>"),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}}), graphics));
end TwoPortTransport;
