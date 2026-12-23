within BuildSysPro.EnergyUsage.SwimmingPool;
model SwimmingPool "Open air swimming pool model"

  parameter Modelica.Units.SI.Length l1=8.0 "Length of the pool"
    annotation (Dialog(group="Dimensions"));
  parameter Modelica.Units.SI.Length l2=4.0 "Width of the pool"
    annotation (Dialog(group="Dimensions"));
  parameter Modelica.Units.SI.Length h=1.0 "Height of the pool"
    annotation (Dialog(group="Dimensions"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer Ucd=2.3
    "Heat transfer coefficient of the ground"
    annotation (Dialog(group="Conductive losses"));
  parameter Modelica.Units.SI.Emissivity EpsW=0.95
    "Emissivity of the pool with the cover off for the radiative losses"
    annotation (Dialog(group="Radiative losses to the sky"));
  parameter Real aconv=3.1 "Constant coefficient for convective losses" annotation (Dialog(group="Convective losses"));
  parameter Real bconv=4.1 "Linear coefficient for convective losses" annotation (Dialog(group="Convective losses"));
  parameter Real aevap=0.0890 "Constant coefficient for evaporative losses" annotation (Dialog(group="Evaporative losses"));
  parameter Real bevap=0.0782 "Linear coefficient for evaporative losses" annotation (Dialog(group="Evaporative losses"));
  parameter Real nevap=1.0 "Exponent for evaporative losses" annotation (Dialog(group="Evaporative losses"));
  parameter Real alphaWater=0.9
    "Solar absoprtance of the bottom and side walls"                             annotation (Dialog(group="Solar gain"));
  parameter Real alphaCover=0.9 "Solar absorptance with the cover on" annotation (Dialog(group="Solar gain"));
  parameter Real shadowCoeff=1.0
    "Reduction coefficient of solar gain due to the environnement of the swimming pool (buildings, walls, trees)";
  parameter Modelica.Units.SI.Temperature T "Water temperature at t=0s"
    annotation (Dialog(group="Initial temperature"));
protected
  parameter Modelica.Units.SI.Area Ap=l1*l2 "Area of the pool";
  parameter Modelica.Units.SI.Volume Vp=l1*l2*h "Volume of water in the pool";
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor water(C=Vp*1000*4180, T(start=
          T))
    annotation (Placement(transformation(extent={{-70,-24},{-42,4}})));
public
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b Tamb
    "Ambient temperature"
    annotation (Placement(transformation(extent={{9,68},{29,88}}),
        iconTransformation(extent={{-10,70},{0,80}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b Tsky "Sky temperature"
    annotation (Placement(transformation(extent={{-84,76},{-64,96}}),
        iconTransformation(extent={{-74,86},{-64,96}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b Tground
    "Ground temperature"
    annotation (Placement(transformation(extent={{-54,-84},{-34,-64}}),
        iconTransformation(extent={{-58,-98},{-48,-88}})));

  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a Tw "Water temperature"
    annotation (Placement(transformation(extent={{-4,2},{16,22}}),
        iconTransformation(extent={{-8,8},{2,18}})));

       Modelica.Blocks.Interfaces.RealInput w "Wind speed [m/s]" annotation (
      Placement(transformation(
        extent={{-12,-12},{12,12}},
        rotation=180,
        origin={95,80}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=180,
        origin={91,53})));

protected
  Modelica.Thermal.HeatTransfer.Components.ThermalConductor thermalConductor(G=Ucd*(Ap
         + 2*h*(l1 + l2)))
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-22})));

  Components.ConvectiveLosses convectiveLosses(
    Ap=Ap,
    a=aconv,
    b=bconv) annotation (Placement(transformation(extent={{9,28},{29,48}})));
  Components.EvaporativeLosses evaporativeLosses(
    Ap=Ap,
    a=aevap,
    b=bevap,
    n=nevap) annotation (Placement(transformation(extent={{43,28},{63,48}})));

  Modelica.Thermal.HeatTransfer.Sensors.HeatFlowSensor ConductiveLossesFlow
    annotation (Placement(transformation(
        extent={{-8,-8},{8,8}},
        rotation=90,
        origin={-8.88178e-016,-48})));
  Modelica.Thermal.HeatTransfer.Sensors.HeatFlowSensor RadiativeLossesFlow
    annotation (Placement(transformation(
        extent={{-7,-7},{7,7}},
        rotation=270,
        origin={-75,59})));
  Modelica.Thermal.HeatTransfer.Sensors.HeatFlowSensor ConvectiveLossesFlow
    annotation (Placement(transformation(
        extent={{-7,-7},{7,7}},
        rotation=270,
        origin={16,59})));
  Modelica.Thermal.HeatTransfer.Sensors.HeatFlowSensor EvaporativeLossesFlow
    annotation (Placement(transformation(
        extent={{-7,-7},{7,7}},
        rotation=270,
        origin={52,59})));

  Modelica.Blocks.Sources.RealExpression solarAbsorption(y=fLUXsurf.FluxIncExt[
        2]*shadowCoeff*Ap*(CoverOff*alphaWater + (1 - CoverOff)*alphaCover))
    annotation (Placement(transformation(
        extent={{-10,-8},{10,8}},
        rotation=270,
        origin={-30,82})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow SolarRadiation
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-30,30})));

  Modelica.Blocks.Sources.RealExpression WindSpeed(y=w*CoverOff) annotation (
      Placement(transformation(
        extent={{-10,-8},{10,8}},
        rotation=180,
        origin={86,34})));

  Modelica.Thermal.HeatTransfer.Components.BodyRadiation bodyRadiation(Gr=Ap*
        EpsW) annotation (Placement(transformation(extent={{-76,20},{-56,40}})));
public
   BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXsurf fLUXsurf(azimut=0,
      incl=0) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-46,62})));
   Modelica.Blocks.Interfaces.RealInput pvamb
    "Vapour pressure of the ambiant air [Pa]" annotation (Placement(
        transformation(
        extent={{-12,-12},{12,12}},
        rotation=270,
        origin={35,86}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=270,
        origin={13,75})));
   Modelica.Blocks.Interfaces.RealInput G[10] "Sun data vector G"
    annotation (Placement(transformation(
        extent={{-16,-16},{16,16}},
        rotation=270,
        origin={-50,100}), iconTransformation(
        extent={{-6,-6},{6,6}},
        rotation=270,
        origin={-84,90})));
    Modelica.Blocks.Interfaces.RealInput CoverOff
    "Cover of the swimming pool"
    annotation (Placement(transformation(
        extent={{-16,-16},{16,16}},
        rotation=0,
        origin={-100,-16}), iconTransformation(
        extent={{-6,-6},{6,6}},
        rotation=0,
        origin={-90,32})));
  BuildSysPro.Utilities.Analysis.TimeIntegral Qevap
    annotation (Placement(transformation(extent={{76,-12},{90,2}})));
  BuildSysPro.Utilities.Analysis.TimeIntegral Qconv
    annotation (Placement(transformation(extent={{76,-32},{90,-18}})));
  BuildSysPro.Utilities.Analysis.TimeIntegral Qcond
    annotation (Placement(transformation(extent={{76,-52},{90,-38}})));
  BuildSysPro.Utilities.Analysis.TimeIntegral Qrad
    annotation (Placement(transformation(extent={{76,-72},{90,-58}})));
  BuildSysPro.Utilities.Analysis.TimeIntegral Qsol
    annotation (Placement(transformation(extent={{76,-90},{90,-76}})));

equation
  connect(water.port,Tw)  annotation (Line(points={{-56,-24},{-7,-24},{-7,12},{6,
          12}}, color={191,0,0}));
  connect(convectiveLosses.Tp,Tw)  annotation (Line(points={{19,28.6},{19,12},{6,
          12}},            color={191,0,0}));
  connect(pvamb, evaporativeLosses.pvamb) annotation (Line(points={{35,86},{43,86},
          {43,39.5},{44.5,39.5}}, color={0,0,127}));
  connect(Tsky, RadiativeLossesFlow.port_a) annotation (Line(points={{-74,86},{-82,
          86},{-82,66},{-75,66}}, color={191,0,0}));
  connect(Tamb, ConvectiveLossesFlow.port_a) annotation (Line(points={{19,78},{11,
          78},{11,66},{16,66}},  color={191,0,0}));
  connect(ConvectiveLossesFlow.port_b, convectiveLosses.Tamb) annotation (Line(
        points={{16,52},{17,52},{17,42.6},{18.8,42.6}}, color={191,0,0}));
  connect(Tamb, EvaporativeLossesFlow.port_a) annotation (Line(points={{19,78},{
          35,78},{52,78},{52,66}}, color={191,0,0}));
  connect(EvaporativeLossesFlow.port_b, evaporativeLosses.Tamb)
    annotation (Line(points={{52,52},{53,52},{53,43}}, color={191,0,0}));
  connect(Tw, SolarRadiation.port) annotation (Line(points={{6,12},{6,12},{-30,12},
          {-30,20}},     color={191,0,0}));
  connect(Tw, evaporativeLosses.Tp) annotation (Line(points={{6,12},{34,12},{53,
          12},{53,28.6}}, color={191,0,0}));
  connect(solarAbsorption.y, SolarRadiation.Q_flow)
    annotation (Line(points={{-30,71},{-30,56.55},{-30,40}}, color={0,0,127}));
  connect(WindSpeed.y, evaporativeLosses.w) annotation (Line(points={{75,34},{68,
          34},{68,35.6},{61,35.6}}, color={0,0,127}));
  connect(WindSpeed.y, convectiveLosses.w) annotation (Line(points={{75,34},{74,
          34},{74,20},{29,20},{29,38}}, color={0,0,127}));
  connect(Tw, thermalConductor.port_b)
    annotation (Line(points={{6,12},{4,12},{4,-12},{0,-12}}, color={191,0,0}));
  connect(thermalConductor.port_a, ConductiveLossesFlow.port_b) annotation (
      Line(points={{-4.44089e-016,-32},{0,-32},{0,-40}}, color={191,0,0}));
  connect(ConductiveLossesFlow.port_a, Tground) annotation (Line(points={{0,-56},
          {-2,-56},{-2,-72},{-2,-74},{-44,-74}}, color={191,0,0}));
  connect(fLUXsurf.G, G) annotation (Line(points={{-57,62},{-57,88},{-57,100},{-50,
          100}}, color={0,0,127}));
  connect(EvaporativeLossesFlow.Q_flow, Qevap.u) annotation (Line(
      points={{45,59},{34,59},{34,-5},{74.6,-5}},
      color={0,0,127},
      pattern=LinePattern.Dot));
  connect(ConvectiveLossesFlow.Q_flow, Qconv.u) annotation (Line(
      points={{9,59},{-22,59},{-22,-25},{74.6,-25}},
      color={0,0,127},
      pattern=LinePattern.Dot));
  connect(ConductiveLossesFlow.Q_flow, Qcond.u) annotation (Line(
      points={{8,-48},{42,-48},{42,-45},{74.6,-45}},
      color={0,0,127},
      pattern=LinePattern.Dot));
  connect(RadiativeLossesFlow.Q_flow, Qrad.u) annotation (Line(
      points={{-82,59},{-92,59},{-92,-65},{74.6,-65}},
      color={0,0,127},
      pattern=LinePattern.Dot));
  connect(SolarRadiation.Q_flow, Qsol.u) annotation (Line(
      points={{-30,40},{-26,40},{-26,-83},{74.6,-83}},
      color={0,0,127},
      pattern=LinePattern.Dot));
  connect(RadiativeLossesFlow.port_b, bodyRadiation.port_a) annotation (Line(
        points={{-75,52},{-78,52},{-78,40},{-78,30},{-76,30}}, color={191,0,0}));
  connect(Tw, bodyRadiation.port_b) annotation (Line(points={{6,12},{-42,12},{-42,
          30},{-56,30}}, color={191,0,0}));
  connect(evaporativeLosses.coverOff, CoverOff) annotation (Line(points={{44.7,29.7},
          {44.7,-16},{-100,-16}}, color={0,0,127}));
                                                                                                      annotation (Dialog(group="Solar gain"),
              Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-100,22},{100,-100}},
          pattern=LinePattern.None,
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-74,22},{74,-76}},
          lineColor={28,108,200},
          fillColor={158,255,249},
          fillPattern=FillPattern.HorizontalCylinder),
        Rectangle(
          extent={{-84,26},{-74,-84}},
          fillPattern=FillPattern.Forward,
          fillColor={175,175,175},
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-74,-84},{74,-76}},
          fillPattern=FillPattern.Forward,
          fillColor={175,175,175},
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Rectangle(
          extent={{74,26},{84,-84}},
          fillPattern=FillPattern.Forward,
          fillColor={175,175,175},
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Ellipse(
          extent={{-68,106},{-104,74}},
          fillColor={255,255,85},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Ellipse(
          extent={{-42,90},{46,62}},
          pattern=LinePattern.None,
          fillColor={170,213,255},
          fillPattern=FillPattern.Sphere,
          lineColor={170,255,255}),
        Line(points={{-18,56}}, color={170,255,255}),
        Line(points={{-94,52},{74,52}}, color={215,215,215}),
        Line(points={{-94,44},{74,44}}, color={215,215,215}),
        Line(points={{-94,60},{74,60}}, color={215,215,215}),
        Ellipse(extent={{58,60},{-54,38}}, lineColor={255,170,85})}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Model of an oudoor swimming pool, including :</p>
<ul>
<li>evaporative losses,</li>
<li>radiative losses,</li>
<li>convective losses,</li>
<li>solar radiation heat gain,</li>
<li>conduction losses.</li>
</ul>
<p><b>Evaporative losses</b></p>
<p>Calculation of the evaporative losses of a swimming pool to ambient air.</p>
<p>Q<sub>evap</sub> = h<sub>eva</sub>.A<sub>p</sub>.(pv<sub>sat</sub> - pv<sub>amb</sub>)</p>
<ul>
<li>Q<sub>conv</sub> : convective losses [W]</li>
<li>A<sub>p</sub> : area of the swimming pool [m&sup2;]</li>
<li>pv<sub>sat</sub> : saturating vapour pression of the ambient air [Pa], calculed with the Rankine formula ln(pvsat) = 13,7 - 5120/T [mbar]</li>
<li>pv<sub>amb</sub> : vapour pression of the ambient air [Pa], (data Hygro[3] in MeteoFile in Pa)</li>
</ul>
<p>h<sub>eva</sub> = a + b.w<sup>n</sup></p>
<ul>
<li>h<sub>eva</sub> : evaporative heat transfer coefficient [W/(m&sup2;.K)], </li>
<li>evaporation rate correlation of ASHRAE</li>
<li>a = 0,0890 : constant coefficient</li>
<li>b = 0,0782 : linear coefficient</li>
<li>n = 1,0 : exponent coefficient</li>
<li>w : wind speed [m/s]</li>
</ul>
<p><b>Radiative losses</b></p>
<p>Calculation of the radiative losses (infrared radiation with the sky).</p>
<p>Q<sub>rad</sub> = A<sub>p</sub>.eps.sigma.(T<sub>w</sub><sup>3</sup> - T<sub>sky</sub><sup>3</sup>)</p>
<ul>
<li>Q<sub>rad</sub> : radiative losses [W]</li>
<li>A<sub>p</sub> : area of the swimming pool [m&sup2;]</li>
<li>eps : emissivity of water, 0,95</li>
<li>sigma : Stefan-Boltzman constant</li>
<li>T<sub>sky</sub> : temperature of the sky [K]</li>
<li>T<sub>w</sub> : temperature of the water in the swimming pool [K]</li>
</ul>
<p><b>Convective losses</b></p>
<p>Calculation of the convection losses of a swimming pool to ambient air.</p>
<p>Q<sub>conv</sub> = h<sub>c</sub>.A<sub>p</sub>.(T<sub>p</sub> - T<sub>amb</sub>)</p>
<ul>
<li>Q<sub>conv</sub> : convective losses [W]</li>
<li>A<sub>p</sub> : area of the swimming pool [m&sup2;]</li>
<li>T<sub>w</sub> : temperature of the water in the swimming pool [K]</li>
<li>T<sub>amb</sub> : temperature of the ambient air [K]</li>
</ul>
<p>h<sub>c</sub> = 3,1 + 4,1.w</p>
<ul>
<li>h<sub>c</sub> : convective heat transfer coefficient [W/(m&sup2;.K)]</li>
<li>w : wind speed [m/s]</li>
</ul>
<p><b>Solar radiation heat gain</b></p>
<p>Calculation of the solar gain.</p>
<p>Q<sub>sol</sub> = A<sub>p</sub>.alpha.G</p>
<ul>
<li>Q<sub>sol</sub> : solar gain [W]</li>
<li>A<sub>p</sub> : area of the swimming pool [m&sup2;]</li>
<li>alpha : solar absorbance of the bottom and side walls, value recommanded 0,85</li>
</ul>
<p><b>Conduction losses</b></p>
<p>The ground thermal conductivity equals 2,3 [W/(m&sup2;.K)].</p>
<p>Q<sub>cond</sub> = U<sub>cd</sub>.A<sub>p</sub>.(T<sub>w</sub> - T<sub>g</sub>)</p>
<ul>
<li>Q<sub>cond</sub> : condutive losses to the ground [W]</li>
<li>U<sub>cd</sub> : conductive heat transfer coefficient [W/(m&sup2;.K)]</li>
<li>A<sub>p</sub> : area of the swimming pool [m&sup2;]</li>
<li>T<sub>w</sub> : temperature of the water [K]</li>
<li>T<sub>g</sub> : temperature of the ground [K], can be supposes constant</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>Analysis of an open air swimming pool solar heating system by using an experimentally validated TRNSYS model (E. Ruiz, PJ. Martinez, 2009)</p>
<p>Energy model validation of heated open air swimming pools in cold weather (HF. Nouanegue, S. Sansregret, B. Le Lostec, A. Daoud , 2011)</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Vincent Magnaudeix 04/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Vincent MAGNAUDEIX, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>"));
end SwimmingPool;
