within BuildSysPro.Systems.Controls;
model RegulationDualMode

  Modelica.Blocks.Interfaces.RealInput T_int "Indoor temperature [K]"
    annotation (Placement(transformation(extent={{-112,46},{-88,70}}),
        iconTransformation(extent={{-112,46},{-88,70}})));
  Modelica.Blocks.Interfaces.RealInput T_heat_sp
    "Heating setpoint temperature [K]" annotation (Placement(
        transformation(
        extent={{-12,-12},{12,12}},
        rotation=-90,
        origin={-70,100}), iconTransformation(
        extent={{-12,-12},{12,12}},
        rotation=-90,
        origin={-68,96})));
  Modelica.Blocks.Interfaces.RealOutput cmd_puiss(start=20)
    annotation (Placement(transformation(extent={{94,50},{114,70}}),
        iconTransformation(extent={{94,50},{114,70}})));
  Modelica.Blocks.Interfaces.RealInput T_cool_sp
    "Cooling setpoint temperature [K]" annotation (Placement(
        transformation(
        extent={{-12,-12},{12,12}},
        rotation=-90,
        origin={-16,100}), iconTransformation(
        extent={{-12,-12},{12,12}},
        rotation=-90,
        origin={-16,100})));
  BuildSysPro.Systems.Controls.PBandHysteresisDualMode CalcEps(Range=Range,
      epsmin=puiss_min/100)
    annotation (Placement(transformation(extent={{-6,-28},{50,28}})));
  Modelica.Blocks.Interfaces.RealOutput Mode
    annotation (Placement(transformation(extent={{94,-70},{114,-50}}),
        iconTransformation(extent={{94,-70},{114,-50}})));
  BuildSysPro.Systems.Controls.PBand puiss_cible(
    Ymax=100,
    Ymin=40,
    Range=10) annotation (Placement(transformation(extent={{6,-68},{26,-48}})));
  Modelica.Blocks.Interfaces.RealInput T_ext "Outdoor temperature"
    annotation (Placement(transformation(extent={{-112,-74},{-88,-50}}),
        iconTransformation(extent={{-112,-74},{-88,-50}})));
  Modelica.Blocks.Sources.RealExpression Text_median(y=273.15 + 5)
    "Average temperature for the linear control zone"
    annotation (Placement(transformation(extent={{-42,-78},{-10,-58}})));

 parameter Real puiss_min=20
    "minimum possible power, in % of the maximum nominal power";
  Real puiss_max=puiss_cible.Y "maximum compressor power";

  parameter Real Range=1;
algorithm
        if abs(CalcEps.epsilon) < Modelica.Constants.eps then
          Mode :=0;            //If epsilon = 0, we have T_int too large, so we cut the system
          cmd_puiss :=60;
        else
          cmd_puiss := puiss_min + (abs(CalcEps.epsilon)-CalcEps.epsmin)/(CalcEps.epsmax-CalcEps.epsmin)*(puiss_max-puiss_min);
          Mode := sign(CalcEps.epsilon);
        end if;



equation
  connect(T_int, CalcEps.T_int) annotation (Line(
      points={{-100,58},{-58,58},{-58,0},{-32,0},{-6.56,3.55271e-015}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_cool_sp, CalcEps.T_cool_sp) annotation (Line(
      points={{-16,100},{-16,22.4},{-6.56,22.4}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_heat_sp, CalcEps.T_heat_sp) annotation (Line(
      points={{-70,100},{-70,-22.4},{-6.56,-22.4}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_ext, puiss_cible.X) annotation (Line(
      points={{-100,-62},{-47,-62},{-47,-53.2},{6,-53.2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Text_median.y, puiss_cible.X_ref)    annotation (Line(
      points={{-8.4,-68},{-4,-68},{-4,-62.6},{6,-62.6}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}), graphics), Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-84,-80},{-84,94},{-84,92},{-84,88}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-88,-40},{86,-40},{30,-40},{20,-40}},
          color={0,0,0},
          smooth=Smooth.None),
        Polygon(
          points={{-86,86},{-82,86},{-84,96},{-86,86}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{3,6},{-1,6},{1,-4},{3,6}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid,
          origin={92,-41},
          rotation=90),
        Line(
          points={{-84,38},{84,38}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{-84,-38},{-72,18},{-66,34},{-60,48},{-56,54},{-52,56},{
              -48,56},{-46,54},{-44,50},{-42,46},{-40,42},{-36,36},{-32,32},
              {-26,30},{-22,30},{-20,34},{-18,40},{-14,44},{-8,46},{-4,44},
              {0,40},{4,34},{8,32},{12,34},{14,36},{16,38},{20,40},{26,38},
              {30,38},{36,38},{56,38},{80,38},{38,38}},
          color={0,0,255},
          smooth=Smooth.None),
        Text(
          extent={{-68,16},{72,-38}},
          lineColor={0,0,255},
          textString="Regulation")}),
    Documentation(info="<html>
<p>Temperature regulation logic, with a double setpoint (usable in a reversible heat pump).</p>
<p><u><b>Assumptions and equations</b></u></p>
<p>The regulation logic was developed from studies carried out by EDF and based on manufacturer documents. </p>
<p>The logic is proportional: </p>
<p><ol>
<li>the difference between the interior temperature and a set value is calculated</li>
<li>a coefficient between 0.3 and 1 is determined, which makes it possible to estimate the rotation frequency of the compressor.</li>
</ol></p>
<p>There are actually two setpoint values: one for heating and the other for cooling (reversible heat pump).</p>
<p>EDF studies have shown that the regulation has a hysteresis type behavior: when the temperature exceeds a value T_sp +</p>
<p>A frequency correction is also made, to take into account the outside temperature: if T_ext is high, the heat pump will operate with a reduced fmax, because it is useless to provide maximum power when the needs of the home are limited.</p>
<p><u><b>Instructions for use</b></u></p>
<p>The parameters to be entered are the minimum operating frequency of the compressor and the &quot;dead zone&quot; (proportional regulation band). The latter is generally between +/-0.5&deg;C and +/-1&deg;C.</p>
<p><u><b>Known limitations of the model / Precautions for use</b></u></p>
<p>Some manufacturers have implemented slow start systems, which allow the compressor to be restarted at a moderate speed, even if the needs are high. The current model does not take this into account.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E10-1995-02022-FR_Guide_d_informations_sur_les_systemes_VRV.pdf\">Taldir, J.M. (1995). <i>Guide d'informations sur les systemes VRV</i> (Report No. <a href=\"modelica://BuildSysPro/Resources/Documentation/H-E10-1995-02022-FR_Guide_d_informations_sur_les_systemes_VRV.pdf\">H-E10-1995-02022-FR</a>). Moret-sur-Loing, FR: EDF-Directorate of Studies and Research.</a></p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Frédéric GASTIGER, Sila FILFLI, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end RegulationDualMode;
