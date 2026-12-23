within BuildSysPro.BoundaryConditions.Weather;
model WindEffectFacade

    parameter Boolean VITVFixe=false "Wind speed"
    annotation (Dialog(group="Choice of input"),choices(choice=false "weather file", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Boolean DIRVFixe=false "Orientation du vent"
    annotation (Dialog(group="Choice of input"),choices(choice=false "weather file", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Real VITVext=0 "Wind speed (m/s)"
    annotation(Dialog(enable= VITVFixe==true, group="User parameters"));
  parameter Real DIRVext=0 "Direction du vent par rapport au nord (°)"
    annotation(Dialog(enable= DIRVFixe==true, group="User parameters"));
  parameter Modelica.Units.SI.Length ZFAIT=2.5
    "Building hight";
  parameter Modelica.Units.SI.Length ZMET=10
    "Weather pylon hight";
  parameter Real NCL=0.2
    "Exponent of the boundary layer effect";
  parameter Real KV=1
    "Coefficient of obstruction";

  parameter Integer CPMETH=1
    "Method for Cp calculation (0 : Swami&Chandra, 1 : RT2000, 2 : Liddament Table)";

  parameter Real PLNB=1
    "Length orientation of the building (°) (0: north, clockwise)"
    annotation(Dialog(enable= CPMETH==0, group="Cp calculation by Swami and Chandra"));
  parameter Modelica.Units.SI.Length PLONG=1 "Length of building (m)"
    annotation (Dialog(enable=CPMETH == 0, group=
          "Cp calculation by Swami and Chandra"));
  parameter Modelica.Units.SI.Length PLARG=1 "Width of building (m)" annotation (
     Dialog(enable=CPMETH == 0, group=
          "Cp calculation by Swami and Chandra"));

  parameter Boolean PEXP=true "Building exposure"
    annotation (Dialog(group="Cp calculation by RT2000"),choices(choice=false "multiple", choice=true
        "simple",                                                                                                  radioButtons=true));
  parameter Real PCPA=0.7 "Coefficient of pressure alpha =0°"
    annotation(Dialog(enable= CPMETH==2, group="Cp calculation by Liddament table"));
  parameter Real PCPB=0.7 "Coefficient of pressure alpha =45°"
    annotation(Dialog(enable= CPMETH==2, group="Cp calculation by Liddament table"));
  parameter Real PCPC=-0.6 "Coefficient of pressure alpha =90°"
    annotation(Dialog(enable= CPMETH==2, group="Cp calculation by Liddament table"));
  parameter Real PCPD=-0.4 "Coefficient of pressure alpha =135°"
    annotation(Dialog(enable= CPMETH==2, group="Cp calculation by Liddament table"));
  parameter Real PCPE=-0.2 "Coefficient of pressure alpha =180°"
    annotation(Dialog(enable= CPMETH==2, group="Cp calculation by Liddament table"));

  BaseClasses.HeatAndMassTransfer.Components.WindEffectWall windEffectEast(
    VITVFixe=VITVFixe,
    DIRVFixe=DIRVFixe,
    VITVext=VITVext,
    DIRVext=DIRVext,
    PORS=-90,
    ZFAIT=ZFAIT,
    ZMET=ZMET,
    NCL=NCL,
    KV=KV,
    CPMETH=CPMETH,
    PLNB=PLNB,
    PLONG=PLONG,
    PLARG=PLARG,
    PEXP=PEXP,
    PCPA=PCPA,
    PCPB=PCPB,
    PCPC=PCPC,
    PCPD=PCPD,
    PCPE=PCPE) annotation (Placement(transformation(extent={{0,60},{20,80}})));
  Modelica.Blocks.Interfaces.RealInput v[2]
    "1: VitV (m/s) ; 2: DirV (provenance 0° - North, 90° - East, 180° - South, 270° - West)"
    annotation (Placement(transformation(extent={{-120,-20},{-80,20}}),
        iconTransformation(extent={{-100,-14},{-72,14}})));
  Modelica.Blocks.Interfaces.RealOutput East annotation (Placement(
        transformation(extent={{100,56},{128,84}}), iconTransformation(extent={{
            96,60},{116,80}})));
  BaseClasses.HeatAndMassTransfer.Components.WindEffectWall windEffectWest(
    PORS=90,
    VITVFixe=VITVFixe,
    DIRVFixe=DIRVFixe,
    VITVext=VITVext,
    DIRVext=DIRVext,
    ZFAIT=ZFAIT,
    ZMET=ZMET,
    NCL=NCL,
    KV=KV,
    CPMETH=CPMETH,
    PLNB=PLNB,
    PLONG=PLONG,
    PLARG=PLARG,
    PEXP=PEXP,
    PCPA=PCPA,
    PCPB=PCPB,
    PCPC=PCPC,
    PCPD=PCPD,
    PCPE=PCPE) annotation (Placement(transformation(extent={{0,20},{20,40}})));
  Modelica.Blocks.Interfaces.RealOutput West annotation (Placement(
        transformation(extent={{100,16},{128,44}}), iconTransformation(extent={{
            96,20},{116,40}})));
  BaseClasses.HeatAndMassTransfer.Components.WindEffectWall windEffectNorth(
    PORS=180,
    VITVFixe=VITVFixe,
    DIRVFixe=DIRVFixe,
    VITVext=VITVext,
    DIRVext=DIRVext,
    ZFAIT=ZFAIT,
    ZMET=ZMET,
    NCL=NCL,
    KV=KV,
    CPMETH=CPMETH,
    PLNB=PLNB,
    PLONG=PLONG,
    PLARG=PLARG,
    PEXP=PEXP,
    PCPA=PCPA,
    PCPB=PCPB,
    PCPC=PCPC,
    PCPD=PCPD,
    PCPE=PCPE) annotation (Placement(transformation(extent={{0,-40},{20,-20}})));
  Modelica.Blocks.Interfaces.RealOutput North annotation (Placement(
        transformation(extent={{100,-44},{128,-16}}), iconTransformation(extent
          ={{94,-40},{114,-20}})));
  BaseClasses.HeatAndMassTransfer.Components.WindEffectWall windEffectSouth(
    PORS=0,
    VITVFixe=VITVFixe,
    DIRVFixe=DIRVFixe,
    VITVext=VITVext,
    DIRVext=DIRVext,
    ZFAIT=ZFAIT,
    ZMET=ZMET,
    NCL=NCL,
    KV=KV,
    CPMETH=CPMETH,
    PLNB=PLNB,
    PLONG=PLONG,
    PLARG=PLARG,
    PEXP=PEXP,
    PCPA=PCPA,
    PCPB=PCPB,
    PCPC=PCPC,
    PCPD=PCPD,
    PCPE=PCPE) annotation (Placement(transformation(extent={{0,-80},{20,-60}})));
  Modelica.Blocks.Interfaces.RealOutput South annotation (Placement(
        transformation(extent={{100,-84},{128,-56}}), iconTransformation(extent
          ={{94,-80},{114,-60}})));
  BaseClasses.HeatAndMassTransfer.Components.WindEffectRoof windEffectRoof(
    ZFAIT=ZFAIT,
    ZMET=ZMET,
    NCL=NCL,
    KV=KV) annotation (Placement(transformation(extent={{-60,60},{-40,80}})));
  Modelica.Blocks.Interfaces.RealOutput Roof annotation (Placement(
        transformation(
        extent={{-14,-14},{14,14}},
        rotation=90,
        origin={0,114}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,94})));
  Modelica.Blocks.Interfaces.RealInput P annotation (Placement(transformation(
          extent={{-120,-90},{-80,-50}}), iconTransformation(extent={{-100,-84},
            {-72,-56}})));
  Modelica.Blocks.Math.Add add
    annotation (Placement(transformation(extent={{60,64},{70,74}})));
  Modelica.Blocks.Math.Add add1
    annotation (Placement(transformation(extent={{60,24},{70,34}})));
  Modelica.Blocks.Math.Add add2
    annotation (Placement(transformation(extent={{60,-36},{70,-26}})));
  Modelica.Blocks.Math.Add add3
    annotation (Placement(transformation(extent={{60,-76},{70,-66}})));
  Modelica.Blocks.Math.Add add4
    annotation (Placement(transformation(extent={{-24,64},{-14,74}})));
equation
  connect(v, windEffectEast.v) annotation (Line(points={{-100,0},{-4,0},{-4,70},
          {1.4,70}}, color={0,0,127}));
  connect(v, windEffectWest.v) annotation (Line(points={{-100,0},{-4,0},{-4,30},
          {1.4,30}}, color={0,0,127}));
  connect(v, windEffectNorth.v) annotation (Line(points={{-100,0},{-4,0},{-4,-30},
          {1.4,-30}}, color={0,0,127}));
  connect(v, windEffectSouth.v) annotation (Line(points={{-100,0},{-4,0},{-4,-70},
          {1.4,-70}}, color={0,0,127}));
  connect(windEffectRoof.v, v) annotation (Line(points={{-58.8,70},{-66,70},{-66,
          0},{-100,0}}, color={0,0,127}));
  connect(windEffectRoof.PWindEffect, add4.u1) annotation (Line(points={{-39.8,70},
          {-30,70},{-30,72},{-25,72}}, color={0,0,127}));
  connect(P, add4.u2) annotation (Line(points={{-100,-70},{-66,-70},{-66,0},{-28,
          0},{-28,66},{-25,66}}, color={0,0,127}));
  connect(P, add.u2) annotation (Line(points={{-100,-70},{-66,-70},{-66,0},{56,0},
          {56,66},{59,66}}, color={0,0,127}));
  connect(windEffectEast.PWindEffect, add.u1) annotation (Line(points={{20.2,70},
          {56,70},{56,72},{59,72}}, color={0,0,127}));
  connect(windEffectWest.PWindEffect, add1.u1) annotation (Line(points={{20.2,30},
          {56,30},{56,32},{59,32}}, color={0,0,127}));
  connect(windEffectNorth.PWindEffect, add2.u1) annotation (Line(points={{20.2,-30},
          {56,-30},{56,-28},{59,-28}}, color={0,0,127}));
  connect(windEffectSouth.PWindEffect, add3.u1) annotation (Line(points={{20.2,-70},
          {56,-70},{56,-68},{59,-68}}, color={0,0,127}));
  connect(P, add1.u2) annotation (Line(points={{-100,-70},{-66,-70},{-66,0},{56,
          0},{56,26},{59,26}}, color={0,0,127}));
  connect(P, add2.u2) annotation (Line(points={{-100,-70},{-66,-70},{-66,0},{56,
          0},{56,-34},{59,-34}}, color={0,0,127}));
  connect(P, add3.u2) annotation (Line(points={{-100,-70},{-66,-70},{-66,0},{56,
          0},{56,-74},{59,-74}}, color={0,0,127}));
  connect(add4.y, Roof) annotation (Line(points={{-13.5,69},{-10,69},{-10,96},{0,
          96},{0,114}}, color={0,0,127}));
  connect(add.y, East)
    annotation (Line(points={{70.5,69},{72,70},{114,70}}, color={0,0,127}));
  connect(add1.y, West)
    annotation (Line(points={{70.5,29},{72,30},{114,30}}, color={0,0,127}));
  connect(add2.y, North) annotation (Line(points={{70.5,-31},{70.5,-32},{96,-32},
          {96,-30},{114,-30}}, color={0,0,127}));
  connect(add3.y, South) annotation (Line(points={{70.5,-71},{70.5,-72},{96,-72},
          {96,-70},{114,-70}}, color={0,0,127}));
  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>WindEffectFacade accounts for the effect of the wind on a rectangular building. It computes the outdoor pressure on each of the 4 facades and on the roof, using <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.WindEffectWall\">WindEffectWall</a> (for East, West, North, South) and 1 roof instance <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.WindEffectRoof\">WindEffectRoof</a>.</p>
<p>The wind pushes on the facade it blows against (overpressure) and pulls on the other facades and on the roof (suction). The outputs give, for each face, the outdoor pressure [Pa] to apply to its openings (windows, inlets, leaks). These pressure differences add to the other causes of air movement (fans, temperature differences) and change the air flows through the building.</p>
<p><b>How it is computed </b>:</p>
<ol>
<li>Wind speed at the height of the building: V<sub>F</sub> = V &middot; <code>KV</code> &middot; (<code>ZFAIT</code> / <code>ZMET</code>)<code><sup>NCL</sup></code>, where V is the speed measured at the weather station.</li>
<li>Angle &theta; between the wind and the facade: 0&deg; when the wind blows straight onto the facade, 180&deg; when it blows onto the opposite facade.</li>
<li>Pressure coefficient C<sub>p</sub>: for the facades, it depends on &theta; and on the method <code>CPMETH</code>; for the roof, C<sub>p</sub> = -0.5 (suction) whatever the wind direction.</li>
<li>Wind pressure: P<sub>wind</sub> = &frac12; &middot; C<sub>p</sub> &middot; &rho; &middot; V<sub>F</sub>&sup2;, with &rho; = 1.2 kg/m&sup3;.</li>
<li>Output = atmospheric pressure <code>P</code> + P<sub>wind</sub>.</li>
</ol>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>M. S. Swami, S. Chandra. Correlations for pressure distribution on buildings and calculation of natural-ventilation airflow. ASHRAE Transactions, 94(1), 1988 (<code>CPMETH = 0</code>).</li>
<li>M. W. Liddament. Air infiltration calculation techniques &ndash; an applications guide. AIVC, 1986 (<code>CPMETH = 2</code>).</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<h4>When to use it</h4>
<p>When the wind has an effect on the air flows of the building: natural ventilation through windows, infiltration through leaks on several facades, air inlets of a mechanical ventilation (their flow depends on the pressure difference across them). Without this model, the outdoor pressure is the same on all faces and the wind has no effect.</p>
<h4>Connections</h4>
<ul>
<li><code>v</code>: wind from the weather reader (output <code>V</code> of <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.Meteofile\">Meteofile</a>): speed [m/s] and direction the wind comes from (0&deg; = North, 90&deg; = East, clockwise).</li>
<li><code>P</code>: atmospheric pressure (output <code>Hygro[2]</code> of <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.Meteofile\">Meteofile</a>).</li>
<li>Outputs: connect each one to the outdoor boundary of the openings of that face: <a href=\"modelica://BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT\">Boundary_pT</a> with <code>use_p_in = true</code>, <code>p_in</code> = output.</li>
</ul>
<h4>Parameters</h4>
<ul>
<li>Wind: by default, speed and direction come from the input <code>v</code> (weather file). For a test with a constant wind, set <code>VITVFixe = true</code> and give <code>VITVext</code> [m/s], and/or <code>DIRVFixe = true</code> and give <code>DIRVext</code> [&deg; from North].</li>
<li>Site: <code>ZFAIT</code> = height of the building (default 2.5 m), <code>ZMET</code> = height of the weather station anemometer (default 10 m), <code>NCL</code> = exponent of the wind profile, which depends on the terrain around the building (typical values: 0.14 open country, 0.22 suburbs, 0.33 city centre; default 0.2), <code>KV</code> = obstruction coefficient, which multiplies the wind speed (1 = open site, &lt; 1 = building sheltered by obstacles).</li>
<li><code>CPMETH</code>: how the pressure coefficients C<sub>p</sub> of the facades are obtained. Choose according to the study and the data you have:</li>
<li><ul>
<li><b>1, French regulation RT2000</b> (default): the simplest choice, for regulatory studies or when nothing is known about the shape of the building. C<sub>p</sub> takes one value for the facade facing the wind (&theta; &lt; 45&deg;) and one value for the others. Set <code>PEXP</code> to the exposure of the building (simple or multiple).</li>
<li><b>2, table of Liddament</b>: when C<sub>p</sub> values are available for the shape and surroundings of the building (e.g. tables of the AIVC). Give C<sub>p</sub> for &theta; = 0, 45, 90, 135 and 180&deg; (<code>PCPA</code> to <code>PCPE</code>); C<sub>p</sub> is interpolated linearly in between.</li>
<li><b>0, Swami and Chandra correlation</b>: for a rectangular low-rise building, when C<sub>p</sub> should vary continuously with the wind direction and the proportions of the building. Give the length <code>PLONG</code>, the width <code>PLARG</code> and the orientation <code>PLNB</code> (&deg; from North, clockwise; see Known limits).</li>
</ul></li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The facades face South, West, North and East. For a building with another orientation, use <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.WindEffectWall\">WindEffectWall</a> for each facade, with its own orientation <code>PORS</code>.</li>
<li>The roof has a fixed C<sub>p</sub> = -0.5 (suction), whatever the wind direction and the shape of the roof.</li>
<li>The outputs are absolute pressures: the room volumes connected to them must start at a close pressure (<code>p_start</code>).</li>
<li>The C<sub>p</sub> methods are intended for low-rise buildings (up to about 15 m).</li>
<li>&rho; = 1.2 kg/m&sup3; is fixed (it does not depend on the outdoor temperature).</li>
<li>Two angle conventions are used: the wind direction is counted from North, clockwise; the facade orientation from South (S = 0&deg;, E = -90&deg;, W = 90&deg;, N = 180&deg;).</li>
<li>The options <code>VITVFixe</code>/<code>VITVext</code> and <code>DIRVFixe</code>/<code>DIRVext</code> apply only to the 4 facades: the roof (<a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.WindEffectRoof\">WindEffectRoof</a>) always uses the wind speed of the input <code>v</code>. For a test with a constant wind on the whole building, connect a constant source (e.g. <a href=\"modelica://Modelica.Blocks.Sources.Constant\">Constant</a>) to the input <code>v</code> instead.</li>
<li><code>CPMETH = 0</code> (Swami and Chandra): the side ratio of the facades is not computed correctly when <code>PLONG</code> &ne; <code>PLARG</code> (opposite facades can receive inverse ratios). Until this is corrected, keep <code>PLONG</code> = <code>PLARG</code> (square plan, default) or use another method (<code>CPMETH</code> = 1 or 2).</li>
<li><code>CPMETH = 2</code>: the default C<sub>p</sub> values (0.70, 0.70, -0.60, -0.40, -0.20) are those of a cubic isolated building (height / width = 1, depth / width = 1), from the tables of Liddament and Allen (1983) given by Fauconnier (pp. 76-77). For a building lower than it is wide, or a sheltered building, they overestimate C<sub>p</sub> at 45&deg; and 90&deg;: give values suited to the building.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>none</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation.</li>
</ul>
</html>"),
  Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Ellipse(
          extent={{-2,66},{54,14}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,28},{70,-24}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,-6},{54,-58}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-60,10},{-60,-12},{20,-40},{20,42},{-60,10}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end WindEffectFacade;
