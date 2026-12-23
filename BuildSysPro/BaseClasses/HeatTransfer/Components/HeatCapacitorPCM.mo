within BuildSysPro.BaseClasses.HeatTransfer.Components;
model HeatCapacitorPCM
  "Variable Heat Capacitor (phase change material, PCM)"

  parameter Modelica.Units.SI.Mass m "Mass of the element";
  parameter Modelica.Units.SI.SpecificHeatCapacity Cpliq
    "Specific heat capacity of the material in the liquid state";
  parameter Modelica.Units.SI.SpecificHeatCapacity Cpsol
    "Specific heat capacity of the material in the solid state";
  parameter Modelica.Units.SI.SpecificEnergy L "Latent Heat";
  parameter Modelica.Units.SI.Temperature Tfusion "Melting temperature";
  parameter Modelica.Units.SI.Temperature T0=293.15
    "Initial temperature of the element";

  Modelica.Units.SI.SpecificHeatCapacity Cp
    "Equivalent Specific heat capacity, J/(kg.K) ";
  Modelica.Units.SI.SpecificHeatCapacity Cp1
    "Equivalent Specific heat capacity, J/(kg.K)";
  Modelica.Units.SI.SpecificHeatCapacity Cp2
    "Equivalent Specific heat capacity, J/(kg.K)";
  Modelica.Units.SI.SpecificHeatCapacity Cp3
    "Equivalent Specific heat capacity, J/(kg.K)";
  Modelica.Units.SI.SpecificHeatCapacity C
    "Average Specific heat capacity, J/(kg.K)";
  Modelica.Units.SI.Temperature T(start=287.65, displayUnit="degC")
    "Temperature of the element";
  Modelica.Units.SI.TemperatureSlope der_T
    "Time derivative of temperature (= der(T))";
  Modelica.Units.SI.Energy EnergieStock(start=0) "Stored Energy";

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a port annotation (
      Placement(transformation(extent={{-10,-90},{10,-70}},rotation=0),
        iconTransformation(extent={{-10,-90},{10,-70}})));
equation
  //Combination of the latent heat and the sensible heat by defining a specific heat capacity as a functionof temperature
  T = port.T;
  der_T = der(T);
  C = (Cpliq+Cpsol)/2;
  Cp = if (T<=(Tfusion-0.9)) then Cpsol else
       if (T>(Tfusion+0.1)) then Cpliq else
           if (T>(Tfusion-0.9) and (T<=(Tfusion-0.4))) then C + L*4/2.9*(T-Tfusion+0.9) else
           if (T>(Tfusion-0.4) and (T<=Tfusion)) then C + L*15/2.9*(T-Tfusion+0.4) + L*2/2.9 else
           if (T>Tfusion and (T<=(Tfusion+0.1))) then C + L*(-80)/2.9*(T-Tfusion-0.1) else 0;

  m*Cp*der(T) = port.Q_flow;

  //Calculation of the energy stored in the element
 Cp1= C + L*4/2.9*(Tfusion-0.4-Tfusion+0.9);
 Cp2= C + L*15/2.9*(Tfusion-Tfusion+0.4) + L*2/2.9;
 Cp3= C + L*(80)/2.9*(Tfusion+0.1-Tfusion);

EnergieStock = if (T<=(Tfusion-0.9)) then m*Cpsol*(T-T0) else
      if (T>(Tfusion+0.1)) then m*Cpliq*(T-(Tfusion+0.1))+m*Cp3*(Tfusion+0.1-Tfusion)+ m*Cp2*(Tfusion-(Tfusion-0.4))+m*Cp1*(Tfusion-0.4-Tfusion+0.9)+m*Cpsol*(Tfusion-0.9-T0) else
          if (T>(Tfusion-0.9) and (T<=(Tfusion-0.4))) then m*(C + L*4/2.9*(T-Tfusion+0.9))*(T-Tfusion+0.9)+m*Cpsol*(Tfusion-0.9-T0) else
        if (T>(Tfusion-0.4) and (T<=Tfusion)) then m*(C + L*15/2.9*(T-Tfusion+0.4) + L*2/2.9)*(T-(Tfusion-0.4))+m*Cp1*(Tfusion-0.4-Tfusion+0.9)+m*Cpsol*(Tfusion-0.9-T0)  else
          if (T>Tfusion and (T<=(Tfusion+0.1))) then m*(C + L*(80)/2.9*(T-Tfusion))*(T-Tfusion)+m*Cp2*(Tfusion-(Tfusion-0.4))+m*Cp1*(Tfusion-0.4-Tfusion+0.9)+m*Cpsol*(Tfusion-0.9-T0) else 0;

  annotation (
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,100}}),
                         graphics={
        Text(extent={{-140,140},{140,80}}, textString="%name"),
        Polygon(
          points={{0,87},{-20,83},{-40,77},{-52,63},{-58,55},{-68,45},{-72,33},
              {-76,19},{-78,5},{-76,-11},{-76,-23},{-76,-33},{-70,-45},{-64,-53},
              {-48,-57},{-30,-63},{-18,-63},{-2,-65},{8,-69},{22,-69},{32,-67},
              {42,-61},{54,-55},{56,-53},{66,-41},{68,-33},{70,-31},{72,-15},{
              76,-1},{78,7},{78,23},{74,35},{66,45},{54,53},{44,61},{36,77},{26,
              85},{0,87}},
          lineColor={160,160,164},
          fillColor={255,170,85},
          fillPattern=FillPattern.Solid,
          smooth=Smooth.Bezier),
        Polygon(
          points={{-58,55},{-68,45},{-72,33},{-76,19},{-78,5},{-76,-11},{-76,
              -23},{-76,-33},{-70,-45},{-64,-53},{-48,-57},{-30,-63},{-18,-63},
              {-2,-65},{8,-69},{22,-69},{32,-67},{42,-61},{54,-55},{42,-57},{40,
              -57},{30,-59},{20,-61},{18,-61},{10,-61},{2,-57},{-12,-53},{-22,
              -53},{-30,-51},{-40,-45},{-50,-35},{-56,-23},{-58,-15},{-58,-5},{
              -60,7},{-60,15},{-60,27},{-58,37},{-56,39},{-52,47},{-48,55},{-44,
              65},{-40,77},{-58,55}},
          lineColor={0,0,0},
          fillColor={255,128,0},
          fillPattern=FillPattern.Solid,
          smooth=Smooth.Bezier),
        Line(
          points={{-42,-30},{-14,-30},{-6,56},{0,62},{6,58},{12,-28},{50,-30}},
          color={255,0,0},
          smooth=Smooth.Bezier,
          thickness=1)}),
    Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-100,
            -100},{100,100}}),
                             graphics),
Documentation(info="<html>
<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This is a generic model for the heat capacity of a phase change material (PCM). No specific geometry is assumed beyond a total volume with uniform temperature for the entire volume.</p>
<p>The specific heat capacity varies with the temperature around the melting point, according to an arbitrary profile such that :</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/MCP.jpg\"/></p>
<p>Kondo (2000), X. Faure (2007)</p>
<p>The temperature T [Kelvin] of this component is a <b>state</b>. A default of T = 25 degree Celsius is used as start value for initialization. This usually means that at start of integration the temperature of this component is 25 degrees Celsius. You may, of course, define a different temperature as start value for initialization. Alternatively, it is possible to set parameter <b>steadyStateStart</b> to <b>true</b>. In this case the additional equation \"<b>der</b>(T) = 0\" is used during initialization, i.e., the temperature T is computed in such a way that the component starts in <b>steady state</b>. This is useful in cases, where one would like to start simulation in a suitable operating point without being forced to integrate for a long time to arrive at this point.</p>
<p>Note, that parameter <b>steadyStateStart</b> is not available in the parameter menu of the simulation window, because its value is used during translation to generate quite different equations depending on its setting. Therefore, the value of this parameter can only be changed before translating the model.</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>Support of hysteresis is not yet implemented</p>
<p><u><b>Validations</b></u></p>
<p>Non validated model - Mathieu Schumann 12/2010</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Mathieu SCHUMANN, EDF (2010)<br>
Initial model : <a href=\"Modelica.Thermal.HeatTransfer.Components.HeatCapacitor\">HeatCapacitor</a>, Anton Haumer, Copyright © Modelica Association, Michael Tiller and DLR.<br>
--------------------------------------------------------------</b></p></html>",
        revisions="<html>
<p>Bastien Maumy 07/2016 : adding another parameter in order to distinguish Cp liquid and Cp solid, adding a new variable to compute the energy stored by the PCM.</p>
</html>"),                                                                       DymolaStoredErrors);
end HeatCapacitorPCM;
