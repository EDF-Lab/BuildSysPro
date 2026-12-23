within BuildSysPro.Systems.HVAC.Production.HeatPump.Components;
model HPControlSimple

  parameter Boolean waterLoop=true "true if water loop present, then water temps measured should be given else directly interior temperature";
  parameter Boolean heatCurve=true "true if heat pump should be controlled base on heat curve, false if fixed temperature control" annotation(Dialog(group="Water logic (heating)"));
  // Water logic to control the condenser outlet temperature (linear) (52°C at -15°C and 24°C at 20 °C)

  parameter Modelica.Units.SI.Temperature radiatorTempmin7degC=273.15 + 40
    "Water temperature at -7°C - ind:65 °C if high temp radiators,55°C mid and 45 low temp"
    annotation (Dialog(group="Water logic (heating)", enable=(heatCurve)));
  parameter Modelica.Units.SI.Temperature temperatureNoHeating=20 + 273.15
    "external air temperature where building needs no more heating"
    annotation (Dialog(group="Water logic (heating)", enable=(heatCurve)));
  final parameter Real waterLawSlope=(radiatorTempmin7degC-25-273.15)/(-7+273.15-temperatureNoHeating);
  parameter Modelica.Units.SI.Temperature T_water_outCooling=15 + 273.15
    annotation (Dialog(group="Cooling Set point"));
  parameter Modelica.Units.SI.Temperature T_set_water_const=75 + 273.15
    "constant temperature ginven by heat pump if selected"
    annotation (Dialog(group="Water logic (heating)", enable=(not heatCurve)));

  // Operating area of the heat pump
  parameter Modelica.Units.SI.Temperature T_coldsource_mini=-10 + 273.15
    "minimum cold source temperature heat pump";
  parameter Modelica.Units.SI.Temperature T_hotsource_maxi=65 + 273.15
    "maximum hot source temperature heat pump";
  Boolean HystColdSourceMini(start=false) "hysteresis minimum air temperature heat pump";
  Boolean HystHotSourceMaxi(start=false) "hysteresis minimum air temperature heat pump";
  final parameter Real tempHysteresisMiniMaxi=1 "hysteresis minimum air temperature heat pump";

  // Compressor limit speed
  parameter Real tc_min_heating=0.1 "Minimum speed of compressor in heating mode";
  parameter Real tc_max_heating=1 "Maximum speed of compressor in heating mode";
  parameter Real tc_min_cooling=0.25 "Minimum speed of compressor in cooling mode";
  parameter Real tc_max_cooling=1 "Maximum speed of compressor in cooling mode";

  // PI controller for the compressor speed
  parameter Real K_PI(unit="1")=1e-1 annotation (Dialog(tab="PI Parameters",group="PI parameters"));
  parameter Modelica.Units.SI.Time Ti_PI=5  annotation (Dialog(tab="PI Parameters", group="PI parameters"));
  parameter Real y_initial_PI(unit="1")=50 annotation (Dialog(tab="PI Parameters",group="PI parameters"));

  // Set points water tank
  parameter Boolean hotWaterEnabled=false "true if heat pump also control tank hot water temperature"
    annotation(Dialog(group="Water storage"));

  parameter Modelica.Units.SI.Temperature T_set_tank=55 + 273.15 "Water storage set point"
    annotation (Dialog(group="Water storage", enable=hotWaterEnabled));
  parameter Modelica.Units.SI.TemperatureDifference tempHysteresis=10 "Water storage set point hysteresis"
    annotation (Dialog(group="Water storage", enable=hotWaterEnabled));
  parameter Real tc_DHW(unit="1")=0.5 "Comp frequency (%) for DHW heating" annotation (Dialog(group="Water storage",enable=hotWaterEnabled));
  parameter Boolean hotWaterAuthorizedPeriods=false "Hot water authorization periods" annotation(Dialog(group="Water storage",enable=hotWaterEnabled));
  parameter Boolean fixedHotWaterSchedule=false "fixed or variable schedule" annotation(Dialog(group="Water storage",enable=hotWaterAuthorizedPeriods));
  parameter Modelica.Units.SI.Time hotWaterPeriodStart_userDefined=22*3600
    "start of the hot water period" annotation (Dialog(group="Water storage",
        enable=fixedHotWaterSchedule and hotWaterAuthorizedPeriods));
  parameter Modelica.Units.SI.Time hotWaterPeriodDuration_userDefined=8*3600
    " hot water period duration " annotation (Dialog(group="Water storage",
        enable=fixedHotWaterSchedule and hotWaterAuthorizedPeriods));
  parameter String fileNameHotWater="NoName" "File where matrix is stored" annotation(Dialog(group="Water storage",enable=(hotWaterAuthorizedPeriods and not fixedHotWaterSchedule),      loadSelector(filter="Text files (*.txt);;MATLAB MAT-files (*.mat)",
          caption="Open file in which table is present")));

  // full manual onOff of the heat pump
  parameter Boolean manualOnOff=true "switch to fully manual external controlled mode" annotation(Dialog(group="manual mode",enable=ambiantSetpointEnabled));
  parameter Boolean waterSetPointFromExterior=true "Control OnOff only or also heat curve  received by other controller" annotation(Dialog(group="manual mode",enable=ambiantSetpointEnabled));
  parameter Boolean airSetPointFromExterior=true "set point received by other scenario" annotation(Dialog(group="controlled by external ambient temperature schedule"));

  // ambient temperature controlled by HP ?
  parameter Boolean fixedSchedule=true "fixed or variable schedule" annotation(Dialog(group="Schedule",enable=not airSetPointFromExterior));
  parameter String fileNameHeating="NoName" "File where matrix is stored" annotation(Dialog(group="Schedule",enable=(not fixedSchedule and not airSetPointFromExterior),      loadSelector(filter="Text files (*.txt);;MATLAB MAT-files (*.mat)",
          caption="Open file in which table is present")));
  parameter Modelica.Units.SI.Time lowPeriod_start_userDefined=22*3600
    "absence period start time" annotation (Dialog(group="Schedule", enable=
          fixedSchedule and not airSetPointFromExterior));
  parameter Modelica.Units.SI.Time lowPeriod_duration_userDefined=8*3600
    " absence period duration " annotation (Dialog(group="Schedule", enable=
          fixedSchedule and not airSetPointFromExterior));
  parameter Modelica.Units.SI.Temperature T_set_amb_high_userDefined=20 +
      273.15 "air temp set point" annotation (Dialog(group="Schedule", enable=
          fixedSchedule and not airSetPointFromExterior));
  parameter Modelica.Units.SI.Temperature T_set_amb_low_userDefined=16 + 273.15
    "air temp in absence period" annotation (Dialog(group="Schedule", enable=
          fixedSchedule and not airSetPointFromExterior));
  parameter Modelica.Units.SI.TemperatureDifference tempHysteresisAir=2
    "air temp set point hysteresis" annotation (Dialog(group="Schedule", enable=
         ambiantSetpointEnabled and not airSetPointFromExterior));

  parameter Modelica.Units.SI.Time lowPeriod_start_userDefinedCooling=22*3600
    "absence period start time" annotation (Dialog(group="Schedule", enable=
          fixedSchedule and not airSetPointFromExterior));
  parameter Modelica.Units.SI.Time lowPeriod_duration_userDefinedCooling=8*3600
    " absence period duration " annotation (Dialog(group="Schedule", enable=
          fixedSchedule and not airSetPointFromExterior));
  parameter Modelica.Units.SI.Temperature T_set_amb_high_userDefinedCooling=24
       + 273.15 "air temp set point" annotation (Dialog(group="Schedule",
        enable=fixedSchedule and not airSetPointFromExterior));
  parameter Modelica.Units.SI.Temperature T_set_amb_low_userDefinedCooling=28
       + 273.15 "air temp in absence period" annotation (Dialog(group=
          "Schedule", enable=fixedSchedule and not airSetPointFromExterior));
  parameter Modelica.Units.SI.TemperatureDifference tempHysteresisAirCooling=2
    "air temp set point hysteresis" annotation (Dialog(group="Schedule", enable=
         ambiantSetpointEnabled and not airSetPointFromExterior));

  Modelica.Units.SI.Temperature T_water_out_heatcurve(start=45 + 273.15)
    "PID outlet set point";
  Modelica.Units.SI.Temperature T_set_amb_heating(start=20 + 273.15)
    "variable ambient temperature set point";
  Modelica.Units.SI.Temperature T_set_amb_low(start=20 + 273.15)
    "variable ambient low temp sensor - user fixed or schedule based";

  Modelica.Units.SI.Temperature T_set_amb_cooling(start=20 + 273.15)
    "variable ambient temperature set point";
  Modelica.Units.SI.Temperature T_set_amb_lowCooling(start=20 + 273.15)
    "variable ambient low temp sensor - user fixed or schedule based";

  // hysteresis for water tank
  Boolean Hyst "Hysteresis for the water tank";
  Boolean HystAuxiliary "Hysteresis for auxiliary heating";

  // hysteresis for air temp
  Boolean HystAir(start=not manualOnOff) "Hysteresis for air temp";
  Boolean HystAirCooling(start=false) "Hysteresis for air temp";

  // Anti Short Cycle
  Real elapsedTimeStart(start=0,fixed=true) "Operation time of the heat pump of each cycle";
  Real elapsedTimeStop(start=stopTime+50,fixed=true) "Shutdown time of the heat pump of each cycle";
  final parameter Real stopTime=600;
  final parameter Real startTime=300;
  Boolean scheduleOnOff(start=false,fixed=true);
  Boolean scheduleOnOffDHW(start=false,fixed=true);

  // Planning variables
  Modelica.Units.SI.Time lowPeriod_start;
  Modelica.Units.SI.Time lowPeriodDurationSet;
  Modelica.Units.SI.Time hotWaterPeriod_start;
  Modelica.Units.SI.Time hotWaterPeriodDurationSet;
  Integer day(start=1);

  // low period duration
  Real elapsedTimeLow(start=0,fixed=true);
  Real elapsedTimeLowDHW(start=0,fixed=true);

//---- Inputs
public
  Modelica.Blocks.Interfaces.RealInput T_ExtSource "Outside temperature"
    annotation (Placement(transformation(extent={{-200,120},{-160,160}},
          rotation=0)));
  Modelica.Blocks.Interfaces.BooleanInput OnOffExternal annotation (Placement(
        transformation(extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={0,180})));
  Modelica.Blocks.Interfaces.RealInput Tstorage "Outside temperature"
    annotation (Placement(transformation(extent={{-200,-120},{-160,-80}},rotation=0)));
  Modelica.Blocks.Interfaces.RealInput Thotsource "hot source temperature"
    annotation (Placement(transformation(extent={{-200,-40},{-160,0}})));
  Modelica.Blocks.Interfaces.RealInput T_int_sp_external_cooling
    "interior cooling set temperature from external source [K]" annotation (
      Placement(transformation(extent={{-200,40},{-160,80}},  rotation=0)));
  Modelica.Blocks.Interfaces.RealInput T_water_out_sp_external "Outside water temperature"
    annotation (Placement(transformation(extent={{-200,-160},{-160,-120}},  rotation=0)));
  Modelica.Blocks.Interfaces.RealInput Tint "Indoor temperature measure"
    annotation (Placement(transformation(extent={{-200,-80},{-160,-40}})));
  Modelica.Blocks.Interfaces.RealInput T_ext
    "external temperature for heat curve [K]" annotation (Placement(
        transformation(extent={{-200,80},{-160,120}}, rotation=0)));
  Modelica.Blocks.Interfaces.RealInput T_int_sp_external_heating
    "interior cooling set temperature from external source [K]" annotation (
      Placement(transformation(extent={{-200,0},{-160,40}},  rotation=0)));

//---- Outputs
  Modelica.Blocks.Interfaces.RealOutput tc(start=0.2) "Compressor speed"
    annotation (Placement(transformation(extent={{158,-10},{178,10}},  rotation=
           0)));
  Modelica.Blocks.Interfaces.BooleanOutput OnOff
    annotation (Placement(transformation(extent={{-20,-20},{20,20}},
        rotation=-90, origin={0,-180})));
  Modelica.Blocks.Interfaces.RealOutput T_water_out_polyPAC(unit="K", displayUnit="degC")
    "Water outlet temperature (K)"   annotation (Placement(transformation(extent={{160,50},{180,70}}, rotation=0)));
  Modelica.Blocks.Interfaces.BooleanOutput cooling
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={52,-180})));
  Modelica.Blocks.Interfaces.RealOutput tcAuxiliary(start=0.2)
    "Operating ratio of the auxiliairies"   annotation (Placement(transformation(extent={{160,-70},{180,-50}},
                   rotation=0)));
  Modelica.Blocks.Interfaces.BooleanOutput OnOffAuxiliary
    annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=-90,
        origin={-60,-180})));

  Modelica.Blocks.Continuous.LimPID PIDHeating(
    controllerType=Modelica.Blocks.Types.SimpleController.PI,
    Ti=Ti_PI,
    yMax=tc_max_heating,
    yMin=tc_min_heating,
    initType=Modelica.Blocks.Types.Init.InitialOutput,
    k=K_PI,
    y_start=tc_min_heating)
    annotation (Placement(transformation(extent={{40,0},{80,40}})));
  Modelica.Blocks.Tables.CombiTable1Dv absenceScheduleHeating(
    smoothness=Modelica.Blocks.Types.Smoothness.ConstantSegments,
    tableName="data",
    tableOnFile=not fixedSchedule,
    table=[0.0,0.0,0.0,0.0,0.0; 3500,0.0,0.0,0.0,0.0],
    columns={1,2,3},
    fileName=fileNameHeating)
    annotation (Placement(transformation(extent={{-80,-110},{-60,-90}})));
  Modelica.Blocks.Sources.RealExpression realExpression3(y=time + 60)
    annotation (Placement(transformation(extent={{-140,-128},{-110,-110}})));
  Modelica.Blocks.Tables.CombiTable1Dv hotWaterSchedule(
    smoothness=Modelica.Blocks.Types.Smoothness.ConstantSegments,
    tableName="data",
    table=[0.0,0.0,0.0,0.0,0.0; 3500,0.0,0.0,0.0,0.0],
    columns={1,2,3},
    fileName=fileNameHeating,
    tableOnFile=not fixedHotWaterSchedule)
    annotation (Placement(transformation(extent={{-80,-140},{-60,-120}})));
  Modelica.Blocks.Continuous.LimPID PIDCooling(
    controllerType=Modelica.Blocks.Types.SimpleController.PI,
    Ti=Ti_PI,
    yMax=tc_max_cooling,
    yMin=tc_min_cooling,
    initType=Modelica.Blocks.Types.Init.InitialOutput,
    k=K_PI,
    y_start=tc_min_cooling)
    annotation (Placement(transformation(extent={{40,80},{80,120}})));

  Modelica.Blocks.Continuous.LimPID PIDHeatingAuxiliary(
    controllerType=Modelica.Blocks.Types.SimpleController.PI,
    k=20e-2,
    Ti=Ti_PI,
    yMax=tc_max_heating,
    yMin=tc_min_heating,
    initType=Modelica.Blocks.Types.Init.InitialOutput,
    y_start=tc_min_heating)
    annotation (Placement(transformation(extent={{40,-100},{80,-60}})));

protected
  Modelica.Blocks.Sources.RealExpression T_int_sp_cooling(y=if waterLoop then T_water_out_polyPAC else
        T_set_amb_cooling)                  annotation (Placement(transformation(extent={{-156,46},{-40,74}})));
  Modelica.Blocks.Sources.RealExpression T_int_sp_heating(y=if waterLoop then T_water_out_polyPAC else
        T_set_amb_heating)                  annotation (Placement(transformation(extent={{-156,4},{-40,36}})));

equation

  // Radiator operating hypothesis (water law)
//   T_water_out_heatcurve=if not waterSetPointFromExterior then (radiatorTempmin7degC+waterLawSlope*7)+waterLawSlope*(Text-273.15) else T_water_out_sp_external;
  T_water_out_polyPAC=if Hyst then Tstorage+5 else (if cooling then T_water_outCooling
    else (if heatCurve or waterSetPointFromExterior then T_water_out_heatcurve else T_set_water_const));
  T_water_out_heatcurve=if waterSetPointFromExterior then T_water_out_sp_external
    else (radiatorTempmin7degC + waterLawSlope*7) + waterLawSlope*(T_ext - 273.15);

  // Anti short cycles
  // calculating elapsed time on and off
  der(elapsedTimeStart)=if OnOff then 1.0 else 0.0;
  when not OnOff then
    reinit(elapsedTimeStart,0);
  end when;

  der(elapsedTimeStop)=if not OnOff  then 1.0 else 0.0;
   when not OnOff then
     reinit(elapsedTimeStop,0);
   end when;


    // calculating low period duration
  der(elapsedTimeLow)=if scheduleOnOff then 1.0 else 0.0;
  when not scheduleOnOff then
    reinit(elapsedTimeLow,0);
  end when;

  der(elapsedTimeLowDHW)=if scheduleOnOffDHW then 1.0 else 0.0;
  when not scheduleOnOffDHW then
    reinit(elapsedTimeLowDHW,0);
  end when;

  OnOff=(Hyst or (OnOffExternal and manualOnOff) or HystAir or HystAirCooling) and elapsedTimeStop>stopTime and not HystColdSourceMini;
  OnOffAuxiliary=HystAuxiliary;
  cooling=HystAirCooling;

  // Compressor speed control
  if OnOff and elapsedTimeStart>120 then
    if not Hyst then
      tc =if cooling then PIDCooling.y else PIDHeating.y;
    else
      tc = tc_DHW;
    end if;
  elseif not
            (OnOff) then
    tc = 0;
  else
    tc = 0.2;
  end if;

  tcAuxiliary=if OnOffAuxiliary then PIDHeatingAuxiliary.y else 0;

  // Water tank hysteresis
  Hyst=if hotWaterEnabled and (scheduleOnOffDHW or not hotWaterAuthorizedPeriods) then (if Tstorage<(T_set_tank-tempHysteresis) then true elseif Tstorage>T_set_tank then false else pre(Hyst)) else false;

  // air temp hysteresis - heating
  HystAir=if not manualOnOff then if Tint < (T_set_amb_heating -
    tempHysteresisAir) then true elseif Tint > T_set_amb_heating +
    tempHysteresisAir then false else pre(HystAir) else false;

  // operating area HP
  HystColdSourceMini=if T_ExtSource < T_coldsource_mini then true elseif T_ExtSource > T_coldsource_mini +
    tempHysteresisMiniMaxi then false else pre(HystColdSourceMini);

  HystHotSourceMaxi=if T_water_out_polyPAC < (T_hotsource_maxi -
    tempHysteresisMiniMaxi) then false elseif T_water_out_polyPAC >= T_hotsource_maxi then true else pre(HystHotSourceMaxi);

  HystAuxiliary=if (OnOff or HystColdSourceMini) and tc>=1 and elapsedTimeStart>30*60 and not cooling then true elseif tc <= 0.8 then false else pre(HystAuxiliary);

  T_set_amb_heating=if airSetPointFromExterior then T_int_sp_external_heating else (if
    not scheduleOnOff then T_set_amb_high_userDefined else T_set_amb_low);

  // air temp hysteresis - cooling
  HystAirCooling=if not manualOnOff then if Tint > (T_set_amb_cooling +
    tempHysteresisAirCooling) then true elseif Tint < T_set_amb_cooling -
    tempHysteresisAirCooling then false else pre(HystAirCooling) else false;

  T_set_amb_cooling=if airSetPointFromExterior then T_int_sp_external_cooling
     else (if not scheduleOnOff then T_set_amb_high_userDefinedCooling else
    T_set_amb_lowCooling);

  // user defined or not schedules for heating, DHW and cooling

  // detecting day changes only necessary if low period repeat
  day= if fixedSchedule then (integer(floor(mod(time, 3.1536e7)/86400 + 1))) else 1;

  // heating -cooling schedule
  lowPeriod_start=if fixedSchedule then lowPeriod_start_userDefined else
    absenceScheduleHeating.y[1];
  lowPeriodDurationSet=if fixedSchedule then lowPeriod_duration_userDefined
    else absenceScheduleHeating.y[2];

  when time>=(day-1)*86400 +lowPeriod_start then
     scheduleOnOff=true;
  elsewhen elapsedTimeLow>lowPeriodDurationSet then
    scheduleOnOff=false;
  end when;

  T_set_amb_low=if fixedSchedule then T_set_amb_low_userDefined else
    absenceScheduleHeating.y[3];

  T_set_amb_lowCooling=if fixedSchedule then T_set_amb_low_userDefinedCooling else
    absenceScheduleHeating.y[3];

  // DHW schedule
  hotWaterPeriod_start=if fixedHotWaterSchedule then hotWaterPeriodStart_userDefined else
    hotWaterSchedule.y[1];
  hotWaterPeriodDurationSet=if fixedHotWaterSchedule then hotWaterPeriodDuration_userDefined
     else hotWaterSchedule.y[2];

  when time>=(day-1)*86400 +hotWaterPeriod_start then
     scheduleOnOffDHW=true;
  elsewhen elapsedTimeLowDHW>hotWaterPeriodDurationSet then
    scheduleOnOffDHW=false;
  end when;

  for i in 1:3 loop
  connect(realExpression3.y, hotWaterSchedule.u[i]) annotation (Line(points={{-108.5,-119},{-102,-119},{-102,-130},{-82,
            -130}}, color={0,0,127}));
  connect(absenceScheduleHeating.u[i], realExpression3.y) annotation (Line(
        points={{-82,-100},{-102,-100},{-102,-119},{-108.5,-119}},   color={0,0,
          127}));
  end for annotation (Line(points={{-78.7,
          -87},{-68.35,-87},{-68.35,-88},{-56.8,-88}}, color={0,0,127}));

  connect(Thotsource, PIDHeating.u_m) annotation (Line(points={{-180,-20},{60,-20},{60,-4}},
                                           color={0,0,127}));
  connect(PIDCooling.u_s, Thotsource)   annotation (Line(points={{36,100},{-20,100},{-20,-20},{-180,-20}},
                                                             color={0,0,127}));
  connect(PIDHeatingAuxiliary.u_m, Thotsource) annotation (Line(points={{60,-104},{60,-112},{-20,-112},{-20,-20},{-180,-20}},
        color={0,0,127}));
  connect(T_int_sp_cooling.y, PIDCooling.u_m) annotation (Line(points={{-34.2,60},{60,60},{60,76}}, color={0,0,127}));
  connect(T_int_sp_heating.y, PIDHeating.u_s) annotation (Line(points={{-34.2,20},{36,20}}, color={0,0,127}));
  connect(T_int_sp_heating.y, PIDHeatingAuxiliary.u_s)
    annotation (Line(points={{-34.2,20},{20,20},{20,-80},{36,-80}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(extent={{-160,-160},{160,160}}), graphics={
        Rectangle(
          extent={{-160,160},{160,-160}},
          lineColor={0,0,255},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-152,150},{150,-152}},
          lineColor={0,0,255},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-104,78},{108,-78}},
          lineColor={0,0,255},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          textString="Control")}),          Diagram(coordinateSystem(extent={{-160,-160},{160,160}})),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>The model is a simplified controller of a dual service air source heat pump, to be used coupled to a polynomial heat pump.</p>
<p>The main assumptions of the model are:</p>
<p>The heat pump controls directly the ambient temperature. In reality a water loop is in between. 
But for simplicity here the water loop is removed and the user only sets a heat curve for COP calculation estimation. 
This assumption is equivalent to:</p>
<ul>
<li>Perfect equilibrium assumed and no heat losses on the water loop</li>
<li>Perfect heat curve adapated to the house</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>This model is based on general heat pump knowledge from STP group EDF</p>
<p><u><b>Instructions for use</b></u></p>
<p>The user can choose:</p>
<ul>
<li>if the heat pump is controlled using a heat curve or a fixed output temperature which is sent to the heat pump as input for COP calculation</li>
<li>if the heat pump also controls hot water production. </li>
<li>fixed heating and DHW control or schedules (set by external .txt file)</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model</b></p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kevin DEUTZ, EDF (2020)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<p>2022-12 H. Blervaque (hbe@modeliconseil.com) : </p>
<ul>
<li>Delete IconTransformation (for Digram / Icon consistency) and replace the components aligned each others</li>
<li>Move &quot;reinit(elapsedTimeStart,0);&quot; from &quot;when not OnOff&quot; to the when/elsewhen-block about reinit(elapsedTimeStart,0) to remove Dymola2023 error.</li>
<li>Remove the switchs on airSetPointFromExterior beacause already considered in the code. The swith on waterLoop is integrated in the RealExpression.</li>
</ul>
</html>"),
    experiment(
      StopTime=90000,
      Interval=60,
      __Dymola_Algorithm="Cvode"));
end HPControlSimple;
