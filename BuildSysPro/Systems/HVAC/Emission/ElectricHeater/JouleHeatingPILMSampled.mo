within BuildSysPro.Systems.HVAC.Emission.ElectricHeater;
model JouleHeatingPILMSampled
  "Electric convector with sheddable PI control"

parameter Boolean Effac=true "Choice of a load-shedding setpoint" annotation(Dialog(compact=true),
choices(choice=true "Shedding possible", choice=false "No shedding",radioButtons=true));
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

protected
  parameter Modelica.Units.SI.Resistance R=(225^2)/Pnom
    "Resistance at temperature T_ref";

  Modelica.Electrical.Analog.Sources.SineVoltage sineVoltage(f=50, V=318)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-52,-40})));
  Modelica.Electrical.Analog.Sensors.VoltageSensor voltageSensor annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={50,0})));
  Modelica.Electrical.Analog.Basic.Ground ground
    annotation (Placement(transformation(extent={{-62,-90},{-42,-70}})));
  Modelica.Electrical.Analog.Sensors.CurrentSensor currentSensor
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-52,0})));
  Modelica.Electrical.Analog.Basic.Resistor resistor(R=R)  annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={30,-40})));
  Modelica.Electrical.Analog.Sensors.PowerSensor powerSensor annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-30,30})));
  Modelica.Blocks.Math.Mean mean(f=50)
    annotation (Placement(transformation(extent={{-20,-10},{0,10}})));
  Modelica.Blocks.Math.RootMeanSquare rootMeanSquare(f=50)
    annotation (Placement(transformation(extent={{-20,-50},{0,-30}})));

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
        origin={-60,70})));

  Modelica.Blocks.Math.Product product annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=180,
        origin={40,70})));

  Modelica.Blocks.Continuous.FirstOrder         firstOrder(T=60) annotation (
      Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=180,
        origin={70,70})));
  Modelica.Electrical.Analog.Ideal.IdealClosingSwitch idealClosingSwitch
    annotation (Placement(transformation(extent={{-10,-60},{10,-80}})));
  Modelica.Blocks.Math.RootMeanSquare rootMeanSquare1(
                                                     f=50)
    annotation (Placement(transformation(extent={{80,-10},{100,10}})));
  Modelica.Blocks.Math.RootMeanSquare rootMeanSquare2(
                                                     f=50)
    annotation (Placement(transformation(extent={{80,-60},{100,-40}})));

public
  Modelica.Blocks.Interfaces.BooleanInput SignalEff if Effac
    "Shedding authorization (false = convector \"shed\")"
                                             annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-110})));
  Modelica.Blocks.Sources.BooleanConstant PasEffacement if not Effac
    annotation (Placement(transformation(extent={{-100,-100},{-80,-80}})));
 Modelica.Blocks.Interfaces.RealOutput Pelec
    "Nominal electric power in W"
    annotation (Placement(transformation(extent={{100,30},{120,50}})));
 Modelica.Blocks.Interfaces.RealInput T_sp "Setpoint temperature"
    annotation (Placement(transformation(extent={{-120,10},{-100,30}})));
  Modelica.Blocks.Interfaces.RealInput T_int "Indoor temperature measurement"
    annotation (Placement(transformation(extent={{-120,-30},{-100,-10}})));
Modelica.Blocks.Interfaces.RealOutput Ueff "RMS voltage in V"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Interfaces.RealOutput Ieff "RMS current in A"
    annotation (Placement(transformation(extent={{100,-60},{120,-40}})));

  Modelica.Blocks.Logical.GreaterThreshold greaterThreshold(threshold=0)
    annotation (Placement(transformation(extent={{-28,50},{-8,70}})));
protected
  Modelica.Electrical.Analog.Ideal.IdealClosingSwitch idealClosingSwitch1
    annotation (Placement(transformation(extent={{-10,20},{10,40}})));
public
  Modelica.Blocks.Discrete.Sampler sampler(samplePeriod=30) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-80,0})));
  Modelica.Blocks.Discrete.Sampler sampler1(samplePeriod=30) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-80,40})));
  Modelica.Blocks.Discrete.Sampler sampler2(samplePeriod=30) annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={10,80})));
equation
  connect(sineVoltage.n, ground.p) annotation (Line(
      points={{-52,-50},{-52,-70}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(currentSensor.p, sineVoltage.p) annotation (Line(
      points={{-52,-10},{-52,-30}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(resistor.p, voltageSensor.p) annotation (Line(
      points={{30,-30},{30,30},{50,30},{50,10}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(currentSensor.n, powerSensor.pc) annotation (Line(
      points={{-52,10},{-52,30},{-40,30}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(powerSensor.nv, ground.p) annotation (Line(
      points={{-30,20},{-30,-70},{-52,-70}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(powerSensor.pv, powerSensor.pc) annotation (Line(
      points={{-30,40},{-40,40},{-40,30}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(mean.u, powerSensor.power) annotation (Line(
      points={{-22,0},{-40,0},{-40,19}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(powerSensor.power, rootMeanSquare.u) annotation (Line(
      points={{-40,19},{-40,-40},{-22,-40}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Pelec, Pelec)
                annotation (Line(
      points={{110,40},{110,40}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(firstOrder.u, product.y) annotation (Line(
      points={{58,70},{51,70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(voltageSensor.n, idealClosingSwitch.n) annotation (Line(
      points={{50,-10},{50,-70},{10,-70}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(resistor.n, idealClosingSwitch.n) annotation (Line(
      points={{30,-50},{30,-70},{10,-70}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(idealClosingSwitch.p, ground.p) annotation (Line(
      points={{-10,-70},{-52,-70}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(voltageSensor.v, rootMeanSquare1.u) annotation (Line(
      points={{39,1.83697e-15},{39,20},{70,20},{70,0},{78,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(rootMeanSquare1.y, Ueff)
                                 annotation (Line(
      points={{101,0},{110,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(rootMeanSquare2.y, Ieff)
                                 annotation (Line(
      points={{101,-50},{110,-50}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(PasEffacement.y, idealClosingSwitch.control) annotation (Line(
      points={{-79,-90},{0,-90},{0,-82}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(idealClosingSwitch.control, SignalEff) annotation (Line(
      points={{0,-82},{0,-110}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(idealClosingSwitch1.p, powerSensor.nc) annotation (Line(
      points={{-10,30},{-20,30}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(idealClosingSwitch1.n, resistor.p) annotation (Line(
      points={{10,30},{30,30},{30,-30}},
      color={0,0,255},
      smooth=Smooth.None));
  connect(greaterThreshold.y, idealClosingSwitch1.control) annotation (Line(
      points={{-7,60},{0,60},{0,42}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(greaterThreshold.u, PI1.y) annotation (Line(
      points={{-30,60},{-40,60},{-40,70},{-49,70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(sampler1.y, PI1.u_s) annotation (Line(
      points={{-80,51},{-80,70},{-72,70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(sampler1.u, T_sp) annotation (Line(
      points={{-80,28},{-80,20},{-110,20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(sampler.u, T_int) annotation (Line(
      points={{-80,-12},{-80,-20},{-110,-20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(sampler.y, PI1.u_m) annotation (Line(
      points={{-80,11},{-80,16},{-60,16},{-60,58}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(mean.y, product.u1) annotation (Line(
      points={{1,0},{20,0},{20,64},{28,64}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(sampler2.y, product.u2) annotation (Line(
      points={{21,80},{24,80},{24,76},{28,76}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(sampler2.u, PI1.y) annotation (Line(
      points={{-2,80},{-40,80},{-40,70},{-49,70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(firstOrder.y, Pelec) annotation (Line(
      points={{81,70},{90,70},{90,40},{110,40}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(currentSensor.i, rootMeanSquare2.u) annotation (Line(
      points={{-41,-6.12323e-16},{-41,-20},{70,-20},{70,-50},{78,-50}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (
    experiment(StopTime=0.1, NumberOfIntervals=450),
    __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><i><b>Electric convector with PI control</b></i></p>
<p><u><b>Assumptions and equations</b></u></p>
<p><ul>
<li>PI control with Gain = 1 and Integration Time = 900 s but sampling of the setpoint, measurement and controller output at 30 s.</li>
<li>Heating up of the device taken into account via a 1st order filter of 60s.</li>
<li>Voltage source included: 220V - 50Hz.</li>
</ul></p>
<p><u><b>Bibliography</b></u></p>
<p>None.</p>
<p><u><b>Instructions for use</b></u></p>
<p><ul>
<li>The setpoint temperature and measured temperature must have the same unit: &deg;C or K.</li>
<li>The power to be injected into the building is Pelec.</li>
</ul></p>
<p><h4>Warning: the frequency of the sinusoid (50Hz) imposes a time step of 20 ms =&gt; do not run this model over too long a period! </h4></p>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>None.</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated in its default operating conditions - Bernard Clémençon 06/2012.</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Bernard CLEMENCON, EDF (2012)<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Gilles Plessis 03/2014 : Modification of first-order filters initially from LinearSystems2 to Modelica.Block.Continuous. Avoids calling external libraries when not necessary.</p>
</html>"),
    Icon(graphics={Bitmap(extent={{-98,-98},{98,98}}, fileName="modelica://BuildSysPro/Resources/Images/convecteur.gif")}));
end JouleHeatingPILMSampled;
