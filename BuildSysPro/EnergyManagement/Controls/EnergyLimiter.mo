within BuildSysPro.EnergyManagement.Controls;
model EnergyLimiter

  Modelica.Blocks.Interfaces.RealInput Commande_In[n]
    "Value of the command before limitation"
    annotation (Placement(transformation(extent={{-46,-6},{-34,6}})));
  Modelica.Blocks.Interfaces.RealOutput Commande_Out[n]
    "Command after limitation"
    annotation (Placement(transformation(extent={{38,-6},{50,6}})));
  Modelica.Blocks.Interfaces.RealInput T_ext "Outdoor temperature (°C)"
    annotation (Placement(transformation(extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={8,40})));
  Modelica.Blocks.Interfaces.RealInput T_int[n] "Indoor temperature"
    annotation (Placement(transformation(extent={{-6,-6},{6,6}},
        rotation=90,
        origin={0,-40})));
  Modelica.Blocks.Interfaces.RealInput Cons_eff[n]
    "Effective setpoint (anticipation included)"
    annotation (Placement(transformation(extent={{6,-6},{-6,6}},
        rotation=90,
        origin={-16,40})));
  parameter Integer n = 1 "Number of heated zones";
  parameter Real Point1[2] = {-2,1}
    "First reference point for the limitation law [T_ext,Cmd_max]";
  parameter Real Point2[2] = {20,0.1}
    "Second reference point for the limitation law [T_ext,Cmd_max]";

protected
  Real Cmd_max
    "Maximum command value authorized by the energy limiter";
  Boolean Actif[n]
    "Activation state of the limiter: true if activated (clamped command), false otherwise";
  Real pre_Cons[n] "Setpoint value at the previous instant";

algorithm
  for i in 1:n loop
  if Cons_eff[i] > pre_Cons[i] then //Setpoint increase
    Actif[i] :=false;            //Deactivation of the limiter
  end if;
  if Actif[i] == false and T_int[i]>Cons_eff[i]-0.01 then  //The restart is finished
    Actif[i] :=true;                                 //Activation of the limiter
  end if;
  pre_Cons[i]:=Cons_eff[i]; //Re-updating the previous setpoint
  end for;

equation
  Cmd_max = min(1,max(0.1,Point2[2] + (Point1[2]-Point2[2])*(Point2[1]-T_ext)/(Point2[1]-Point1[1])));

  for i in 1:n loop
  if Actif[i] then
     Commande_Out[i] = min(Commande_In[i],Cmd_max);
  else
     Commande_Out[i] = Commande_In[i];
  end if;
  end for;

  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-40,-40},
            {40,40}}),         graphics), Icon(coordinateSystem(extent={{-40,-40},
            {40,40}})),
    Documentation(info="<html>
<p><i><b>Energy limiter for n thermal zones</b></i></p>
<p>This module allows limiting the maximum power that can be consumed by a device, depending on the outdoor temperature.</p>
<p>The main application is the electric convector.</p>
<p><u><b>Assumptions and equations</b></u></p>
<ul>
<li>Energy limitation allows clamping the power drawn by an electrical equipment.</li>
<li>This limitation is performed based on the outdoor temperature, and therefore applies in priority to electric convectors.</li>
<li>The underlying assumption is that the thermal power requirement is directly proportional to the outdoor temperature, in steady state.</li>
<li>The model integrates an \"unclamping\" function during heating restarts. This allows providing nominal power during restart phases, to allow rapid temperature rises.</li>
</ul>
<p>The limitation law is a doubly-thresholded linear law: </p>
<ul>
<li>for a very low outdoor temperature, the power is not limited (100&#37; of the nominal power)</li>
<li>for a mild outdoor temperature, the maximum power is limited to a minimum threshold (for example 10&#37;)</li>
<li>for intermediate temperatures, the maximum power follows a decreasing affine law.</li>
</ul>
<p>The model allows using a limiter on n distinct thermal zones.</p>
<p>This is a power limitation. In other words, the <i>Commande_Out</i> values correspond to the minimum of the two values <i>Commande_In </i>and <i>Commande_max.</i></p>
<p><u><b>Bibliography</b></u></p>
<p>None.</p>
<p><u><b>User guide</b></u></p>
<ul>
<li>The default settings are as follows: 100&#37; of Pnom at -2°C and below; 10&#37; of Pnom at 20°C and above.</li>
</ul>
<p><u><b>Known model limitations / Precautions for use</b></u></p>
<p>None.</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated by simulation - Frédéric Gastiger 11/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2014)<br>
--------------------------------------------------------------</b></p>
</html>"));
end EnergyLimiter;
