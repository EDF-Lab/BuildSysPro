within BuildSysPro.Systems.HVAC.Production.HeatPump.Components;
model thermostat
  parameter Integer nbRoom=1 "Number of room with internal unit";
  parameter Real K = 10 "Gain of controller [1]";
  parameter Real Ti = 1 "Time constant of Integrator block [s]";
  parameter Boolean monozoneController = false "Regulation type. If monozone, the set point temperature if the main room is used to start and stop the heater";
  parameter Integer mainRoom = 1 "Indice of the room connected to the heater (master)" annotation (Dialog(enable=monozoneController));
  parameter Modelica.Units.SI.Power auxiliaryPower = 0 "auxiliary heating power";
  parameter Modelica.Units.SI.Time delay_auxiliary=1800 "Time in seconds at full load before the auxiliary starts";
  parameter Modelica.Units.SI.TemperatureDifference target_auxiliary = -0.5 "Temperature below setpoint to control auxiliary. If 0, auxiliary will stop the duration of delay_auxiliary as soon as setpoint is reached";


  Modelica.Blocks.Interfaces.RealInput T_set_heating_room[nbRoom]
    "Setpoint temperature"
    annotation (Placement(transformation(extent={{-140,80},{-100,120}})));
  Modelica.Blocks.Interfaces.BooleanOutput OnOff "State of the heat pump"
                                                annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=0,
        origin={120,40})));
  Modelica.Blocks.Interfaces.BooleanOutput cooling "If the heat pump is in cooling mode of the heat hump"
                                                  annotation (
      Placement(transformation(extent={{-20,-20},{20,20}}, rotation=0,   origin={120,-20})));
  Modelica.Blocks.Interfaces.RealOutput Tint "Tint seen by heat pump (only for air/air heat pump" annotation
    (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
      origin={60,-120})));
  Modelica.Blocks.Interfaces.RealInput Tint_room[nbRoom] "Internal temperature"
    annotation (Placement(transformation(extent={{-140,-120},{-100,-80}})));
  Modelica.Blocks.Interfaces.RealOutput PLR "Load ratio of the heat pump" annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={0,-120})));

  Modelica.Blocks.Interfaces.RealOutput PLR_room_final[nbRoom] "Load ratio of each room"
    annotation (Placement(transformation(extent={{100,80},{140,120}})));

  Real sumTint "Sum of the internal temperatures of each activated room. Used to compute mean T°.";
  Integer count
               "Number ao activated rooms. Used to compute mean T°.";
  Boolean heating "If the heat pump is in heating mode of the heat hump";

  // Auxiliary
  Real t_full(start=0, fixed=true) "Cumulated time with PLR = 100%";
  Boolean fullLoad(start=false) "true while at full load, with hysteresis";
  Boolean resistanceOn;

  Modelica.Blocks.Interfaces.RealInput T_set_cooling_room[nbRoom]
    "Setpoint temperature"
    annotation (Placement(transformation(extent={{-140,0},{-100,40}})));

  Modelica.Blocks.Interfaces.RealOutput PLR_aux "Load ratio of the heat pump"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={-58,-122})));
  Modelica.Blocks.Math.Add add[nbRoom]
    annotation (Placement(transformation(extent={{-38,50},{-18,70}})));
  Modelica.Blocks.Sources.RealExpression realExpression[nbRoom](each y=-0.5)
    annotation (Placement(transformation(extent={{-80,42},{-60,62}})));
  Modelica.Blocks.Continuous.LimPID p_controler_heating[nbRoom](
    each controllerType=Modelica.Blocks.Types.SimpleController.PI,
    each Ti=Ti,
    each yMax=1,
    each yMin=0,
    each initType=Modelica.Blocks.Types.Init.InitialOutput,
    each k=K,
    each y_start=0.5)
    annotation (Placement(transformation(extent={{-50,88},{-26,112}})));
  Modelica.Blocks.Continuous.LimPID p_controler_auxiliary[nbRoom](
    each controllerType=Modelica.Blocks.Types.SimpleController.PI,
    each Ti=Ti,
    each yMax=1,
    each yMin=0,
    each initType=Modelica.Blocks.Types.Init.InitialOutput,
    each k=K,
    each y_start=0.5)
    annotation (Placement(transformation(extent={{-2,48},{22,72}})));
  Modelica.Blocks.Continuous.LimPID p_controler_cooling[nbRoom](
    each controllerType=Modelica.Blocks.Types.SimpleController.PI,
    each Ti=Ti,
    each yMax=0,
    each yMin=-1,
    each initType=Modelica.Blocks.Types.Init.InitialOutput,
    each k=K,
    each y_start=-0.5)
                 annotation (Placement(transformation(extent={{36,8},{60,32}})));
algorithm
  // Define the mode of the heat pump. If at least one room needs heating, heating is set to true.
  heating := false;
  for i in 1:nbRoom loop
    heating :=if p_controler_heating[i].y > 0 then true else heating;
  end for;
  // If at least one room needs cooling, cooling is set to true but if heating is true, cooling is forbiden.
  cooling := false;
  for i in 1:nbRoom loop
    cooling :=if -p_controler_cooling[i].y > 0 and not heating then true else
      cooling;
  end for;

  // Define the OnOff state and the load ratio of each room
  sumTint := 0;
  count  := 0;
  PLR_aux :=0;
  //------------Cooling--------------
  if cooling then
    // Mean internal temperature of the rooms in demand (output only used for Air/Air HP)
    for i in 1:nbRoom loop
      if -p_controler_cooling[i].y > 0 then
        sumTint :=sumTint + Tint_room[i];
        count  :=count + 1;
      end if;
    end for;
    Tint :=if count > 0 then sumTint/count else 0;
    // Partial Load Ratio and state sent to the heat pump
    // With monozoneController, only the main room pilots the heat pump
    if monozoneController and Modelica.Math.isEqual(p_controler_cooling[mainRoom].y,0) then
      OnOff := false;
      PLR_room_final := {0 for i in 1:nbRoom};
    // With multizoneController, all the rooms pilot the heat pump
    else
      OnOff := true;
      for i in 1:nbRoom loop
        PLR_room_final[i] := -p_controler_cooling[i].y;
      end for;
    end if;
  //------------Heating--------------
  elseif heating then
    // Mean internal temperature of the rooms in demand (output only used for Air/Air HP)
    for i in 1:nbRoom loop
      if p_controler_heating[i].y > 0 then
        sumTint :=sumTint + Tint_room[i];
        count  :=count + 1;
      end if;
    end for;
    Tint :=if count > 0 then sumTint/count else 0;
    // Partial Load Ratio and state sent to the heat pump
    // With monozoneController, only the main room pilots the heat pump
    if monozoneController and Modelica.Math.isEqual(p_controler_heating[mainRoom].y,0) then
      OnOff := false;
      PLR_room_final := {0 for i in 1:nbRoom};
    // With multizoneController, all the rooms pilot the heat pump
    else
      OnOff := true;
      for i in 1:nbRoom loop
        PLR_room_final[i] := p_controler_heating[i].y;
      end for;
      PLR_aux := max(p_controler_auxiliary.y);
    end if;
  //------------Off--------------
  else
    Tint := if nbRoom > 0 then sum(Tint_room) / nbRoom else 0;
    OnOff := false;
    PLR_room_final := {0 for i in 1:nbRoom};
  end if;

  // The Partial Load Ratio sent to the heat pump is the maximal PLR of the rooms.
  PLR := max(PLR_room_final);
  // Chronometer if PLR = 100%, avec hystérésis pour éviter le chattering
  when PLR >= 0.999 then
    fullLoad := true;
  elsewhen PLR <= 0.998 then
    fullLoad := false;
  end when;

  // Auxiliary
  // Start condition
  resistanceOn :=t_full >= delay_auxiliary;
  // Part Load Ratio of the auxiliary
  PLR_aux := if resistanceOn then PLR_aux else 0;

equation
  // Auxiliary
  // Chronometer if PLR = 100%"
  der(t_full) = if fullLoad then 1 else -t_full;   // reset

  connect(realExpression.y, add.u2) annotation (Line(points={{-59,52},{-48,52},{
          -48,54},{-40,54}}, color={0,0,127}));
  connect(T_set_heating_room, add.u1) annotation (Line(points={{-120,100},{-66,100},
          {-66,66},{-40,66}}, color={0,0,127}));
  connect(T_set_heating_room, p_controler_heating.u_s)
    annotation (Line(points={{-120,100},{-52.4,100}}, color={0,0,127}));
  connect(Tint_room, p_controler_heating.u_m) annotation (Line(points={{-120,-100},
          {-106,-100},{-106,-104},{-76,-104},{-76,42},{-52,42},{-52,85.6},{-38,85.6}},
        color={0,0,127}));
  connect(add.y, p_controler_auxiliary.u_s)
    annotation (Line(points={{-17,60},{-4.4,60}}, color={0,0,127}));
  connect(Tint_room, p_controler_auxiliary.u_m) annotation (Line(points={{-120,-100},
          {-98,-100},{-98,-98},{-76,-98},{-76,42},{10,42},{10,45.6}}, color={0,0,
          127}));
  connect(T_set_cooling_room, p_controler_cooling.u_s)
    annotation (Line(points={{-120,20},{33.6,20}}, color={0,0,127}));
  connect(Tint_room, p_controler_cooling.u_m) annotation (Line(points={{-120,-100},
          {-102,-100},{-102,-96},{-76,-96},{-76,-4},{48,-4},{48,5.6}}, color={0,
          0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-140,-140},
            {140,140}})),                                        Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-140,-140},{140,140}})),
    Documentation(info="<html>
<p>The <b>Thermostat</b> model controls the operation of a heat‑pump HVAC system serving one or more rooms. It receives per‑room temperature set‑points for heating and cooling together with the measured indoor temperatures, computes a proportional load ratio (PLR) for each zone, and decides the overall pump mode: </p>
<ul>
<li><b>Heating mode</b> is selected if any room requests heating (PLR &gt; 0). </li>
<li><b>Cooling mode</b> is selected only when no heating demand exists and at least one room requests cooling. </li>
<li>If neither demand is present, the pump is turned off. </li>
</ul>
<p>Depending on the <code>monozoneController</code> flag, the controller operates in:</p>
<ul>
<li><i>Mono‑zone</i> mode &ndash; only the designated <code>mainRoom</code> can activate the pump. </li>
<li><i>Multi‑zone</i> mode &ndash; all rooms may drive the pump simultaneously. </li>
</ul>
<p>The model outputs:</p>
<ul>
<li><code>OnOff</code> &ndash; Boolean command to turn the heat pump on or off. </li>
<li><code>cooling</code> &ndash; Boolean flag indicating cooling operation. </li>
<li><code>Tint</code> &ndash; Average indoor temperature of the actively controlled rooms (used by air‑air heat pumps). </li>
<li><code>PLR_room_final[i]</code> &ndash; Individual zone load ratios. </li>
<li><code>PLR</code> &ndash; Global load ratio equal to the maximum of the zone PLRs. </li>
</ul>
<p>This compact controller implements a <b>heating‑over‑cooling priority</b>, supports both single‑zone and multi‑zone strategies, and provides the heat pump with a single on/off command, mode flag, representative temperature, and appropriate load ratio.</p>
<p><h4>--------------------------------------------------------------</p><p>Licensed by EDF under a 3-clause BSD-license</p><p>Copyright &copy; EDF 2009 - 2026</p><p>BuildSysPro version 4.0.0</p><p>Author : C. FLINOIS, EDF (2026)</p><p>--------------------------------------------------------------</h4></p>
</html>"));
end thermostat;
