within BuildSysPro.Systems.HVAC.Emission.ElectricHeater;
model JouleHeatingPIConvRad

  parameter Real Pinst( displayUnit = "W")=4000 "Installed power";
  parameter Real RatConv= 0.7 "Convective power ratio";
  parameter Real Gain = 1e6 "Gain of PI";
  parameter Real Ti( displayUnit = "s")=3600 "PI integration time";

  Modelica.Blocks.Interfaces.RealInput Uc "Setpoint"
    annotation (Placement(transformation(extent={{-118,4},{-82,40}}),
        iconTransformation(extent={{-118,4},{-82,40}})));
  Modelica.Blocks.Interfaces.RealInput Um "Measurement"
    annotation (Placement(transformation(extent={{-118,-46},{-82,-10}}),
        iconTransformation(extent={{-118,-46},{-82,-10}})));
  Modelica.Blocks.Math.BooleanToReal booleanToReal annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-28,60})));
  Modelica.Blocks.Math.Product product1 annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-12,-44})));
  Modelica.Blocks.Math.Product product2 annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={50,-58})));
  Modelica.Blocks.Interfaces.RealOutput PRad "Radiated power" annotation (
      Placement(transformation(
        extent={{-18,-18},{18,18}},
        rotation=270,
        origin={50,-100}), iconTransformation(
        extent={{-18,-18},{18,18}},
        rotation=270,
        origin={56,-82})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow Pconv
    "Convective power supplied by the system" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-10,-70})));
  Modelica.Blocks.Sources.Constant PartConv(k=RatConv)
    annotation (Placement(transformation(extent={{-56,-40},{-36,-20}})));
  Modelica.Blocks.Sources.Constant PartRad(k=1 - RatConv)
    annotation (Placement(transformation(extent={{12,-38},{32,-18}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a PortConv
    annotation (Placement(transformation(extent={{-20,-100},{-6,-86}}),
        iconTransformation(extent={{-26,-96},{0,-70}})));
  Modelica.Blocks.Interfaces.RealOutput PfouTot annotation (Placement(
        transformation(
        extent={{-15,-15},{15,15}},
        rotation=0,
        origin={111,-1}), iconTransformation(extent={{99,-7},{129,23}})));
  Modelica.Blocks.Continuous.LimPID PID(
    controllerType=Modelica.Blocks.Types.SimpleController.PI,
    k=Gain,
    Ti=Ti,
    Td=0,
    yMin=0,
    yMax=Pinst)
    annotation (Placement(transformation(extent={{-12,2},{8,22}})));
  Modelica.Blocks.Math.Product product
    annotation (Placement(transformation(extent={{34,4},{54,24}})));

  Modelica.Blocks.Interfaces.BooleanInput CommandeSaison annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-26,100})));
  Modelica.Blocks.Interfaces.BooleanInput CommandePilotage annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={44,100})));
  Modelica.Blocks.Math.BooleanToReal booleanToReal1
                                                   annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={44,60})));
  Modelica.Blocks.Math.Product product3
    annotation (Placement(transformation(extent={{-7,-7},{7,7}},
        rotation=270,
        origin={13,35})));
equation
  connect(product2.y, PRad) annotation (Line(
      points={{50,-69},{50,-100}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(PartConv.y, product1.u2) annotation (Line(
      points={{-35,-30},{-26,-30},{-26,-32},{-18,-32}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Pconv.port, PortConv) annotation (Line(
      points={{-10,-80},{-10,-91.5},{-13,-91.5},{-13,-93}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(product1.y, Pconv.Q_flow) annotation (Line(
      points={{-12,-55},{-12,-57.25},{-10,-57.25},{-10,-60}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(PartRad.y, product2.u2) annotation (Line(
      points={{33,-28},{40,-28},{40,-46},{44,-46}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Uc, PID.u_s) annotation (Line(
      points={{-100,22},{-62,22},{-62,12},{-14,12}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Um, PID.u_m) annotation (Line(
      points={{-100,-28},{-69,-28},{-69,0},{-2,0}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(PID.y, product.u2) annotation (Line(
      points={{9,12},{20,12},{20,8},{32,8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(product.y, product2.u1) annotation (Line(
      points={{55,14},{74,14},{74,-46},{56,-46}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(product.y, product1.u1) annotation (Line(
      points={{55,14},{68,14},{68,-14},{-6,-14},{-6,-32}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(product.y, PfouTot) annotation (Line(
      points={{55,14},{74,14},{74,-1},{111,-1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(product3.u2, booleanToReal.y) annotation (Line(
      points={{8.8,43.4},{-10,43.4},{-10,49},{-28,49}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(product3.u1, booleanToReal1.y) annotation (Line(
      points={{17.2,43.4},{32,43.4},{32,49},{44,49}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(product3.y, product.u1) annotation (Line(
      points={{13,27.3},{13,20},{32,20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(CommandePilotage, booleanToReal1.u) annotation (Line(
      points={{44,100},{44,72}},
      color={255,0,255},
      smooth=Smooth.None));
  connect(CommandeSaison, booleanToReal.u) annotation (Line(
      points={{-26,100},{-28,100},{-28,72}},
      color={255,0,255},
      smooth=Smooth.None));
  annotation (Diagram(graphics), Icon(graphics={Rectangle(
          extent={{-62,70},{92,-50}},
          lineColor={95,95,95},
          fillColor={255,255,255},
          fillPattern=FillPattern.CrossDiag)}),
    Documentation(info="<html>
<p>Direct Joule effect emitter model (radiant panels, convectors, radiant ceiling, etc.):</p>
<p>- control by a PI (Modelica LimPID model configured as PI) from setpoint temperature and indoor temperature,</p>
<p>- supplied power distributed into a convective component and a radiated component via the RatConv parameter (see typical values CSTB GT RT 2012 applicators; Convectors: 0.95, Radiant panels: 0.70, Radiant ceiling: 0.35)</p>
<p>- the building model must include an additional port for injecting radiative power (to be distributed over the building walls with a component of type <a href=\"modelica://BuildSysPro.BoundaryConditions.Radiation.SumDistribRad\">SumDistribRad</a>).</p>
<p>Model not validated - Vincent MAGNAUDEIX - 03/2012</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Vincent MAGNAUDEIX, EDF (2012)<br>
--------------------------------------------------------------</b></p></html>"));
end JouleHeatingPIConvRad;
