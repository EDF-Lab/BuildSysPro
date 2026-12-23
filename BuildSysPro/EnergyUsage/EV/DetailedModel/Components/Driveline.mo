within BuildSysPro.EnergyUsage.EV.DetailedModel.Components;
model Driveline

   parameter Real G=6.3637 "Gear ratio of differential";
  parameter Modelica.Units.SI.Efficiency E_tr=0.95 "efficiency transmission";

  Modelica.Blocks.Interfaces.RealInput Traction_Force
    annotation (Placement(transformation(extent={{-100,60},{-60,100}}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=180,
        origin={80,80})));
  Modelica.Blocks.Interfaces.RealInput T_t
    annotation (Placement(transformation(extent={{-100,14},{-60,54}}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=180,
        origin={80,34})));
  Modelica.Blocks.Interfaces.RealInput W_w
    annotation (Placement(transformation(extent={{-100,-32},{-60,8}}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=180,
        origin={80,-12})));
  Modelica.Blocks.Interfaces.RealInput P_t
    annotation (Placement(transformation(extent={{-100,-80},{-60,-40}}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=180,
        origin={80,-60})));

  Modelica.Units.SI.Torque Ts " Shaft torque of electric machine";
  Modelica.Units.SI.AngularVelocity Ws
    "Shaft angular velocity of electric machine";
  Modelica.Units.SI.Power Ps "Shaft power of electric machine";

  Modelica.Blocks.Interfaces.RealOutput T_s annotation (Placement(transformation(
          extent={{60,40},{80,60}}), iconTransformation(extent={{-10,-10},{10,
            10}},
        rotation=180,
        origin={-70,50})));
  Modelica.Blocks.Interfaces.RealOutput W_s annotation (Placement(transformation(
          extent={{60,0},{80,20}}),  iconTransformation(extent={{-10,-10},{10,
            10}},
        rotation=180,
        origin={-70,10})));
  Modelica.Blocks.Interfaces.RealOutput P_s annotation (Placement(transformation(
          extent={{60,-40},{80,-20}}), iconTransformation(extent={{-10,-10},{
            10,10}},
        rotation=180,
        origin={-70,-30})));
equation

  Ts = if (P_t >= 0.0) then T_t/(E_tr*G) else E_tr*(T_t/G);
  Ws = G*W_w;
  Ps = Ts*Ws;
  T_s =Ts;
  W_s = Ws;
  P_s = Ps;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-64,-82},{74,84}}, fileName=
              "modelica://BuildSysPro/Resources/Images/VE/driveline-icon-col.png"),
          Text(
          extent={{-74,-60},{64,-94}},
          lineColor={28,108,200},
          textString="Driveline")}),                             Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><i><b>Inverter model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Traction torque:&tau;<sub>t</sub>= f<sub>t</sub>∗r<sub>w</sub></p>
<p>Torque of each driving wheel: &tau;<sub>w</sub>=&tau;<sub>t</sub>/2</p>
<p>Angular velocity of the wheels: w<sub>w</sub>=V/r<sub>w</sub></p>
<p>Traction power: p<sub>t</sub>=f<sub>t</sub>∗V</p>
<p>It is assumed that the power from the shaft of the electric machine to the two driving wheels has a constant efficiency of &eta;<sub>transmmssion</sub>= 0.95.</p>
<p>The shaft torque, angular velocity, and power of the electric machine are therefore Shaft torque of electric machine:</p>
<p>&tau;<sub>s</sub>=(&eta;<sub>transmmssion</sub>∗&eta;<sub>t</sub>)/G If p<sub>t</sub> &lt;0</p>
<p>&tau;<sub>s</sub>=&eta;<sub>t</sub>/(&eta;<sub>transmmssion</sub>*G) If P<sub>t</sub>&ge;0</p>

<p>Shaft angular velocity of electric machine w<sub>s</sub>=G∗w<sub>w</sub></p>
<p>Shaft power of electric machine p<sub>s</sub>=&tau;<sub>s</sub>∗w<sub>s</sub></p>
<p>G [−] Gear ratio of differential</p>
The maximum speed of the electric machine is &eta;<sub>s,max</sub>= 8000 rpm. The required gear ratio of the differential is therefore:</p>
<p>G=(&eta;<sub>s,max</sub>/V<sub>max</sub>)∗(2&pi;∗r<sub>w</sub>/60∗1.1)</p>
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
end Driveline;
