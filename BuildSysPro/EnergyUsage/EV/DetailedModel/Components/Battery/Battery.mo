within BuildSysPro.EnergyUsage.EV.DetailedModel.Components.Battery;
model Battery

   parameter Boolean Grid_charging=false
                                       "if true charging only with grid else Grid+PV";

  parameter Modelica.Units.SI.Voltage V_bat_max_cell=4.2
    "Saft VL 37570 lithium ion cell";
  parameter Modelica.Units.SI.Voltage V_bat_nom_cell=3.7
    "Saft VL 37570 lithium ion cell";
  parameter Modelica.Units.SI.Voltage V_bat_min_cell=2.5
    "Saft VL 37570 lithium ion cell";

  parameter Real DoD_in=0.1 "Depth-of-discharge";
  Modelica.Blocks.Interfaces.RealInput P_aux(unit="W")
                                                      "auxiliary powers" annotation (Placement(
        transformation(extent={{-120,-96},{-80,-56}}),
                                                    iconTransformation(extent={{-100,50},
            {-80,70}})));
  Modelica.Blocks.Interfaces.RealInput P_inv_loss( unit="W")
                                                            "power lost in the inverter" annotation (Placement(
        transformation(extent={{-120,-72},{-80,-32}}),
                                                    iconTransformation(extent={{-100,
            -52},{-80,-32}})));
  Modelica.Blocks.Interfaces.RealInput P_inv( unit="W")
                                                       "power of the inverter" annotation (Placement(
        transformation(extent={{-120,-48},{-80,-8}}),
                                                    iconTransformation(extent={{-100,
            -28},{-80,-8}})));
  Modelica.Blocks.Interfaces.RealInput P_elec_pv( unit="W")
                                                           "Power from PV" annotation (Placement(
        transformation(extent={{-120,-26},{-80,14}}),
                                                    iconTransformation(extent={{-100,12},
            {-80,32}})));
  Modelica.Blocks.Interfaces.RealInput P_em( unit="W")
                                                      "Power in the output of the electric machine" annotation (Placement(
        transformation(extent={{-120,-2},{-80,38}}),iconTransformation(extent={{-100,
            -88},{-80,-68}})));
  Modelica.Blocks.Interfaces.RealInput SOM "State of marche of the EV defines if the vehicle is on motion or at stop. if in motion SOM =1 else 0" annotation (Placement(transformation(
          extent={{-120,22},{-80,62}}),iconTransformation(extent={{-100,80},{-80,
            100}})));
  Modelica.Blocks.Interfaces.RealInput Prod_pv "Production PV of the PV panels" annotation (Placement(
        transformation(extent={{-120,46},{-80,86}}),iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={0,90})));
  Modelica.Blocks.Interfaces.RealOutput State_of_charge "SOC" annotation (
      Placement(transformation(extent={{80,62},{100,82}}),  iconTransformation(
          extent={{80,80},{92,92}})));
  Modelica.Blocks.Interfaces.RealOutput Battery_Power(unit="W") "Power of the battery" annotation (Placement(
        transformation(extent={{80,-76},{100,-56}}),iconTransformation(extent={{
            80,58},{92,70}})));
  Modelica.Blocks.Interfaces.RealOutput Self_Consumption_Ratio_PV "self-consumption ratio after the couplingof the EV" annotation (
     Placement(transformation(extent={{80,-58},{100,-38}}),
        iconTransformation(extent={{80,38},{92,50}})));
  Modelica.Blocks.Interfaces.RealOutput Surplus_PV_Power(unit="W")
    "To be injected to the grid" annotation (Placement(transformation(extent=
            {{80,-38},{100,-18}}), iconTransformation(extent={{80,18},{92,30}})));
  Modelica.Blocks.Interfaces.RealOutput Grid_Power "Grid power injected to charge the EV"
    annotation (Placement(transformation(extent={{80,-18},
            {100,2}}),           iconTransformation(extent={{80,-2},{92,10}})));
  Modelica.Blocks.Interfaces.RealOutput P_elec_PV( unit="W") "Power from PV" annotation (
     Placement(transformation(extent={{80,0},{100,20}}), iconTransformation(
          extent={{80,-24},{92,-12}})));
  Modelica.Blocks.Interfaces.RealOutput Ibatt "Battery current" annotation (
      Placement(transformation(extent={{80,20},{100,40}}),  iconTransformation(
          extent={{80,-46},{92,-34}})));
  Modelica.Blocks.Interfaces.RealOutput Vbatt "Battery voltage" annotation (
      Placement(transformation(extent={{80,40},{100,60}}),  iconTransformation(
          extent={{80,-68},{92,-56}})));
  Modelica.Blocks.Interfaces.RealInput P_Grid(unit="W")
                                                       "Grid power" annotation (Placement(
        transformation(extent={{-120,70},{-80,110}}),
                                                    iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-90})));

  Modelica.Units.SI.Current I_inv "Inverter current";

  parameter Modelica.Units.SI.ElectricCharge Q_bat=25200
    "capacity of the battery";
   parameter Real V_max=4.2 "voltage max of the battery cell";
  parameter Modelica.Units.SI.ElectricCurrent I_bat_1_cell=7
    "Nominal 1 h discharge current[A]";

  Modelica.Units.SI.ElectricCurrent I "current of the battery";
  Modelica.Units.SI.ElectricCurrent i_bat_eq_cell
    "Current equalivent of the battery";
  Modelica.Units.SI.Voltage V "battery voltage";
   Real DoD_bat(start=0.1, fixed=true) "Depth of the discharge of the battery .if battery full DOD=0 else if empty 100";
   Real R
         "internal resistance of the batteru cell in the electrci model. if I positive then R is a discharge resistence else its a charging resistence";
   Real Voc
           "intrnal voltage of the ceel";
   Real SOC
                                  "State of the charge of the battery";
  Modelica.Units.SI.Power P_batt "Power of the battery";
  Modelica.Units.SI.Energy E_batt(start=0.0, fixed=true) "energy consumed in the battery";

   Real P_grid "Grid power";
   Real P_surplus
                 "Surplus of pv to be injected to grid";
   Real E_surplus(start=0.0, fixed=true)
                 "Surplus of energy injected to grid";
   Real Self_consumption_ratio
                              "Self consumption ratio of the system";
   Real P_elec "Power from PV";
   Real I_batt "battery current";
   Real V_batt "battery voltage";
   Real P_con
             "Power injected to the EV from the PV installation";
   Real E_con(start=0.0, fixed=true)
             "energy injected to the EV from the PV installation";

     Real P_grid_used
                     "Grid power used to supply the house";
     Real  Power_house
                      "Power that sould be supplied to the house in order to fulfill the load curveof the house";
     Real E_house(start=0.0, fixed=true) "consumed energy in the house";
     Real E_house_PV(start=0.0, fixed=true)
                    "PV energy injected to the house";
     Real Taux
              "Self consumption of the house without the EV";
     Real P_pv_Cons
                   "PV power injected to the house";

     Real P_consumption_EV
                          "Power consummed by the EV";
    Real E_consumption_EV(start=0.0, fixed=true)
                         "Energy consummed by the EV";

    Real E_grid_used(start=0.0, fixed=true)
                    "Grid energy supplied to the house";
    Real Self_production_ratio1 "Self consumption of the house without the EV";
    Real Self_production_ratio2 "Self consumption ratio of the system after integration with EV";

parameter Real  Cost_bornes_VE_uni=0.6 "€ per 5 mn for the example of Corri-Door";
Real Cost_bornes_VE "Cost of charging energy ";
Real P_bis
          "power extracted from the charging stations by the EV";
Real E_bis(start=0.0, fixed=true)
          "Energy extracted from the charging stations by the EV";
Real t
      "Time spent charging the EV";

  Modelica.Blocks.Interfaces.RealOutput P_ab_ba "absolute value of the battery power"
    annotation (Placement(transformation(extent = {{80, -98}, {100, -78}}),
        iconTransformation(extent={{80,-92},{92,-80}})));
  Modelica.Blocks.Math.Min min "Mnimum of two values"
    annotation (Placement(transformation(origin = {16, -14}, extent = {{-16, 14}, {4, 34}})));
  Modelica.Blocks.Sources.CombiTimeTable habits_WE(
    tableOnFile=true,
    tableName="WE",
    columns=2:2,
    fileName=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/WE_.txt"))
    "presence habits in the weekend for the EV"
    annotation (Placement(transformation(extent={{-40,60},{-20,80}})));
  Modelica.Blocks.Sources.CombiTimeTable habits_day_night(
    tableOnFile=true,
    columns=2:2,
    tableName="presence",
    fileName=
       Modelica.Utilities.Files.loadResource( "modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/Presence_home_.txt"))
     "presence habits in the weekdays for the EV"
    annotation (Placement(transformation(extent={{18,60},{38,80}})));
 // House.courbe_charge_maison courbe_charge_maison(Maison_1=false, Maison_2=true)
  Modelica.Blocks.Interfaces.RealInput House_load(unit="W") "House load that should be satisfied by the Grid+PV" annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=0,
        origin={-100,-100}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-70,-90})));
 Modelica.Blocks.Sources.RealExpression abs_P_batt(y = abs(P_batt))  annotation(
    Placement(transformation(origin = {-46, -30}, extent = {{-26, -10}, {26, 10}})));
algorithm


    if (SOM>=1 and P_elec >= House_load) then
          P_batt:=noEvent(if (SOC > 0.2) then P_inv + P_aux else 0);
          P_pv_Cons:= House_load;
          P_grid_used:= 0;
          Power_house:= House_load;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=0;

    end if;

  if (SOM>=1 and P_elec<House_load) then
          P_batt:=noEvent(if (SOC > 0.2) then P_inv + P_aux else 0);
          P_pv_Cons:=P_elec;
          P_grid_used:= House_load - P_elec;
          Power_house:=P_elec + P_grid_used;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=0;

  end if;

  if (SOM<1 and abs(habits_day_night.y[1]) < 100*Modelica.Constants.eps and P_elec >= House_load and SOC>=0.9) then
          P_batt:= 0;
          P_pv_Cons:= House_load;
          P_grid_used:= 0;
          Power_house:= House_load;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=0;

  end if;

  if (SOM<1 and abs(habits_day_night.y[1]) < 100*Modelica.Constants.eps and P_elec >= House_load and SOC<0.9) then
          P_batt:=noEvent(if SOC>=0.35 then 0 else -10000);//P_grid_work=-10000 W//
          P_pv_Cons:= House_load;
          P_grid_used:= 0;
          Power_house:= House_load;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=-P_batt;
  end if;

  if (SOM<1 and abs(habits_day_night.y[1]) < 100*Modelica.Constants.eps and P_elec < House_load and SOC >= 0.9) then

          P_batt:=0;
          P_pv_Cons:=P_elec;
          P_grid_used:= House_load - P_elec;
          Power_house:=P_elec + P_grid_used;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=0;

  end if;

  if (SOM<1 and abs(habits_day_night.y[1]) < 100*Modelica.Constants.eps and P_elec < House_load and SOC<0.9 and SOC>=0.35) then

          P_batt:=0;
          P_pv_Cons:=P_elec;
          P_grid_used:= House_load - P_elec;
          Power_house:=P_elec + P_grid_used;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=-P_batt;

  end if;

   if (SOM<1 and abs(habits_day_night.y[1]) < 100*Modelica.Constants.eps and P_elec < House_load and SOC<0.35) then

          P_batt:=-10000;      //P_grid_work=-10000W//
          P_pv_Cons:=P_elec;
          P_grid_used:= House_load - P_elec;
          Power_house:=P_elec + P_grid_used;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=-P_batt;

  end if;

  if (SOM<1 and abs(habits_day_night.y[1]) < 100*Modelica.Constants.eps and abs(habits_WE.y[1]) < 100*Modelica.Constants.eps and P_elec >= House_load) then
          P_batt:=noEvent(if (SOC > 0.9) then 0 else (0));
          P_pv_Cons:= House_load;
          P_grid_used:= 0;
          Power_house:= House_load;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=0;
  end if;

   if (SOM<1 and abs(habits_day_night.y[1]) < 100*Modelica.Constants.eps and abs(habits_WE.y[1]) < 100*Modelica.Constants.eps and P_elec < House_load) then
          P_batt:=noEvent(if (SOC > 0.9) then 0 else (0));
          P_pv_Cons:=P_elec;
          P_grid_used:= House_load - P_elec;
          Power_house:=P_elec + P_grid_used;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=0;
   end if;

   if (SOM<1 and abs(habits_day_night.y[1]) < 100*Modelica.Constants.eps and abs(habits_WE.y[1]-1.0) < 100*Modelica.Constants.eps and SOC<0.9) then
          P_batt:=-P_elec;
          P_pv_Cons:=0;
          P_grid_used:=House_load;
          Power_house:=House_load;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=0;
   end if;

   if (SOM<1 and abs(habits_day_night.y[1]) < 100*Modelica.Constants.eps and abs(habits_WE.y[1]-1.0) < 100*Modelica.Constants.eps and SOC>=0.9 and P_elec < House_load) then
          P_batt:=0;
          P_pv_Cons:=P_elec;
          P_grid_used:=House_load-P_elec;
          Power_house:=House_load;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=0;
   end if;

   if (SOM<1 and abs(habits_day_night.y[1]) < 100*Modelica.Constants.eps and abs(habits_WE.y[1]-1.0) < 100*Modelica.Constants.eps and SOC>=0.9 and P_elec >= House_load) then
          P_batt:=0;
          P_pv_Cons:=House_load;
          P_grid_used:=0;
          Power_house:=House_load;
          Taux:=noEvent(if (Prod_pv > 0) then E_house_PV/Prod_pv else 0);

          P_bis:=0;
  end if;
equation
     der(E_house_PV)=P_pv_Cons/3600/1000;

     I_inv =(P_em + P_inv_loss)/(V*216);
     I=P_batt/(V*6*216);
     Self_production_ratio1=noEvent(if (E_house>0) then (E_house_PV)/E_house else 0);
     Self_production_ratio2=noEvent(if (E_house+E_consumption_EV>0 or E_house+E_consumption_EV<0) then (E_con+E_house_PV)/(E_house+E_consumption_EV) else 0);
     P_grid=P_Grid;
     if Grid_charging then
     P_elec=0;
     else
     P_elec=P_elec_pv;
     end if;
     der(E_bis)=P_bis/3600/1000;
     t=E_bis/10;
     Cost_bornes_VE=t*12*Cost_bornes_VE_uni;

    if habits_WE.y[1]>=1 then
      P_con=noEvent( if (SOM>=1) then 0 else min.y);
    else  P_con=0;
    end if;
   der(E_con)=P_con/3600/1000;
   P_surplus=P_elec - P_con- P_pv_Cons;
   der(E_surplus)=P_surplus/3600/1000;

der(E_grid_used)=P_grid_used/1000/3600;
der(E_house)=Power_house/3600/1000;

  Self_consumption_ratio =noEvent(if (Prod_pv>0) then (E_con+E_house_PV)/Prod_pv else 0);
   if (P_batt/(V*6*216) >= 0) then
     if I > I_bat_1_cell then
       i_bat_eq_cell = I_bat_1_cell*(((P_batt/(V*6*216))/I_bat_1_cell)^1.125);
     else
       i_bat_eq_cell = (P_batt/(V*6*216));
     end if;
   else
     i_bat_eq_cell = 0.95*(P_batt/(V*6*216));
   end if;

   der(DoD_bat - DoD_in) = i_bat_eq_cell/Q_bat;
   SOC = 1 - DoD_bat;
   if I >= 0 then
     R = -633.99*(DoD_bat^10) + (2942.09*(DoD_bat^9)) + (-5790.58*(DoD_bat^8)) + (6297.35*(DoD_bat^7)) + (-4132.1*(DoD_bat^6)) + (1677.66*(DoD_bat^5)) + (-416.35*(DoD_bat^4))
        + (60.53*(DoD_bat^3)) + (-4.8*(DoD_bat^2)) + (0.2*(DoD_bat)) + 0.0456;
    Voc = -8848.39*(DoD_bat^10) + (40727.05*(DoD_bat^9)) + (-79586.37*(DoD_bat^8)) + (86018.35*(DoD_bat^7)) + (-56134.56*(DoD_bat^6)) + (22657.80*(DoD_bat^5)) + (-5564.5*(
       DoD_bat^4)) + (783.5*(DoD_bat^3)) + (-54.56*(DoD_bat^2)) + (0.245*DoD_bat) + 4.154;
     V = Voc - (R*I);
   else
      R = (2056*(DoD_bat^10))+(-9176*(DoD_bat^9))+(17147*(DoD_bat^8))+(-17329.99*(DoD_bat^7))+(10168*(DoD_bat^6))+(-3414.55*(DoD_bat^5))+(577.58*(DoD_bat^4))+(-24.63*(DoD_bat^3))+(-3.29*(DoD_bat^2)) +(-0.2415*DoD_bat) + 0.1704;
     Voc = -8848.39*(DoD_bat^10) + (40727.05*(DoD_bat^9)) + (-79586.37*(DoD_bat^8)) + (86018.35*(DoD_bat^7)) + (-56134.56*(DoD_bat^6)) + (22657.80*(DoD_bat^5)) + (-5564.5*(
       DoD_bat^4)) + (783.5*(DoD_bat^3)) + (-54.56*(DoD_bat^2)) + (0.245*DoD_bat) + 4.154;
     V = Voc - (R*I);
   end if;

   der(E_batt)=P_batt/3.6e6;

   I_batt=I*6;
   V_batt=V*216;

   State_of_charge=SOC;
   Battery_Power=P_batt;
  Self_Consumption_Ratio_PV = Self_consumption_ratio;
  Surplus_PV_Power = P_surplus;
   Grid_Power=P_grid;
  P_elec_PV = P_elec;
   Ibatt=I_batt;
   Vbatt=V_batt;

   P_consumption_EV=if SOM>0 then 0 else -Battery_Power;
  der(E_consumption_EV)=P_consumption_EV/3600/1000;

  connect(P_elec_pv, min.u1) annotation (Line(points={{-100,-6},{-60,-6},{-60,16},
          {-2,16}}, color={0,0,127}));
  connect(abs_P_batt.y, min.u2) annotation(
    Line(points = {{-17, -30}, {-12, -30}, {-12, 4}, {-2, 4}}, color = {0, 0, 127}));
 connect(abs_P_batt.y, P_ab_ba) annotation(
    Line(points = {{-17, -30}, {-12, -30}, {-12, -88}, {90, -88}}, color = {0, 0, 127}));
                                                  annotation (Placement(transformation(extent={{-8,56},{12,76}})),
              Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-120},
            {120,100}}),                                        graphics={
          Bitmap(extent={{-80,-92},{74,90}}, fileName=
              "modelica://BuildSysPro/Resources/Images/VE/car-battery.jpg"),
          Text(
          extent={{-52,-52},{44,-74}},
          lineColor={28,108,200},
          textString="Battery")}),                               Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-100,-120},{120,100}})),
    Documentation(info="<html>
<p>Battery management system (BMS)</p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>The battery is modeled in steady-state. The electric equivalent circuit diagram can be seen in Figure. The battery model consist of an internal voltage source and two inner resistances used for charging and discharging. The two diodes are ideal and have only symbolic meaning, i.e., to be able to shift between the charging and discharging resistances. Discharging currents are treated as positive currents, i.e., charging currents are then negative.</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/BatteryModel.png\"/></p>
<p>The inner voltage source and the two resistances depend (see equations below) on the depth-of-discharge of the battery. The battery cell have been modeled by the curves given in the data sheet of the battery. The voltage source and the resistances can be described as 10th order polynomials.</p>
<p><sub>,,</sub>=633.99*DOD<sub>bat</sub><sup>10</sup>+2942.09*DOD<sub>bat</sub><sup>9</sup>+5790.58*DOD<sub>bat</sub><sup>8</sup>+6297.35*DOD<sub>bat</sub><sup>7</sup>&minus;4132.1*DOD<sub>bat</sub><sup>6</sup>+1677.66*DOD<sub>bat</sub><sup>5</sup>&minus;416.35*DOD<sub>bat</sub><sup>4</sup>+60.53*DOD<sub>bat</sub><sup>3</sup>&minus;4.8*DOD<sub>bat</sub><sup>2</sup>+0.2*DOD<sub>bat</sub>+0.0456</p>
<p><sub>,ch,</sub>=2056&lowast;^10&minus;9176&lowast;9+17147&lowast;8&minus;17329.99&lowast; ^7+10168&lowast;^6&minus;3414.55&lowast;^5+577.58&lowast;^4&minus; 24.63&lowast;^3&minus;3.29&lowast;^2&minus;0.2415&lowast;+0.1704</p>
<p>V<sub>,int,</sub>=&minus;8848.39&lowast;^10+40727.05&lowast;^9&minus;79586.37&lowast;^8+86018.35&lowast;^7&minus;56134.56&lowast;^6+22657.8&lowast;^5&minus;5564.5&lowast;^4+783.5&lowast;^3&minus;54.56&lowast;^2+0.245&lowast;+4.154</p>
<p><u><b>Bibliography</b></u></p>
<p>Battery specification:</p>
<p>The battery pack is the heart of an electric vehicle. In this chapter the battery model will be based on a Saft VL 37570 lithium ion cell. Its specifications can be seen here:</p>
<p>V<sub>,max,</sub>= 4.2V </p>
<p>V<sub>,nom,</sub>= 3.7V </p>
<p>V<sub>,min,</sub>= 2.5V </p>
<p>Q<sub>1,</sub>= 7Ah </p>
<p>I<sub>,1,</sub>= 7A </p>
<p>I<sub>,max,</sub>= 28A</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>not validated model</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author :  Hassan Ait Khald, EDF (2018)<br>
--------------------------------------------------------------</b></p>
</html>"));
end Battery;
