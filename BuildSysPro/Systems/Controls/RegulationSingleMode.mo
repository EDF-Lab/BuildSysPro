within BuildSysPro.Systems.Controls;
model RegulationSingleMode

  Modelica.Blocks.Interfaces.RealInput T_int "Temperature to be regulated [K]"
    annotation (Placement(transformation(extent={{-112,38},{-88,62}})));
  Modelica.Blocks.Interfaces.RealInput T_sp "Setpoint temperature [K]"
    annotation (Placement(transformation(
        extent={{-12,-12},{12,12}},
        rotation=-90,
        origin={-70,100})));
  Modelica.Blocks.Interfaces.RealOutput cmd_puiss(start=puiss_min)
    "Power control (in %)"
    annotation (Placement(transformation(extent={{90,30},{110,50}})));
  BuildSysPro.Systems.Controls.PBandHysteresisSingleMode CalcEps(Range=Range)
    annotation (Placement(transformation(extent={{-20,0},{30,50}})));
  Modelica.Blocks.Interfaces.RealOutput Mode
    annotation (Placement(transformation(extent={{90,-60},{110,-40}})));
  BuildSysPro.Systems.Controls.PBand puiss_cible(
    Ymax=100,
    Range=-15/2,
    Ymin=50/120)
    annotation (Placement(transformation(extent={{4,-68},{24,-48}})));
  Modelica.Blocks.Interfaces.RealInput T_ext "Outdoor temperature [K]"
    annotation (Placement(transformation(extent={{-112,-62},{-88,-38}})));
  Modelica.Blocks.Sources.RealExpression Text_median(y=273.15 - 5 + 15/2)
    "Average temperature for the linear control zone"
    annotation (Placement(transformation(extent={{-48,-74},{-16,-54}})));

  parameter Real puiss_min=20 "minimum power (in % of Pmax)";
  Real puiss_max=puiss_cible.Y "maximum corrected power";

  parameter Real Range=0.5
    "Maximum deviation (X-X_ref) before output saturation";
algorithm
        if abs(CalcEps.epsilon) < Modelica.Constants.eps then
          Mode :=0;            //If epsilon = 0, we have T_int too large, so we cut the system
          cmd_puiss :=0;
        else
          cmd_puiss := max(puiss_min,puiss_min + (abs(CalcEps.epsilon)-CalcEps.epsmin)/(CalcEps.epsmax-CalcEps.epsmin)*(puiss_max-puiss_min));
          Mode := sign(CalcEps.epsilon);
        end if;



equation
  connect(T_ext, puiss_cible.X) annotation (Line(
      points={{-100,-50},{-47,-50},{-47,-53.2},{4,-53.2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Text_median.y, puiss_cible.X_ref)    annotation (Line(
      points={{-14.4,-64},{-4,-64},{-4,-62.6},{4,-62.6}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_sp, CalcEps.X_ref) annotation (Line(
      points={{-70,100},{-70,12},{-20,12},{-20,12.5}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_int, CalcEps.X) annotation (Line(
      points={{-100,50},{-62,50},{-62,37.5},{-20,37.5}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}})),           Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={
        Text(
          extent={{2,30},{12,40}},
          lineColor={0,0,0},
          textString="fmax"),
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
<p>Temperature regulation logic with a single setpoint. (Usable for a non-reversible heat pump)</p>
<p><u><b>Assumptions and equations</b></u></p>
<p>The regulation logic was developed from studies carried out by EDF and based on manufacturer documents. </p>
<p>The logic is proportional: </p>
<p><ol>
<li>the difference between the interior temperature and a set value is calculated</li>
<li>a coefficient between 0.3 and 1 is determined, which makes it possible to estimate the rotation frequency of the compressor.</li>
</ol></p>
<p>EDF studies have shown that the regulation has a hysteresis type behavior: when the temperature exceeds a value T_sp+</p>
<p>A “water law” type correction is also provided, to take into account the outside temperature: if T_ext is high, the heat pump will operate with a reduced fmax, because it is useless to provide maximum power when the needs of the home are limited.</p>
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
end RegulationSingleMode;
