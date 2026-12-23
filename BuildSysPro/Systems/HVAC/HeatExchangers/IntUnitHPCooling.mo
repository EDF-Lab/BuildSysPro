within BuildSysPro.Systems.HVAC.HeatExchangers;
model IntUnitHPCooling

  parameter Real effic = 0.7;
 // Modelica.SIunits.VolumeFlowRate Va;
  //parameter Real DebitV=1000 "Volumetric flow rate at the evaporator inlet [m3/h]";

// Connectors
  Modelica.Blocks.Interfaces.RealInput T_ent_evap(start=27)
    "Air temperature at the evaporator inlet [K]"
    annotation (Placement(transformation(extent={{-100,20},{-60,60}}),
        iconTransformation(extent={{-100,20},{-60,60}})));
  Modelica.Blocks.Interfaces.RealOutput T_sort_evap
    "Air temperature at the evaporator outlet [K]"
    annotation (Placement(transformation(extent={{52,2},{86,36}}),
        iconTransformation(extent={{60,-60},{100,-20}})));
  Modelica.Blocks.Interfaces.RealInput Q_sens_evap(start=2000)
    "Evaporator sensible power"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}},
        rotation=90,
        origin={8,-78}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=90,
        origin={40,-80})));
  Modelica.Blocks.Interfaces.RealOutput W_sort_evap
    "Specific humidity at the evaporator outlet [kg water/kg dry air]"
    annotation (Placement(transformation(extent={{52,-58},{86,-24}}),
        iconTransformation(extent={{60,20},{100,60}})));
  Modelica.Blocks.Interfaces.RealInput W_ent_evap(start=0.012)
    "Specific humidity at the evaporator inlet [kg water/kg dry air]"
    annotation (Placement(transformation(extent={{-100,-60},{-60,-20}}),
        iconTransformation(extent={{-100,-60},{-60,-20}})));

protected
  constant Modelica.Units.SI.SpecificEnthalpy Lv=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.h_fg
    "latent heat of vaporization of water";
  constant Real Rvap=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.rv
    "Water vapor constant";
  constant Real Ras=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.ra
    "Dry air constant";
  constant Real deltaG = Ras/Rvap;
  constant Modelica.Units.SI.SpecificHeatCapacity CpAir=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpAir;
  constant Modelica.Units.SI.SpecificHeatCapacity CpVap=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpSte;

  //parameter Modelica.SIunits.VolumeFlowRate VaRat=DebitV/3600
 //   "Volumetric flow rate at the evaporator inlet";
  parameter Modelica.Units.SI.Pressure Patm=101325
    "Atmospheric pressure (Pt)";

  Modelica.Units.SI.Density rho_ent_evap
    "Density of dry air at the evaporator inlet";
  Modelica.Units.SI.MassFlowRate MaRat
    "Mass flow rate at the evaporator inlet";

  Modelica.Units.NonSI.Temperature_degC Tms;
  Real Wms;
  Modelica.Units.SI.Power Qf;
  Modelica.Units.SI.VolumeFlowRate VaRat;

  Modelica.Units.SI.SpecificEnthalpy hms;
  Modelica.Units.SI.SpecificEnthalpy h_ent_evap;
  Modelica.Units.SI.SpecificEnthalpy h_sort_evap;

  Real Pvsat;

public
  Modelica.Blocks.Interfaces.RealInput DebitV(start=2000)
    "Evaporator sensible power"
    annotation (Placement(transformation(extent={{-20,-20},{20,20}},
        rotation=90,
        origin={-40,-80}),
        iconTransformation(extent={{-20,-20},{20,20}},
        rotation=90,
        origin={-40,-80})));
equation

VaRat=DebitV/3600;//"Volumetric flow rate at the evaporator inlet";
// if cooling operating mode allowed
rho_ent_evap= Patm/(Rvap*(deltaG + W_ent_evap)*T_ent_evap);
MaRat= rho_ent_evap*VaRat;

//inlet inside air enthalpy determination (humid air enthalpy per kg of dry air)
h_ent_evap= CpAir*(T_ent_evap-273) + W_ent_evap*(Lv + CpVap*(T_ent_evap-273));

//determination of air exit conditions
T_sort_evap = T_ent_evap - Q_sens_evap/MaRat/(CpAir + W_ent_evap*CpVap);
Tms= (T_ent_evap-273) - ((T_ent_evap-273) - T_sort_evap)/effic;
Pvsat= 10^(7.625*Tms/(241 + Tms) + 2.7877);
Wms= deltaG*Pvsat/(Patm - Pvsat);
hms = CpAir*Tms + Wms*(Lv + CpVap*Tms);
W_sort_evap= W_ent_evap - effic*(W_ent_evap - Wms);

  if (W_sort_evap<W_ent_evap) then
    h_sort_evap= CpAir*T_sort_evap + W_sort_evap*(Lv + CpVap*T_sort_evap);
    Qf = MaRat*(h_ent_evap - h_sort_evap);
  else

    Qf = Q_sens_evap;
    W_sort_evap= W_ent_evap;
  end if;

    annotation (Placement(transformation(extent={{-68,28},{-28,68}}),
        iconTransformation(extent={{-100,40},{-60,80}})),
              Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},
            {100,60}}),
                      graphics={Rectangle(extent={{-50,36},{52,-58}}, lineColor=
             {0,0,255}), Text(
          extent={{-48,-4},{52,-20}},
          lineColor={0,0,255},
          textString="Evaporator")}),
                                 Icon(coordinateSystem(preserveAspectRatio=true,
          extent={{-100,-100},{100,60}}),
                                      graphics={
        Rectangle(
          extent={{-60,60},{60,-60}},
          lineColor={0,0,255},
          pattern=LinePattern.None,
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-42,60},{-36,-60}},
          lineColor={0,0,255},
          pattern=LinePattern.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-2,60},{4,-60}},
          lineColor={0,0,255},
          pattern=LinePattern.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{38,60},{44,-60}},
          lineColor={0,0,255},
          pattern=LinePattern.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid)}),
    Documentation(revisions="<html>
<p>Sila Filfli - 05/2012 : BuildSysPro documentation update</p>
</html>", info="<html>
<p><u><b>Description</b></u></p>
<p>This is the indoor unit of an air/air heat pump in cooling mode. This decomposition can be used to separate the elements composing an air/air direct expansion heat pump.</p>
<p>The indoor unit is mainly composed of the cooling coil (evaporator) and a fan.</p>
<p><u><b>Model</b></u></p>
<p>The cooling capacity is determined from the sensible cooling capacity using the concept of mean surface temperature. The air outlet point is determined in the psychrometric chart as the intersection between the outlet isotherm and the line formed by the inlet conditions and the point on the saturation curve corresponding to the mean surface temperature of the coil. The cooling coil is characterized by its effectiveness. Knowing this effectiveness (or a default value), the mean surface temperature and its humidity are calculated, and then the specific humidity at the coil outlet can be deduced. The cooling capacity is equal to the sum of the latent and sensible capacities.</p>
<p><u><b>Note</b></u> </p>
<p>The effectiveness can be assimilated to (1-BypassFactor), the Bypass Factor is often given by the manufacturer catalogs. In the absence of information, the preprocessor <a href=\"modelica://BuildSysPro.Systems.HVAC.PreProcessors.BypassFactor\">BypassFactor</a> should be used upstream of this module.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.2.</a></p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Sila Filfli 05/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>"));
end IntUnitHPCooling;
