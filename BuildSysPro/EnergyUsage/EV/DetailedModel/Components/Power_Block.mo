within BuildSysPro.EnergyUsage.EV.DetailedModel.Components;
model Power_Block

  parameter Modelica.Units.SI.Acceleration g=9.81 "gravity acceleration";
  parameter Modelica.Units.SI.Time pas=1;

  Modelica.Blocks.Interfaces.RealInput Mass "Mass of the vehicle [kg]" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={88,76}), iconTransformation(
        extent={{-17,-17},{17,17}},
        rotation=180,
        origin={83,83})));
  Modelica.Blocks.Interfaces.RealInput Drag annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={88,46}), iconTransformation(
        extent={{-16,-16},{16,16}},
        rotation=180,
        origin={84,50})));
  Modelica.Blocks.Interfaces.RealInput Area "Front area [m2]" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={88,20}), iconTransformation(
        extent={{-16,-16},{16,16}},
        rotation=180,
        origin={84,18})));
  Modelica.Blocks.Interfaces.RealInput Radius annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={88,-8}), iconTransformation(
        extent={{-16,-16},{16,16}},
        rotation=180,
        origin={84,-16})));
  Modelica.Blocks.Interfaces.RealInput Velocity "Velocity of the vehicle[m/s]" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={88,-36}), iconTransformation(
        extent={{-16,-16},{16,16}},
        rotation=180,
        origin={84,-50})));
  Modelica.Blocks.Interfaces.RealInput SOM annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={88,-64}), iconTransformation(
        extent={{-16,-16},{16,16}},
        rotation=180,
        origin={84,-84})));
  Modelica.Blocks.Interfaces.RealInput friction annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={22,96}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={8,-90})));
  Modelica.Blocks.Interfaces.RealInput Density "density of dry air[/3]" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={52,96}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={20,90})));
  Modelica.Blocks.Interfaces.RealInput Altitude "Altitude[m]" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={-38,96}),iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={32,-90})));
  Modelica.Blocks.Interfaces.RealInput Angle annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={-74,96}),iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-18,-90})));
  Modelica.Blocks.Interfaces.RealInput Temperature annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={-106,96}),
                         iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-16,90})));
  Modelica.Blocks.Interfaces.RealOutput F "[N]" annotation (Placement(transformation(
          extent={{-20,-20},{20,20}},
        rotation=180,
        origin={-160,36}),               iconTransformation(
        extent={{-14,-14},{14,14}},
        rotation=180,
        origin={-74,74})));
  Modelica.Blocks.Interfaces.RealOutput T_t annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={-160,4}), iconTransformation(
        extent={{-14,-14},{14,14}},
        rotation=180,
        origin={-74,26})));
  Modelica.Blocks.Interfaces.RealOutput W_w annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={-160,-32}), iconTransformation(
        extent={{-14,-14},{14,14}},
        rotation=180,
        origin={-74,-14})));
  Modelica.Blocks.Interfaces.RealOutput P_t annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={-160,-64}), iconTransformation(
        extent={{-15,-15},{15,15}},
        rotation=180,
        origin={-75,-55})));

  Modelica.Units.SI.Acceleration Gamma "acceleration";
  Modelica.Units.SI.CoefficientOfFriction Crr "friction";

  Modelica.Units.SI.Force F_in "force inertiel [N]";
  Modelica.Units.SI.Force F_aero "force aero [N]";
  Modelica.Units.SI.Force F_rou "force roulage [N]";
  Modelica.Units.SI.Force F_t "force traction [N]";
  Modelica.Units.SI.Torque Tt "traction torque";
  Modelica.Units.SI.AngularVelocity Ww "Angular velocity of the wheels";
  Modelica.Units.SI.Power Pt "Traction power";
  Real distance(start=0.0, fixed=true);
equation
  Crr =friction*(1 + (3.6*Velocity/100));
  Gamma = (Velocity - delay(Velocity, 1))/pas;
  der(distance)=Velocity;
  F_in = (Mass*Gamma) + Mass*g*sin(Angle);
  if (Velocity >= 0) then
    F_aero = 0.5*Density*Area*Drag*Velocity*Velocity;
    F_rou = Mass*Crr*g*cos(Angle);
  else
    F_aero = (-Mass*Crr*g*cos(Angle));
    F_rou = -0.5*Density*Area*Drag*Velocity*Velocity;
  end if;
  F_t =noEvent(if
                 (SOM>=1) then
                              F_in + F_aero + F_rou else 0);

  Tt = F_t*Radius;
  Ww = Velocity/Radius;
  Pt = F_t*Velocity;

F_t=F;
T_t=Tt;
W_w=Ww;
P_t=Pt;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><i><b>Power block</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>in this block we calculate inertial power, aerodynamic power and driving power.</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>not validated model </p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author :  Hassan Ait Khald, EDF (2018)<br>
--------------------------------------------------------------</b></p>
</html>"));
end Power_Block;
