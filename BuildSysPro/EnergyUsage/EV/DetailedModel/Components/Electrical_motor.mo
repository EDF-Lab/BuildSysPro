within BuildSysPro.EnergyUsage.EV.DetailedModel.Components;
model Electrical_motor

  parameter Modelica.Units.SI.AngularVelocity Ws_corner=314.2
    "shaft angular velocity at (maximum power, maximum torque)";
  parameter Modelica.Units.SI.AngularVelocity Ws_nom=500
    "shaft angular velocity at (maximum power, continuous torque)";
  parameter Modelica.Units.SI.AngularVelocity Ws_max=837.8
    "shaft angular velocity at (maximum speed)";
  parameter Real a_EM=1.6;
  parameter Modelica.Units.SI.Torque taux_max=240 "Peak shaft torque";
  parameter Modelica.Units.SI.Efficiency E_em_a=0.94
    "Efficiency at maximum shaft power and continuous torque";
  parameter Modelica.Units.SI.Efficiency E_em_b=0.9
    "Efficiency at maximum shaft power and maximum speed";
  parameter Real mi_nom=0.3581 "modulation index";
  parameter Modelica.Units.SI.Time pas=1;
  parameter Real P=18 "pole number";
  parameter Modelica.Units.SI.Voltage V_batt_min=540;

  output Modelica.Units.SI.Power Ps_max;
  output Modelica.Units.SI.Power P_em_max "maximum electric input power[W]";
  output Modelica.Units.SI.Power P_em "electric input power[W]";
  output Modelica.Units.SI.Voltage V_d "D-axis voltage";
  output Modelica.Units.SI.Voltage V_q "Q-axis voltage";
  output Modelica.Units.SI.Current I_d "D-axis current";
  output Modelica.Units.SI.Current I_q "Q-axis current";
  // output Modelica.SIunits.Torque ts_limit "shaft torque contour";
  output Modelica.Units.SI.Torque tc "coulomb torque";
   output Real B_v "viscous friction";
  output Modelica.Units.SI.Torque ts_cont "nominal electro mechanical torque";
 // output Modelica.SIunits.Torque te_cont "nominal electro mechanical torque";
  output Modelica.Units.SI.Voltage V_p_nom;
  output Modelica.Units.SI.Voltage Vd_nom;
  output Modelica.Units.SI.Voltage V_q_nom;
  output Modelica.Units.SI.Current I_q_cont;
  output Modelica.Units.SI.MagneticFlux landa_pm
    "Permanent magnet flux linkage";
  output Modelica.Units.SI.AngularVelocity We_nom;
  output Modelica.Units.SI.AngularVelocity We;
  output Modelica.Units.SI.Inductance Lq;
  output Modelica.Units.SI.Inductance Ld;
  output Modelica.Units.SI.Resistance Rs;
  Real Js;
  Real te;

  Modelica.Blocks.Interfaces.RealInput Ps annotation (Placement(transformation(
          extent={{-100,54},{-60,94}}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={70,50})));
  Modelica.Blocks.Interfaces.RealInput Ts annotation (Placement(transformation(
          extent={{-100,-22},{-60,18}}),iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={70,-30})));
  Modelica.Blocks.Interfaces.RealInput Ws annotation (Placement(transformation(
          extent={{-100,18},{-60,58}}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={70,10})));
  Modelica.Blocks.Interfaces.RealOutput P_em_ "electric input power[W]" annotation (Placement(
        transformation(extent={{52,36},{72,56}}),   iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-70,-10})));
  Modelica.Blocks.Interfaces.RealOutput P_max "Maximum power [W]" annotation (Placement(
        transformation(extent={{52,54},{72,74}}),   iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-70,30})));
equation

  //Electric machine
  Ps_max = taux_max*Ws_corner;
  P_em_max = Ps_max/E_em_a;
  P_em = 3/2*(V_d*I_d + V_q*I_q);
  I_d = 0;
  Ld = 0.001;
  V_d = Rs*I_d + Ld*((I_d - delay(I_d, 1))/pas) - We*Lq*I_q;
  V_q = Rs*I_q + Lq*((I_q - delay(I_q, 1))/pas) + We*Ld*I_d + We*landa_pm;
  We = (P/2)*Ws;

  te = (3/2)*(P/2)*landa_pm*I_q;
  te = Js*(Ws - delay(Ws, 1)/pas) + B_v*Ws + tc + Ts;
  Js = 0.5*20*(0.05^2);
  //the inertia can be neglected.

  tc = noEvent(if (Ws > 18) then (0.02/Ws)*(Ps_max/E_em_b) else 0);
  B_v = noEvent(if (Ws > 450) then (0.06/Ws^2)*(Ps_max/E_em_b) else 0);

  ts_cont = taux_max/a_EM;
 //te_cont = tc + B_v*Ws_nom + ts_cont;
  V_p_nom = mi_nom*(V_batt_min/2);
 Vd_nom = -V_p_nom*sin(31.5126);
 V_q_nom = V_p_nom*cos(31.5126);

  I_q_cont = (2*P_em_max)/(3*V_q_nom);
 // landa_pm = (4*te_cont)/(3*P*I_q_cont);
 landa_pm =0.020;
  We_nom = Ws_nom*P/2;
  Lq = -Vd_nom/(We_nom*I_q_cont);
  Rs=(V_q_nom - We_nom*landa_pm)/I_q_cont;
  P_em_=P_em;
  P_max=P_em_max;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-76,-66},{76,88}}, fileName=
              "modelica://BuildSysPro/Resources/Images/VE/motor.png"),
          Text(
          extent={{-58,-48},{66,-90}},
          lineColor={28,108,200},
          textString="Electrical motor")}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><i><b>Electric machine</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>The electric machine used is a UQM PowerPhase 75 from UQM Technologies. The machine from UQM Technologies is a brushless permanent magnet synchronous machine with the specifications below:</p>
<p>Shaft angular velocity at maximum power and maximum torque W<sub>s,corner</sub>=314.2 rad/s</p>
<p>Shaft angular velocity at maximum power and continuous torque W<sub>s,nom</sub>=500 rad/s</p>
<p>Shaft angular velocity at maximum speed W<sub>s,max</sub>=837.8 rad/s</p>
<p>Maximum electric input power <sub>,</sub>=80.221</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations </b></u></p>
<p>not validated model </p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author :  Hassan Ait Khald, EDF (2018)<br>
--------------------------------------------------------------</b></p>

</html>"));
end Electrical_motor;
