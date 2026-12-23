within BuildSysPro.Utilities.Analysis;
model DiscomfortLevelsBus

protected
  Modelica.Blocks.Interfaces.RealInput T_int[n]
    annotation (Placement(transformation(extent={{-46,14},{-34,26}})));
  Modelica.Blocks.Interfaces.RealInput T_cons[n]
    annotation (Placement(transformation(extent={{-46,-26},{-34,-14}})));
public
  Real Inconf_Zones[Size_Map,n];
  Real Inconf_Tot[Size_Map];
  Real Min_DT;

 parameter Real Map_Inconfort[:]={-3,-2,-1.5,-1,-0.5,-0.1}
    "Threshold values for discomfort mapping";
 parameter Integer n "Number of thermal zones studied";
protected
  parameter Integer Size_Map=size(Map_Inconfort,1);
  Real Inconf[Size_Map,n+1];

public
  Interfaces.ControlBus controlBus
    annotation (Placement(transformation(extent={{30,-10},{50,10}}),
        iconTransformation(extent={{-10,-50},{10,-30}})));
  Modelica.Blocks.Sources.RealExpression Inconfort[Size_Map,n + 1](y=Inconf)
    annotation (Placement(transformation(extent={{-16,2},{-6,10}})));
equation
    Min_DT = min(T_int-T_cons);

    for i in 1:Size_Map loop //For each discomfort threshold
      for j in 1:n loop  //For each thermal zone
        if T_int[j]-T_cons[j]<Map_Inconfort[i] then
          Inconf_Zones[i,j]= 1;
        else
          Inconf_Zones[i,j]=0;
        end if;
        der(Inconf[i,j])=Inconf_Zones[i,j]/3600;
      end for;

      if Min_DT<Map_Inconfort[i] then
        Inconf_Tot[i]= 1;
      else
        Inconf_Tot[i]=0;
      end if;
      der(Inconf[i,n+1])=Inconf_Tot[i]/3600;
    end for;
  connect(Inconfort.y, controlBus.Inconfort) annotation (Line(points={{-5.5,6},
          {-2,6},{-2,0},{40,0}}, color={0,0,127}), Text(
      string="%second",
      index=1,
      extent={{6,3},{6,3}}));
  connect(T_int, controlBus.Tint) annotation (Line(points={{-40,20},{-28,20},{
          -28,0},{40,0}}, color={0,0,127}), Text(
      string="%second",
      index=1,
      extent={{6,3},{6,3}}));
  connect(T_cons, controlBus.Consigne) annotation (Line(points={{-40,-20},{-34,
          -20},{-28,-20},{-28,0},{40,0}}, color={0,0,127}), Text(
      string="%second",
      index=1,
      extent={{6,3},{6,3}}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-40,-40},
            {40,40}})),                   Icon(coordinateSystem(extent={{-40,-40},
            {40,40}}, preserveAspectRatio=false), graphics={Rectangle(
          extent={{-40,40},{40,-40}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{-28,10},{26,-10}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="Inconfort")}),
    Documentation(info="<html>
<p><i><b>Discomfort calculation module for n thermal zones, with connection via bus</b></i></p>
<p>This module calculates thermal discomfort durations, for several discomfort levels and several zones</p>
<p><u><b>Assumptions and equations</b></u></p>
<ul>
<li>A discomfort level is defined by the difference between the indoor temperature and the setpoint temperature <u>programmed</u> by the customer</li>
<li>For example, a discomfort level of -2 corresponds to a difference T_int - T_cons = -2°C</li>
<li>The default discomfort levels are: {-3,-2,-1.5,-1,-0.5,-0.1}.</li>
<li>For differences T_int - T_cons greater than -0.1°C (less negative), it is considered that there is no discomfort felt by the customer.</li>
</ul>
<p>This representation mode provides discomfort indicators in hours, easily understandable, while discriminating the different discomfort levels.</p>
<p><u><b>Bibliography</b></u></p>
<p>None.</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>The indoor temperature (T_int) and the setpoint (T_cons) must be given in the same unit (Celsius or Kelvin)</li>
<li>The parameters to be filled in are the number of studied thermal zones (<b>mandatory</b>) and the different discomfort levels (optional, default values above)</li>
<li>It is essential to connect as many T_int and T_cons as the number n of thermal zones</li>
</ul>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p><b>Warning!</b> The discomfort calculation is performed only for negative T_int - T_cons differences (<b>feeling of cold</b>). The concept of summer discomfort (feeling of heat) is not taken into account here.</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Frédéric Gastiger 11/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2014)<br>
--------------------------------------------------------------</b></p>
</html>"));
end DiscomfortLevelsBus;
