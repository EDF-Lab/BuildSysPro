within BuildSysPro.Systems.HVAC.Production.HeatPump.Components;
model splitter
  parameter Integer nbRoom=1 "Number of room with internal unit";
  parameter Real internalPowerRate[nbRoom] = fill(1/nbRoom,nbRoom) "Rate of the installed power in each room. Sum must be equal to 1.";

  Modelica.Blocks.Interfaces.RealInput PLR_room[nbRoom] "Part load ratio of each room"
    annotation (Placement(transformation(extent={{-100,60},{-60,100}})));
  Modelica.Blocks.Interfaces.RealInput Qint "Thermal power produced by the heat pump"
    annotation (Placement(transformation(extent={{-100,-60},{-60,-20}})));
  Modelica.Blocks.Interfaces.RealOutput Qint_room[nbRoom] "Thermal power for each room"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=0,
      origin={80,0})));
  Real coef[nbRoom];
equation
  // Build the vector internalPowerRate * PLR_room
  for i in 1:nbRoom loop
    coef[i] =  internalPowerRate[i] * PLR_room[i];
  end for;
  // Split according to both the equipment sizing and the instantaneous demand of each room
  for i in 1:nbRoom loop
    Qint_room[i] = if Modelica.Math.isEqual(sum(coef),0) then 0 else Qint*internalPowerRate[i]*PLR_room[i]/sum(coef);
  end for;


  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>The <b>splitter</b> model distributes a total thermal power input among several rooms according to two factors: </p>
<ul>
<li>The <b>installed power share</b> assigned to each room </li>
<li>The <b>part‑load ratio (PLR)</b> requested by each room </li>
</ul>
<p>The model ensures that the thermal power is allocated proportionally to both the equipment sizing and the instantaneous demand of each room. </p>
<p></span><b><span style=\"font-size: 9.6pt;\">1. Priority Calculation</b> </p>
<p>For each room, a priority coefficient is computed: </p>
<p><code>coef[i] = internalPowerRate[i] * PLR_room[i]</code> </p>
<p>This coefficient reflects the contribution of both the installed capacity and the current demand. </p>
<p></span><b><span style=\"font-size: 9.6pt;\">2. Normalization</b> </p>
<p>The model computes the sum of all coefficients: </p>
<p><code>sumCoef = sum(coef)</code> </p>
<p>If <code>sumCoef</code> equals zero (i.e., no room requests power), all outputs are set to zero. </p>
<p></span><b><span style=\"font-size: 9.6pt;\">3. Thermal Power Distribution</b> </p>
<p>Otherwise, each room receives a share of <code>Qint</code> proportional to its coefficient: </p>
<p><code>Qint_room[i] = Qint * coef[i] / sumCoef</code> </p>
<p>This guarantees a fair and demand‑driven distribution of the available thermal power. </p>
<p><b><span style=\"font-family: Arial;\">Exemple :</span></b></p>
<p><span style=\"font-family: Arial;\">Hypoth&egrave;ses :</span></p>
<table cellspacing=\"2\" cellpadding=\"0\" border=\"0\"><tr>
<td valign=\"top\"><ul>
<li>2 rooms,</li><li>Power rate in each room 50&percnt; 50&percnt;,</li><li>Part Load Ratio in each room 100&percnt; 50&percnt;</li><li>Qint = 4 kW.</li>
</ul></td>
</tr>
<tr>
<td><p>Alors :</p><ul>
<li><span style=\"font-family: Segoe UI;\">coef = {0.5*1, 0.5*0.5} = {0.5, 0.25} </span></li><li><span style=\"font-family: Segoe UI;\">sum(coef) = 0.75 </span></li><li><span style=\"font-family: Segoe UI;\">Qint_room[1] = 4 * (0.5/0.75) = 2.67 kW </span></li><li><span style=\"font-family: Segoe UI;\">Qint_room[2] = 4 * (0.25/0.75) = 1.33 kW</span></li>
</ul></td>
</tr>
</table>
</html>"));
end splitter;
