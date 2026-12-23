within BuildSysPro.Systems.HVAC.HeatExchangers;
model HotWaterBattery
  "Water->air exchanger for modeling a water terminal battery operating in heating mode"
 // Restrictions: interchange with 1 or 2 rows;

  import      Modelica.Units.SI;
  import Utilities = BuildSysPro.Systems.HVAC.PreProcessors;

  Modelica.Blocks.Interfaces.RealInput WaterIn[2]
    "Vector containing 1-fluid temperature (K), 2-flow (kg/s)"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={-40,-80}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-40,-78})));
  Modelica.Blocks.Interfaces.RealOutput WaterOut[2]
    "Vector containing 1-fluid temperature (K), 2-flow (kg/s)"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={40,-80}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={40,-78})));
  Modelica.Blocks.Interfaces.RealInput Tae
    annotation (Placement(transformation(extent={{-106,-30},{-66,10}}),
        iconTransformation(extent={{-86,-10},{-66,10}})));
  Modelica.Blocks.Interfaces.RealOutput Tas
    annotation (Placement(transformation(extent={{80,-20},{120,20}}),
        iconTransformation(extent={{70,-10},{90,10}})));
  Modelica.Blocks.Interfaces.RealInput Va
    "Nominal air volume flow [m3/s]"                                         annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=0,
        origin={-80,30}),
                        iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-70,30})));

  parameter SI.Power Q_flow_nom=1900 "Rated heating capacity" annotation(Dialog(group="Nominal conditions"));
  parameter SI.Temperature Tae_nom=0+273.15
    "Rated air inlet temperature"                        annotation(Dialog(group="Nominal conditions"));
  parameter SI.Temperature Tee_nom=90+273.15
    "Rated inlet water temperature"                        annotation(Dialog(group="Nominal conditions"));
  parameter SI.VolumeFlowRate Va_nom = 150/3600
    "Nominal air volume flow "                                             annotation(Dialog(group="Nominal conditions"));
  parameter SI.MassFlowRate Me_nom = 84/3600 "Nominal water mass flow" annotation(Dialog(group="Nominal conditions"));

  parameter SI.HeatCapacity CpAir=1005 "Heat capacity of air" annotation(Dialog(group="Thermodynamic data"));
  parameter SI.Density rhoAir=1.2 "Air density" annotation(Dialog(group="Thermodynamic data"));
  parameter SI.HeatCapacity CpEau=4185 "Heat capacity of water" annotation(Dialog(group="Thermodynamic data"));

  SI.Power Qechangee "Heat power exchanged";

protected
  Modelica.Units.SI.ThermalConductance UAext_nom;
  Modelica.Units.SI.ThermalConductance UAint_nom;
  Modelica.Units.SI.ThermalConductance UAext;
  Modelica.Units.SI.ThermalConductance UAint;
  Modelica.Units.SI.ThermalConductance UA;
  Real Ca;
  Real Ce;
  Real ConfigHX;
  SI.Temperature Tas_p=Tas;

equation
  (UAint_nom,UAext_nom) = BuildSysPro.Systems.HVAC.PreProcessors.PREPHC(
    Me_nom,
    Tee_nom,
    rhoAir*Va_nom,
    Tae_nom,
    0.007,
    Q_flow_nom);

//Calculate air-side heat transfer coefficient as a function of air face velocity
//for an exchange without any condensation.(Volumic air flow assuming front face area
//constant and water-side heat transfert coefficient as a function of water velocity
//in tubes (water mass flow assuming internal diameter and water density are constant)
  UAext =  UAext_nom*(Va/Va_nom)^0.67;
  UAint =UAint_nom*(WaterIn[2]/Me_nom)^0.80;

  1/UA = 1/UAext + 1/UAint;

// Calculate air-side and water-side capacity rates
  Ca = Va*rhoAir*CpAir;
  Ce =WaterIn[2]*CpEau;

  if (Ca < Ce) then
    ConfigHX = 6;
  else
    ConfigHX = 5;
  end if;

// Determines the air and water outlet conditions using HEATEX function
// for a crossflow configuration for a dry coil

  //[Tes,Tas] = HEATEX (Cliq,Tee,Cair,Tae,UA,ConfigHX);
  (WaterOut[1],Tas) = BuildSysPro.Systems.HVAC.HeatExchangers.HeatExNUT(
    C1=Ce,
    X1e=WaterIn[1],
    C2=Ca,
    X2e=Tae,
    UA=UA,
    ConfigHX=ConfigHX);

  Qechangee =  Ca*(Tas-Tae);

// Conservation of water flow
  WaterOut[2] = WaterIn[2];

  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-80,-80},
            {80,80}}),       graphics={Text(
          extent={{-100,20},{-80,10}},
          lineColor={0,0,255},
          textString="Air"), Text(
          extent={{-10,-70},{10,-80}},
          lineColor={0,0,255},
          textString="Water")}),          Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-80,-80},{80,80}}),   graphics={
        Rectangle(
          extent={{-60,60},{60,-60}},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Line(
          points={{-80,0},{-16,0}},
          smooth=Smooth.None,
          color={0,0,255}),
        Line(
          points={{-40,-68},{-40,20},{-30,40},{-16,-40},{0,56},{14,-40},{32,40},
              {40,20},{40,-68}},
          color={255,0,0},
          smooth=Smooth.Bezier),
        Line(
          points={{16,0},{80,0}},
          color={255,128,0},
          smooth=Smooth.None),
        Text(
          extent={{0,80},{0,60}},
          lineColor={0,0,255},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          textString="%name%")}),
              Documentation(info="<html>
<p><b><a name=\"_Toc292700577\">D</a>application area</b><u> </u></p>
<p>This involves modeling a hot battery from a given operating point. (transcription of the HCSIMOL function in bulk)</p>
<p><b><a name=\"_Toc292700578\">D</a>general description</b><u> </u></p>
<p>This module calculates the leaving water and air temperatures as well as the specific humidity and heating capacity of the air-water heat exchanger. The air and water conditions can be determined using the relationship between the efficiency of the exchanger and its number of transfer units. The exchanger is likened to a crossed exchanger with fluid mixed on the air side and non-mixed fluid on the water side. The overall heat exchange coefficient is determined from a battery operating point. A fixed distribution key built on known values ​​makes it possible to distribute it into a part corresponding to the exchange coefficients on the water side and the air side. </p>
<p>The battery model allows the calculation of battery performance under given conditions. </p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.3.</a></p>
<p><u><b>Validations carried out</b></u></p>
<p>Validated model - Hubert Blervaque - Sila Filfli 09/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Hubert BLERVAQUE, Sila FILFLI, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>",
  revisions="<html>
<p>Benoît Charrier 05/2015: Removal of T &amp; m_flow.</p>
</html>"));
end HotWaterBattery;
