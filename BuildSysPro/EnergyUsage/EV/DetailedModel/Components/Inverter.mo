within BuildSysPro.EnergyUsage.EV.DetailedModel.Components;
model Inverter

  parameter Modelica.Units.SI.Efficiency E_inv_nom=0.98 "inverter efficiency";

  Modelica.Blocks.Interfaces.RealInput P_em_max "maximum electric input power[W]" annotation (Placement(
        transformation(extent={{58,14},{98,54}}),  iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={80,40})));
  Modelica.Blocks.Interfaces.RealInput P_em "electric input power[W]" annotation (Placement(
        transformation(extent={{56,-40},{96,0}}),   iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=180,
        origin={80,-20})));

  Modelica.Units.SI.Power P_inv_loss_max "maximum inverter loss[W]";
  Modelica.Units.SI.Power P_inv_loss "inverter loss[W]";
  Real P_inv "inverter power[W]";

  Modelica.Blocks.Interfaces.RealOutput P_inverter "inverter power[W]" annotation (Placement(
        transformation(extent={{-100,34},{-80,54}}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-70,50})));
  Modelica.Blocks.Interfaces.RealOutput P_inv_lost "inverter loss power[W]" annotation (Placement(
        transformation(extent={{-100,54},{-80,74}}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-70,-50})));
equation

     P_inv_loss_max = ((1 - E_inv_nom)/E_inv_nom)*P_em_max;
     P_inv_loss = ((1 - E_inv_nom)/E_inv_nom)*P_em;
     P_inv = P_inv_loss + P_em;

     P_inverter=P_inv;
     P_inv_lost=P_inv_loss;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-64,-82},{76,76}}, fileName=
              "modelica://BuildSysPro/Resources/Images/VE/inverter.png"),
          Text(
          extent={{-58,-72},{68,-100}},
          lineColor={28,108,200},
          textString="Inverter")}),                              Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><i><b>Inverter model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>The inverter is assumed to have an efficiency of &eta;<sub>inverter</sub>=0.98</p>
<p>The maximum inverter loss is P<sub>inv,loss,max</sub>=((1− &eta;<sub>inverter</sub>)/&eta;<sub>inverter</sub>)*P<sub>em,max</sub></p>
<p>The inverter loss is P<sub>inv,loss</sub>=((1− &eta;<sub>inverter</sub>)/&eta;<sub>inverter</sub>)*P<sub>em</sub> with P<sub>em</sub> is the electric input power to the electric machine</p>
<p>The inverter power is P<sub>inv</sub>=P<sub>inv,loss</sub>+ P<sub>em</sub></p>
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
end Inverter;
