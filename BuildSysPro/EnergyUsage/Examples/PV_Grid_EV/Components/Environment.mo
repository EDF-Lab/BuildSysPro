within BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components;
model Environment

  parameter Modelica.Units.NonSI.Temperature_degC Temperature=20
    "Ambiante Temperature";
  parameter Modelica.Units.SI.Velocity Wind_velocity=0 "Wind Velocity";
  parameter Modelica.Units.SI.Distance altitude=0 " Car Altitude ";
  parameter Modelica.Units.SI.Pressure Pressure=101300 "Air pressure";

  Modelica.Blocks.Interfaces.RealOutput Density(unit="kg/m3")
    annotation (Placement(transformation(extent={{40,20},{60,40}}),
        iconTransformation(extent={{40,20},{60,40}})));
  Modelica.Blocks.Interfaces.RealOutput Temperature_T(unit="degC")
    annotation (Placement(transformation(extent={{40,-20},{60,0}}),
        iconTransformation(extent={{40,-20},{60,0}})));
equation
 Density = 1.293*273/((Temperature+273)*exp(-altitude/8560));
 Temperature_T=Temperature;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-68,-70},{56,92}}, fileName=
              "modelica://BuildSysPro/Resources/Images/VE/environment.png"),
          Text(
          extent={{-70,-44},{60,-84}},
          lineColor={28,108,200},
          textString="Environment")}),                           Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end Environment;
