within BuildSysPro.Systems.HVAC.Production.HeatPump.VariableSpeed;
model HPAirAir "Reversible air-to-air heat pump with variable speed compressor"

  // ParametersAAHPChoice
  parameter BuildSysPro.Utilities.Records.GenericAAHeatPump AAHPChoice=BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_midPerfAAHP() annotation (choicesAllMatching=true);
  parameter BuildSysPro.Utilities.Records.GenericAAHeatPump HPrecord=AAHPChoice;
  parameter Boolean customHP=false "allows to correct nominal heat pump characteristics - false: default heat pump sizing";
  parameter Modelica.Units.SI.Power Pq_nom=HPrecord.Pq_nom "nominal heating power at sizing temperature couple" annotation (Dialog(enable=(customHP)));
  parameter Modelica.Units.SI.Temperature T_cold_source_nom=HPrecord.T_cold_source_nom "Cold Source Sizing temperature" annotation (Dialog(enable=(customHP)));
  parameter Modelica.Units.SI.Temperature T_hot_source_nom=HPrecord.T_hot_source_nom "Hot Source Sizing temperature" annotation (Dialog(enable=(customHP)));
  parameter Real tc_nom=HPrecord.tc_nom "nominal working load of heat pump (often given at 100 %)" annotation (Dialog(enable=(customHP)));
  parameter Modelica.Units.SI.Temperature T_coldsource_min=HPrecord.T_coldsource_min "minimum coldsource operating temperature  - for elec. back up" annotation (Dialog(enable=(customHP)));
  parameter Modelica.Units.SI.Temperature T_hotsource_maxi=HPrecord.T_hotsource_max "maximum hot source operating temperature  - for elec. back up"  annotation (Dialog(enable=(customHP)));
  parameter Real COP_correction_heating = 1 "COP multiplier (COP real = COP * COP_correction)" annotation (Dialog(enable=(customHP)));
  parameter Real COP_correction_cooling = 1 "COP multiplier (COP real = COP * COP_correction)" annotation (Dialog(enable=(customHP)));
  parameter Integer nbRoom=1 "Number of room with internal unit" annotation (Dialog(group="Internal units"));
  parameter Real internalPowerRate[nbRoom] = fill(1/nbRoom,nbRoom) "Rate of the installed power in each room. Sum must be equal to 1." annotation (Dialog(group="Internal units"));

  // Control
  // On Off from outside or not
  parameter Boolean externalOnOff=false "Switch to fully externalexternal controlled mode"  annotation (choices(checkBox=true),Dialog(tab="Control"));
  Modelica.Blocks.Sources.BooleanExpression ifNotExternalOff(y=true) if not externalOnOff "The value has no consideration in Control if the parameter externalOnOff = false"  annotation (Placement(transformation(extent={{-142,
            -160},{-122,-140}})));
  Modelica.Blocks.Interfaces.BooleanInput OnOffExternal if externalOnOff annotation (Placement(transformation(extent={{-9,-9},{9,9}}, rotation=0, origin={-169,
            -149}),                                                                                                                                                    iconTransformation( extent={{-2,42},{20,20}},rotation=0,origin={-178,-160})));
  //parameter Boolean dehumidifier=false  "Maintains indoor hymidity under the setpoint" annotation (choices(checkBox=true),Dialog(tab="Control"));
  parameter Boolean heater=true  "Maintains indoor temperature over the setpoint" annotation (choices(checkBox=true),Dialog(tab="Control"));
  parameter Boolean cooler=false  "Maintains indoor temperature under the setpoint" annotation (choices(checkBox=true),Dialog(tab="Control"));
  parameter Real K = 10 "Gain of controller [1]" annotation (Dialog(tab="Control"));
  parameter Real Ti = 1 "Time constant of Integrator block [s]" annotation (Dialog(tab="Control"));
  // Outdoor Humidity
  //parameter Boolean FixedExtHumidity=true  "True if outdoor air humidity is fixed and configure hereafter. If false, it is provided by an input" annotation (Dialog(tab="Control", group="Humidity"));
  //parameter Real HumidityExt=50  "Outdoor relative humidity in %" annotation (Dialog(tab="Control", group="Humidity", enable=FixedExtHumidity));

  // Indoor Humidity
  parameter Boolean FixedIntHumidity=true  "True if indoor air humidity is fixed and configure hereafter. If false, it is provided by an input" annotation (Dialog(tab="Control", group="Humidity"));
  parameter Real HumidityInt=50  "Indoor relative humidity in %" annotation (Dialog(tab="Control", group="Humidity", enable=FixedIntHumidity));
  Modelica.Blocks.Sources.RealExpression ifFixedIntHumidity(y=HumidityInt) if FixedIntHumidity "The value has no consideration in Control if the parameter FixedIntHumidity = false" annotation (Placement(transformation(extent={{-10,-10},
            {10,10}},
        rotation=270,
    origin={-10,150})));
  Modelica.Blocks.Interfaces.RealInput Hum_in if not FixedIntHumidity "Indoor humidity [%]" annotation
    (Placement(transformation(extent={{10,-10},{-10,10}},
        rotation=90,
        origin={30,150}),                                 iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
      origin={30,130})));

  // Setpoint Humidity
  //parameter Boolean FixedSetHumidity=true  "True if ssetpoint air humidity is fixed and configure hereafter. If false, it is provided by an input" annotation (Dialog(enable=dehumidifier, tab="Control", group="Humidity"));
  //parameter Real HumiditySet=50  "Setpoint indoor relative humidity in %" annotation (Dialog(tab="Control", group="Humidity", enable=(dehumidifier and FixedSetHumidity)));

  // Indoor Temperature
  Modelica.Blocks.Interfaces.RealInput T_set_heating[nbRoom] if heater
    "Setpoint indoor air temperature for heating [K]" annotation (Placement(
        transformation(extent={{180,100},{160,120}}),
                                                   iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
         origin={170,50})));
  Modelica.Blocks.Sources.RealExpression ifNotHeating[nbRoom](each y=-999) if not heater "The value has no consideration in Control if the parameter heater = true"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={170,90})));

    Modelica.Blocks.Interfaces.RealInput T_set_cooling[nbRoom] if cooler
    "Setpoint indoor air temperature for cooling [K]" annotation (Placement(
        transformation(extent={{180,40},{160,60}}),
                                                 iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={170,10})));
    Modelica.Blocks.Sources.RealExpression ifNotCooling[nbRoom](each y=999) if not cooler "The value has no consideration in Control if the parameter cooler = true"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={170,30})));

  Modelica.Blocks.Interfaces.RealInput                       T_ext
    "Outdoor air temperature [K]"                                  annotation (
      Placement(transformation(extent={{-182,88},{-162,108}}),
        iconTransformation(extent={{-180,80},{-160,100}})));

  BaseClasses.HeatTransfer.Interfaces.HeatPort_b Q_int[nbRoom]
    "Indoor heat port [W, °K]"
    annotation (Placement(transformation(extent={{160,-40},{180,-20}}),
        iconTransformation(extent={{160,-60},{180,-40}})));
  Modelica.Blocks.Interfaces.RealOutput          Q_ext "Outdoor heat port [W]"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-170,-50}),
        iconTransformation(extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-170,-50})));

  Modelica.Blocks.Interfaces.RealOutput                      P_elec
    "Electrical power [W]"                                         annotation (
      Placement(transformation(extent={{10,-10},{-10,10}},
        rotation=90,
        origin={-50,-150}),                                 iconTransformation(
          extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-90,-150})));
  Modelica.Blocks.Interfaces.RealOutput E_elec "Energy consumption [J]"
    annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={50,-150}),iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={30,-150})));

  Modelica.Blocks.Interfaces.RealOutput COP "COP total of the heat pump"
    annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={150,-150}),iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={130,-150})));

  Components.Partial_HPgeneric
    HeatPump(
    HPrecord=HPrecord,
    customHP=customHP,
    T_cold_source_nom=T_cold_source_nom,
    T_hot_source_nom=T_hot_source_nom,
    tc_nom=tc_nom,
    Pq_nom=Pq_nom) annotation (Placement(transformation(extent={{-34,-56},{6,
            -16}})),
      __Dymola_choicesAllMatching=true);


  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow to_Q_int[nbRoom]
    annotation (Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=180,
        origin={134,-30})));

  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor T_int[nbRoom] annotation (Placement(transformation(
        origin={140,0},
        extent={{10,-10},{-10,10}},
        rotation=0)));
  Components.thermostat
             Thermostat(nbRoom=nbRoom, K=K,
    Ti=Ti,
    t_full(fixed=true))
    annotation (Placement(transformation(extent={{-60,60},{-20,100}})));
  Components.splitter
           splitter1(nbRoom=nbRoom, internalPowerRate=internalPowerRate)
    annotation (Placement(transformation(extent={{84,-46},{114,-14}})));
  Modelica.Blocks.Logical.And and_onoff annotation (Placement(transformation(
        extent={{-12,-12},{12,12}},
        rotation=270,
        origin={4,10})));
  Modelica.Blocks.Sources.BooleanExpression ifNotExternalOff1(y=false)
                                                                     if not externalOnOff "The value has no consideration in Control if the parameter externalOnOff = false"  annotation (Placement(transformation(extent={{-74,-14},
            {-54,6}})));
  Modelica.Blocks.Interfaces.RealOutput P_elec_cooling
    "Electrical power for cooling [W]" annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={-30,-130}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-70,-130})));
  Modelica.Blocks.Interfaces.RealOutput P_elec_heating
    "Electrical power for heating [W]" annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={-70,-130}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-110,-130})));
  Modelica.Blocks.Logical.Switch switch_P_cooling annotation (Placement(
        transformation(
        extent={{-5,-5},{5,5}},
        rotation=270,
        origin={-31,-107})));
  Modelica.Blocks.Logical.Switch switch_P_heating annotation (Placement(
        transformation(
        extent={{-5,-5},{5,5}},
        rotation=270,
        origin={-69,-107})));
  Modelica.Blocks.Sources.RealExpression realExpression annotation (Placement(
        transformation(
        extent={{-6,-6},{6,6}},
        rotation=270,
        origin={-50,-88})));
  Modelica.Blocks.Interfaces.RealOutput E_elec_cooling
    "Electrical power for cooling [W]" annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={70,-130}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={50,-130})));
  Modelica.Blocks.Interfaces.RealOutput E_elec_heating
    "Energy consumption for heating [J]" annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=90,
        origin={30,-130}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={10,-130})));
  Modelica.Blocks.Continuous.Integrator W_to_J_cooling
    annotation (Placement(transformation(extent={{-4,-92},{6,-82}})));
  Modelica.Blocks.Continuous.Integrator W_to_J_heating
    annotation (Placement(transformation(extent={{-4,-124},{6,-114}})));
  Modelica.Blocks.Continuous.Integrator W_to_J
    annotation (Placement(transformation(extent={{-4,-108},{6,-98}})));
  Modelica.Blocks.Logical.Switch COP_correction_switch
    annotation (Placement(transformation(extent={{104,-80},{84,-60}})));
  Modelica.Blocks.Sources.RealExpression COP_correction_heating_source(y=
        COP_correction_heating)
    annotation (Placement(transformation(extent={{178,-92},{128,-74}})));
  Modelica.Blocks.Sources.RealExpression COP_correction_cooling_source(y=
        COP_correction_cooling)
    annotation (Placement(transformation(extent={{178,-66},{128,-46}})));
  Modelica.Blocks.Sources.BooleanExpression is_cooling(y=HeatPump.cooling)
    annotation (Placement(transformation(extent={{148,-80},{128,-60}})));
  Modelica.Blocks.Math.Division correct_Pelec
    annotation (Placement(transformation(extent={{64,-72},{52,-60}})));
  Modelica.Blocks.Math.Product correct_COP annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=270,
        origin={120,-128})));
equation
  connect(Q_ext, Q_ext)
    annotation (Line(points={{-170,-50},{-170,-50}},
                                                   color={191,0,0}));
  connect(Q_int, T_int.port)
    annotation (Line(points={{170,-30},{170,0},{150,0}},     color={191,0,0}));
  connect(HeatPump.Pq_IndoorUnit_tot, splitter1.Qint) annotation (Line(points={{8,-24},
          {78,-24},{78,-36.4},{87,-36.4}},          color={0,0,127}));
  connect(to_Q_int.port, Q_int)
    annotation (Line(points={{144,-30},{170,-30}}, color={191,0,0}));


  connect(splitter1.Qint_room, to_Q_int.Q_flow) annotation (Line(points={{111,-30},
          {124,-30}},                   color={0,0,127}));
  connect(HeatPump.Pq_OutdoorUnit, Q_ext) annotation (Line(points={{8,-36},{16,-36},
          {16,-56},{-152,-56},{-152,-50},{-170,-50}},
                                                  color={0,0,127}));
  connect(ifNotExternalOff.y, and_onoff.u2) annotation (Line(points={{-121,-150},
          {-116,-150},{-116,12},{-18,12},{-18,24.4},{-5.6,24.4}},
                                                              color={255,0,255}));
  connect(and_onoff.y, HeatPump.OnOff) annotation (Line(points={{4,-3.2},{4,-4},
          {-6,-4},{-6,-12}},  color={255,0,255}));
  connect(OnOffExternal, and_onoff.u2) annotation (Line(points={{-169,-149},{-156,
          -149},{-156,-134},{-116,-134},{-116,12},{-18,12},{-18,24.4},{-5.6,24.4}},
                                                    color={255,0,255}));
  connect(ifFixedIntHumidity.y, HeatPump.h_rel_indoor) annotation (Line(points={{-10,139},
          {-80,139},{-80,140},{-152,140},{-152,-32},{-38,-32}},           color
        ={0,0,127}));
  connect(Hum_in, HeatPump.h_rel_indoor) annotation (Line(points={{30,150},{28,
          150},{28,138},{-152,138},{-152,-32},{-38,-32}},
                                                     color={0,0,127}));
  connect(ifNotExternalOff1.y, HeatPump.Hyst) annotation (Line(points={{-53,-4},
          {-22,-4},{-22,-12}},  color={255,0,255}));
  connect(T_int.T, Thermostat.Tint_room) annotation (Line(points={{129,0},{106,0},
          {106,130},{-132,130},{-132,65.7143},{-57.1429,65.7143}},      color={0,
          0,127}));
  connect(T_set_cooling, Thermostat.T_set_cooling_room) annotation (Line(points={{170,50},
          {154,50},{154,48},{126,48},{126,118},{-126,118},{-126,82.8571},{-57.1429,
          82.8571}},           color={0,0,127}));
  connect(ifNotCooling.y, Thermostat.T_set_cooling_room) annotation (Line(
        points={{159,30},{126,30},{126,118},{-126,118},{-126,82.8571},{-57.1429,
          82.8571}},
        color={0,0,127}));
  connect(T_set_heating, Thermostat.T_set_heating_room) annotation (Line(points={{170,110},
          {136,110},{136,126},{-120,126},{-120,94.2857},{-57.1429,94.2857}},
        color={0,0,127}));
  connect(ifNotHeating.y, Thermostat.T_set_heating_room) annotation (Line(
        points={{159,90},{136,90},{136,126},{-120,126},{-120,94.2857},{-57.1429,
          94.2857}}, color={0,0,127}));
  connect(P_elec_cooling, P_elec_cooling)
    annotation (Line(points={{-30,-130},{-30,-130}}, color={0,0,127}));
  connect(HeatPump.cooling, switch_P_cooling.u2) annotation (Line(points={{-14,
          -12},{-14,0},{-48,0},{-48,-78},{-32,-78},{-32,-101},{-31,-101}},
        color={255,0,255}));
  connect(switch_P_cooling.y, P_elec_cooling) annotation (Line(points={{-31,
          -112.5},{-30,-112.5},{-30,-130}}, color={0,0,127}));
  connect(switch_P_heating.y, P_elec_heating) annotation (Line(points={{-69,
          -112.5},{-69,-121.25},{-70,-121.25},{-70,-130}}, color={0,0,127}));
  connect(switch_P_cooling.u2, switch_P_heating.u2) annotation (Line(points={{
          -31,-101},{-31,-78},{-69,-78},{-69,-101}}, color={255,0,255}));
  connect(realExpression.y, switch_P_cooling.u3) annotation (Line(points={{-50,
          -94.6},{-50,-98},{-35,-98},{-35,-101}}, color={0,0,127}));
  connect(realExpression.y, switch_P_heating.u1) annotation (Line(points={{-50,
          -94.6},{-50,-98},{-65,-98},{-65,-101}}, color={0,0,127}));
  connect(P_elec_cooling, W_to_J_cooling.u) annotation (Line(points={{-30,-130},
          {-20,-130},{-20,-87},{-5,-87}}, color={0,0,127}));
  connect(P_elec, W_to_J.u) annotation (Line(points={{-50,-150},{-14,-150},{-14,
          -103},{-5,-103}},
                          color={0,0,127}));
  connect(P_elec_heating, W_to_J_heating.u) annotation (Line(points={{-70,-130},
          {-70,-158},{-10,-158},{-10,-119},{-5,-119}}, color={0,0,127}));
  connect(W_to_J_cooling.y, E_elec_cooling)
    annotation (Line(points={{6.5,-87},{70,-87},{70,-130}}, color={0,0,127}));
  connect(W_to_J.y, E_elec)
    annotation (Line(points={{6.5,-103},{50,-103},{50,-150}},
                                                            color={0,0,127}));
  connect(W_to_J_heating.y, E_elec_heating) annotation (Line(points={{6.5,-119},
          {30,-119},{30,-130}}, color={0,0,127}));
  connect(Thermostat.Tint, HeatPump.T_in) annotation (Line(points={{-31.4286,
          62.8571},{-31.4286,40},{-38,40},{-38,-24}}, color={0,0,127}));
  connect(Thermostat.PLR, HeatPump.part_load_ratio) annotation (Line(points={{-40,62.8571},{-40,
          42},{-52,42},{-52,-48},{-38,-48}}, color={0,0,127}));
  connect(Thermostat.PLR_room_final, splitter1.PLR_room) annotation (Line(
        points={{-22.8571,94.2857},{58,94.2857},{58,-17.2},{87,-17.2}}, color={0,
          0,127}));
  connect(T_ext, HeatPump.T_out) annotation (Line(points={{-172,98},{-166,
          98},{-166,-40},{-38,-40}}, color={0,0,127}));
  connect(Thermostat.OnOff, and_onoff.u1) annotation (Line(points={{-22.8571,85.7143},
          {4,85.7143},{4,24.4}}, color={255,0,255}));
  connect(Thermostat.cooling, HeatPump.cooling) annotation (Line(points={{-22.8571,
          77.1429},{-14,77.1429},{-14,-12}}, color={255,0,255}));
  connect(is_cooling.y, COP_correction_switch.u2)
    annotation (Line(points={{127,-70},{106,-70}}, color={255,0,255}));
  connect(COP_correction_cooling_source.y, COP_correction_switch.u1)
    annotation (Line(points={{125.5,-56},{120,-56},{120,-62},{106,-62}}, color={
          0,0,127}));
  connect(COP_correction_heating_source.y, COP_correction_switch.u3)
    annotation (Line(points={{125.5,-83},{120,-83},{120,-78},{106,-78}}, color={
          0,0,127}));
  connect(HeatPump.Pe_tot, correct_Pelec.u1) annotation (Line(points={{8,-48},{
          72,-48},{72,-62.4},{65.2,-62.4}},
                                         color={0,0,127}));
  connect(COP_correction_switch.y, correct_Pelec.u2) annotation (Line(points={{83,-70},
          {83,-69.6},{65.2,-69.6}},               color={0,0,127}));
  connect(HeatPump.COP_tot, correct_COP.u2) annotation (Line(points={{8,-42},{76,
          -42},{76,-104},{116.4,-104},{116.4,-120.8}}, color={0,0,127}));
  connect(COP_correction_switch.y, correct_COP.u1) annotation (Line(points={{83,-70},
          {80,-70},{80,-100},{123.6,-100},{123.6,-120.8}},      color={0,0,127}));
  connect(correct_COP.y, COP) annotation (Line(points={{120,-134.6},{122,-134.6},
          {122,-134},{150,-134},{150,-150}}, color={0,0,127}));
  connect(correct_Pelec.y, switch_P_heating.u3) annotation (Line(points={{51.4,
          -66},{-73,-66},{-73,-101}},                color={0,0,127}));
  connect(correct_Pelec.y, switch_P_cooling.u1) annotation (Line(points={{51.4,
          -66},{-27,-66},{-27,-101}},                color={0,0,127}));
  connect(correct_Pelec.y, P_elec) annotation (Line(points={{51.4,-66},{-26,-66},
          {-26,-96},{-14,-96},{-14,-150},{-50,-150}},
                                             color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-180,
            -160},{180,160}}), graphics={
        Line(
          points={{-182,-80},{178,-80}},
          color={28,108,200},
          pattern=LinePattern.Dot,
          thickness=1),
        Bitmap(extent={{-178,-40},{-10,135}}, fileName=
              "modelica://BuildSysPro/Resources/Images/HVAC/ExternalUnit.svg"),
        Bitmap(extent={{8,-35},{172,135}},  fileName=
              "modelica://BuildSysPro/Resources/Images/HVAC/InternalUnit.svg"),
        Line(
          points={{0,140},{0,-80}},
          color={28,108,200},
          pattern=LinePattern.Dot,
          thickness=1),
        Text(
          extent={{-140,-50},{-40,-78}},
          textColor={28,108,200},
          textString="Outdoor"),
        Text(
          extent={{40,-50},{120,-78}},
          textColor={28,108,200},
          textString="Indoor"),
        Text(
          extent={{-98,-122},{-82,-136}},
          textColor={28,108,200},
          textString="+"),
        Text(
          extent={{-104,-88},{-78,-112}},
          textColor={28,108,200},
          textString="W"),
        Text(
          extent={{22,-122},{38,-136}},
          textColor={28,108,200},
          textString="+"),
        Text(
          extent={{16,-88},{42,-112}},
          textColor={28,108,200},
          textString="J")}),          Diagram(coordinateSystem(
          preserveAspectRatio=false, extent={{-180,-160},{180,160}}), graphics
        ={
        Rectangle(
          extent={{30,-46},{180,-160}},
          fillColor={170,255,255},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Rectangle(
          extent={{-94,114},{-4,54}},
          fillColor={102,171,255},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Text(
          extent={{-94,112},{-54,102}},
          textColor={0,0,0},
          textStyle={TextStyle.Bold},
          textString="Control"),
        Rectangle(
          extent={{-58,-10},{30,-62}},
          fillColor={213,255,170},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Text(
          extent={{-2,-12},{38,-22}},
          textColor={0,0,0},
          textStyle={TextStyle.Bold},
          textString="HP"),
        Rectangle(
          extent={{-108,-82},{-14,-160}},
          fillColor={255,255,170},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Text(
          extent={{-104,-84},{-80,-94}},
          textColor={0,0,0},
          textStyle={TextStyle.Bold},
          textString="Power"),
        Rectangle(
          extent={{-14,-82},{74,-160}},
          fillColor={170,255,213},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Text(
          extent={{36,-90},{60,-100}},
          textColor={0,0,0},
          textStyle={TextStyle.Bold},
          textString="Energy"),
        Text(
          extent={{128,-84},{176,-102}},
          textColor={0,0,0},
          textStyle={TextStyle.Bold},
          textString="COP correction"),
        Rectangle(
          extent={{30,16},{180,-46}},
          fillColor={255,213,170},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Text(
          extent={{36,14},{84,-4}},
          textColor={0,0,0},
          textStyle={TextStyle.Bold},
          textString="Thermal")}),
    experiment(
      StopTime=86400,
      Interval=1800,
      Tolerance=0.001,
      __Dymola_Algorithm="Dassl"),
    Documentation(info="<html>
<p><i><b>Reversible air-to-air heat pump model with variable speed compressor</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p><b>Heat pump</b></p>
<p>The behavior of the heat pump is based on polynomial formulations derived from experimental measurements on variable-speed devices. Performance coefficients (electrical power, heating and cooling capacities) are defined in dedicated parameter records (e.g., high, medium, or low performance).</p>
<p>Nominal characteristics such as sizing temperatures, nominal capacity, or speed range can be customized when parameter <code>customHP = true</code>.</p>
<p>A corrective coefficient on the COP can be applied via <code>COP_correction_heating</code> and <code>COP_correction_cooling</code> (for example, set 1.25 for a 25&percnt; efficiency increase).</p>
<p><b>Thermostat and control</b></p>
<p>The <b>Thermostat</b> sub-model controls the multi-zone operation of the heat pump. It receives per-room temperature setpoints for heating and cooling together with measured indoor temperatures, computes a proportional load ratio (PLR) for each zone, and determines the overall operating mode:</p>
<ul>
<li><b>Heating mode</b> is selected if at least one room requests heating (PLR &gt; 0).</li>
<li><b>Cooling mode</b> is selected only when no heating demand exists and at least one room requests cooling.</li>
<li>If neither demand is active, the heat pump is switched off.</li>
</ul>
<p>Depending on the <code>monozoneController</code> flag, control operates in:</p>
<ul>
<li><i>Mono-zone</i> mode: only the designated <code>mainRoom</code> drives the heat pump activation.</li>
<li><i>Multi-zone</i> mode: all zones drive the heat pump concurrently.</li>
</ul>
<p>The controller provides heating-over-cooling priority, calculates representative indoor temperature <code>Tint</code> as the average across active zones, and outputs the overall part-load ratio <code>PLR</code>.</p>
<p><b>Splitter (thermal power distribution)</b></p>
<p>The <b>splitter</b> sub-model distributes the total delivered thermal power among the rooms based on two factors:</p>
<ul>
<li>The installed capacity share assigned to each room (<code>internalPowerRate[nbRoom]</code>).</li>
<li>The instantaneous part-load ratio requested by each room (<code>PLR_room[nbRoom]</code>).</li>
</ul>
<p>1. Priority Calculation:</p>
<p>For each room, an allocation coefficient is computed:</p>
<p><code>coef[i] = internalPowerRate[i] * PLR_room[i]</code></p>
<p>2. Normalization:</p>
<p><code>sumCoef = sum(coef)</code></p>
<p>If <code>sumCoef = 0</code>, all outputs are set to zero.</p>
<p>3. Power Allocation:</p>
<p><code>Qint_room[i] = Qint * coef[i] / sumCoef</code></p>
<p><b>Example :</b></p>
<p>Hypotheses :</p>
<ul>
<li>2 rooms,</li>
<li>Power rate in each room: 50&percnt;, 50&percnt;,</li>
<li>Part Load Ratio in each room: 100&percnt;, 50&percnt;,</li>
<li>Total thermal power Qint = 4 kW.</li>
</ul>
<p>Then :</p>
<ul>
<li>coef = {0.5 * 1.0, 0.5 * 0.5} = {0.5, 0.25}</li>
<li>sumCoef = 0.75</li>
<li>Qint_room[1] = 4 * (0.5 / 0.75) = 2.67 kW</li>
<li>Qint_room[2] = 4 * (0.25 / 0.75) = 1.33 kW</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>Select the heat pump performance record via <code>AAHPChoice</code> (e.g., <code>R410A_midPerfAAHP</code>). If customized sizing is required, set <code>customHP = true</code> and adjust <code>Pq_nom</code>, <code>T_cold_source_nom</code>, <code>T_hot_source_nom</code>.</p>
<p>Specify the number of served rooms with <code>nbRoom</code>, the nominal power distribution vector <code>internalPowerRate</code> (summing to 1), and choose between multi-zone or single-zone control via <code>monozoneController</code> and <code>mainRoom</code>.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model by simulation - Cl&eacute;ment FLINOIS 10/2026</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Cl&eacute;ment FLINOIS, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>",
        revisions="<html>
<p>Cl&eacute;ment FLINOIS 10/2026 : Model creation</p>
</html>"));
end HPAirAir;
