within BuildSysPro.Systems.Miscellaneous;
model SCExchanger
  "The model calculates the thermal power exchanged between the air and the wall"

  import      Modelica.Units.SI;

  parameter SI.Area Section(final min=0)=0.2 "Air passage section" annotation (Dialog(group="Geometrical parameters"));
  parameter SI.Volume V(min=0)=100
    "Volume to be extracted from the room upstream of the exchanger" annotation (Dialog(group="Geometrical parameters"));
  parameter SI.Area S(min=0)=40
    "Surface of the upper or lower wall"                             annotation (Dialog(group="Geometrical parameters"));
  parameter SI.Length b(min=0)=2 "Width of the wall" annotation (Dialog(group="Geometrical parameters"));
  parameter SI.Emissivity EpsSup(min=0, max=1)=0.9
    "Emissivity of the upper wall of the exchanger" annotation (Dialog(group="Radiative parameters"));
  parameter SI.Emissivity EpsInf(min=0, max=1)=0.9
    "Emissivity of the lower wall of the exchanger" annotation (Dialog(group="Radiative parameters"));

  parameter SI.Density rhoair=1.205 "Air density"
    annotation (Dialog(group="Air properties"));
  parameter SI.SpecificHeatCapacity Cp=1005
    "Specific heat capacity at constant air pressure"
annotation(Dialog(group="Air properties"));
  parameter SI.ThermalConductivity lambda=2.579e-2 "Air conductivity"   annotation (Dialog(group="Air properties"));
  parameter SI.DynamicViscosity mu=1.805e-5 "dynamic viscosity of air"  annotation (Dialog(group="Air properties"));
  SI.ThermodynamicTemperature Tmoy
    "Average temperature of the lower and upper walls";
  SI.HeatFlowRate Qsup
    "The flux given up by the upper wall of the exchanger to the air passing through the exchanger";
  SI.HeatFlowRate Qinf
    "The flux given up by the lower wall of the exchanger to the air passing through the exchanger";
  SI.HeatFlowRate Ray
    "The radiation flux from the lower wall to the upper wall";
  SI.Emissivity Eps=EpsSup*EpsInf/(EpsSup+EpsInf-EpsSup*EpsInf);
  SI.Velocity Vitesse "Air speed through a passage section";
  SI.Length Dh=(2*Section/b) "Hydraulic diameter";
  Real Re "Reynolds number";
  Real Nu "Nusselt number";
  SI.CoefficientOfHeatTransfer h
    "Convective exchange coefficient between the air and the exchange surface";
  SI.MassFlowRate m "Air mass flow rate";

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a Tp_sup annotation (
     Placement(transformation(extent={{-14,54},{6,74}}), iconTransformation(
          extent={{0,40},{20,60}})));
  Modelica.Blocks.Interfaces.RealOutput Puissance
    "Power supplied (negative)"
   annotation (Placement(transformation(extent={{80,-12},{100,8}}),
        iconTransformation(extent={{100,0},{120,20}})));

  Modelica.Blocks.Interfaces.RealInput dQv(unit="1/h")
    "Ventilation flow rate [Vol/h]"
   annotation (Placement(transformation(extent={{-116,-54},{-76,-14}}),
        iconTransformation(extent={{-100,-20},{-80,0}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a Tp_inf annotation (
     Placement(transformation(extent={{-14,-78},{6,-58}}), iconTransformation(
          extent={{0,-40},{20,-20}})));

 Modelica.Blocks.Interfaces.RealInput                                Tentree
    "Air temperature at the exchanger inlet"
    annotation (Placement(transformation(extent={{-116,4},{-80,40}}),
        iconTransformation(extent={{-100,20},{-80,40}})));
equation
  m = rhoair*(V*dQv/3600);
  Tmoy = (Tp_sup.T + Tp_inf.T)/2;

// Calculation of h
  Vitesse = dQv*V/3600/Section;
  Re = rhoair*Vitesse*Dh/mu;

 // Colburn correlation (Re>2200)
  Nu = if Re > Modelica.Constants.small then 0.023*Re^0.8*0.7^0.33 else 0;

  h = Nu*lambda/Dh;

// Calculation of fluxes

  Ray = Eps*S*Modelica.Constants.sigma*(Tp_inf.T^4 - Tp_sup.T^4);
  Qsup = if dQv > Modelica.Constants.small then -(Tmoy - Tp_sup.T)*h*S - m*Cp*(
    Tentree - Tmoy)*(1 - exp(-2*h*S/m/Cp))/2 else 0;
  Qinf = if dQv > Modelica.Constants.small then -(Tmoy - Tp_inf.T)*h*S - m*Cp*(
    Tentree - Tmoy)*(1 - exp(-2*h*S/m/Cp))/2 else 0;

  Tp_sup.Q_flow = -(- Qsup + Ray);
  Tp_inf.Q_flow = -(-Qinf - Ray);

  Puissance = Qsup + Qinf;

  annotation (
    Diagram(coordinateSystem(extent={{-80,-40},{100,60}}),
            graphics),
    Icon(coordinateSystem(extent={{-80,-40},{100,60}}),
         graphics={
        Rectangle(
          extent={{-80,-20},{100,-40}},
          fillPattern=FillPattern.Forward,
          pattern=LinePattern.None,
          lineColor={0,0,0},
          fillColor={175,175,175}),
        Rectangle(
          extent={{-80,60},{100,40}},
          fillPattern=FillPattern.Forward,
          pattern=LinePattern.None,
          lineColor={0,0,0},
          fillColor={255,255,255}),
        Line(
          points={{-80,40},{100,40}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-80,-20},{100,-20}},
          color={0,0,0},
          smooth=Smooth.None),
        Rectangle(
          extent={{-80,60},{100,-40}},
          lineColor={0,0,0}),
        Text(
          extent={{-26,20},{50,0}},
          lineColor={0,0,0},
          textString="%name")}),
    Diagram(graphics),
    Icon(graphics),
    Documentation(info="<html>
<p><i><b>Exchanger used in the sky sensor</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This exchanger model is used to transmit the power directly to the air injected into a zone.</p>
<p>The exchanger is modeled by two parallel plates whose surfaces are identical. It is assumed that the inertia of the plates is zero and that the temperature of each plate is homogeneous - the upper plate of the exchanger constitutes the sky sensor and the lower plate exchanges with the room located on the underside.</p>
<p>The exchanger is modeled in 1D and in static (sum of incoming and outgoing flows null).</p>
<p><u><b>Bibliography</b></u></p>
<p>Internship report Pengfei Gong, Sky sensor - Building cooling solutions exploiting environmental resources, 2012</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p><p><u><b>Known limits / Use precautions</b></u></p>
<p>As the model is a static model without inertia, it is only used to evaluate the recoverable power by the air, at sufficiently large time steps (hourly) so as not to have to be interested in the response time.</p>
<p><u><b>Validations</b></u></p>
<p>Validated model (Static calculations under Excel) - Pengfei Gong &amp; Aurélie Kaemmerlen 09/2012</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Pengfei GONG, Aurélie KAEMMERLEN, EDF (2012)<br>
--------------------------------------------------------------</b></p></html>"));
end SCExchanger;
