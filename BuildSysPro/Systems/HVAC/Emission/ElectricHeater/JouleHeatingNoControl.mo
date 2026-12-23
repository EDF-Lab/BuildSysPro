within BuildSysPro.Systems.HVAC.Emission.ElectricHeater;
model JouleHeatingNoControl "Electric convector without control"

  parameter Modelica.Units.SI.Power Pnom=1500
    "Convector nominal power" annotation (choices(
      choice=250 "250W",
      choice=500 "500W",
      choice=750 "750W",
      choice=1000 "1000W",
      choice=1500 "1500W",
      choice=2000 "2000W",
      choice=2500 "2500W",
      choice=3000 "3000W"));

 Modelica.Blocks.Interfaces.RealInput Commande_conv
    "Convector command [0-1]"
    annotation (Placement(transformation(extent={{-120,-10},{-100,10}})));

  Modelica.Blocks.Interfaces.RealOutput Pelec
    annotation (Placement(transformation(extent={{100,36},{120,56}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a                    port_b
    annotation (Placement(transformation(extent={{92,-10},{112,10}})));
protected
  Modelica.Blocks.Math.Gain gain(k=1.*Pnom) //multiply by 1. to get rid of unit warning
    annotation (Placement(transformation(extent={{-46,-10},{-26,10}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder1(T=60)
    annotation (Placement(transformation(extent={{34,-10},{54,10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow prescribedHeatFlow
    annotation (Placement(transformation(extent={{72,-6},{86,8}})));
equation

  connect(Commande_conv, gain.u) annotation (Line(
      points={{-110,0},{-48,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain.y, firstOrder1.u) annotation (Line(
      points={{-25,0},{32,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain.y, Pelec) annotation (Line(
      points={{-25,0},{-4,0},{-4,46},{110,46}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(firstOrder1.y, prescribedHeatFlow.Q_flow) annotation (Line(
      points={{55,0},{71.75,0},{71.75,1},{72,1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(prescribedHeatFlow.port, port_b) annotation (Line(
      points={{86,1},{89.35,1},{89.35,0},{102,0}},
      color={191,0,0},
      smooth=Smooth.None));
  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),
            graphics),
    experiment(StopTime=0.1, NumberOfIntervals=450),
    __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><b>Simple electric convector without control</b></p>
<p><u><b>Assumptions and equations</b></u></p>
<p>Device heating taken into account via a 1st order filter of 60s.</p>
<p><u><b>Bibliography</b></u></p>
<p>None.</p>
<p><u><b>Instructions for use</b></u></p>
<p>The convector command takes values between 0 and 1.</p>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>None.</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated in its default operating conditions - Bernard Clémençon 06/2012</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Bernard CLEMENCON (2012)<br>
--------------------------------------------------------------</b></p>
</html>"),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
            100}}),
         graphics={Bitmap(extent={{-98,-98},{98,98}}, fileName="modelica://BuildSysPro/Resources/Images/convecteur.gif")}));
end JouleHeatingNoControl;