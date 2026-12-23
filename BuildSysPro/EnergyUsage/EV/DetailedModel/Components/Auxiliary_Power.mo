within BuildSysPro.EnergyUsage.EV.DetailedModel.Components;
model Auxiliary_Power

  parameter Modelica.Units.SI.Power P_radio=50;
  parameter Modelica.Units.SI.Power P_HVAC=450;
  parameter Modelica.Units.SI.Power P_Lights=300;

  Modelica.Blocks.Interfaces.RealOutput P_Aux "Auxiliraies power [W]" annotation (Placement(transformation(extent={{40,0},{
            60,20}}), iconTransformation(extent={{40,0},{60,20}})));
equation

P_Aux=P_radio + P_HVAC + P_Lights;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><i><b>Auxiliary Power</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>The main purpose of the battery is to provide power for the wheels. However, a modern car have also other loads which the battery should supply. These loads are either due to safety, and comfort, e.g., light, radio, heating, air conditioning, etc. </p>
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
end Auxiliary_Power;
