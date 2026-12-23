within BuildSysPro.Systems.HVAC.Emission.ElectricHeater;
model JouleHeatingPIRF

  parameter Real Pinst( displayUnit = "W")=4000 "Installed power";
  parameter Real Gain = 1e6 "PI gain";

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
  Modelica.Blocks.Interfaces.RealOutput PfouTot annotation (Placement(
        transformation(
        extent={{-15,-15},{15,15}},
        rotation=0,
        origin={107,13}), iconTransformation(extent={{99,-7},{129,23}})));
  Modelica.Blocks.Continuous.LimPID PID(
    k=Gain,
    Ti=Ti,
    yMin=0,
    yMax=Pinst,
    Td=Td,
    controllerType=Modelica.Blocks.Types.SimpleController.PID,
    Nd=1e3,
    wp=0.5,
    wd=0.5)
    annotation (Placement(transformation(extent={{-10,0},{10,20}})));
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
  parameter Modelica.Units.SI.Time Td "Derivative time of the PID";
  parameter Modelica.Units.SI.Time Ti "Integration time of the PID";
  Modelica.Blocks.Math.Add dTregulation(k1=+1, k2=-1)
    annotation (Placement(transformation(extent={{18,-84},{38,-64}})));
equation
  connect(Uc, PID.u_s) annotation (Line(
      points={{-100,22},{-62,22},{-62,10},{-12,10}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Um, PID.u_m) annotation (Line(
      points={{-100,-28},{-69,-28},{-69,-2},{0,-2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(PID.y, product.u2) annotation (Line(
      points={{11,10},{20,10},{20,8},{32,8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(product.y, PfouTot) annotation (Line(
      points={{55,14},{74,14},{74,13},{107,13}},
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
  connect(PfouTot, PfouTot) annotation (Line(
      points={{107,13},{107,13}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Uc, dTregulation.u1) annotation (Line(
      points={{-100,22},{-58,22},{-58,-68},{16,-68}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Um, dTregulation.u2) annotation (Line(
      points={{-100,-28},{-58,-28},{-58,-80},{16,-80}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(graphics), Icon(graphics={Rectangle(
          extent={{-62,70},{92,-50}},
          lineColor={95,95,95},
          fillColor={255,255,255},
          fillPattern=FillPattern.CrossDiag)}),
    Documentation(info="<html>
<p>Direct Joule effect emitter model (radiant panels, convectors, radiant ceiling, etc.):</p>
<p>- control by a PI (Modelica LimPID model configured as PI) based on the setpoint temperature and the indoor temperature,</p>
<p>- power to be supplied divided into a convective component and a radiated component via the RatConv parameter (see typical values CSTB GT applicators RT 2012; Convectors: 0.95, Radiant panels: 0.70, Radiant ceiling: 0.35)</p>
<p>- the building model must include an additional port for injecting radiative power (to be distributed over the building walls with a component of the type <a href=\"modelica://BuildSysPro.BoundaryConditions.Radiation.SumDistribRad\">SumDistribRad</a>).</p>
<p>Model not validated - Vincent MAGNAUDEIX - 03/2012</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Vincent MAGNAUDEIX, EDF (2012)<br>
--------------------------------------------------------------</b></p></html>"));
end JouleHeatingPIRF;
