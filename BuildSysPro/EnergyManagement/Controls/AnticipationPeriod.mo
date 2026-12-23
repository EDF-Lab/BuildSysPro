within BuildSysPro.EnergyManagement.Controls;
model AnticipationPeriod

  Modelica.Blocks.Interfaces.RealInput Tint "Indoor temperature [K]"
    annotation (Placement(transformation(extent={{-46,14},{-34,26}})));
  Modelica.Blocks.Interfaces.RealInput Proch_Cons "Next setpoint [K]"
    annotation (Placement(transformation(extent={{-46,-26},{-34,-14}})));
 Modelica.Blocks.Interfaces.RealInput  T_ext
    annotation (Placement(transformation(extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={0,40})));
  Modelica.Blocks.Interfaces.RealOutput Duree_Anticip
    "Estimated duration of the heating restart, in seconds"
    annotation (Placement(transformation(extent={{38,-6},{50,6}})));
  Modelica.Blocks.Continuous.Integrator Text_int
    annotation (Placement(transformation(extent={{4,22},{10,28}})));
  Modelica.Blocks.Interfaces.RealInput Cons "Setpoint[K]"
    annotation (Placement(transformation(extent={{-46,-6},{-34,6}})));
  Modelica.Blocks.Interfaces.RealOutput K_alpha
    "Restart Coefficient (h/°C)"
    annotation (Placement(transformation(extent={{38,-26},{50,-14}})));

Real Delta_T0(start=0);
Real Tps_Init(start=0);
Real Text_Init(start=0);
Real Alpha;
Real Text_moy;
Boolean Relance(start=false);
Real Tab_Alpha_Moy[9](start=fill(4,9))
    "Alpha_moy table=f(Text) with Text=[-5 -2.5 0 2.5 5 7.5 10 12.5 15]";
Real Tab_Duree_Max[9](start=fill(0,9))
    "Duree_max_relance(h) table=f(Text) with Text=[-5 -2.5 0 2.5 5 7.5 10 12.5 15]";
Integer Tab_Count[9](start=fill(0,9))
    "Memory table for the number of Alpha calculation points";
Integer N
    "Number of the line to modify in the Tab_Alpha and Tab_Count tables";
 parameter Integer Anticipation "Anticipation mode for restart" annotation(choices(choice=0 "None",
choice=1 "Fixed",
choice=2 "Function of T_cons and T_int",
choice=3 "Function of T_cons, T_int and T_ext"));

protected
  parameter Real Tab_Text[9] = {-5,-2.5,0,2.5,5,7.5,10,12.5,15};

algorithm
  when Cons>delay(Cons,1) and Tint<Cons-0.5 and not (Relance) then //Detection of a significant restart (difference T_int-T_cons>0.5°C)
  Delta_T0:= Cons - Tint; //Recording the initial gap to be filled
  Tps_Init:=time; //Recording the restart start time
  Text_Init:=Text_int.y; //Initialization of the average T_ext calculation
  Relance:=true;
end when;

when Tint>Cons and Relance then //End of restart (T_int exceeds T_cons)
  Alpha:=Delta_T0/(time - Tps_Init)*3600; //Calculation of the temperature rise speed (°C/h)
  Text_moy:=(Text_int.y-Text_Init)/(time - Tps_Init); //Calculation of the average T_ext
  if Text_moy>-6.25 and Text_moy<16.25 and Alpha>0 then //If T_ext is in "reasonable" intervals
    N:=integer(floor((Text_moy + 6.25)/2.5) + 1); //We look for the interval number N corresponding to the average T_ext
    Tab_Alpha_Moy[N]:=(Tab_Alpha_Moy[N]*Tab_Count[N] + Alpha)/(Tab_Count[N] + 1); //We calculate the new value of the average speed for the interval N
    Tab_Duree_Max[N]:=max(Tab_Duree_Max[N], Delta_T0/Alpha); //We update the table of maximum temperature rise duration for interval N
    Tab_Count[N]:=Tab_Count[N] + 1; // Update of the number of restarts taken into account in interval N
  end if;
  Relance:=false;
end when;

  K_alpha:=1/Modelica.Math.Vectors.interpolate(
      Tab_Text,
      Tab_Alpha_Moy,
      T_ext,
      N); // K_alpha is calculated at each time step based on the table values and T_ext

  if Anticipation <=1 then
    Duree_Anticip :=Anticipation*max(Tab_Duree_Max)*3600;
  elseif Anticipation==2 then
    Duree_Anticip:=max(0, min(max(Tab_Duree_Max)*3600, (Proch_Cons - Tint)/
      min(Tab_Alpha_Moy)*3600));
  else
    Duree_Anticip :=max(0, min(max(Tab_Duree_Max)*3600, (Proch_Cons - Tint)*
      K_alpha*3600));
  end if;

equation
  connect(T_ext, Text_int.u) annotation (Line(
      points={{0,40},{0,25},{3.4,25}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-40,-40},
            {40,40}}),         graphics), Icon(coordinateSystem(extent={{-40,-40},
            {40,40}})),
    Documentation(info="<html>
<p><i><b>Self-learning estimation of the restart duration (for anticipation)</b></i></p>
<p>This module allows calculating the estimated time for heating restart, based on the gap to be filled (T_int-T_cons) and the outdoor temperature.</p>
<p>The module performs the estimation through self-learning.</p>
<p><u><b>Assumptions and equations</b></u></p>
<p>The duration of the heating restart is directly dependent on the outdoor temperature (mainly for Joule effect systems). To optimize the anticipation of the restart, and thus reduce the customer's bill while maintaining an adequate comfort level, it is therefore interesting to modulate the anticipation duration according to the outdoor temperature.</p>
<p>This module has a self-learning function, described directly in the code. Its principle is as follows:</p>
<ul>
<li>The goal is to define, for different intervals of T_ext, an average temperature rise speed (in °C/h), which will optimize the heating restart.</li>
<li>For this, a self-learning algorithm is used, which updates the table at each restart.</li>
<li>At the end of each restart, the speeds table is updated for a given interval (the one corresponding to the average T_ext calculated during the restart).</li>
</ul>
<p>The speed table looks like this:</p>
<table cellspacing=\"0\" cellpadding=\"2\" border=\"1\" width=\"100&#37;\"><tr>
<td><p>T_ext (°C)</p></td>
<td><p>[-6.25;-3.75]</p></td>
<td><p>[-3.75;-1.25]</p></td>
<td><p>[-1.25;1.25]</p></td>
<td><p>[1.25;3.75]</p></td>
<td><p>[3.75;6.25]</p></td>
<td><p>[6.25;8.75]</p></td>
<td><p>[8.75;11.25]</p></td>
<td><p>[11.25;13.75]</p></td>
<td><p>[13.75;16.25]</p></td>
</tr>
<tr>
<td><p>Average speed</p></td>
<td><p>V1</p></td>
<td><p>V2</p></td>
<td><p>V3</p></td>
<td><p>V4</p></td>
<td><p>V5</p></td>
<td><p>V6</p></td>
<td><p>V7</p></td>
<td><p>V8</p></td>
<td><p>V9</p></td>
</tr>
<tr>
<td><p>Max duration</p></td>
<td><p>D1</p></td>
<td><p>D2</p></td>
<td><p>D3</p></td>
<td><p>D4</p></td>
<td><p>D5</p></td>
<td><p>D6</p></td>
<td><p>D7</p></td>
<td><p>D8</p></td>
<td><p>D9</p></td>
</tr>
</table>
<p><br><br>The table is initialized as follows:</p>
<ul>
<li>Average speed = 4°C/h</li>
<li>Max duration = 0h</li>
</ul>
<p>These initial values do not influence the calculation of the average or the maxima.</p>
<p>4 anticipation methods are possible:</p>
<ul>
<li>No anticipation (duration set to 0)</li>
<li>Fixed anticipation (duration fixed regardless of the gap to be filled and the outdoor temperature)</li>
<li>Anticipation as a function of T_cons and T_int (the restart speed is fixed, and the duration depends only on the T_int-T_cons gap to be filled)</li>
<li>Anticipation as a function of T_cons, T_int and T_ext (the restart speed depends on the outdoor temperature, and the restart duration depends on the three parameters above).</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-07623-FR_Etude_des_gisements_d_efficacite_energetique_active.pdf\">Gastiger, F. (2015). <i>Étude des gisements d'efficacité énergétique active: Potentiel de gains des solutions de gestion d'énergie dans le résidentiel</i>, H-E13-2014-07623-FR, EDF R&D.</a></p>
<p><u><b>User guide</b></u></p>
<p>Only one parameter must be filled in: the choice of the anticipation method (None, Fixed, Function of T_int and T_cons or Function of T_int, T_cons and T_ext)</p>
<p><u><b>Known model limitations / Precautions for use</b></u></p>
<p>None.</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated by simulation - Frédéric Gastiger 11/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2014)<br>
--------------------------------------------------------------</b></p>
</html>"),
    uses(Modelica(version="4.0.0")));
end AnticipationPeriod;