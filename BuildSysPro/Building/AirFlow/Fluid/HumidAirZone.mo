within BuildSysPro.Building.AirFlow.Fluid;
model HumidAirZone "Fixed volume of moist air with supply"
  import      Modelica.Units.SI;

  package Medium = Modelica.Media.Air.MoistAir;

  parameter SI.Volume V=1 "Fixed size of junction volume";

  parameter Boolean use_p_start=true "select p_start or d_start"
    annotation (Evaluate=true, Dialog(group="Initial pressure or initial density"));
  parameter Medium.AbsolutePressure p_start = 101325 "Initial pressure"
    annotation (Dialog(group="Initial pressure or initial density", enable=use_p_start));
  parameter Medium.Density d_start=1 "Initial density"
    annotation (Dialog(group="Initial pressure or initial density", enable=not use_p_start));
  parameter Boolean use_T_start=true "select T_start or h_start"
    annotation (Evaluate=true, Dialog(group="Initial temperature or initial specific enthalpy"));
  parameter Medium.Temperature T_start = Modelica.Units.Conversions.from_degC(  20)
    "Initial temperature"
    annotation (Dialog(group="Initial temperature or initial specific enthalpy", enable=use_T_start));
  parameter Medium.SpecificEnthalpy h_start = 1.e4 "Initial specific enthalpy"
    annotation (Dialog(group="Initial temperature or initial specific enthalpy", enable=not use_T_start));
  parameter Medium.MassFraction X_start[Medium.nX]=Medium.reference_X
    "Initial mass fractions m_i/m"
    annotation (Dialog(group="Only for multi-substance flow", enable=Medium.nX > 0));

  Medium.BaseProperties medium(preferredMediumStates=true);
  SI.Energy U "Internal energy of port volume";
  SI.Mass m "Mass of junction volume";
  SI.Mass mXi[Medium.nXi] "Independent substance masses of junction volume";

  Modelica.Blocks.Interfaces.RealInput Qvap "Qvap [kg/s]"          annotation (
      Placement(transformation(extent={{-140,-20},{-100,20}}),
        iconTransformation(extent={{-140,-20},{-100,20}})));
  BaseClasses.Fluid.Interfaces.FluidPort_a port(redeclare package
      Medium =                                                           Medium)
    annotation (Placement(transformation(extent={{-8,-10},{12,10}})));
  BaseClasses.HeatTransfer.Interfaces.HeatPort_a port_a
    annotation (Placement(transformation(extent={{-10,68},{10,88}})));
initial equation
  if not Medium.singleState then
    if use_p_start then
       medium.p = p_start;
    else
       medium.d = d_start;
    end if;
  end if;

  if use_T_start then
     medium.T = T_start;
  else
     medium.h = h_start;
  end if;

  medium.Xi = X_start[1:Medium.nXi];
equation
  // Connect port to medium variables
     medium.p = port.p;
     medium.h = port.h;
     medium.Xi = port.Xi;

  // Total quantities
     m    = V*medium.d;
     mXi = m*medium.Xi;
     U    = m*medium.u;

  // Mass and energy balance

     der(m)    = port.m_flow+Qvap;
     der(mXi) = port.mXi_flow+{Qvap};
     der(U)    = port.H_flow+port_a.Q_flow+Qvap*2500000;

     port_a.T=medium.T;
  annotation (
   Icon(coordinateSystem(preserveAspectRatio=false,extent={{-100,-100},{100,100}}),
                        graphics={
        Text(
          extent={{-144,178},{146,116}},
          textString="%name",
          lineColor={0,0,255}),
        Text(
          extent={{-130,-108},{144,-150}},
          lineColor={0,0,0},
          textString="V=%V"),
        Polygon(
          points={{12,79},{-8,75},{-28,69},{-40,55},{-46,47},{-56,37},{-60,25},{
              -64,11},{-66,-3},{-64,-19},{-64,-31},{-64,-41},{-58,-53},{-52,-61},
              {-36,-65},{-18,-71},{-6,-71},{10,-73},{20,-77},{34,-77},{44,-75},{
              54,-69},{66,-63},{68,-61},{78,-49},{80,-41},{82,-39},{84,-23},{88,
              -9},{90,-1},{90,15},{86,27},{78,37},{66,45},{56,53},{48,69},{38,77},
              {12,79}},
          lineColor={160,160,164},
          fillColor={85,170,255},
          fillPattern=FillPattern.VerticalCylinder),
        Polygon(
          points={{-48,45},{-58,35},{-62,23},{-66,9},{-68,-5},{-66,-21},{-66,-33},
              {-66,-43},{-60,-55},{-54,-63},{-38,-67},{-20,-73},{-8,-73},{8,-75},
              {18,-79},{32,-79},{42,-77},{52,-71},{66,-64},{52,-67},{50,-67},{40,
              -69},{30,-71},{28,-71},{20,-71},{12,-67},{-2,-63},{-12,-63},{-20,-61},
              {-30,-55},{-40,-45},{-46,-33},{-48,-25},{-48,-15},{-50,-3},{-50,5},
              {-50,17},{-48,27},{-46,29},{-42,37},{-38,45},{-34,55},{-30,67},{-48,
              45}},
          lineColor={0,0,0},
          fillColor={0,128,255},
          fillPattern=FillPattern.VerticalCylinder),
        Text(
          extent={{-61,-59},{79,-90}},
          lineColor={0,0,0},
          textString="V = %V"),
        Line(
          points={{-98,0},{-12,0}},
          color={0,0,255},
          smooth=Smooth.None)}),
                         Documentation(info="<html>
<p>This model represents a fixed volume of moist air. It is associated with two connectors: a thermal connector, <b>HeatPort_a</b>, and a fluid connector, <b>FluidPort_a</b>, and an input corresponding to a source of water vapor production in the zone (mass flow rate), <b>Qvap</b>.</p>
<p><br>Thus, the properties of the moist air in the volume are equal to those of the moist air in the fluid port.</p>
<p><br><u>Limits of use:</u></p>
<p><br>This model assumes that the mass flow rate of water vapor injected into the volume of moist air is at the same temperature as that of the moist air in the volume.</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Benedicte Wall-Ribot 04/2014 : model modification for adaptation to the new ThermoHygroAeraulic ports (FluidPort)</p>
<p>Gilles Plessis 10/2015 : Redeclaration of the `MoistAir` package because now the `PartialCondensingGases` package is declared by default in the `FluidPort`.</p>
</html>"),
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-100,-100},{100,
            100}}),
            graphics));
end HumidAirZone;
