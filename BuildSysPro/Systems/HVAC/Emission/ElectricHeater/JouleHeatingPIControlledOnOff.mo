within BuildSysPro.Systems.HVAC.Emission.ElectricHeater;
model JouleHeatingPIControlledOnOff
  "Electric convector with PI control"

  parameter Modelica.Units.SI.Power Pnom=1500 "Nominal power of the convector"
    annotation (choices(
      choice=250 "250W",
      choice=500 "500W",
      choice=750 "750W",
      choice=1000 "1000W",
      choice=1500 "1500W",
      choice=2000 "2000W",
      choice=2500 "2500W",
      choice=3000 "3000W"));
  parameter Real Period=60 "Period of electric signal";

protected
  Modelica.Blocks.Continuous.LimPID PI1(
    controllerType=Modelica.Blocks.Types.SimpleController.PI,
    Td=0.,
    yMin=0.,
    yMax=1,
    k=1,
    Ti=900,
    Ni=1,
    initType=Modelica.Blocks.Types.Init.NoInit) annotation (Placement(
        transformation(
        extent={{10,10},{-10,-10}},
        rotation=180,
        origin={-60,0})));

  Modelica.Blocks.Continuous.FirstOrder         firstOrder(T=60) annotation (
      Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=180,
        origin={60,0})));

public
 Modelica.Blocks.Interfaces.RealInput T_sp "Setpoint temperature"
    annotation (Placement(transformation(extent={{-120,10},{-100,30}})));
  Modelica.Blocks.Interfaces.RealInput T_int "Indoor temperature measure"
    annotation (Placement(transformation(extent={{-120,-30},{-100,-10}})));

  Modelica.Blocks.Interfaces.RealOutput Pelec
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Math.Gain gain(k=Pnom)
    annotation (Placement(transformation(extent={{-8,-10},{12,10}})));
  Modelica.Blocks.Interfaces.RealOutput Pelec_reel
    annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
  Modelica.Blocks.Discrete.UnitDelay
                       unitDelay(samplePeriod=Period)
    annotation (Placement(transformation(extent={{-28,-70},{-8,-50}})));
  Modelica.Blocks.Math.Mean mean(f=1/Period)
    annotation (Placement(transformation(extent={{4,-70},{24,-50}})));
  Modelica.Blocks.Math.Gain gain1(k=100)
    annotation (Placement(transformation(extent={{36,-70},{56,-50}})));
  BuildSysPro.Systems.HVAC.Emission.ElectricHeater.Components.Pulse pulse(amplitude=Pnom, period=Period)
    annotation (Placement(transformation(extent={{68,-70},{88,-50}})));
equation
  connect(PI1.u_s, T_sp) annotation (Line(
      points={{-72,1.46958e-015},{-90,1.46958e-015},{-90,20},{-110,20}},
      color={0,0,127},
      smooth=Smooth.None));

  connect(PI1.u_m, T_int) annotation (Line(
      points={{-60,-12},{-60,-20},{-110,-20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain.u, PI1.y) annotation (Line(
      points={{-10,0},{-29.5,0},{-29.5,-1.34711e-015},{-49,
          -1.34711e-015}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(gain.y, firstOrder.u) annotation (Line(
      points={{13,0},{30.5,0},{30.5,1.46958e-015},{48,1.46958e-015}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(unitDelay.y,mean. u)
    annotation (Line(points={{-7,-60},{2,-60}},   color={0,0,127}));
  connect(mean.y, gain1.u)
    annotation (Line(points={{25,-60},{34,-60}}, color={0,0,127}));
  connect(gain1.y, pulse.u)
    annotation (Line(points={{57,-60},{66,-60}}, color={0,0,127}));
  connect(pulse.y, Pelec_reel)
    annotation (Line(points={{89,-60},{110,-60}}, color={0,0,127}));
  connect(PI1.y, unitDelay.u) annotation (Line(points={{-49,0},{-40,0},{-40,-60},
          {-30,-60}}, color={0,0,127}));
  connect(firstOrder.y, Pelec)
    annotation (Line(points={{71,-8.88178e-16},{110,0}}, color={0,0,127}));
  annotation (
    experiment(StopTime=0.1, NumberOfIntervals=450),
    __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<ul>
<li>PI control with Gain = 1 and Integration time = 900 s.</li>
<li>Unit heating considered via a 1st order filter of 60s.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Setpoint temperature and measured temperature must be with the same unit: °C or K</li>
<li>The power to be injected into the building is Pelec.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Model validated in its default operating conditions - Bernard Clémençon 06/2012</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Bernard CLEMENCON, EDF (2012)<br>
--------------------------------------------------------------</b></p>
</html>",                                                                    revisions="<html>
<p>Gilles Plessis 03/2014 : Modification of first-order filters initially from LinearSystems2 to Modelica.Block.Continuous. Avoids calling external libraries when not necessary.</p>
</html>"),
    Icon(graphics={Bitmap(extent={{-98,-98},{98,98}}, fileName="modelica://BuildSysPro/Resources/Images/convecteur.gif")}));
end JouleHeatingPIControlledOnOff;
