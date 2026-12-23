within BuildSysPro.Systems.HVAC.Production.HeatPump.Components;
model heatCurve

  parameter Boolean is_T_water_out_cst= true " When true: the model outputs a fixed water temperature";
  parameter Modelica.Units.SI.Temperature T_water_out_cst = 55 + 273.15 "Specifies the fixed supply water temperature in Kelvin" annotation (Dialog(enable= is_T_water_out_cst));
  parameter Modelica.Units.SI.Temperature T_water_out_max = 55 + 273.15 "Maximum water temperature (used when outdoor air is coldest)" annotation (Dialog(enable= not is_T_water_out_cst));
  parameter Modelica.Units.SI.Temperature T_water_out_min = 35 + 273.15 "Minimum water temperature (used when outdoor air is warmest)" annotation (Dialog(enable= not is_T_water_out_cst));
  parameter Modelica.Units.SI.Temperature Text_min = - 7 + 273.15 "Outdoor temperature below which the water temperature is fixed at its maximum" annotation (Dialog(enable= not is_T_water_out_cst));
  parameter Modelica.Units.SI.Temperature Text_max = 7 + 273.15 "Outdoor temperature above which the water temperature is fixed at its minimum" annotation (Dialog(enable= not is_T_water_out_cst));

  Modelica.Units.SI.Temperature T_water_out_calc "Holds the computed temperature based on the heating curve before applying the constant/variable mode selection";
  Modelica.Blocks.Interfaces.RealOutput T_water_out "Final supply water temperature (in Kelvin), either constant or computed" annotation (Placement(
        transformation(extent={{72,32},{128,88}}),      iconTransformation(
        extent={{-15,-15},{15,15}},
        rotation=0,
        origin={91,43})));
  Modelica.Blocks.Interfaces.RealInput Text "Outdoor air temperature (in Kelvin)" annotation (Placement(
        transformation(extent={{-128,32},{-72,88}}),    iconTransformation(
        extent={{-15,-15},{15,15}},
        rotation=0,
        origin={-85,43})));
equation
  // Linear heating curve calculation
  T_water_out_calc = if Text <= Text_min then T_water_out_max
    else if Text >= Text_max then T_water_out_min
    else T_water_out_min + (T_water_out_max - T_water_out_min) / (Text_min - Text_max) * (Text - Text_max);

  // Choose constant or variable mode
  T_water_out=if is_T_water_out_cst then T_water_out_cst else T_water_out_calc;


  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Line(
          points={{0,40},{0,-80},{0,-78}},
          color={28,108,200},
          arrow={Arrow.Filled,Arrow.None}),
        Line(
          points={{-80,-20},{80,-20}},
          color={28,108,200},
          arrow={Arrow.None,Arrow.Filled}),
        Line(
          points={{-80,-60},{-40,-60},{40,20},{80,20}},
          color={255,0,0},
          thickness=0.5)}),                                      Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>The <b>heatCurve</b> model computes the supply water temperature of a heating system based on the outdoor air temperature. It implements a typical weather‑compensated heating strategy, where the heating water temperature is adjusted according to the outside climate to balance energy efficiency and thermal comfort. </p>
<table cellspacing=\"2\" cellpadding=\"0\" border=\"0\"><tr>
<td valign=\"top\"><p>The model operates in two possible modes:</p><p><br><b>1. Constant Temperature Mode</b> </p><p>When the parameter is_T_water_out_cst is set to <b>true</b>, the model outputs a fixed supply water temperature defined by T_water_out_cst. In this mode, the outdoor temperature does not influence the output. This mode is typically used for testing, simplified control logic, or systems designed to operate at a constant water temperature. </p><p><b>2. Variable Temperature Mode (Heating Curve)</b> </p><p>When is_T_water_out_cst is set to <b>false</b>, the model calculates the supply water temperature using a <b>linear heating curve</b>. This curve is defined by: </p><ul>
<li><b>T_water_out_max</b>: maximum supply temperature, used when the outdoor temperature is very low. </li><li><b>T_water_out_min</b>: minimum supply temperature, used when the outdoor temperature is mild or warm. </li><li><b>Text_min</b>: outdoor temperature below which the heating system delivers maximum water temperature. </li><li><b>Text_max</b>: outdoor temperature above which the minimum water temperature is applied. </li>
</ul><p>Between Text_min and Text_max, the model performs a linear interpolation to adjust the water temperature smoothly according to the outdoor temperature. </p><p>If the outdoor temperature is: </p><ul>
<li><b>colder than Text_min</b> &rarr; the output is <b>T_water_out_max</b> </li><li><b>warmer than Text_max</b> &rarr; the output is <b>T_water_out_min</b> </li><li><b>in between</b> &rarr; the temperature is calculated linearly </li>
</ul><h4>--------------------------------------------------------------</h4><p>Licensed by EDF under a 3-clause BSD-license</p><p>Copyright &copy; EDF 2009 - 2026</p><p>BuildSysPro version 4.0.0</p><p>Author : C. FLINOIS, EDF (2026)</p><p>--------------------------------------------------------------</p></td>
</tr>
</table>
</html>"));
end heatCurve;
