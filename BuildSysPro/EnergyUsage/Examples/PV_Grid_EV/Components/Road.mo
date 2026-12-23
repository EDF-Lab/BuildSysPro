within BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components;
model Road

  parameter Modelica.Units.SI.CoefficientOfFriction Crr=0.01;

  parameter Modelica.Units.SI.Distance alt=0;
  parameter Modelica.Units.NonSI.Angle_deg Angle=0;
  Modelica.Blocks.Interfaces.RealOutput Friction_Crr(unit="1") "Friction Coefficient"
    annotation (Placement(transformation(extent={{60,40},{80,60}}),
        iconTransformation(extent={{60,40},{80,60}})));
  Modelica.Blocks.Interfaces.RealOutput Altitude(unit="m")
    annotation (Placement(transformation(extent={{60,0},{80,20}}),
        iconTransformation(extent={{60,0},{80,20}})));
  Modelica.Blocks.Interfaces.RealOutput Angle_V(unit="deg")
    annotation (Placement(transformation(extent={{60,-40},{80,-20}}),
        iconTransformation(extent={{60,-40},{80,-20}})));
equation
  Friction_Crr=Crr;
  Altitude=alt;
  Angle_V=Angle;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-92,-50},{68,80}}, fileName=
              "modelica://BuildSysPro/Resources/Images/VE/Road.png"),
          Text(
          extent={{-90,-52},{82,-84}},
          lineColor={28,108,200},
          textString="Road model")}),                            Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end Road;
