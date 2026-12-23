within BuildSysPro.EnergyUsage.EV.DetailedModel;
model EV_Assembled "Electric vehicule detailed model"

 parameter Boolean Battery_V2H=true  "Battery vehicule to home or only battery usage"
     annotation(Dialog(group="General"),
     choices(choice=true "V2H battery", choice=false "Usage battery", radioButtons=true));
protected
  Components.Ev_Choice ev_Choice(VHR_TOYOTA=false, Test_car=true)
    annotation (Placement(transformation(extent={{38,-80},{86,-36}})));

  Components.Driveline driveline
    annotation (Placement(transformation(extent={{-46,-34},{-6,-2}})));
protected
  Components.Power_Block power_Block
    annotation (Placement(transformation(extent={{6,18},{38,48}})));
public
  Components.Battery.Battery battery if Battery_V2H==false "only battery usage"
    annotation (Placement(transformation(extent={{-90,16},{-50,48}})));
  Components.Battery.Battery_reverse battery_reverse1 if Battery_V2H==true "Battery vehicule to home (V2H)"
    annotation (Placement(transformation(extent={{-84,22},{-64,42}})));
protected
  Components.Inverter inverter
    annotation (Placement(transformation(extent={{-162,-38},{-110,-4}})));
  Components.Electrical_motor electrical_motor
    annotation (Placement(transformation(extent={{-104,-82},{-50,-38}})));
  Components.Auxiliary_Power accessories
    annotation (Placement(transformation(extent={{-148,20},{-128,40}})));
public
  Modelica.Blocks.Interfaces.RealInput prod_pv "PV Production "
                                                               annotation (Placement(
        transformation(
        extent={{-11,-11},{11,11}},
        rotation=-90,
        origin={-81,91}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-80,90})));
  Modelica.Blocks.Interfaces.RealInput density "Density [kg/m3]" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={40,90}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={40,90})));
  Modelica.Blocks.Interfaces.RealInput Temp "Temperature" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={0,90}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={0,90})));
  Modelica.Blocks.Interfaces.RealInput Grid_power "power grid [W]" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-40,90}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-40,90})));
  Modelica.Blocks.Interfaces.RealInput pv_power "PV power [W]" annotation (Placement(
        transformation(
        extent={{-11,-11},{11,11}},
        rotation=-90,
        origin={-121,91}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-120,90})));
  Modelica.Blocks.Interfaces.RealInput alt "Altitude"  annotation (Placement(transformation(
        extent={{-12,-12},{12,12}},
        rotation=90,
        origin={20,-92}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={20,-90})));
  Modelica.Blocks.Interfaces.RealInput friction "Friction coefficient" annotation (Placement(
        transformation(
        extent={{-12,-12},{12,12}},
        rotation=90,
        origin={0,-92}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-20,-90})));
  Modelica.Blocks.Interfaces.RealInput angle "Angle of the driving surface[rad]" annotation (Placement(
        transformation(
        extent={{-12,-12},{12,12}},
        rotation=90,
        origin={-20,-92}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-60,-90})));
  Modelica.Blocks.Interfaces.RealOutput SOC "State of charge"
    annotation (Placement(transformation(extent={{120,62},{140,82}})));
  Modelica.Blocks.Interfaces.RealOutput V_Batt "Battery cell voltage [V]"
    annotation (Placement(transformation(extent={{120,-78},{140,-58}})));
  Modelica.Blocks.Interfaces.RealOutput I_battery "battery cell current [I]"
    annotation (Placement(transformation(extent={{120,-58},{140,-38}})));
  Modelica.Blocks.Interfaces.RealOutput PV_Power "Power of PV [W]"
    annotation (Placement(transformation(extent={{120,-38},{140,-18}})));
  Modelica.Blocks.Interfaces.RealOutput Power_Grid  "Power grid [W]"
    annotation (Placement(transformation(extent={{120,-18},{140,2}})));
  Modelica.Blocks.Interfaces.RealOutput PV_Power_Surplus "PV Power excess  [W]"
    annotation (Placement(transformation(extent={{120,2},{140,22}})));
  Modelica.Blocks.Interfaces.RealOutput Ratio_self_consumption_PV "Ratio of self consumption for a PV"
    annotation (Placement(transformation(extent={{120,22},{140,42}})));
  Modelica.Blocks.Interfaces.RealOutput Power_battery "Battery power [W]"
    annotation (Placement(transformation(extent={{120,42},{140,62}})));
  Modelica.Blocks.Interfaces.RealInput House_load "House load that should be satisfied by the Grid+PV" annotation (Placement(
        transformation(
        extent={{-11,-11},{11,11}},
        rotation=-90,
        origin={-155,91}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-160,90})));
public
  Components.Velocity_Scenarios velocity_Scenarios(
    scenario1=false,
    scenario2=true,
    combiTimeTable1(fileName=
          Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/1_year_artemis_urban_.txt")),
    combiTimeTable2(fileName=
          Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/1_year_artemis_urban_scenario_2_.txt")))
    annotation (Placement(transformation(extent={{38,-24},{76,12}})));

equation
  connect(ev_Choice.Mass, power_Block.Mass) annotation (Line(points={{74,-46.56},
          {92,-46.56},{92,45.45},{35.28,45.45}}, color={0,0,127}));
  connect(ev_Choice.Drag, power_Block.Drag) annotation (Line(points={{74,-55.36},
          {90,-55.36},{90,40.5},{35.44,40.5}}, color={0,0,127}));
  connect(ev_Choice.Area, power_Block.Area) annotation (Line(points={{74,-64.16},
          {88,-64.16},{88,35.7},{35.44,35.7}}, color={0,0,127}));
  connect(ev_Choice.Radius, power_Block.Radius) annotation (Line(points={{74,-72.96},
          {86,-72.96},{86,30.6},{35.44,30.6}}, color={0,0,127}));
  connect(power_Block.F, driveline.Traction_Force) annotation (Line(points={{10.16,
          44.1},{-4,44.1},{-4,-5.2},{-10,-5.2}}, color={0,0,127}));
  connect(power_Block.T_t, driveline.T_t) annotation (Line(points={{10.16,36.9},
          {-2,36.9},{-2,-12.56},{-10,-12.56}}, color={0,0,127}));
  connect(power_Block.W_w, driveline.W_w) annotation (Line(points={{10.16,30.9},
          {0,30.9},{0,-19.92},{-10,-19.92}}, color={0,0,127}));
  connect(power_Block.P_t, driveline.P_t) annotation (Line(points={{10,24.75},{2,
          24.75},{2,-27.6},{-10,-27.6}}, color={0,0,127}));
  connect(driveline.P_s, electrical_motor.Ps) annotation (Line(points={{-40,-22.8},
          {-52,-22.8},{-52,-49},{-58.1,-49}}, color={0,0,127}));
  connect(driveline.W_s, electrical_motor.Ws) annotation (Line(points={{-40,-16.4},
          {-50,-16.4},{-50,-57.8},{-58.1,-57.8}}, color={0,0,127}));
  connect(driveline.T_s, electrical_motor.Ts) annotation (Line(points={{-40,-10},
          {-48,-10},{-48,-66.6},{-58.1,-66.6}}, color={0,0,127}));
  connect(electrical_motor.P_max, inverter.P_em_max) annotation (Line(points={{-95.9,
          -53.4},{-102,-53.4},{-102,-14.2},{-115.2,-14.2}}, color={0,0,127}));
  connect(electrical_motor.P_em_, inverter.P_em) annotation (Line(points={{-95.9,
          -62.2},{-106,-62.2},{-106,-24.4},{-115.2,-24.4}}, color={0,0,127}));
  connect(Temp, power_Block.Temperature) annotation (Line(points={{0,90},{0,62},
          {19.44,62},{19.44,46.5}}, color={0,0,127}));
  connect(density, power_Block.Density) annotation (Line(points={{40,90},{40,62},
          {25.2,62},{25.2,46.5}}, color={0,0,127}));
  connect(angle, power_Block.Angle) annotation (Line(points={{-20,-92},{-20,-40},
          {19.12,-40},{19.12,19.5}}, color={0,0,127}));
  connect(friction, power_Block.friction) annotation (Line(points={{0,-92},{0,-44},
          {23.28,-44},{23.28,19.5}}, color={0,0,127}));
  connect(alt, power_Block.Altitude) annotation (Line(points={{20,-92},{20,-48},
          {27.12,-48},{27.12,19.5}}, color={0,0,127}));

if  Battery_V2H==false then
  connect(electrical_motor.P_em_, battery.P_em) annotation (Line(points={{-95.9,
            -62.2},{-95.9,-70},{-114,-70},{-114,-40},{-98,-40},{-98,22.1091},{
            -88.1818,22.1091}},
        color={0,0,127}));
  connect(inverter.P_inv_lost, battery.P_inv_loss) annotation (Line(points={{-154.2,
            -29.5},{-164,-29.5},{-164,8},{-100,8},{-100,27.3455},{-88.1818,
            27.3455}},
        color={0,0,127}));
  connect(inverter.P_inverter, battery.P_inv) annotation (Line(points={{-154.2,
            -12.5},{-162,-12.5},{-162,10},{-102,10},{-102,30.8364},{-88.1818,
            30.8364}},                                                color={0,0,
          127}));
  connect(accessories.P_Aux, battery.P_aux) annotation (Line(points={{-133,31},
            {-120,31},{-120,42.1818},{-88.1818,42.1818}},
                                            color={0,0,127}));
  connect(battery.P_elec_pv, pv_power) annotation (Line(points={{-88.1818,
            36.6545},{-114,36.6545},{-114,76},{-121,76},{-121,91}},
                                                 color={0,0,127}));
  connect(prod_pv, battery.Prod_pv) annotation (Line(points={{-81,91},{-81,66},
            {-71.8182,66},{-71.8182,46.5455}},
                               color={0,0,127}));
  connect(Grid_power, battery.P_Grid) annotation (Line(points={{-40,90},{-40,66},
            {-26,66},{-26,8},{-71.8182,8},{-71.8182,20.3636}},
                                                color={0,0,127}));
  connect(battery.State_of_charge, SOC)
                                       annotation (Line(points={{-56.1818,
            45.9636},{29.3,45.9636},{29.3,72},{130,72}},
                                                       color={0,0,127}));
  connect(battery.Battery_Power, Power_battery)
                                               annotation (Line(
        points={{-56.1818,42.7636},{29.3,42.7636},{29.3,52},{130,52}},color={0,0,127}));
  connect(battery.Self_Consumption_Ratio_PV, Ratio_self_consumption_PV)
                                                                       annotation (Line(points={{
            -56.1818,39.8545},{31.3,39.8545},{31.3,32},{130,32}},
                                       color={0,0,127}));
  connect(battery.Surplus_PV_Power, PV_Power_Surplus)
                                                     annotation (
      Line(points={{-56.1818,36.9455},{32.3,36.9455},{32.3,12},{130,12}},
                                                                 color={0,0,127}));
  connect(battery.Grid_Power, Power_Grid)
                                         annotation (Line(points={{-56.1818,
            34.0364},{30.3,34.0364},{30.3,-8},{130,-8}}, color={0,0,127}));
  connect(battery.P_elec_PV, PV_Power)
                                      annotation (Line(points={{-56.1818,
            30.8364},{29.3,30.8364},{29.3,-28},{130,-28}},
                                                         color={0,0,127}));
  connect(battery.Ibatt, I_battery)
                                   annotation (Line(points={{-56.1818,27.6364},
            {28,27.6364},{28,-48},{130,-48}},    color={0,0,127}));
  connect(battery.Vbatt, V_Batt)
                                annotation (Line(points={{-56.1818,24.4364},{
            29.3,24.4364},{29.3,-68},{130,-68}},   color={0,0,127}));
  connect(velocity_Scenarios.SOM, battery.SOM) annotation (Line(points={{67.45,
            0.66},{67.45,52},{-96,52},{-96,46.5455},{-88.1818,46.5455}},
        color={0,0,127}));
  connect(House_load, battery.House_load) annotation (Line(points={{-155,91},{
            -155,14},{-84.5455,14},{-84.5455,20.3636}},color={0,0,127}));

else
  connect(prod_pv, battery_reverse1.Prod_pv) annotation (Line(points={{-81,91},
          {-81,50},{-71.6923,50},{-71.6923,41.0909}},
                                           color={0,0,127}));
  connect(accessories.P_Aux, battery_reverse1.P_aux) annotation (Line(
        points={{-133,31},{-114,31},{-114,38.3636},{-78.6154,38.3636}},
                                                         color={0,0,127}));
  connect(pv_power, battery_reverse1.P_elec_pv) annotation (Line(points={{-121,91},
            {-121,52},{-102,52},{-102,34.9091},{-78.6154,34.9091}},
                                                                color={0,0,
          127}));
  connect(inverter.P_inverter, battery_reverse1.P_inv) annotation (Line(
        points={{-154.2,-12.5},{-166,-12.5},{-166,6},{-118,6},{-118,30.7273},{
            -78.6154,30.7273}},
                      color={0,0,127}));
  connect(inverter.P_inv_lost, battery_reverse1.P_inv_loss) annotation (
      Line(points={{-154.2,-29.5},{-160,-29.5},{-160,4},{-116,4},{-116,28.7273},
            {-78.6154,28.7273}},
                       color={0,0,127}));
  connect(electrical_motor.P_em_, battery_reverse1.P_em) annotation (Line(
        points={{-95.9,-62.2},{-95.9,-72},{-118,-72},{-118,-38},{-92,-38},{-92,
            25.8182},{-78.6154,25.8182}},
                                 color={0,0,127}));
  connect(Grid_power, battery_reverse1.P_Grid) annotation (Line(points={{-40,90},
            {-40,6},{-71.6923,6},{-71.6923,24.7273}},
                                             color={0,0,127}));
  connect(battery_reverse1.State_of_charge, SOC) annotation (Line(points={{
            -65.0769,40.7273},{29.3,40.7273},{29.3,72},{130,72}},
                                                       color={0,0,127}));
  connect(battery_reverse1.Battery_Power, Power_battery) annotation (Line(
        points={{-65.0769,38.7273},{29.3,38.7273},{29.3,52},{130,52}},
                                                              color={0,0,
          127}));
  connect(battery_reverse1.Self_Consumption_Ratio_PV, Ratio_self_consumption_PV) annotation (Line(points={{
            -65.0769,36.9091},{31.3,36.9091},{31.3,32},{130,32}},
                                     color={0,0,127}));
  connect(battery_reverse1.Surplus_PV_Power, PV_Power_Surplus) annotation (
      Line(points={{-65.0769,35.0909},{32.3,35.0909},{32.3,12},{130,12}},
                                                                 color={0,0,
          127}));
  connect(battery_reverse1.Grid_Power, Power_Grid) annotation (Line(points={{
            -65.0769,33.2727},{30.3,33.2727},{30.3,-8},{130,-8}},
                                                         color={0,0,127}));
  connect(battery_reverse1.P_elec_PV, PV_Power) annotation (Line(points={{
            -65.0769,31.2727},{29.3,31.2727},{29.3,-28},{130,-28}},
                                                         color={0,0,127}));
  connect(battery_reverse1.Ibatt, I_battery) annotation (Line(points={{-65.0769,
            29.2727},{28,29.2727},{28,-48},{130,-48}},
                                                 color={0,0,127}));
  connect(battery_reverse1.Vbatt, V_Batt) annotation (Line(points={{-65.0769,
            27.2727},{29.3,27.2727},{29.3,-68},{130,-68}},
                                                   color={0,0,127}));
  connect(velocity_Scenarios.SOM, battery_reverse1.SOM) annotation (Line(
        points={{67.45,0.66},{67.45,58},{-126,58},{-126,41.0909},{-78.6154,
            41.0909}},
                     color={0,0,127}));
  connect(House_load, battery_reverse1.Home_load) annotation (Line(points={{-155,91},
            {-155,44},{-158,44},{-158,16},{-96,16},{-96,23.0909},{-78.6154,
            23.0909}},        color={0,0,127}));
end if;

  connect(velocity_Scenarios.SOM, power_Block.SOM) annotation (Line(points=
          {{67.45,0.66},{78,0.66},{78,20.4},{35.44,20.4}}, color={0,0,127}));
  connect(velocity_Scenarios.Velocity, power_Block.Velocity) annotation (
      Line(points={{67.45,-9.06},{82,-9.06},{82,25.5},{35.44,25.5}}, color=
          {0,0,127}));

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-180,
            -120},{160,120}}),
                         graphics={Bitmap(extent={{-154,-68},{92,78}}, fileName=
             "modelica://BuildSysPro/Resources/Images/VE/Electric-Car-Batteries.jpg"),
          Text(
          extent={{-106,-44},{24,-74}},
          lineColor={28,108,200},
          textString="EV Model")}), Diagram(coordinateSystem(
          preserveAspectRatio=false, extent={{-180,-120},{160,120}})),
    Documentation(info="<html>
<p><i><b>Electric vehicule detailed model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This model presents the design of the full power system of the electric vehicle. The design insures that the requirements due to driving distance and acceleration are fulfilled.</p>
<p></p>
<p><u><b>Bibliography</b></u></p>
<p>The theoretical part of the present model is based on the work of Schaltz, E., Soylu, S. (2011). Electrical vehicle design and modeling. Electric vehicles-modelling and simulations, 1, 1-24. </p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/2018-HA.Khald-Coupling_self-consumption_PV_EV-Internship_report.pdf\">Ait Khald, H. (2018). <i>Coupling between self-consumption of residential photovoltaic energy and electric vehicles</i>, Internship report, EDF R&D.</a></p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>not validated model </b></p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author :  Hassan Ait Khald, EDF (2018))<br>
--------------------------------------------------------------</b></p>
</html>"));
end EV_Assembled;
