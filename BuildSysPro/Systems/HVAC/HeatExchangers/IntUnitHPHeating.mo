within BuildSysPro.Systems.HVAC.HeatExchangers;
model IntUnitHPHeating

  Modelica.Units.SI.VolumeFlowRate Va;
  Modelica.Blocks.Interfaces.RealInput T_ent_cond(start=300)
    "Condenser inlet specific humidity"
    annotation (Placement(transformation(extent={{-100,30},{-60,70}}),
        iconTransformation(extent={{-100,40},{-60,80}})));
  Modelica.Blocks.Interfaces.RealOutput T_sort_cond
    "Condenser outlet temperature"
    annotation (Placement(transformation(extent={{42,28},{76,62}}),
        iconTransformation(extent={{60,40},{100,80}})));
  Modelica.Blocks.Interfaces.RealInput Q_sens_cond(start=2000)
    "Condenser sensible power"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}},
        rotation=90,
        origin={-2,-52}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=90,
        origin={38,-60})));
  Modelica.Blocks.Interfaces.RealOutput W_sort_cond
    "Condenser outlet specific humidity"
    annotation (Placement(transformation(extent={{42,-12},{76,22}}),
        iconTransformation(extent={{60,-40},{100,0}})));
  Modelica.Blocks.Interfaces.RealInput W_ent_cond(start=0.012)
    "Condenser inlet specific humidity"
    annotation (Placement(transformation(extent={{-100,-38},{-60,2}}),
        iconTransformation(extent={{-100,-38},{-60,2}})));

protected
  constant Modelica.Units.SI.SpecificEnthalpy Lv=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.h_fg
    "Latent heat of vaporization of water";
  constant Real Rvap=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.rv
    "Water vapor constant";
  constant Real Ras=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.ra
    "Dry air constant";
  constant Real deltaG = Ras/Rvap;
  constant Modelica.Units.SI.SpecificHeatCapacity CpAir=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpAir;
  constant Modelica.Units.SI.SpecificHeatCapacity CpVap=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpSte;

  //parameter Modelica.SIunits.VolumeFlowRate VaRat=DebitV/3600
    //"Evaporator inlet volumetric flow";
  parameter Modelica.Units.SI.Pressure Patm=101325
    "Atmospheric pressure (Pt)";

  Modelica.Units.SI.Density rho_ent_cond
    "Condenser inlet dry air density";
  Modelica.Units.SI.MassFlowRate MaRat "Condenser inlet mass flow rate";

  Modelica.Units.SI.Power Qc;

public
  Modelica.Blocks.Interfaces.RealInput Qv_air(start=2000)
    "Condenser inlet volumetric flow [m3/h]"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}},
        rotation=90,
        origin={-42,-52}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=90,
        origin={-38,-60})));
equation
Qv_air = Va;
rho_ent_cond = Patm/(Rvap*(deltaG + W_ent_cond)*T_ent_cond);
MaRat = max(rho_ent_cond*Va,0.000001);

//determination of air exit conditions

if abs(MaRat) > 0.0001 then
T_sort_cond = T_ent_cond + Q_sens_cond/MaRat/(CpAir + W_ent_cond*CpVap);
else
T_sort_cond = T_ent_cond;
end if;

W_sort_cond= W_ent_cond;

Qc = Q_sens_cond;

    annotation (Placement(transformation(extent={{-68,28},{-28,68}}),
        iconTransformation(extent={{-100,40},{-60,80}})),
              Diagram(graphics={Rectangle(extent={{-60,62},{42,-32}}, lineColor=
             {0,0,255}), Text(
          extent={{-58,22},{42,6}},
          lineColor={0,0,255},
          textString="Condenser")}),
                                 Icon(graphics={
        Rectangle(
          extent={{-60,80},{60,-40}},
          lineColor={0,0,255},
          pattern=LinePattern.None,
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-42,80},{-36,-40}},
          lineColor={0,0,255},
          pattern=LinePattern.None,
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-2,80},{4,-40}},
          lineColor={0,0,255},
          pattern=LinePattern.None,
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{38,80},{44,-40}},
          lineColor={0,0,255},
          pattern=LinePattern.None,
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid)}),
    Documentation(info="<html>
<p><u><b>Description</b></u></p>
<p>This is the indoor unit of an air-to-air heat pump in heating mode. This decomposition can be used to separate the components of a direct expansion air-to-air heat pump.</p>
<p>The indoor unit is mainly composed of the hot battery (condenser) and a fan.</p>
<p><u><b>Model</b></u></p>
<p>The essential difference between operation in hot and cold mode is the absence of water condensation on the indoor unit. The latent power is therefore zero. The evolution of the air in the hot battery takes place at constant specific humidity. </p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D.</a></p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Sila Filfli 05/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>",
  revisions="<html>
<p>Sila Filfli - 05/2012 : </p>
<p><ul>
<li>Update of BuildSysPro documentation</li>
<li>Deletion of the 'effic' parameter (dedicated only for the calculation of latent power following condensation in case of cooling, i.e., in the indoor unit in cold mode).</li>
</ul></p>
</html>"));
end IntUnitHPHeating;
