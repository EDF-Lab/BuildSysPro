within BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.Components;
model JoulePIControlled "Electric convector with PI control"

parameter Modelica.Units.SI.Power Pnom=1500 "Nominal power of the convector" annotation(choices(
choice=250 "250W",
choice=500 "500W",
choice=750 "750W",
choice=1000 "1000W",
choice=1500 "1500W",
choice=2000 "2000W",
choice=2500 "2500W",
choice=3000 "3000W"));

protected
  Modelica.Blocks.Continuous.LimPID PI1(
    controllerType=Modelica.Blocks.Types.SimpleController.PI,
    Td=0.,
    strict=true,
    yMin=0.,
    yMax=1,
    k=1,
    Ti=900,
    Ni=1,
    initType=Modelica.Blocks.Types.Init.NoInit)
    annotation (Placement(transformation(extent={{10,10},{-10,-10}}, rotation=180,
        origin={-60,0})));

public
 Modelica.Blocks.Interfaces.RealInput T_sp "Setpoint temperature"
    annotation (Placement(transformation(extent={{-120,10},{-100,30}})));
  Modelica.Blocks.Interfaces.RealInput T_int "Indoor temperature measure"
    annotation (Placement(transformation(extent={{-120,-30},{-100,-10}})));

  Modelica.Blocks.Interfaces.RealOutput Pelec
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Math.Gain gain(k=Pnom)
    annotation (Placement(transformation(extent={{-8,-10},{12,10}})));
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
  connect(gain.y, Pelec)
    annotation (Line(points={{13,0},{110,0}}, color={0,0,127}));
  annotation (
    experiment(StopTime=0.1, NumberOfIntervals=450),
    __Dymola_experimentSetupOutput,
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<ul>
<li>PI control with gain = 1 and integration time = 900 s. Its output is limited between 0 and 1.</li>
<li>Electric power: Pelec = Pnom &times; output of the PI.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Setpoint temperature and measured temperature must be with the same unit: &deg;C or K.</li>
<li>The power to be injected into the building is Pelec [W].</li>
<li><code>Pnom</code>: nominal power of the convector (250 to 3000 W).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The power follows the output of the PI directly: the thermal inertia of the convector is not modelled.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>BuildSysPro version validated in its default operating conditions (B. Cl&eacute;men&ccedil;on, 06/2012).</p>

<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Bernard CLEMENCON, EDF (2012)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>03/2014, Gilles Plessis: First-order filters changed from LinearSystems2 to Modelica.Blocks.Continuous, to avoid calling external libraries when it is not necessary.</li></ul>
</html>"),
    Icon(graphics={Bitmap(extent={{-98,98},{98,-98}}, fileName=
              "modelica://BuildSysPro/Resources/Images/convecteur.gif")}));
end JoulePIControlled;
