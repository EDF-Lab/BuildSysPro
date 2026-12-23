within BuildSysPro.BaseClasses.Fluid.Interfaces;
connector FluidPort "Thermo-hygro-aeraulic port for 1-D moist air."

  replaceable package Medium =
      Modelica.Media.Interfaces.PartialMedium                           annotation (choicesAllMatching=true);

  Medium.AbsolutePressure p "Pressure in the connection point";
  flow Medium.MassFlowRate m_flow
    "Mass flow rate from the connection point into the component";

  Medium.SpecificEnthalpy h "Specific mixture enthalpy in the connection point";
  flow Medium.EnthalpyFlowRate H_flow
    "Enthalpy flow rate into the component (if m_flow > 0, H_flow = m_flow*h)";

  Medium.MassFraction Xi[Medium.nXi]
    "Independent mixture mass fractions m_i/m in the connection point";
  flow Medium.MassFlowRate mXi_flow[Medium.nXi]
    "Mass flow rates of the independent substances from the connection point into the component (if m_flow > 0, mX_flow = m_flow*X)";

  Medium.ExtraProperty C[Medium.nC] "properties c_i/m in the connection point";
  flow Medium.ExtraPropertyFlowRate mC_flow[Medium.nC]
    "Flow rates of auxiliary properties from the connection point into the component (if m_flow > 0, mC_flow = m_flow*C)";

  annotation (Documentation(info="<html>
<p>Excerpt from the Modelica Media library.</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Initial model : <a href=\"Modelica.Fluid.Interfaces.FluidPort\">FluidPort</a>, Copyright © ABB, DLR, Dassault Systèmes AB, Modelon, TU Braunschweig, TU Hamburg-Harburg, Politecnico di Milano.<br>
--------------------------------------------------------------</b></p></html>",
        revisions="<html>
<p>Gilles Plessis 10/2015 : Added the `replaceable` keyword for the choice of the `Medium` package and `choicesAllMatching=true` annotation, with the `PartialCondensingGases` package as the default choice.</p>
<p>Gilles Plessis 05/2016 : Changed the default `Medium` package from `PartialCondensingGases` to `PartialMedium` as it is more generic (e.g., modeling dry air or liquid).</p>
</html>"));
end FluidPort;
