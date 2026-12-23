within BuildSysPro.Utilities.Records;
record GenericAAHeatPump
  "Generic structure of a third order 10 coefficients polynomial air to air heat pump model"

  //polynomials
  parameter Modelica.Units.SI.Power Q_cond_coefs_heating[:,12]
    "speed+ 10 coefficients for heat pump condenser power in heating mode";
  parameter Modelica.Units.SI.Power W_elec_coefs_heating[:,12]
    "speed+ 10 coefficients for heat pump total electric power in heating mode";
  parameter Modelica.Units.SI.Power Q_cond_coefs_cooling_tot[:,12]
    "speed+ 10 coefficients for heat pump condenser power in cooling mode + indoor relative humidity coefficient (AAHP)";
  parameter Modelica.Units.SI.Power Q_cond_coefs_cooling_sens[:,12]
    "speed+ 10 coefficients for heat pump condenser power in cooling mode";
  parameter Modelica.Units.SI.Power W_elec_coefs_cooling[:,12]
    "speed+ 10 coefficients for heat pump total electric power in cooling mode";
  parameter Real[7,2] coef_frost_tbl= [-10+273.15,0.13;-7+273.15,0.08;-3+273.15,0.17;0+273.15,0.17;2+273.15,0.12;7+273.15,0;40+273.15,0]
     "table correction givrage  et inertie coeff=f(Text)  [°C,-]";

  // limits of heat pump operation
  parameter Modelica.Units.SI.Frequency cp_speed_max=120
    "maximum heat pump compressor frequency";
  parameter Real tc_min_heating=0.1 "minimum operating load in heating mode";
  parameter Real tc_min_cooling=0.25 "minimum operating load in cooling mode";
  parameter Real tc_max_heating=1 "minimum operating load in heating mode";
  parameter Real tc_max_cooling=1 "minimum operating load in cooling mode";
  parameter Real tc_DHW=0.5 "operating load for DHW";
  parameter Modelica.Units.SI.Temperature T_hotsource_max=60 + 273.15
    "Maximum HP hot source operating Temperature";
  parameter Modelica.Units.SI.Temperature T_coldsource_min=-15 + 273.15
    "Minimum HP cold source operating Temperature";
  parameter Modelica.Units.SI.Power Pq_aux=0
    "auxiliary power of the heat pump";

  // nominal point
  parameter Modelica.Units.SI.Power Pq_nom=4059;
  parameter Real tc_nom=1;
  parameter Modelica.Units.SI.Temperature T_cold_source_nom=-7 + 273.15;
  parameter Modelica.Units.SI.Temperature T_hot_source_nom=55 + 273.15;

  annotation (Documentation(info="<html>
<h4>Data structure for the characterization of multi-layer walls</h4>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This <i>record </i>describes:</p>
<ul>
<li>Q_cond_coefs_heating : speed+ 10 coefficients for heat pump condenser power in heating mode [W]</li>
<li>W_elec_coefs_heating : speed+ 10 coefficients for heat pump total electric power in heating mode [W</li>
<li>Q_cond_coefs_cooling : speed+ 10 coefficients for heat pump condenser power in cooling mode [W]</li>
<li>W_elec_coefs_cooling : speed+ 10 coefficients for heat pump total electric power in cooling mode [W]</li>
<li>coef_frost_tbl : table correction frost and inertia coeff=f(Text) [°C,-]</li>
<li>cp_speed_max : maximum heat pump compressor frequency [Hz]</li>
<li>tc_PAC_min : minimum operating load</li>
<li>T_hotsource_max : Maximum heat pump hot source operating Temperature [K]</li>
<li>T_coldsource_min : Minimum heat pump cold source operating Temperature [K]</li>
<li>Pq_nom : Heat pump nominal power</li>
<li>tc_nom : Nominal charging rate</li>
<li>T_cold_source_nom : heat pump cold source nominal temperature [K]</li>
<li>T_hot_source_nom : heat pump hot source nominal temperature [K]</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kevin DEUTZ, EDF (2021)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<p>2022-12 H. BLervaque (hbe@modeliconseil.com) : Modify Pq_Aux = 0 as default value for all air-air heatpump </p>
</html>"));
end GenericAAHeatPump;
