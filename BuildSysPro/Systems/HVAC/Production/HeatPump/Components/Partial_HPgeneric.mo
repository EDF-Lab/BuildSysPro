within BuildSysPro.Systems.HVAC.Production.HeatPump.Components;
model Partial_HPgeneric
  "Quasi steady state simplified polynomial air to water heat pump"

  parameter BuildSysPro.Utilities.Records.GenericAWHeatPump HPrecord
    "HP record containing coefficients for polynomials and nominal calculations";

  // Sizing parameters
  parameter Boolean customHP=false  "allows to correct nominal heat pump characteristics - false: default heat pump sizing";
  parameter Modelica.Units.SI.Temperature T_cold_source_nom=HPrecord.T_cold_source_nom
    "Cold Source Sizing temperature" annotation (Dialog(enable=(customHP)));
  parameter Modelica.Units.SI.Temperature T_hot_source_nom=HPrecord.T_hot_source_nom
    "Hot Source Sizing temperature" annotation (Dialog(enable=(customHP)));

  parameter Real  tc_nom=HPrecord.tc_nom "nominal working load of heat pump (often given at 100 %) " annotation (Dialog(enable=(customHP)));

  parameter Modelica.Units.SI.Power Pq_nom=HPrecord.Pq_nom
    "nominal heating power at sizing temperature couple"
    annotation (Dialog(enable=(customHP)));

  parameter Real[:,:] coef_frost_tbl=HPrecord.coef_frost_tbl
    "table correction givrage   coeff=f(Text)  [°C,-]- for air source heat pumps only";

  parameter Modelica.Units.SI.Frequency cp_speed_max=HPrecord.cp_speed_max
    "maximum heat pump compressor frequency";

  final parameter Modelica.Units.SI.Frequency cp_speed_nom=cp_speed_max*tc_nom
    "nominal compressor speed";

  // polynomials
    // Heating
  Modelica.Units.SI.Power Pe_tot_heating_speeds[size(HPrecord.W_elec_coefs_heating,
    1)] "electric power polynomials in heating mode";
  Modelica.Units.SI.Power Pq_cond_heating_speeds[size(HPrecord.Q_cond_coefs_heating,
    1)] "condenser power polynomials in heating mode";
  Modelica.Units.SI.Power Pq_cond_heating "condenser power in heating mode";
  Modelica.Units.SI.Power Pe_tot_heating "total electric power in heating mode";
  Modelica.Units.SI.Power Pq_cond_heating_max
    "max condenser power in heating mode";

   // Cooling
 Modelica.Units.SI.Power Pq_cond_cooling_sens_speeds[size(HPrecord.Q_cond_coefs_cooling_sens,
    1)] "sensible condenser power polynomials in cooling mode";
  Modelica.Units.SI.Power Pq_cond_cooling_tot_speeds[size(HPrecord.Q_cond_coefs_cooling_tot,
    1)] "total condenser power polynomials in cooling mode";
  Modelica.Units.SI.Power Pe_tot_cooling_speeds[size(HPrecord.W_elec_coefs_cooling,
    1)] "total electric power polynomials in cooling mode";

  Modelica.Units.SI.Power Pq_cond_cooling_tot
    "total heat of condensation (sensible+latent) - only relevant for AAHP";
  Modelica.Units.SI.Power Pq_cond_cooling_sens "sensible heat of condensation";
  Modelica.Units.SI.Power Pq_cond_cooling_sens_max
    " max sensible heat of condensation";
  Modelica.Units.SI.Power Pe_tot_cooling "total electric power in heating mode";

  // degradation coefficient due to frosting for condenser power  - interpolated between air temp points - for air source heat pumps only
  Modelica.Blocks.Tables.CombiTable1Dv coef_frost(tableOnFile=false, table=
        coef_frost_tbl);

  // variables for fitting polynomials
  Modelica.Units.SI.Frequency cp_speed(start=50) "compressor speed [rps]";

 // Reference Model map specifications - extrapolation base
  Modelica.Units.SI.Power Pq_cond_heating_nom_speeds[size(HPrecord.W_elec_coefs_heating,
    1)]
    "reference heating power for extrapolation based on mapped TIL model at nominal temperature couple set";

  Modelica.Units.SI.Power Pq_cond_heating_nom
    "reference heating power for extrapolation based on mapped TIL model at nominal temperature couple set";

  // Calculation of compressor work to evaluate Pq_evap
  Real condPinch=2 "in heating mode: Tcond-T_hot source";
  Real evapPinch=7 "in heating mode: T_coldsource-Tevap";

  // Efficiency map (etagb/etais) of a 13cc compressor at 50Hz to calculate compressor work
  final constant Real[1,10] comp_work_coefs_ratio=[5.771998e-01, 1.737809e-02, -2.445803e-03, 3.277063e-02,
  -9.034735e-04, -2.609413e-04, 1.387817e-06, 6.519658e-06, 6.345325e-07, 2.633097e-05];

  Real comp_eff_ratio "compressor efficiency ratio";
  constant Real auxiliaryPowerRatio=0.05 "ratio of auxiliary power to total power";
  Modelica.Units.SI.Power comp_work "compressor work transferred to the fluid";
  Modelica.Units.SI.Power Pq_cond_sens_max;

  Modelica.Units.NonSI.Temperature_degC T_evap(start=0)
    "Evaporation temperature in °C";
  Modelica.Units.NonSI.Temperature_degC T_cond(start=30)
    "Condensation temperature in °C";

public
  Modelica.Blocks.Interfaces.RealInput T_out "Outdoor temperature[K]"
    annotation (Placement(transformation(extent={{-140,-40},{-100,0}})));
  Modelica.Blocks.Interfaces.BooleanInput OnOff annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={40,120})));
  Modelica.Blocks.Interfaces.RealOutput Pe_tot  "heat pump electric power"
    annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
  Modelica.Blocks.Interfaces.RealOutput COP_tot "Total coefficient of performance"
    annotation (Placement(transformation(extent={{100,-40},{120,-20}})));
  Modelica.Blocks.Interfaces.RealInput part_load_ratio "Part load ratio" annotation (Placement(transformation(extent={{-140,-80},{-100,-40}})));
  Modelica.Blocks.Interfaces.RealOutput Pq_IndoorUnit_sens
    annotation (Placement(transformation(extent={{80,72},{96,88}}), iconTransformation(extent={{80,72},{96,88}})));
  Modelica.Blocks.Interfaces.RealInput T_in "Indoor temperature[K]"
    annotation (Placement(transformation(extent={{-140,40},{-100,80}})));
  Modelica.Blocks.Interfaces.BooleanInput cooling annotation (
      Placement(transformation(extent={{-20,-20},{20,20}}, rotation=-90, origin={0,120})));
  Modelica.Blocks.Interfaces.RealOutput Pq_OutdoorUnit  "heating power outdoor unit [W]"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Interfaces.BooleanInput Hyst " hysteresis" annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-40,120})));
  Modelica.Blocks.Interfaces.RealInput h_rel_indoor
    "indoor relative humitiy [%] for cooling mode and latent heat of condensation"
    annotation (Placement(transformation(extent={{-140,0},{-100,40}})));
  Modelica.Blocks.Interfaces.RealOutput Pq_IndoorUnit_lat_cooling "latent indoor thermal power to house (negative when cooling)[W]"
    annotation (Placement(transformation(extent={{80,32},{96,48}})));
  Modelica.Blocks.Interfaces.RealOutput Pq_IndoorUnit_tot=Pq_IndoorUnit_lat_cooling+Pq_IndoorUnit_sens "total indoor thermal power [W]"
    annotation (Placement(transformation(extent={{100,50},{120,70}}), iconTransformation(extent={{100,50},{120,70}})));
equation

  // HP pump controlled between 0-100 %
  cp_speed =part_load_ratio*cp_speed_max;

  // frosting coefficient  interpolation for AW
  coef_frost.u[1]=T_out;

  COP_tot=if OnOff then (abs(Pq_IndoorUnit_sens) + abs(Pq_IndoorUnit_lat_cooling))/noEvent(max(Pe_tot, 1e-4)) else 0;

  // Correction factor to calculate compressor work and evaluate Pq_evap
  T_cond=if not cooling or Hyst then (T_in - 273.15) + condPinch else (T_out - 273.15)
     + condPinch;                                                                                        // In °C!!
  T_evap=if not cooling or Hyst then (T_out - 273.15) - evapPinch else (T_in - 273.15)
     - evapPinch;                                                                                        //In °C!!

  comp_eff_ratio=comp_work_coefs_ratio[1,1]+comp_work_coefs_ratio[1,2]*(T_evap)+comp_work_coefs_ratio[1,3]*(T_evap)^2+comp_work_coefs_ratio[1,4]*(T_cond)+comp_work_coefs_ratio[1,5]*T_cond^2+comp_work_coefs_ratio[1,6]*T_evap*T_cond+comp_work_coefs_ratio[1,7]*T_evap^3+comp_work_coefs_ratio[1,8]*T_cond^3+comp_work_coefs_ratio[1,9]*T_evap*(T_cond^2)+comp_work_coefs_ratio[1,10]*T_evap^2*T_cond;
  comp_work=Pe_tot*comp_eff_ratio*(1-auxiliaryPowerRatio);

  Pq_OutdoorUnit = if Pq_IndoorUnit_sens < 0 then noEvent(abs(Pq_IndoorUnit_sens) - Pq_IndoorUnit_lat_cooling) + Pe_tot else -(noEvent(abs(
  Pq_IndoorUnit_sens)) - Pe_tot);

  // heating polynomials @ different compressor speeds
  for i in 1:size(HPrecord.W_elec_coefs_heating,1) loop
    Pe_tot_heating_speeds[i] =
      BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.tenCoefsPolyFunction(
      HPrecord.W_elec_coefs_heating[i, 2:12],
      T_out,
      T_in,
      h_rel_indoor);
    Pq_cond_heating_speeds[i] =
      BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.tenCoefsPolyFunction(
      HPrecord.Q_cond_coefs_heating[i, 2:12],
      T_out,
      T_in,
      h_rel_indoor);
    Pq_cond_heating_nom_speeds[i] =
      BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.tenCoefsPolyFunction(
      HPrecord.Q_cond_coefs_heating[i, 2:12],
      T_cold_source_nom,
      T_hot_source_nom,
      h_rel_indoor);
  end for;

    // cooling polynomials @ different compressor speeds
    for i in 1:size(HPrecord.W_elec_coefs_cooling,1) loop

    Pe_tot_cooling_speeds[i] =
      BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.tenCoefsPolyFunction(
      HPrecord.W_elec_coefs_cooling[i, 2:12],
      T_out,
      T_in,
      h_rel_indoor);
    Pq_cond_cooling_tot_speeds[i] =
      BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.tenCoefsPolyFunction(
      HPrecord.Q_cond_coefs_cooling_tot[i, 2:12],
      T_out,
      T_in,
      h_rel_indoor);
    Pq_cond_cooling_sens_speeds[i] =
      BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.tenCoefsPolyFunction(
      HPrecord.Q_cond_coefs_cooling_sens[i, 2:12],
      T_out,
      T_in,
      h_rel_indoor);

    end for;

    Pe_tot_heating=noEvent(max(Modelica.Math.Vectors.interpolate(cat(1,{0},HPrecord.W_elec_coefs_heating[:,1]),cat(1,{0},Pe_tot_heating_speeds),cp_speed),0));
    Pq_cond_heating=noEvent(max(Modelica.Math.Vectors.interpolate(cat(1,{0},HPrecord.Q_cond_coefs_heating[:,1]),cat(1,{0},Pq_cond_heating_speeds),cp_speed),0));
    Pq_cond_heating_nom=noEvent(max(Modelica.Math.Vectors.interpolate(cat(1,{0},HPrecord.Q_cond_coefs_heating[:,1]),cat(1,{0},Pq_cond_heating_nom_speeds),cp_speed_nom),200));
    Pq_cond_heating_max=noEvent(max(Modelica.Math.Vectors.interpolate(cat(1,{0},HPrecord.Q_cond_coefs_heating[:,1]),cat(1,{0},Pq_cond_heating_speeds),cp_speed_max),200));

    Pe_tot_cooling=noEvent(max(Modelica.Math.Vectors.interpolate(cat(1,{0},HPrecord.W_elec_coefs_cooling[:,1]),cat(1,{0},Pe_tot_cooling_speeds),cp_speed),0));
    Pq_cond_cooling_tot=noEvent(max(Modelica.Math.Vectors.interpolate(cat(1,{0},HPrecord.Q_cond_coefs_cooling_tot[:,1]),cat(1,{0},Pq_cond_cooling_tot_speeds),cp_speed),0));
    Pq_cond_cooling_sens=noEvent(max(Modelica.Math.Vectors.interpolate(cat(1,{0},HPrecord.Q_cond_coefs_cooling_sens[:,1]),cat(1,{0},Pq_cond_cooling_sens_speeds),cp_speed),0));
    Pq_cond_cooling_sens_max=noEvent(max(Modelica.Math.Vectors.interpolate(cat(1,{0},HPrecord.Q_cond_coefs_cooling_sens[:,1]),cat(1,{0},Pq_cond_cooling_sens_speeds),cp_speed_max),0));

    // custom HP extrapolated from reference else actual HP
    // custom HP extrapolated from reference else actual HP
    if OnOff then
      if customHP then
        Pe_tot=if cooling and not Hyst then Pq_nom/Pq_cond_heating_nom*Pe_tot_cooling else Pq_nom/Pq_cond_heating_nom*Pe_tot_heating;
        Pq_IndoorUnit_sens = if cooling and not Hyst then -Pq_nom/Pq_cond_heating_nom*Pq_cond_cooling_sens else Pq_nom/
          Pq_cond_heating_nom*(1 - coef_frost.y[1])*Pq_cond_heating;
        Pq_IndoorUnit_lat_cooling = if cooling and not Hyst then -Pq_nom/Pq_cond_heating_nom*(Pq_cond_cooling_tot -
          Pq_cond_cooling_sens) else 0;
        Pq_cond_sens_max=if cooling and not Hyst then -Pq_nom/Pq_cond_heating_nom*Pq_cond_cooling_sens_max else Pq_nom/Pq_cond_heating_nom*Pq_cond_heating_max;
      else
        Pe_tot=if cooling and not Hyst then Pe_tot_cooling else Pe_tot_heating;
        Pq_IndoorUnit_sens = if cooling and not Hyst then -Pq_cond_cooling_sens else Pq_cond_heating*(1 - coef_frost.y[1]);
        Pq_cond_sens_max=if cooling and not Hyst then -Pq_cond_cooling_sens_max else Pq_cond_heating_max;
        Pq_IndoorUnit_lat_cooling = if cooling and not Hyst then -(Pq_cond_cooling_tot - Pq_cond_cooling_sens) else 0;
      end if;
    else
      Pe_tot = 0;
      Pq_IndoorUnit_sens = 0;
      Pq_IndoorUnit_lat_cooling=0;
      Pq_cond_sens_max=0;
    end if;

    annotation (Placement(transformation(extent={{100,50},{120,70}})),
              Diagram(coordinateSystem(                           extent={{-100,
            -100},{100,100}}), graphics={
        Text(
          extent={{-80,20},{80,-40}},
          lineColor={0,0,255},
          textString="PolyPAC HP
")}), Icon(coordinateSystem(                           extent={{-100,-100},{100,
            100}}),
           graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,255},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineThickness=0.5),
        Ellipse(
          extent={{-66,64},{74,-70}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{6,-10},{74,10}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-6,-2},{14,64}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,-68},{12,-2}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-66,-12},{2,8}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{78,68},{94,54}},
          textColor={28,108,200},
          textString="+")}),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Model with only a few available parameters for simplification of use: </p>
<ul>
<li>Pqnom at design points (from technical manual)</li>
<li>design points (from technical manual)</li>
</ul>
<p><b>/!\\ Warning</b> Pqnom is compared to a reference value Pq_nom_ref, which can be modified to simulate another heat pump capacity, depending on the available data. 
The user has to check first the house heat needs at the set temperature couple to set the heat pump capacity parameter</p>
<p>The model uses two polynoms (one for condensing power and the other for electric power) to calculate the heat pump COP based on external source temperatures</p>
<p>The main assumptions of the model are:</p>
<ul>
<li>fixed condenser pinch </li>
<li>fixed evaporator pinch </li>
<li>model is extrapolated at isoCOP (no COP can be entered by user because often source of too much uncertainty and has a high impact on model)</li>
<li>auxiiary consumption is supposed proportionnal to the nominal power</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model by the authors</b></p>
<p><u><i>Model sources</i></u></p>
<ul>
<li>advanced TIL library models (see TLK-gmbh) of the heat pump which was simulated in static conditions to obtain the two HP characteristics. </li>
<li>experimental data</li>
</ul>

<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Authors : F. Courtot, A. Tejeda, K. Attonaty, B. Kouessi, A. Plotton, K. R. Deutz, EDF (2020)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<p>2022-12 H. BLervaque (hbe@modeliconseil.com) : </p>
<ul>
<li>Delete IconTransformation (for Diagram / Icon consistency) and replace the components aligned each others</li>
<li>Improve Graphics connections </li>
<li>Rename the outputs Pq_cond/evap by Pq_Indoor/OutdoorUnit</li>
<li>Add Pq_indoorUnit_tot</li>
<li>Correct Pq_OutdoorUnit = if Pq_IndoorUnit_sens &lt; 0 then noEvent(abs(Pq_IndoorUnit_sens)) **+** comp_work else -(noEvent(abs(Pq_IndoorUnit_sens)) - comp_work);</li>
</ul>
</html>"));
end Partial_HPgeneric;
