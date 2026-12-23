within BuildSysPro.BoundaryConditions.Weather;
model WithoutWindEffect "Boundary conditions without wind effect"
  /*
  parameter Modelica.SIunits.Temperature T=300 "Air temperature";
  parameter Modelica.SIunits.Pressure Pt=1e5 "Total air pressure";
  parameter Real Hr=0.5 "Relative humidity";
  */
 replaceable package Medium =
     Modelica.Media.Air.MoistAir;

   parameter Boolean TFixe=false "Temperature"
    annotation (Dialog(group="Choice of input data source",compact=false),choices(choice=false "weather", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Boolean PFixe=false "Total pressure"
    annotation (Dialog(group="Choice of input data source",compact=false),choices(choice=false "weather", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Boolean HrFixe=false "Relative humidity"
    annotation (Dialog(group="Choice of input data source",compact=false),choices(choice=false "weather", choice=true
        "user",                                                                                          radioButtons=true));
parameter Real Text=300 "Temperature (K)"
    annotation(Dialog(enable= TFixe==true, group="Choice of parameters imposed by the user"));
  parameter Real Pext=101325 "Pressure (Pa)"
    annotation(Dialog(enable= PFixe==true, group="Choice of parameters imposed by the user"));
  parameter Real Hrext=0.4 "Relative humidity"
    annotation(Dialog(enable= HrFixe==true, group="Choice of parameters imposed by the user"));

  Modelica.Units.SI.Temperature T(start=300) "Air temperature";
  Modelica.Units.SI.Pressure P(start=1e+5) "Total air pressure";
  Real Hr(start=0) "Relative humidity";

  BuildSysPro.BaseClasses.Fluid.Interfaces.FluidPort_a port(redeclare package
              Medium =                                                                 Medium) annotation (
      Placement(transformation(extent={{40,-10},{60,10}}), iconTransformation(
          extent={{40,-10},{60,10}})));
  Modelica.Blocks.Interfaces.RealInput u[3]
    "Boundary conditions u={T, p, Hr}" annotation (Placement(transformation(
          extent={{-100,-20},{-60,20}}), iconTransformation(extent={{-100,-20},{
            -60,20}})));

 // package Medium = Modelica.Media.Air.MoistAir;
  Medium.BaseProperties medium(preferredMediumStates=true);

algorithm
  if TFixe == false then
    T :=u[1];
  else
    T :=Text;
  end if;

  if PFixe == false then
    P :=u[2];
  else
    P :=Pext;
  end if;

  if HrFixe == false then
    Hr :=u[3];
  else
    Hr :=Hrext;
  end if;

  medium.p:=P;
  medium.T:=T;
  medium.phi:=Hr;
  port.p:=P;
  port.h:=medium.h;
  port.Xi := medium.Xi;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}), graphics={
        Rectangle(
          extent={{-20,80},{20,-20}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0}),
        Ellipse(
          extent={{40,-80},{-40,0}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0}),
        Line(
          points={{10,40},{30,40}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{10,20},{30,20}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{10,60},{30,60}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{20,0},{40,0},{40,2}},
          color={0,0,255},
          smooth=Smooth.None),
        Line(
          points={{-60,0},{-40,0},{-20,0}},
          color={0,0,255},
          smooth=Smooth.None)}), Documentation(info="<html>
<p>This converter, using the weather reader, extracts the temperature, pressure and relative humidity, so that it can be connected to the thermo-hygro-airflow ports of the models in this family. The temperature T and the total pressure Pt remain unchanged.</p>
<p>It does <b>not</b> use weather wind data (speed, direction), so it should be avoided as input if the infiltration model is used.</p>
<p>The user can specify their own boundary conditions in (T, P, RH).</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Benedicte Wall-Ribot 04/2014 : model modification for adaptation to the new ThermoHygroAeraulic ports (FluidPort)</p>
<p>Gilles Plessis, Benoît Charrier 01/2016 : Redeclared the <code>MoistAir</code> package because the <code>PartialCondensingGases</code> package is now declared by default in <code>FluidPort</code>.</p>
<p>Benoît Charrier 01/2017 : Modified the order of variables in the input vector <code>u</code> to match the <code>Hygro</code> output of the <code>Meteofile</code>: changed from <code>(p, T, Hr)</code> to <code>(T, p, Hr)</code>.</p>
</html>"));
end WithoutWindEffect;