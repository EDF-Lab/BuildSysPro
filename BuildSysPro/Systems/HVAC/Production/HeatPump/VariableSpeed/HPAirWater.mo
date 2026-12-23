within BuildSysPro.Systems.HVAC.Production.HeatPump.VariableSpeed;

model HPAirWater "Reversible air-to-water heat pump with variable speed compressor and domestic hot water"
  // ParametersAAHPChoice
  parameter BuildSysPro.Utilities.Records.GenericAWHeatPump AWHPChoice = BuildSysPro.Systems.HVAC.Production.HeatPump.Utilities.Records.R410A_lowPerfAWHP() annotation(
    choicesAllMatching = true);
  parameter BuildSysPro.Utilities.Records.GenericAWHeatPump HPrecord = AWHPChoice;
  parameter Boolean customHP = false "allows to correct nominal heat pump characteristics - false: default heat pump sizing";
  parameter Modelica.Units.SI.Power Pq_nom = HPrecord.Pq_nom "nominal heating power at sizing temperature couple" annotation(
    Dialog(enable = (customHP)));
  parameter Modelica.Units.SI.Temperature T_cold_source_nom = HPrecord.T_cold_source_nom "Cold Source Sizing temperature" annotation(
    Dialog(enable = (customHP)));
  parameter Modelica.Units.SI.Temperature T_hot_source_nom = HPrecord.T_hot_source_nom "Hot Source Sizing temperature" annotation(
    Dialog(enable = (customHP)));
  parameter Real tc_nom = HPrecord.tc_nom "nominal working load of heat pump (often given at 100 %)" annotation(
    Dialog(enable = (customHP)));
  parameter Modelica.Units.SI.Temperature T_coldsource_min = HPrecord.T_coldsource_min "minimum coldsource operating temperature  - for elec. back up" annotation(
    Dialog(enable = (customHP)));
  parameter Modelica.Units.SI.Temperature T_hotsource_maxi = HPrecord.T_hotsource_max "maximum hot source operating temperature  - for elec. back up" annotation(
    Dialog(enable = (customHP)));
  parameter Real COP_correction_heating = 1 "COP multiplier (COP real = COP * COP_correction)" annotation(
    Dialog(enable = (customHP)));
  parameter Real COP_correction_cooling = 1 "COP multiplier (COP real = COP * COP_correction)" annotation(
    Dialog(enable = (customHP)));
  parameter Modelica.Units.SI.Power auxiliaryPower = HPrecord.Pq_aux "auxiliary heating power" annotation(
    Dialog(enable = (customHP)));
  // Internal units
  parameter Integer nbRoom = 1 "Number of room with internal unit" annotation(
    Dialog(group = "Internal units"));
  parameter Real internalPowerRate[nbRoom] = fill(1/nbRoom, nbRoom) "Rate of the installed power in each room. Sum must be equal to 1." annotation(
    Dialog(group = "Internal units"));
  // Control
  // On Off from outside or not
  parameter Boolean externalOnOff = false "Switch to fully externalexternal controlled mode" annotation(
    choices(checkBox = true),
    Dialog(tab = "Control"));
  Modelica.Blocks.Sources.BooleanExpression ifNotExternalOff(y = true) if not externalOnOff "The value has no consideration in Control if the parameter externalOnOff = false" annotation(
    Placement(transformation(extent = {{-144, -162}, {-124, -142}})));
  Modelica.Blocks.Interfaces.BooleanInput OnOffExternal if externalOnOff annotation(
    Placement(transformation(extent = {{-9, -9}, {9, 9}}, rotation = 0, origin = {-171, -151}), iconTransformation(extent = {{-2, 42}, {20, 20}}, rotation = 0, origin = {-178, -160})));
  // Main setup
  parameter Boolean dhw = false "Domestic Hot Water" annotation(
    choices(checkBox = true),
    Dialog(tab = "Control"));
  parameter Boolean heater = true "Maintains indoor temperature over the setpoint" annotation(
    choices(checkBox = true),
    Dialog(tab = "Control"));
  parameter Boolean cooler = false "! This is an Air/Water heat pump ! Maintains indoor temperature under the setpoint" annotation(
    choices(checkBox = true),
    Dialog(tab = "Control"));
  parameter Real K = 10 "Gain of controller [1]" annotation(
    Dialog(tab = "Control"));
  parameter Real Ti = 1 "Time constant of Integrator block [s]" annotation(
    Dialog(tab = "Control"));
  parameter Boolean monozoneController = false "Regulation type. If monozone, the set point temperature if the main room is used to start and stop the heater" annotation(
    Dialog(tab = "Control"));
  parameter Integer mainRoom = 1 "Indice of the room connected to the heater (master)" annotation(
    Dialog(tab = "Control", enable = monozoneController));
  //Auxiliary
  parameter Boolean auxiliary_enabled = false annotation(
    Dialog(tab = "Control", group = "Auxiliary"));
  parameter Real delay_auxiliary = 1800 "Time in seconds at full load before the auxiliary starts" annotation(
    Dialog(tab = "Control", group = "Auxiliary", enable = (auxiliary_enabled)));
  parameter Modelica.Units.SI.TemperatureDifference target_auxiliary = -0.5 "Temperature below setpoint to control auxiliary. If 0, auxiliary will stop the duration of delay_auxiliary as soon as setpoint is reached" annotation(
    Dialog(tab = "Control", group = "Auxiliary", enable = (auxiliary_enabled)));
  // Outdoor Humidity
  //parameter Boolean FixedExtHumidity=true  "True if outdoor air humidity is fixed and configure hereafter. If false, it is provided by an input" annotation (Dialog(tab="Control", group="Humidity"));
  //parameter Real HumidityExt=50  "Outdoor relative humidity in %" annotation (Dialog(tab="Control", group="Humidity", enable=FixedExtHumidity));
  // Indoor Humidity
  parameter Boolean FixedIntHumidity = true "True if indoor air humidity is fixed and configure hereafter. If false, it is provided by an input" annotation(
    Dialog(tab = "Control", group = "Humidity"));
  parameter Real HumidityInt = 50 "Indoor relative humidity in %" annotation(
    Dialog(tab = "Control", group = "Humidity", enable = FixedIntHumidity));
  Modelica.Blocks.Sources.RealExpression ifFixedIntHumidity(y = HumidityInt) if FixedIntHumidity "The value has no consideration in Control if the parameter FixedIntHumidity = false" annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {10, 150})));
  Modelica.Blocks.Interfaces.RealInput Hum_in if not FixedIntHumidity "Indoor humidity [%]" annotation(
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 90, origin = {30, 150}), iconTransformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {30, 130})));
  // Setpoint Domestic Hot Water
  parameter Boolean is_T_set_DHW_cst = true annotation(
    Dialog(tab = "Control", group = "Water tank", enable = dhw));
  parameter Real T_set_DHW_cst = 55 + 273.15 "Water storage set point" annotation(
    Dialog(tab = "Control", group = "Water tank", enable = dhw and is_T_set_DHW_cst));
  parameter Boolean hotWaterAuthorizedPeriods = false "Hot water authorization periods" annotation(
    Dialog(tab = "Control", group = "Water tank", enable = dhw));
  parameter Real PLR_dhw = 0.8 "Partial Load Ratio when hot water is heated" annotation(
    Dialog(tab = "Control", group = "Water tank", enable = dhw));
  parameter Modelica.Units.SI.TemperatureDifference waterTempHysteresis = 10 "Water storage set point hysteresis" annotation(
    Dialog(tab = "Control", group = "Water tank", enable = dhw));
  // Heat Curve
  parameter Boolean is_T_water_out_cst = true annotation(
    Dialog(tab = "Control", group = "Water Temperature"));
  parameter Modelica.Units.SI.Temperature T_water_out_cst = 55 + 273.15 annotation(
    Dialog(tab = "Control", group = "Water Temperature", enable = is_T_water_out_cst));
  parameter Modelica.Units.SI.Temperature T_water_out_max = 55 + 273.15 annotation(
    Dialog(tab = "Control", group = "Water Temperature", enable = not is_T_water_out_cst));
  parameter Modelica.Units.SI.Temperature T_water_out_min = 35 + 273.15 annotation(
    Dialog(tab = "Control", group = "Water Temperature", enable = not is_T_water_out_cst));
  parameter Modelica.Units.SI.Temperature Text_min = -7 + 273.15 annotation(
    Dialog(tab = "Control", group = "Water Temperature", enable = not is_T_water_out_cst));
  parameter Modelica.Units.SI.Temperature Text_max = 7 + 273.15 annotation(
    Dialog(tab = "Control", group = "Water Temperature", enable = not is_T_water_out_cst));
  Modelica.Blocks.Interfaces.RealInput T_DHW if dhw "Measured temperature of the DHW [K]" annotation(
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 90, origin = {52, 150}), iconTransformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {90, 130})));
  // Indoor Temperature
  Modelica.Blocks.Interfaces.RealInput T_set_heating[nbRoom] if heater "Setpoint indoor air temperature for heating [K]" annotation(
    Placement(transformation(extent = {{180, 100}, {160, 120}}), iconTransformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin = {170, 50})));
  Modelica.Blocks.Sources.RealExpression ifNotHeating[nbRoom](each y = -999) if not heater "The value has no consideration in Control if the parameter heater = true" annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin = {170, 90})));
  Modelica.Blocks.Interfaces.RealInput T_set_cooling[nbRoom] if cooler "Setpoint indoor air temperature for cooling [K]" annotation(
    Placement(transformation(extent = {{180, 40}, {160, 60}}), iconTransformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin = {170, 10})));
  Modelica.Blocks.Sources.RealExpression ifNotCooling[nbRoom](each y = 999) if not cooler "The value has no consideration in Control if the parameter cooler = true" annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin = {170, 30})));
  Modelica.Blocks.Interfaces.RealInput T_ext "Outdoor air temperature [K]" annotation(
    Placement(transformation(extent = {{-182, 88}, {-162, 108}}), iconTransformation(extent = {{-180, 80}, {-160, 100}})));
  BaseClasses.HeatTransfer.Interfaces.HeatPort_b Q_int[nbRoom] "Indoor heat port [W, °K]" annotation(
    Placement(transformation(extent = {{160, -20}, {180, 0}}), iconTransformation(extent = {{160, -60}, {180, -40}})));
  Modelica.Blocks.Interfaces.RealOutput Q_ext "Outdoor heat port [W]" annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin = {-170, -74}), iconTransformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin = {-170, -74})));
  Modelica.Blocks.Interfaces.RealOutput P_elec "Electrical power [W]" annotation(
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 90, origin = {-50, -150}), iconTransformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {-108, -130})));
  Modelica.Blocks.Interfaces.RealOutput E_elec "Energy consumption [J]" annotation(
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 90, origin = {20, -150}), iconTransformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {-52, -130})));
  Modelica.Blocks.Interfaces.RealOutput COP "COP total of the heat pump" annotation(
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 90, origin = {90, -152}), iconTransformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {70, -152})));
  Components.Partial_HPgeneric HeatPump(HPrecord = HPrecord, customHP = customHP, T_cold_source_nom = T_cold_source_nom, T_hot_source_nom = T_hot_source_nom, tc_nom = tc_nom, Pq_nom = Pq_nom) annotation(
    Placement(transformation(extent = {{-34, -56}, {6, -16}})),
    __Dymola_choicesAllMatching = true);
  Modelica.Blocks.Continuous.Integrator W_to_J annotation(
    Placement(transformation(extent = {{-10, -140}, {10, -120}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow to_Q_int[nbRoom] annotation(
    Placement(transformation(extent = {{10, 10}, {-10, -10}}, rotation = 180, origin = {134, -30})));
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor T_int[nbRoom] annotation(
    Placement(transformation(origin = {140, 0}, extent = {{10, -10}, {-10, 10}}, rotation = 0)));
  Components.thermostat Thermostat(nbRoom = nbRoom, Ti = Ti, monozoneController = monozoneController, mainRoom = mainRoom, K = K) annotation(
    Placement(transformation(extent = {{-62, 54}, {-22, 94}})));
  Components.splitter splitter1(nbRoom = nbRoom, internalPowerRate = internalPowerRate) annotation(
    Placement(transformation(extent = {{82, -34}, {112, -2}})));
  Modelica.Blocks.Logical.And and1 annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 270, origin = {0, 6})));
  Components.control_dhw control_dhw(nbRoom = nbRoom, waterTempHysteresis = waterTempHysteresis, PLR_dhw = PLR_dhw) annotation(
    Placement(transformation(extent = {{2, 52}, {42, 92}})));
  Modelica.Blocks.Interfaces.BooleanInput OnOffDHW if hotWaterAuthorizedPeriods annotation(
    Placement(transformation(extent = {{-9, -9}, {9, 9}}, rotation = 270, origin = {153, 151}), iconTransformation(extent = {{-2, 42}, {20, 20}}, rotation = 270, origin = {100, 138})));
  Modelica.Blocks.Sources.BooleanExpression ifNotDHWPeriods(y = if dhw then true else false) if not hotWaterAuthorizedPeriods "The value has no consideration in Control if the parameter hotWaterAuthorizedPeriods = false" annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {170, 150})));
  Modelica.Blocks.Logical.Switch switchDHWAux annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 0, origin = {138, -70})));
  Modelica.Blocks.Sources.RealExpression realExpression annotation(
    Placement(transformation(extent = {{90, -88}, {110, -68}})));
  Modelica.Blocks.Interfaces.RealOutput Q_DHW if dhw annotation(
    Placement(transformation(extent = {{160, -80}, {180, -60}})));
  Modelica.Blocks.Sources.RealExpression ifDHW(y = 273.15 + 99) if not dhw "The value has no consideration in Control if the parameter dhw = false" annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {72, 150})));
  Components.heatCurve T_water_out(is_T_water_out_cst = is_T_water_out_cst, T_water_out_cst = T_water_out_cst, T_water_out_max = T_water_out_max, T_water_out_min = T_water_out_min, Text_min = Text_min, Text_max = Text_max) annotation(
    Placement(transformation(extent = {{-112, -28}, {-92, -8}})));
  Modelica.Blocks.Math.Add add annotation(
    Placement(transformation(extent = {{60, -30}, {74, -16}})));
  Modelica.Blocks.Math.Gain gain(k(unit = "W") = auxiliaryPower) annotation(
    Placement(transformation(extent = {{-20, -70}, {-10, -60}})));
  Modelica.Blocks.Math.Add add1 annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 270, origin = {-33, -115})));
  Modelica.Blocks.Logical.Switch switchDHWTin annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 0, origin = {-70, -6})));
  Modelica.Blocks.Sources.RealExpression ifFixedSetpointDHW(y = T_set_DHW_cst) if is_T_set_DHW_cst "The value has no consideration in Control if the parameter is_T_set_DHW_cst = false" annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {128, 150})));
  Modelica.Blocks.Interfaces.RealInput T_setpoint_DHW if not is_T_set_DHW_cst "Setpoint temperature of the DHW [K]" annotation(
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 90, origin = {108, 150}), iconTransformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {88, 150})));
  Modelica.Blocks.Logical.Switch COP_correction_switch annotation(
    Placement(transformation(extent = {{94, -120}, {74, -100}})));
  Modelica.Blocks.Sources.RealExpression COP_correction_heating_source(y = COP_correction_heating) annotation(
    Placement(transformation(extent = {{168, -132}, {118, -114}})));
  Modelica.Blocks.Sources.RealExpression COP_correction_cooling_source(y = COP_correction_cooling) annotation(
    Placement(transformation(extent = {{168, -106}, {118, -86}})));
  Modelica.Blocks.Sources.BooleanExpression is_cooling(y = HeatPump.cooling) annotation(
    Placement(transformation(extent = {{138, -120}, {118, -100}})));
  Modelica.Blocks.Math.Division correct_Pelec annotation(
    Placement(transformation(extent = {{54, -104}, {42, -92}})));
  Modelica.Blocks.Math.Product correct_COP annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 270, origin = {66, -128})));
equation
  connect(Q_ext, Q_ext) annotation(
    Line(points = {{-170, -74}, {-170, -74}}, color = {191, 0, 0}));
  connect(W_to_J.y, E_elec) annotation(
    Line(points = {{11, -130}, {20, -130}, {20, -150}}, color = {0, 0, 127}));
  connect(Q_int, T_int.port) annotation(
    Line(points = {{170, -10}, {150, -10}, {150, 0}}, color = {191, 0, 0}));
  connect(to_Q_int.port, Q_int) annotation(
    Line(points = {{144, -30}, {170, -30}, {170, -10}}, color = {191, 0, 0}));
  connect(splitter1.Qint_room, to_Q_int.Q_flow) annotation(
    Line(points = {{109, -18}, {118, -18}, {118, -30}, {124, -30}}, color = {0, 0, 127}));
  connect(HeatPump.Pq_OutdoorUnit, Q_ext) annotation(
    Line(points = {{8, -36}, {10, -36}, {10, -74}, {-170, -74}}, color = {0, 0, 127}));
  connect(ifFixedIntHumidity.y, HeatPump.h_rel_indoor) annotation(
    Line(points = {{10, 139}, {10, 134}, {-154, 134}, {-154, -32}, {-38, -32}}, color = {0, 0, 127}));
  connect(Hum_in, HeatPump.h_rel_indoor) annotation(
    Line(points = {{30, 150}, {30, 134}, {-154, 134}, {-154, -32}, {-38, -32}}, color = {0, 0, 127}));
  connect(ifNotExternalOff.y, and1.u2) annotation(
    Line(points = {{-123, -152}, {-118, -152}, {-118, 12}, {-10, 12}, {-10, 18}, {-4.8, 18}, {-4.8, 13.2}}, color = {255, 0, 255}));
  connect(and1.y, HeatPump.OnOff) annotation(
    Line(points = {{0, -0.6}, {0, -4}, {-6, -4}, {-6, -12}}, color = {255, 0, 255}));
  connect(OnOffExternal, and1.u2) annotation(
    Line(points = {{-171, -151}, {-154, -151}, {-154, -138}, {-118, -138}, {-118, 12}, {-10, 12}, {-10, 18}, {-4.8, 18}, {-4.8, 13.2}}, color = {255, 0, 255}));
  connect(Thermostat.PLR_room_final, control_dhw.PLR_room_from_thermostat) annotation(
    Line(points = {{-24.8571, 88.2857}, {-10, 88.2857}, {-10, 83.1111}, {4, 83.1111}}, color = {0, 0, 127}));
  connect(Thermostat.OnOff, control_dhw.OnOff_from_thermostat) annotation(
    Line(points = {{-24.8571, 79.7143}, {-10, 79.7143}, {-10, 76.6667}, {4, 76.6667}}, color = {255, 0, 255}));
  connect(Thermostat.cooling, control_dhw.cooling_from_thermostat) annotation(
    Line(points = {{-24.8571, 71.1429}, {-4, 71.1429}, {-4, 72}, {4, 72}}, color = {255, 0, 255}));
  connect(control_dhw.OnOff, and1.u1) annotation(
    Line(points = {{39.5556, 70.4444}, {56, 70.4444}, {56, 26}, {0, 26}, {0, 13.2}}, color = {255, 0, 255}));
  connect(control_dhw.cooling, HeatPump.cooling) annotation(
    Line(points = {{39.5556, 66}, {54, 66}, {54, 30}, {-14, 30}, {-14, -12}}, color = {255, 0, 255}));
  connect(control_dhw.dhw, HeatPump.Hyst) annotation(
    Line(points = {{39.5556, 61.3333}, {48, 61.3333}, {48, 32}, {-22, 32}, {-22, -12}}, color = {255, 0, 255}));
  connect(T_DHW, control_dhw.T_DHW) annotation(
    Line(points = {{52, 150}, {52, 120}, {12, 120}, {12, 106}, {12.4444, 106}, {12.4444, 90.4444}}, color = {0, 0, 127}));
  connect(control_dhw.PLR_room, splitter1.PLR_room) annotation(
    Line(points = {{39.5556, 74.6667}, {70, 74.6667}, {70, -5.2}, {85, -5.2}}, color = {0, 0, 127}));
  connect(OnOffDHW, control_dhw.OnOffDHW) annotation(
    Line(points = {{153, 151}, {153, 138}, {152, 138}, {152, 126}, {144, 126}, {144, 112}, {26.4444, 112}, {26.4444, 89.7778}}, color = {255, 0, 255}));
  connect(ifNotDHWPeriods.y, control_dhw.OnOffDHW) annotation(
    Line(points = {{170, 139}, {170, 126}, {144, 126}, {144, 112}, {26, 112}, {26, 98}, {26.4444, 98}, {26.4444, 89.7778}}, color = {255, 0, 255}));
  connect(realExpression.y, switchDHWAux.u3) annotation(
    Line(points = {{111, -78}, {126, -78}}, color = {0, 0, 127}));
  connect(HeatPump.Pq_IndoorUnit_tot, switchDHWAux.u1) annotation(
    Line(points = {{8, -24}, {50, -24}, {50, -44}, {88, -44}, {88, -62}, {126, -62}}, color = {0, 0, 127}));
  connect(control_dhw.dhw, switchDHWAux.u2) annotation(
    Line(points = {{39.5556, 61.3333}, {50, 61.3333}, {50, -48}, {118, -48}, {118, -70}, {126, -70}}, color = {255, 0, 255}));
  connect(switchDHWAux.y, Q_DHW) annotation(
    Line(points = {{149, -70}, {170, -70}}, color = {0, 0, 127}));
  connect(Thermostat.PLR, control_dhw.PLR_from_thermostat) annotation(
    Line(points = {{-42, 56.8571}, {-42, 48}, {-14, 48}, {-14, 65.3333}, {4, 65.3333}}, color = {0, 0, 127}));
  connect(T_set_heating, Thermostat.T_set_heating_room) annotation(
    Line(points = {{170, 110}, {-110, 110}, {-110, 88.2857}, {-59.1429, 88.2857}}, color = {0, 0, 127}));
  connect(ifNotHeating.y, Thermostat.T_set_heating_room) annotation(
    Line(points = {{159, 90}, {146, 90}, {146, 110}, {-110, 110}, {-110, 88.2857}, {-59.1429, 88.2857}}, color = {0, 0, 127}));
  connect(T_set_cooling, Thermostat.T_set_cooling_room) annotation(
    Line(points = {{170, 50}, {140, 50}, {140, 108}, {-108, 108}, {-108, 76.8571}, {-59.1429, 76.8571}}, color = {0, 0, 127}));
  connect(ifNotCooling.y, Thermostat.T_set_cooling_room) annotation(
    Line(points = {{159, 30}, {140, 30}, {140, 108}, {-108, 108}, {-108, 76.8571}, {-59.1429, 76.8571}}, color = {0, 0, 127}));
  connect(T_int.T, Thermostat.Tint_room) annotation(
    Line(points = {{129, 0}, {122, 0}, {122, 106}, {-106, 106}, {-106, 59.7143}, {-59.1429, 59.7143}}, color = {0, 0, 127}));
  connect(ifDHW.y, control_dhw.T_DHW) annotation(
    Line(points = {{72, 139}, {72, 120}, {12.4444, 120}, {12.4444, 90.4444}}, color = {0, 0, 127}));
  connect(T_ext, T_water_out.Text) annotation(
    Line(points = {{-172, 98}, {-170, 98}, {-170, -40}, {-120, -40}, {-120, -13.7}, {-110.5, -13.7}}, color = {0, 0, 127}));
  connect(add.y, splitter1.Qint) annotation(
    Line(points = {{74.7, -23}, {78, -24.4}, {85, -24.4}}, color = {0, 0, 127}));
  connect(HeatPump.Pq_IndoorUnit_tot, add.u2) annotation(
    Line(points = {{8, -24}, {50, -24}, {50, -27.2}, {58.6, -27.2}}, color = {0, 0, 127}));
  connect(gain.y, add.u1) annotation(
    Line(points = {{-9.5, -65}, {22, -65}, {22, -22}, {54, -22}, {54, -18.8}, {58.6, -18.8}}, color = {0, 0, 127}));
  connect(Thermostat.PLR_aux, gain.u) annotation(
    Line(points = {{-50.2857, 56.5714}, {-50.2857, -65}, {-21, -65}}, color = {0, 0, 127}));
  connect(gain.y, add1.u2) annotation(
    Line(points = {{-9.5, -65}, {-10, -65}, {-10, -66}, {2, -66}, {2, -78}, {-37.2, -78}, {-37.2, -106.6}}, color = {0, 0, 127}));
  connect(add1.y, P_elec) annotation(
    Line(points = {{-33, -122.7}, {-34, -122.7}, {-34, -130}, {-50, -130}, {-50, -150}}, color = {0, 0, 127}));
  connect(add1.y, W_to_J.u) annotation(
    Line(points = {{-33, -122.7}, {-33, -130}, {-12, -130}}, color = {0, 0, 127}));
  connect(T_water_out.T_water_out, switchDHWTin.u3) annotation(
    Line(points = {{-92.9, -13.7}, {-88, -13.7}, {-88, -14}, {-82, -14}}, color = {0, 0, 127}));
  connect(control_dhw.dhw, switchDHWTin.u2) annotation(
    Line(points = {{39.5556, 61.3333}, {48, 61.3333}, {48, 36}, {-90, 36}, {-90, -6}, {-82, -6}}, color = {255, 0, 255}));
  connect(T_DHW, switchDHWTin.u1) annotation(
    Line(points = {{52, 150}, {52, 120}, {-152, 120}, {-152, 2}, {-82, 2}}, color = {0, 0, 127}));
  connect(ifDHW.y, switchDHWTin.u1) annotation(
    Line(points = {{72, 139}, {72, 120}, {-152, 120}, {-152, 2}, {-82, 2}}, color = {0, 0, 127}));
  connect(T_ext, HeatPump.T_out) annotation(
    Line(points = {{-172, 98}, {-170, 98}, {-170, -40}, {-38, -40}}, color = {0, 0, 127}));
  connect(control_dhw.PLR, HeatPump.part_load_ratio) annotation(
    Line(points = {{17.3333, 54.2222}, {17.3333, 44}, {-56, 44}, {-56, -48}, {-38, -48}}, color = {0, 0, 127}));
  connect(switchDHWTin.y, HeatPump.T_in) annotation(
    Line(points = {{-59, -6}, {-38, -6}, {-38, -24}}, color = {0, 0, 127}));
  connect(T_setpoint_DHW, control_dhw.T_setpoint_DHW) annotation(
    Line(points = {{108, 150}, {108, 116}, {18.6667, 116}, {18.6667, 90.2222}}, color = {0, 0, 127}));
  connect(ifFixedSetpointDHW.y, control_dhw.T_setpoint_DHW) annotation(
    Line(points = {{128, 139}, {128, 116}, {18.6667, 116}, {18.6667, 90.2222}}, color = {0, 0, 127}));
  connect(is_cooling.y, COP_correction_switch.u2) annotation(
    Line(points = {{117, -110}, {96, -110}}, color = {255, 0, 255}));
  connect(HeatPump.Pe_tot, correct_Pelec.u1) annotation(
    Line(points = {{8, -48}, {36, -48}, {36, -78}, {60, -78}, {60, -94.4}, {55.2, -94.4}}, color = {0, 0, 127}));
  connect(correct_Pelec.y, add1.u1) annotation(
    Line(points = {{41.4, -98}, {-28.8, -98}, {-28.8, -106.6}}, color = {0, 0, 127}));
  connect(COP_correction_switch.y, correct_Pelec.u2) annotation(
    Line(points = {{73, -110}, {60, -110}, {60, -102}, {58, -102}, {58, -101.6}, {55.2, -101.6}}, color = {0, 0, 127}));
  connect(correct_COP.y, COP) annotation(
    Line(points = {{66, -134.6}, {66, -136}, {90, -136}, {90, -152}}, color = {0, 0, 127}));
  connect(COP_correction_switch.y, correct_COP.u1) annotation(
    Line(points = {{73, -110}, {69.6, -110}, {69.6, -120.8}}, color = {0, 0, 127}));
  connect(HeatPump.COP_tot, correct_COP.u2) annotation(
    Line(points = {{8, -42}, {46, -42}, {46, -56}, {62.4, -56}, {62.4, -120.8}}, color = {0, 0, 127}));
  connect(COP_correction_cooling_source.y, COP_correction_switch.u1) annotation(
    Line(points = {{115.5, -96}, {110, -96}, {110, -102}, {96, -102}}, color = {0, 0, 127}));
  connect(COP_correction_heating_source.y, COP_correction_switch.u3) annotation(
    Line(points = {{115.5, -123}, {110, -123}, {110, -118}, {96, -118}}, color = {0, 0, 127}));
  annotation(
    Icon(coordinateSystem(preserveAspectRatio = false, extent = {{-180, -160}, {180, 160}}), graphics = {Line(points = {{-180, -100}, {180, -100}}, color = {28, 108, 200}, pattern = LinePattern.Dot, thickness = 1), Bitmap( extent = {{-175, -50}, {-5, 135}}, fileName = "modelica://BuildSysPro/Resources/Images/HVAC/ExternalUnit.svg"), Line(points = {{0, 140}, {0, -100}}, color = {28, 108, 200}, pattern = LinePattern.Dot, thickness = 1), Text(textColor = {28, 108, 200}, extent = {{-140, -60}, {-40, -100}}, textString = "Outdoor"), Text(textColor = {28, 108, 200}, extent = {{40, -60}, {120, -100}}, textString = "Indoor"), Bitmap(extent = {{15, -50}, {145, 135}}, fileName = "modelica://BuildSysPro/Resources/Images/HVAC/WaterHeater.svg")}),
    Diagram(coordinateSystem(preserveAspectRatio = false, extent = {{-180, -160}, {180, 160}}), graphics = {Rectangle(extent = {{-102, 104}, {64, 42}}, fillColor = {102, 171, 255}, fillPattern = FillPattern.Solid, pattern = LinePattern.None), Text(extent = {{-102, 102}, {-62, 92}}, textColor = {0, 0, 0}, textStyle = {TextStyle.Bold}, textString = "Control"), Rectangle(extent = {{-52, -6}, {36, -58}}, fillColor = {213, 255, 170}, fillPattern = FillPattern.Solid, pattern = LinePattern.None), Text(extent = {{4, -8}, {44, -18}}, textColor = {0, 0, 0}, textStyle = {TextStyle.Bold}, textString = "HP"), Rectangle(extent = {{-52, -58}, {180, -84}}, fillColor = {255, 170, 170}, fillPattern = FillPattern.Solid, pattern = LinePattern.None), Text(extent = {{2, -72}, {42, -82}}, textColor = {0, 0, 0}, textStyle = {TextStyle.Bold}, textString = "DHW"), Rectangle(extent = {{-74, -108}, {-16, -160}}, fillColor = {255, 255, 170}, fillPattern = FillPattern.Solid, pattern = LinePattern.None), Text(extent = {{-70, -112}, {-46, -122}}, textColor = {0, 0, 0}, textStyle = {TextStyle.Bold}, textString = "Power"), Rectangle(extent = {{-16, -108}, {42, -160}}, fillColor = {170, 255, 213}, fillPattern = FillPattern.Solid, pattern = LinePattern.None), Text(extent = {{14, -110}, {38, -120}}, textColor = {0, 0, 0}, textStyle = {TextStyle.Bold}, textString = "Energy"), Rectangle(extent = {{42, -84}, {180, -160}}, fillColor = {170, 255, 255}, fillPattern = FillPattern.Solid, pattern = LinePattern.None), Text(extent = {{126, -142}, {174, -160}}, textColor = {0, 0, 0}, textStyle = {TextStyle.Bold}, textString = "COP correction"), Rectangle(extent = {{-136, 30}, {-50, -40}}, fillColor = {215, 215, 215}, fillPattern = FillPattern.Solid, pattern = LinePattern.None), Text(extent = {{-132, 28}, {-92, 18}}, textColor = {0, 0, 0}, textStyle = {TextStyle.Bold}, textString = "Heating T°"), Rectangle(extent = {{36, 18}, {174, -56}}, fillColor = {255, 213, 170}, fillPattern = FillPattern.Solid, pattern = LinePattern.None), Text(extent = {{54, 18}, {102, 0}}, textColor = {0, 0, 0}, textStyle = {TextStyle.Bold}, textString = "Thermal")}),
    experiment(StopTime = 86400, Interval = 1800, Tolerance = 0.001, __Dymola_Algorithm = "Dassl"),
    Documentation(info = "<html>
<p><i><b>Reversible air-to-water heat pump model with variable speed compressor and domestic hot water</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p><b>Heat pump</b></p>
<p>The behavior of the heat pump is based on polynomial formulations derived from experimental measurements on variable-speed devices. Performance coefficients (electrical power, heating and cooling capacities) are defined in dedicated parameter records (e.g., high, medium, or low performance).</p>
<p>Nominal characteristics such as sizing temperatures, nominal capacity, or speed range can be customized when parameter <code>customHP = true</code>.</p>
<p>A corrective coefficient on the COP can be applied via <code>COP_correction_heating</code> and <code>COP_correction_cooling</code> (for example, set 1.25 for a 25&percnt; efficiency increase).</p>
<p><b>Domestic Hot Water (DHW) management</b></p>
<p>This sub-model arbitrates between Domestic Hot Water production and space heating/cooling. The hot water storage tank is regulated with hysteresis: when the DHW lower temperature threshold is reached, hot water production starts regardless of space heating demand. It stops once the upper temperature threshold is reached, returning control to the thermostat.</p>
<p>During DHW charging, space heating is interrupted and the heat pump operates at a fixed part-load ratio (<code>tc_DHW</code>).</p>
<p><b>Heating curve (water supply temperature)</b></p>
<p>The <b>heatCurve</b> sub-model computes the supply water temperature based on outdoor air temperature to balance efficiency and comfort:</p>
<ul>
<li><b>Constant Temperature Mode:</b> when <code>is_T_water_out_cst = true</code>, the model outputs a fixed supply temperature defined by <code>T_water_out_cst</code>.</li>
<li><b>Variable Temperature Mode:</b> when <code>is_T_water_out_cst = false</code>, supply temperature follows a linear climate curve defined by <code>T_water_out_max</code>, <code>T_water_out_min</code>, <code>Text_min</code>, and <code>Text_max</code>:
  <ul>
  <li>If outdoor temperature &le; <code>Text_min</code>, supply temperature is capped at <code>T_water_out_max</code>.</li>
  <li>If outdoor temperature &ge; <code>Text_max</code>, supply temperature is set to <code>T_water_out_min</code>.</li>
  <li>In between, linear interpolation is applied.</li>
  </ul>
</li>
</ul>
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
<p>The controller provides heating-over-cooling priority and outputs the overall part-load ratio <code>PLR</code>.</p>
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
<p>Select the heat pump performance record via <code>AWHPChoice</code> (e.g., <code>R410A_lowPerfAWHP</code>). Set <code>customHP = true</code> to adjust nominal parameters if necessary.</p>
<p>Configure DHW temperature setpoint via <code>ifFixedSetpointDHW</code> and <code>T_setpoint_DHW</code>, as well as heating curve settings (<code>is_T_water_out_cst</code>, <code>T_water_out_max</code>, <code>T_water_out_min</code>, <code>Text_min</code>, <code>Text_max</code>).</p>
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
</html>", revisions = "<html>
<p>Cl&eacute;ment FLINOIS 10/2026 : Model creation</p>
</html>"));
end HPAirWater;