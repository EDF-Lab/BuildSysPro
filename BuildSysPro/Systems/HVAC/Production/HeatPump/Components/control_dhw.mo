within BuildSysPro.Systems.HVAC.Production.HeatPump.Components;
model control_dhw
  parameter Integer nbRoom=1 "Number of room with internal unit";
  parameter Modelica.Units.SI.TemperatureDifference waterTempHysteresis=5
    "Water storage set point hysteresis";
  parameter Real PLR_dhw = 0.5 "Partial Load Ratio when hot water is heated";


  Modelica.Blocks.Interfaces.RealInput PLR_room_from_thermostat[nbRoom]
    "Setpoint temperature"
    annotation (Placement(transformation(extent={{-182,80},{-142,120}})));
  Modelica.Blocks.Interfaces.BooleanOutput OnOff
                                                annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=0,
        origin={158,-14})));
  Modelica.Blocks.Interfaces.BooleanOutput cooling
                                                  annotation (
      Placement(transformation(extent={{-20,-20},{20,20}}, rotation=0,   origin={158,-54})));
  Modelica.Blocks.Interfaces.RealInput T_DHW "Measured temperature" annotation
    (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-86,166})));
  Modelica.Blocks.Interfaces.RealOutput PLR "Setpoint temperature" annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-42,-160})));
  Modelica.Blocks.Interfaces.RealOutput PLR_room[nbRoom] "Setpoint temperature"
    annotation (Placement(transformation(extent={{138,4},{178,44}})));


  Modelica.Blocks.Interfaces.BooleanInput cooling_from_thermostat annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=0,
        origin={-162,0})));
  Modelica.Blocks.Interfaces.BooleanInput OnOff_from_thermostat annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=0,
        origin={-162,42})));
  Modelica.Blocks.Interfaces.RealInput PLR_from_thermostat
    "Setpoint temperature" annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=0,
        origin={-162,-60})));
  Modelica.Blocks.Interfaces.BooleanOutput dhw annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=0,
        origin={158,-96})));
  Modelica.Blocks.Interfaces.BooleanInput OnOffDHW annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={40,160})));
  Modelica.Blocks.Logical.LogicalSwitch logicalSwitchOnOff annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={60,42})));
  Modelica.Blocks.Logical.Switch switchPLR annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={62,-26})));
  Modelica.Blocks.Logical.LogicalSwitch logicalSwitchCooling annotation (
      Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={62,10})));
  Modelica.Blocks.Logical.OnOffController
                                     onOffController(bandwidth=
        waterTempHysteresis)                    annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-66,104})));


  Modelica.Blocks.Sources.BooleanExpression OnOff_dhw(y=true)
    annotation (Placement(transformation(extent={{12,40},{32,60}})));
  Modelica.Blocks.Sources.BooleanExpression cooling_dhw(y=false)
    annotation (Placement(transformation(extent={{14,8},{34,28}})));
  Modelica.Blocks.Sources.RealExpression realExpression(y=PLR_dhw)
    annotation (Placement(transformation(extent={{6,-32},{40,-8}})));
  Modelica.Blocks.Logical.And and1
    annotation (Placement(transformation(extent={{-28,102},{-8,122}})));
  Modelica.Blocks.Logical.Switch switchPLRroom[nbRoom] annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={60,76})));
  Modelica.Blocks.Sources.RealExpression realExpressionPLRroom[nbRoom]
    annotation (Placement(transformation(extent={{-40,74},{-20,94}})));
  Modelica.Blocks.Routing.BooleanReplicator booleanReplicator(nout=nbRoom)
    annotation (Placement(transformation(extent={{14,66},{32,86}})));
  Modelica.Blocks.Interfaces.RealInput T_setpoint_DHW "Setpoint temperature"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-30,164})));
equation
  connect(T_DHW, onOffController.u)
    annotation (Line(points={{-86,166},{-86,98},{-78,98}}, color={0,0,127}));
  connect(OnOff_from_thermostat, logicalSwitchOnOff.u3) annotation (Line(points
        ={{-162,42},{-40,42},{-40,64},{-4,64},{-4,34},{48,34}}, color={255,0,255}));
  connect(OnOff_dhw.y, logicalSwitchOnOff.u1)
    annotation (Line(points={{33,50},{48,50}}, color={255,0,255}));
  connect(cooling_from_thermostat, logicalSwitchCooling.u3) annotation (Line(
        points={{-162,0},{42,0},{42,2},{50,2}}, color={255,0,255}));
  connect(cooling_dhw.y, logicalSwitchCooling.u1)
    annotation (Line(points={{35,18},{50,18}}, color={255,0,255}));
  connect(logicalSwitchOnOff.y, OnOff) annotation (Line(points={{71,42},{132,42},
          {132,-14},{158,-14}}, color={255,0,255}));
  connect(logicalSwitchCooling.y, cooling) annotation (Line(points={{73,10},{128,
          10},{128,-54},{158,-54}}, color={255,0,255}));
  connect(PLR_from_thermostat, switchPLR.u3) annotation (Line(points={{-162,-60},
          {-104,-60},{-104,-36},{42,-36},{42,-34},{50,-34}}, color={0,0,127}));
  connect(switchPLR.y, PLR) annotation (Line(points={{73,-26},{80,-26},{80,-106},
          {-42,-106},{-42,-160}},color={0,0,127}));
  connect(realExpression.y, switchPLR.u1)
    annotation (Line(points={{41.7,-20},{46,-20},{46,-18},{50,-18}},
                                                  color={0,0,127}));
  connect(OnOffDHW, and1.u1) annotation (Line(points={{40,160},{40,132},{-34,
          132},{-34,112},{-30,112}},                color={255,0,255}));
  connect(and1.y, dhw) annotation (Line(points={{-7,112},{-6,112},{-6,-96},{158,
          -96}}, color={255,0,255}));
  connect(logicalSwitchCooling.u2, and1.y) annotation (Line(points={{50,10},{-7,
          10},{-7,112}},       color={255,0,255}));
  connect(logicalSwitchOnOff.u2, and1.y) annotation (Line(points={{48,42},{-7,42},
          {-7,112}},           color={255,0,255}));
  connect(switchPLR.u2, and1.y) annotation (Line(points={{50,-26},{-7,-26},{-7,112}},
                      color={255,0,255}));
  connect(PLR_room_from_thermostat, switchPLRroom.u3) annotation (Line(points={{
          -162,100},{-100,100},{-100,68},{48,68}}, color={0,0,127}));
  connect(switchPLRroom.y, PLR_room)
    annotation (Line(points={{71,76},{158,76},{158,24}}, color={0,0,127}));
  connect(realExpressionPLRroom.y, switchPLRroom.u1)
    annotation (Line(points={{-19,84},{48,84}}, color={0,0,127}));
  connect(booleanReplicator.y, switchPLRroom.u2)
    annotation (Line(points={{32.9,76},{48,76}}, color={255,0,255}));
  connect(and1.y, booleanReplicator.u) annotation (Line(points={{-7,112},{-6,
          112},{-6,76},{12.2,76}},
                              color={255,0,255}));
  connect(T_setpoint_DHW, onOffController.reference) annotation (Line(points={{
          -30,164},{-38,164},{-38,136},{-78,136},{-78,110}}, color={0,0,127}));
  connect(onOffController.y, and1.u2)
    annotation (Line(points={{-55,104},{-30,104}}, color={255,0,255}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-180,-180},
            {180,180}})),                                        Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-180,-180},{180,180}})),
    Documentation(info="<html>
<p>This model is a switch between Domestic Hot Water production mode of the heat pump and the control from the thermostat.</p>
<p>The hot water tank is controlled with hysteresis. When the DHW low temperature limit is reached, the hot water production starts no matter what the thermostat returns. It stops when the high temperature limit is reached and the outputs of the thermostat are used again. </p>
<p>When the water is heated, the heat pump works at a fixed load ratio set in parameter.</p>
</html>"));
end control_dhw;
