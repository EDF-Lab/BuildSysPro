within BuildSysPro.BaseClasses.Fluid.Interfaces;
connector FluidPort_b "Thermo-hygro-aeraulic port for 1-D fluid (hollow icon)"
  extends BuildSysPro.BaseClasses.Fluid.Interfaces.FluidPort;
  annotation (Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-100,
            -100},{100,100}}), graphics={
        Text(
          extent={{-88,206},{112,112}},
          textString="%name",
          lineColor={0,0,255}),
                             Ellipse(
          extent={{100,-100},{-100,100}},
          lineColor={0,0,255},
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid), Ellipse(
          extent={{80,-80},{-80,80}},
          lineColor={0,0,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}),
       Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},
            {100,100}}), graphics={
                             Ellipse(
          extent={{100,-100},{-100,100}},
          lineColor={0,0,255},
          fillColor={0,255,255},
          fillPattern=FillPattern.Solid), Ellipse(
          extent={{80,-80},{-80,80}},
          lineColor={0,0,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}),
    Documentation(info="<html>
<p>This connector is used to characterize moist (or dry) air in 1D. The variables used are:</p>
<p>P : Total pressure of moist air in [Pa]</p>
<p>m_flow : Mass flow rate of moist air in [kg/s]</p>
<p>h : Specific enthalpy in [J/kg]</p>
<p>H_flow : Specific enthalpy flow in [W]</p>
<p>Xi : Mass fraction of water vapor in [kg/kg]</p>
<p>mXi_flow : Mass flow rate of water vapor in [kg/s]</p>
<p><br>According to the Modelica sign convention, the mass flow rate of moist air<b> m_flow</b>, the enthalpy flow<b> H_flow</b> and the mass flow rate of water vapor <b>mXi_flow</b>, are counted positively when they enter the components.</p>
<p>Note that the two connectors<b> FluidPort_a</b> and <b>FluidPort_b</b> are identical except for the icon.</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
Initial model : <a href=\"Modelica.Fluid.Interfaces.FluidPort_b\">FluidPort_b</a>, Copyright © ABB, DLR, Dassault Systèmes AB, Modelon, TU Braunschweig, TU Hamburg-Harburg, Politecnico di Milano.<br>
--------------------------------------------------------------</b></p></html>"));
end FluidPort_b;
