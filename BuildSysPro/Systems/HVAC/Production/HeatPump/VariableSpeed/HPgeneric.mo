within BuildSysPro.Systems.HVAC.Production.HeatPump.VariableSpeed;
model HPgeneric "Generic model for a heat pump system"
  parameter Boolean manualOnOff=false
    "Switch to fully manual external controlled mode"
    annotation (Dialog(tab="Control"));

protected
  Components.HPControlSimple controller(
    waterLoop=waterLoop,
    T_water_outCooling=T_water_outCooling,
    T_coldsource_mini=T_coldsource_min,
    T_hotsource_maxi=T_hotsource_maxi,
    tc_min_heating=HPrecord.tc_min_heating,
    tc_max_heating=HPrecord.tc_max_heating,
    tc_min_cooling=HPrecord.tc_min_cooling,
    tc_max_cooling=HPrecord.tc_max_cooling,
    Ti_PI=50,
    y_initial_PI=0.5,
    T_set_tank=T_set_tank,
    tc_DHW=HPrecord.tc_DHW,
    hotWaterAuthorizedPeriods=hotWaterAuthorizedPeriods,
    fixedHotWaterSchedule=fixedHotWaterSchedule,
    hotWaterPeriodStart_userDefined=hotWaterPeriodStart_userDefined,
    hotWaterPeriodDuration_userDefined=hotWaterPeriodDuration_userDefined,
    waterSetPointFromExterior=waterSetPointFromExterior,
    airSetPointFromExterior=airSetPointFromExterior,
    tempHysteresisAir=tempHysteresisAir,
    hotWaterEnabled=hotWaterEnabled and not heatPumpType == "Air-Air",
    fixedSchedule=fixedSchedule,
    fileNameHeating=fileNameHeating,
    fileNameHotWater=fileNameHotWater,
    lowPeriod_start_userDefined=lowPeriod_start_userDefined,
    lowPeriod_duration_userDefined=lowPeriod_duration_userDefined,
    T_set_amb_high_userDefined=T_set_amb_high_userDefined,
    T_set_amb_low_userDefined=T_set_amb_low_userDefined,
    tempHysteresis=waterTempHysteresis,
    lowPeriod_start_userDefinedCooling=lowPeriod_start_userDefinedCooling,
    lowPeriod_duration_userDefinedCooling=lowPeriod_duration_userDefinedCooling,
    T_set_amb_high_userDefinedCooling=T_set_amb_high_userDefinedCooling,
    T_set_amb_low_userDefinedCooling=T_set_amb_low_userDefinedCooling,
    tempHysteresisAirCooling=tempHysteresisAirCooling,
    manualOnOff=manualOnOff,
    K_PI=2e-2,
    radiatorTempmin7degC=radiatorTempmin7degC,
    temperatureNoHeating=temperatureNoHeating,
    T_set_water_const=T_set_water_const,
    heatCurve=heatCurve)
    annotation (Placement(transformation(extent={{-58,60},{-20,100}})));
  Modelica.Blocks.Sources.BooleanExpression OnOff_HP4(y=controller.Hyst)
    annotation (Placement(transformation(extent={{-56,22},{-26,38}})));
  Modelica.Blocks.Sources.BooleanExpression OnOff_HP5(y=heatPumpType == "Air-Air")
    annotation (Placement(transformation(extent={{-104,-18},{-80,2}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder1(
    initType=Modelica.Blocks.Types.Init.InitialState, y_start=100, T=20)
    annotation (Placement(transformation(extent={{140,96},{148,104}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder2(
    initType=Modelica.Blocks.Types.Init.InitialState, y_start=100, T=20)
    annotation (Placement(transformation(extent={{140,56},{148,64}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder3(
    initType=Modelica.Blocks.Types.Init.InitialState, y_start=100, T=20)
    annotation (Placement(transformation(extent={{140,16},{149,24}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder4(
    initType=Modelica.Blocks.Types.Init.InitialState, y_start=100, T=20)
    annotation (Placement(transformation(extent={{140,-64},{148,-56}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder5(
    initType=Modelica.Blocks.Types.Init.InitialState,
    y_start=0,                                                     T=20)
    annotation (Placement(transformation(extent={{140,-104},{148,-96}})));
  Modelica.Blocks.Sources.RealExpression realExpression
    annotation (Placement(transformation(extent={{60,70},{80,90}})));
  Modelica.Blocks.Logical.Switch switch1
    annotation (Placement(transformation(extent={{4,4},{-4,-4}}, rotation=180, origin={-44,-8})));
  Modelica.Blocks.Logical.Switch switch4
    annotation (Placement(transformation(extent={{100,10},{120,30}})));
  Modelica.Blocks.Logical.Switch switch2
    annotation (Placement(transformation(extent={{100,50},{120,70}})));
  Modelica.Blocks.Logical.Switch switch3
    annotation (Placement(transformation(extent={{100,90},{120,110}})));
  Modelica.Blocks.Math.Add add
    annotation (Placement(transformation(extent={{36,48},{46,58}})));
  Modelica.Blocks.Math.Product product
    annotation (Placement(transformation(extent={{82,-102},{92,-92}})));
  Modelica.Blocks.Sources.BooleanExpression ifNotManualOff(y=true) if not manualOnOff
    "The value has no consideration in Control if the parameter ManuelOnOf f= false"
    annotation (Placement(transformation(extent={{-40,130},{-20,150}})));
  Modelica.Blocks.Sources.RealExpression ifNotWaterSetPointFromExterior(y=-1000) if not waterSetPointFromExterior
    "No consideration of the value" annotation (Placement(transformation(extent={{-160,-164},{-140,-144}})));
  Modelica.Blocks.Sources.RealExpression ifNotAirSetPointFromExterior(y=-1000) if not (airSetPointFromExterior)
                                                       "No consideration of the value"
    annotation (Placement(transformation(extent={{-160,-104},{-140,-84}})));
  Modelica.Blocks.Sources.RealExpression ifNotHeatCurve(y=-1000)
    if not (heatCurve) "No consideration of the value"
    annotation (Placement(transformation(extent={{-160,-44},{-140,-24}})));
  Modelica.Blocks.Sources.RealExpression ifhotWaterEnabled(y=-1000) if not (hotWaterEnabled)
    "No consideration of the value" annotation (Placement(transformation(extent={{-160,60},{-140,80}})));

  Modelica.Blocks.Sources.RealExpression ifFixedHumidity(y=Humidity) if FixedHumidity
                                                                                    "No consideration of the value"
    annotation (Placement(transformation(extent={{-160,-4},{-140,16}})));
public
  parameter String heatPumpType="Air-Water" "Heat Pump Type" annotation (choices(
        choice="Air-Air", choice="Air-Water",  choice="Water-Water"));

  parameter BuildSysPro.Utilities.Records.GenericAAHeatPump AAHPChoice=
      BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_midPerfAAHP()
         annotation (Dialog(enable=(heatPumpType == "Air-Air")),
      choicesAllMatching=true);
  parameter BuildSysPro.Utilities.Records.GenericAWHeatPump AWHPChoice=
      BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_lowPerfAWHP()
         annotation (Dialog(enable=(heatPumpType == "Air-Water")),
      choicesAllMatching=true);
  parameter BuildSysPro.Utilities.Records.GenericWWHeatPump WWHPChoice=
      BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R32_highPerfWWHP()
         annotation (Dialog(enable=(heatPumpType == "Water-Water")),
      choicesAllMatching=true);
  BuildSysPro.Utilities.Records.GenericAWHeatPump HPrecord=if heatPumpType == "Air-Air"
       then AAHPChoice elseif heatPumpType == "Air-Water" then AWHPChoice else
      WWHPChoice;

  parameter Boolean customHP=false "allows to correct nominal heat pump characteristics - false: default heat pump sizing";
  parameter Modelica.Units.SI.Power Pq_nom=HPrecord.Pq_nom
    "nominal heating power at sizing temperature couple"               annotation (Dialog(enable=(customHP)));
  parameter Modelica.Units.SI.Temperature T_cold_source_nom=HPrecord.T_cold_source_nom
    "Cold Source Sizing temperature"                                   annotation (Dialog(enable=(customHP)));
  parameter Modelica.Units.SI.Temperature T_hot_source_nom=HPrecord.T_hot_source_nom
    "Hot Source Sizing temperature"                                    annotation (Dialog(enable=(customHP)));
  parameter Real tc_nom=HPrecord.tc_nom
   "nominal working load of heat pump (often given at 100 %)"          annotation (Dialog(enable=(customHP)));
  parameter Modelica.Units.SI.Temperature T_coldsource_min=HPrecord.T_coldsource_min
    "minimum coldsource operating temperature  - for elec. back up"    annotation (Dialog(enable=(customHP)));
  parameter Modelica.Units.SI.Temperature T_hotsource_maxi=HPrecord.T_hotsource_max
    "maximum hot source operating temperature  - for elec. back up"    annotation (Dialog(enable=(customHP)));
  parameter Modelica.Units.SI.Power auxiliaryPower= if heatPumpType == "Air-Air" then 0 else HPrecord.Pq_aux
    "auxiliary heating power" annotation (Dialog(enable=(heatPumpType == "Air-Water") or heatPumpType == "Water-Water"));
  parameter Boolean waterSetPointFromExterior=false
    "Control OnOff only or also heat curve  received by other controller"
    annotation (Dialog(tab="Control", group="Control mode - Only for AW or WW",enable=not (heatPumpType=="Air-Air")));
  parameter Boolean waterLoop=false
    "true if water loop present, then water temps measured should be given else directly interior temperature"
    annotation (Dialog(tab="Control",group="Control mode - Only for AW or WW",enable=not (heatPumpType=="Air-Air")));
  parameter Boolean heatCurve=false
    "true if heat pump should be controlled base on heat curve, false if fixed temperature control"
    annotation (Dialog(tab="Control", group="Control mode - Only for AW or WW",enable=not (heatPumpType=="Air-Air") and not waterSetPointFromExterior));
  parameter Modelica.Units.SI.Temperature T_set_water_const=75 + 273.15
    "Constant water temperature" annotation (Dialog(
      tab="Control",
      group="Control mode - Only for AW or WW",
      enable=(not heatCurve and not (heatPumpType == "Air-Air") and not
          waterSetPointFromExterior)));
  parameter Modelica.Units.SI.Temperature radiatorTempmin7degC=273.15 + 40
    "Water temperature at -7°C - ind:65 °C if high temp radiators,55°C mid and 45 low temp"
    annotation (Dialog(
      tab="Control",
      group="Control mode - Only for AW or WW",
      enable=(heatCurve and not (heatPumpType == "Air-Air") and not
          waterSetPointFromExterior)));
  parameter Modelica.Units.SI.Temperature temperatureNoHeating=20 + 273.15
    "external air temperature where building needs no more heating" annotation (
     Dialog(
      tab="Control",
      group="Control mode - Only for AW or WW",
      enable=(heatCurve and not (heatPumpType == "Air-Air") and not
          waterSetPointFromExterior)));

  parameter Modelica.Units.SI.Temperature T_water_outCooling=15 + 273.15
    "constant cooling temperature, set according to radiator " annotation (
      Dialog(
      tab="Control",
      group="Control mode - Only for AW or WW",
      enable=(not (heatPumpType == "Air-Air") and not waterSetPointFromExterior)));

  parameter Boolean hotWaterEnabled=false
    "true if heat pump also control tank hot water temperature"
    annotation (Dialog(tab="Control", group="Water tank",enable=(not (heatPumpType=="Air-Air"))));
  parameter Modelica.Units.SI.Temperature T_set_tank=55 + 273.15
    "Water storage set point" annotation (Dialog(
      tab="Control",
      group="Water tank",
      enable=(hotWaterEnabled and not (heatPumpType == "Air-Air"))));
  parameter Modelica.Units.SI.TemperatureDifference waterTempHysteresis=10
    "Water storage set point hysteresis" annotation (Dialog(
      tab="Control",
      group="Water tank",
      enable=(hotWaterEnabled and not (heatPumpType == "Air-Air"))));

  parameter Boolean hotWaterAuthorizedPeriods=true
    "Hot water authorization periods"
    annotation (Dialog(tab="Control", group="Water tank", enable=(hotWaterEnabled and not (heatPumpType=="Air-Air"))));
  parameter Boolean fixedHotWaterSchedule=true "fixed or variable schedule"
    annotation (Dialog(tab="Control", group="Water tank",enable=(hotWaterAuthorizedPeriods and hotWaterEnabled and not (heatPumpType=="Air-Air"))));
  parameter String fileNameHotWater="NoName" "File where matrix is stored"
    annotation (Dialog(tab="Control", group="Water tank",enable=not fixedHotWaterSchedule and ambiantSetpointEnabled and hotWaterEnabled and not (heatPumpType=="Air-Air"),      loadSelector(filter="Text files (*.txt);;MATLAB MAT-files (*.mat)",
          caption="Open file in which table is present")));
  parameter Modelica.Units.SI.Time hotWaterPeriodStart_userDefined=22*3600
    "start of the hot water period" annotation (Dialog(
      tab="Control",
      group="Water tank",
      enable=fixedHotWaterSchedule and hotWaterAuthorizedPeriods and
          hotWaterEnabled and not (heatPumpType == "Air-Air")));
  parameter Modelica.Units.SI.Time hotWaterPeriodDuration_userDefined=8*3600
    " hot water period duration " annotation (Dialog(
      tab="Control",
      group="Water tank",
      enable=fixedHotWaterSchedule and hotWaterAuthorizedPeriods and
          hotWaterEnabled));

  // group="Air Temperature Control"
  parameter Boolean FixedHumidity=true  "True if indoor air humidity is fixed and configure hereafter. If false, it is provided by an input"
    annotation (Dialog(tab="Control", group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)"));
  parameter Real Humidity=50  "Relative humidity in %"
    annotation (Dialog(tab="Control", group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)", enable=FixedHumidity));

  parameter Boolean airSetPointFromExterior=false
    "set point received by other scenario"
    annotation (Dialog(tab="Control", group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",enable=not manualOnOff));
  parameter Boolean fixedSchedule=true "fixed or variable schedule"
    annotation (Dialog(tab="Control", group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",enable=not airSetPointFromExterior and not manualOnOff));
  parameter String fileNameHeating="NoName" "File where matrix is stored"
    annotation (Dialog(tab="Control", group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",enable=not fixedSchedule and not airSetPointFromExterior and not manualOnOff,      loadSelector(filter="Text files (*.txt);;MATLAB MAT-files (*.mat)",
          caption="Open file in which table is present")));

  parameter Modelica.Units.SI.Time lowPeriod_start_userDefined=22*3600
    "absence period start time" annotation (Dialog(
      tab="Control",
      group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",
      enable=fixedSchedule and not airSetPointFromExterior and not manualOnOff));
  parameter Modelica.Units.SI.Time lowPeriod_duration_userDefined=8*3600
    " absence period duration " annotation (Dialog(
      tab="Control",
      group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",
      enable=fixedSchedule and not airSetPointFromExterior and not manualOnOff));
  parameter Modelica.Units.SI.Temperature T_set_amb_high_userDefined=20 +
      273.15 "air temp set point" annotation (Dialog(
      tab="Control",
      group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",
      enable=fixedSchedule and not airSetPointFromExterior and not manualOnOff));
  parameter Modelica.Units.SI.Temperature T_set_amb_low_userDefined=16 + 273.15
    "air temp in absence period" annotation (Dialog(
      tab="Control",
      group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",
      enable=fixedSchedule and not airSetPointFromExterior and not manualOnOff));
  parameter Modelica.Units.SI.TemperatureDifference tempHysteresisAir=2
    "air temp set point hysteresis" annotation (Dialog(
      tab="Control",
      group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",
      enable=not manualOnOff));

  // Cooling

  parameter Modelica.Units.SI.Time lowPeriod_start_userDefinedCooling=22*3600
    "absence period start time" annotation (Dialog(
      tab="Control",
      group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",
      enable=fixedSchedule and not airSetPointFromExterior and not manualOnOff));
  parameter Modelica.Units.SI.Time lowPeriod_duration_userDefinedCooling=8*3600
    " absence period duration " annotation (Dialog(
      tab="Control",
      group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",
      enable=fixedSchedule and not airSetPointFromExterior and not manualOnOff));
  parameter Modelica.Units.SI.Temperature T_set_amb_high_userDefinedCooling=24
       + 273.15 "air temp set point" annotation (Dialog(
      tab="Control",
      group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",
      enable=fixedSchedule and not airSetPointFromExterior and not manualOnOff));
  parameter Modelica.Units.SI.Temperature T_set_amb_low_userDefinedCooling=28
       + 273.15 "air temp in absence period" annotation (Dialog(
      tab="Control",
      group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",
      enable=fixedSchedule and not airSetPointFromExterior and not manualOnOff));
  parameter Modelica.Units.SI.TemperatureDifference tempHysteresisAirCooling=2
    "air temp set point hysteresis" annotation (Dialog(
      tab="Control",
      group="Air Temperature Control (for all configurations: Air-Air, Air-Water or Water-Water)",
      enable=fixedSchedule and not airSetPointFromExterior and not manualOnOff));

  Modelica.Blocks.Interfaces.RealInput T_DHW_storage(unit="K", displayUnit="degC") if hotWaterEnabled
    "Domestic hot water temperature [K]" annotation (Placement(transformation(
          extent={{-200,60},{-160,100}})));
  Modelica.Blocks.Interfaces.RealInput T_ExtSource(unit="K", displayUnit="degC")
    "Temperature seen by the outdoor unit (Text if air/air or air/water HP and Tsonde if water/water HP) [K]"
    annotation (Placement(transformation(extent={{-200,140},{-160,180}})));
  Modelica.Blocks.Interfaces.BooleanInput OnOffExternal if manualOnOff
    annotation (Placement(
        transformation(extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={0,160})));
  Modelica.Blocks.Interfaces.RealInput T_Needs(unit="K", displayUnit="degC")
    "Temperature of the air or water to be heated or cooled [K]"   annotation (Placement(transformation(extent={{-200,100},{-160,140}})));
  Modelica.Blocks.Interfaces.RealInput T_int_m(unit="K", displayUnit="degC")
    "measured indoor temperature [K]" annotation (Placement(transformation(
          extent={{-200,20},{-160,60}})));
  Modelica.Blocks.Interfaces.RealInput T_ext(unit="K", displayUnit="degC") if heatCurve
    "external air temperature measured for heat curve [K]" annotation (
      Placement(transformation(extent={{-200,-60},{-160,-20}})));
  Modelica.Blocks.Interfaces.RealInput T_water_out_sp_external if waterSetPointFromExterior
    "water temperature set from external source" annotation (Placement(
        transformation(extent={{-200,-180},{-160,-140}})));
  Modelica.Blocks.Interfaces.RealInput T_int_sp_external_heating(unit="K", displayUnit="degC") if airSetPointFromExterior
    "interior heating set point temperature if from exterior[K]" annotation (
      Placement(transformation(extent={{-200,-100},{-160,-60}})));
  Modelica.Blocks.Interfaces.RealInput T_int_sp_external_cooling(unit="K", displayUnit="degC") if airSetPointFromExterior
    "interior cooling set point temperature if from exterior[K]" annotation (
      Placement(transformation(extent={{-200,-140},{-160,-100}})));
  Modelica.Blocks.Interfaces.RealInput h_rel_indoor if not FixedHumidity
    "indoor relative humitiy [%] for cooling mode and latent heat of condensation"
    annotation (Placement(transformation(extent={{-200,-20},{-160,20}})));

  Components.Partial_HPgeneric
    HeatPump(
    HPrecord=HPrecord,
    customHP=customHP,
    T_cold_source_nom=T_cold_source_nom,
    T_hot_source_nom=T_hot_source_nom,
    tc_nom=tc_nom,
    Pq_nom=Pq_nom) annotation (Placement(transformation(extent={{-20,-40},{20,0}})),
      __Dymola_choicesAllMatching=true);

  Modelica.Blocks.Interfaces.RealOutput Qth_cond_tot_tank(unit="W")
    "total thermal power to the tank (HP+auxiliary)" annotation (Placement(
        transformation(extent={{-10,-10},{10,10}}, origin={170,100})));
  Modelica.Blocks.Interfaces.RealOutput Qth_cond_tot_house_sens(unit="W")
    "total sensible thermal power to house (positive when heating, negative when cooling; HP+auxiliary) [W]"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}}, origin={170,60})));
  Modelica.Blocks.Interfaces.RealOutput Qth_cond_house_lat(unit="W")
    "latent thermal power to house (positive when heating, negative when cooling) [W]"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}}, origin={170,20})));
  Modelica.Blocks.Interfaces.RealOutput Qth_evap(unit="W")
    "thermal evaportor power negative when heating the house positive when cooling [W]"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}}, origin={170,-20})));
  Modelica.Blocks.Interfaces.RealOutput P_elec_HP(unit="W")
    "heat pump electric power [W]" annotation (Placement(transformation(extent={{-10,-10},{10,10}}, origin={170,-60})));

  Modelica.Blocks.Sources.RealExpression AuxiliaryPower(y=auxiliaryPower)
    annotation (Placement(transformation(extent={{20,-112},{46,-88}})));
  Modelica.Blocks.Interfaces.RealOutput P_elec_aux(unit="W") "heat pump electric power [W]"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}}, origin={170,-100})));

  Modelica.Blocks.Interfaces.RealOutput COP_tot "total COP [-]"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}}, origin={170,-140})));

equation
   COP_tot=noEvent(max(1e-6, (Qth_cond_tot_tank + abs(Qth_cond_tot_house_sens+Qth_cond_house_lat)))
    /noEvent(max(1, (P_elec_HP + P_elec_aux))));
  connect(controller.T_ExtSource, T_ExtSource) annotation (Line(points={{-60.375,97.5},{-60.375,98},{-72,98},{-72,160},
          {-180,160}},                                               color={0,0,
          127}));
  connect(T_Needs, controller.Thotsource) annotation (Line(points={{-180,120},{-76,120},{-76,77.5},{-60.375,77.5}},
                                              color={0,0,127}));
  connect(T_DHW_storage, controller.Tstorage) annotation (Line(points={{-180,80},{-130,80},{-130,67.5},{-60.375,67.5}},
                                                          color={0,0,127}));
  connect(T_ExtSource, HeatPump.T_out) annotation (Line(points={{-180,160},{-72,
          160},{-72,-24},{-24,-24}}, color={0,0,127}));
  connect(controller.tc, HeatPump.part_load_ratio) annotation (Line(points={{-19.05,80},{-12,80},{-12,10},{-34,10},{-34,-32},{-24,-32}}, color={0,0,127}));
  connect(OnOffExternal, controller.OnOffExternal) annotation (Line(points={{0,160},
          {0,120},{-39,120},{-39,102.5}},                          color={255,0,
          255}));
  connect(switch3.y, firstOrder1.u) annotation (Line(points={{121,100},{139.2,
          100}},                       color={0,0,127}));
  connect(firstOrder1.y, Qth_cond_tot_tank) annotation (Line(points={{148.4,100},{170,100}},
                                                 color={0,0,127}));
  connect(switch2.y, firstOrder2.u) annotation (Line(points={{121,60},{139.2,60}},
                                       color={0,0,127}));
  connect(firstOrder2.y, Qth_cond_tot_house_sens) annotation (Line(points={{148.4,60},{170,60}},
                                                               color={0,0,
          127}));
  connect(realExpression.y, switch2.u1) annotation (Line(points={{81,80},{88,80},
          {88,68},{98,68}}, color={0,0,127}));
  connect(realExpression.y, switch3.u3) annotation (Line(points={{81,80},{88,80},
          {88,92},{98,92}}, color={0,0,127}));
  connect(HeatPump.Pq_OutdoorUnit, Qth_evap)
    annotation (Line(points={{22,-20},{170,-20}},                color={0,0,127}));
  connect(HeatPump.h_rel_indoor, h_rel_indoor) annotation (Line(points={{-24,-16},{-110,-16},{-110,0},{-180,0}},
                                                        color={0,0,127}));
  connect(OnOff_HP5.y, switch1.u2)
    annotation (Line(points={{-78.8,-8},{-48.8,-8}},     color={255,0,255}));
  connect(switch1.u1, T_Needs)
    annotation (Line(points={{-48.8,-4.8},{-48.8,-4},{-76,-4},{-76,120},{-180,120}},
                                                           color={0,0,127}));
  connect(firstOrder3.y, Qth_cond_house_lat) annotation (Line(points={{149.45,20},{170,20}},
                                                    color={0,0,127}));
  connect(switch4.y, firstOrder3.u) annotation (Line(points={{121,20},{139.1,20}},
                                      color={0,0,127}));
  connect(realExpression.y, switch4.u1) annotation (Line(points={{81,80},{88,80},
          {88,28},{98,28}},   color={0,0,127}));
  connect(HeatPump.Pq_IndoorUnit_lat_cooling, switch4.u3)
    annotation (Line(points={{17.6,-12},{90,-12},{90,12},{98,12}},                          color={0,0,127}));

  connect(switch1.y, HeatPump.T_in)
    annotation (Line(points={{-39.6,-8},{-24,-8}}, color={0,0,127}));
  connect(T_water_out_sp_external, controller.T_water_out_sp_external)
    annotation (Line(points={{-180,-160},{-116,-160},{-116,62.5},{-60.375,62.5}},
                   color={0,0,127}));
  connect(AuxiliaryPower.y, product.u2) annotation (Line(points={{47.3,-100},{81,-100}},
                                         color={0,0,127}));
  connect(product.y, add.u2) annotation (Line(points={{92.5,-97},{102,-97},{102,0},{30,0},{30,50},{35,50}},
                        color={0,0,127}));
  connect(HeatPump.Pq_IndoorUnit_sens, add.u1) annotation (Line(points={{17.6,-4},{18,-4},{18,56},{35,56}},
                                                                                            color={0,0,127}));
  connect(add.y, switch3.u1)
    annotation (Line(points={{46.5,53},{46.5,52},{54,52},{54,108},{98,108}},
                                                           color={0,0,127}));
  connect(add.y, switch2.u3)
    annotation (Line(points={{46.5,53},{46.5,52},{98,52}},
                                                         color={0,0,127}));
  connect(controller.Tint, T_int_m) annotation (Line(points={{-60.375,72.5},{-126,72.5},{-126,40},{-180,40}},
                                            color={0,0,127}));
  connect(controller.T_ext, T_ext) annotation (Line(points={{-60.375,92.5},{-124,92.5},{-124,-40},{-180,-40}},
                                              color={0,0,127}));
  connect(controller.T_int_sp_external_heating, T_int_sp_external_heating)
    annotation (Line(points={{-60.375,82.5},{-60.375,82},{-122,82},{-122,-80},{-180,-80}},
        color={0,0,127}));
  connect(T_int_sp_external_cooling, controller.T_int_sp_external_cooling)
    annotation (Line(points={{-180,-120},{-120,-120},{-120,87.5},{-60.375,87.5}},
        color={0,0,127}));
  connect(HeatPump.Pe_tot, firstOrder4.u) annotation (Line(points={{22,-32},{134,-32},{134,-60},{139.2,-60}},
                                                        color={0,0,127}));
  connect(product.y, firstOrder5.u) annotation (Line(points={{92.5,-97},{120,-97},{120,-100},{139.2,-100}},
                                     color={0,0,127}));
  connect(Qth_evap, Qth_evap) annotation (Line(points={{170,-20},{170,-20}}, color={0,0,127}));
  connect(controller.OnOff, HeatPump.OnOff) annotation (Line(points={{-39,57.5},
          {-39,50},{8,50},{8,4}}, color={255,0,255}));
  connect(controller.cooling, HeatPump.cooling) annotation (Line(points={{
          -32.825,57.5},{-32.825,52},{0,52},{0,4}}, color={255,0,255}));
  connect(OnOff_HP4.y, switch3.u2) annotation (Line(points={{-24.5,30},{92,30},
          {92,100},{98,100}}, color={255,0,255}));
  connect(OnOff_HP4.y, switch2.u2) annotation (Line(points={{-24.5,30},{92,30},
          {92,60},{98,60}}, color={255,0,255}));
  connect(OnOff_HP4.y, HeatPump.Hyst)
    annotation (Line(points={{-24.5,30},{-8,30},{-8,4}}, color={255,0,255}));
  connect(OnOff_HP4.y, switch4.u2) annotation (Line(points={{-24.5,30},{92,30},{92,20},{98,20}},
                            color={255,0,255}));
  connect(P_elec_aux, P_elec_aux)
    annotation (Line(points={{170,-100},{170,-100}},                                             color={0,0,127}));
  connect(firstOrder5.y, P_elec_aux)
    annotation (Line(points={{148.4,-100},{170,-100}},                       color={0,0,127}));
  connect(firstOrder4.y, P_elec_HP)
    annotation (Line(points={{148.4,-60},{170,-60}},                     color={0,0,127}));
  connect(ifNotManualOff.y, controller.OnOffExternal)
    annotation (Line(points={{-19,140},{0,140},{0,120},{-39,120},{-39,102.5}}, color={255,0,255}));
  connect(ifNotWaterSetPointFromExterior.y, controller.T_water_out_sp_external)
    annotation (Line(points={{-139,-154},{-116,-154},{-116,62.5},{-60.375,62.5}}, color={0,0,127}));
  connect(controller.T_int_sp_external_heating, ifNotAirSetPointFromExterior.y)
    annotation (Line(points={{-60.375,82.5},{-60.375,82},{-122,82},{-122,-94},{-139,-94}}, color={0,0,127}));
  connect(ifNotAirSetPointFromExterior.y, controller.T_int_sp_external_cooling)
    annotation (Line(points={{-139,-94},{-120,-94},{-120,87.5},{-60.375,87.5}}, color={0,0,127}));
  connect(controller.T_ext, ifNotHeatCurve.y)
    annotation (Line(points={{-60.375,92.5},{-124,92.5},{-124,-34},{-139,-34}}, color={0,0,127}));
  connect(ifhotWaterEnabled.y, controller.Tstorage)
    annotation (Line(points={{-139,70},{-130,70},{-130,67.5},{-60.375,67.5}}, color={0,0,127}));
  connect(controller.T_water_out_polyPAC, switch1.u3) annotation (Line(points={{-18.8125,87.5},{-10,87.5},{-10,12},{-54,
          12},{-54,-11.2},{-48.8,-11.2}}, color={0,0,127}));
  connect(HeatPump.h_rel_indoor, ifFixedHumidity.y)
    annotation (Line(points={{-24,-16},{-110,-16},{-110,6},{-139,6}}, color={0,0,127}));
  connect(controller.tcAuxiliary, product.u1) annotation (Line(points={{-18.8125,
          72.5},{50,72.5},{50,-94},{81,-94}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-160,-160},{160,160}}),
                         graphics={
        Rectangle(
          extent={{-160,148},{160,-162}},
          lineColor={0,0,255},
          fillColor={215,215,215},
          fillPattern=FillPattern.CrossDiag,
          lineThickness=0.5), Rectangle(
          extent={{-100,160},{98,148}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-106,46},{86,-72}},
          lineColor={28,108,200},
          textString="HP"),
        Text(
          extent={{-110,-56},{116,-162}},
          textColor={0,0,0},
          horizontalAlignment=TextAlignment.Left,
          textString="1. Parameters
2. Connections")}),                         Diagram(coordinateSystem(
          preserveAspectRatio=false, extent={{-160,-160},{160,160}})),
    Documentation(revisions="<html>
<p>KA : modification of the expression in waterTemperature RealExpression (sensor_T_out.sensorValue instead of sensor_T_in.sensorValue)</p>
<p>2022-12 H. BLervaque (hbe@modeliconseil.com) : </p>
<ul>
<li>Delete IconTransformation (for Diagram / Icon consistency) and replace the components aligned each others</li>
<li>Improve Graphics connections </li>
<li>Add configuration choice about indoor air humidity: parameter fixed value or from an input</li>
<li>Connect booleans: control outputs to partial_HP inputs</li>
<li>7 of the 10 inputs are now conditionnal and are des/activated following the parameters configuration. The structure of the sub-modules (especially Control) make it very difficult to make conditionnal their inputs. So, I arbitrary put the &quot;false&quot;-values of conditionnal variables to -1000 to be able to detect eventual miscode in Control.</li>
<li>For the custom sizing, the defaults value are those from Record. It prevents to let for instance 55&deg;C at T_hot_source_nominal for a Air-Air heat pump.</li>
<li>Remove Pq_cond_max</li>
<li>Adjust some comments of variables, especially for inputs and outputs</li>
<li>Correct COP_tot: COP_tot=noEvent(max(1e-6, abs(Qth_cond_tot_tank) + **abs**(Qth_cond_tot_house_sens**+Qth_cond_house_lat**))) / noEvent(max(1,(P_elec_HP + P_elec_aux)))</li>
<li>Add &quot;(for all configurations: Air-Air, Air-Water or Water-Water)&quot; for the parameter group called &quot;Air Temperature Control&quot;</li>
</ul>
</html>",
  info="<html>
<p><i><b>Generic model of a triple service heat pump (heating-cooling-DHW) unit comprising a standard controller and a heat pump.</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p> The model is composed of an heat pump (<a href=\"modelica://BuildSysPro.Systems.HVAC.Production.HeatPump.Components.Partial_HPgeneric\"><code>BuildSysPro.Systems.HVAC.Production.HeatPump.Components.Partial_HPgeneric</code></a>) 
and a controller (<a href=\"modelica://BuildSysPro.Systems.HVAC.Production.HeatPump.Components.HPControlSimple\"><code>BuildSysPro.Systems.HVAC.Production.HeatPump.Components.HPControlSimple</code></a>). 
The documentation for each model can be found in each model description.</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>The user can chose among a set of avalaible heat pump correlations from a database available for different kind of cold sources and hot sources (air to water, air to air and water to water)</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model</b></p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : F. Courtot, A. Tejeda, K. Attonaty, B. Kouessi, A. Plotton, K. R. Deutz, EDF (2020)<br>
--------------------------------------------------------------</b></p>
</html>"),
    experiment(
      StopTime=2592000,
      Interval=29.9999808,
      Tolerance=1e-05));
end HPgeneric;
