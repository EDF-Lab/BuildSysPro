within BuildSysPro.EnergyUsage.EV.DetailedModel.Components.Battery;
model Battery_reverse

   parameter Boolean Grid_charging=false
                                       "if true charging only with grid else Grid+PV";

  parameter Modelica.Units.SI.Voltage V_bat_max_cell=4.2
    "Saft VL 37570 lithium ion cell";
  parameter Modelica.Units.SI.Voltage V_bat_nom_cell=3.7
    "Saft VL 37570 lithium ion cell";
  parameter Modelica.Units.SI.Voltage V_bat_min_cell=2.5
    "Saft VL 37570 lithium ion cell";

  parameter Real DoD_in=0.1 "Depth-of-discharge";
  Modelica.Blocks.Interfaces.RealInput P_aux(unit="W") "auxiliary powers" annotation (Placement(
        transformation(extent={{-120,-104},{-80,-64}}),
                                                    iconTransformation(extent={{-100,50},
            {-80,70}})));
  Modelica.Blocks.Interfaces.RealInput P_inv_loss( unit="W") "power lost in the inverter" annotation (Placement(
        transformation(extent={{-120,-76},{-80,-36}}),
                                                    iconTransformation(extent={{-100,
            -56},{-80,-36}})));
  Modelica.Blocks.Interfaces.RealInput P_inv( unit="W") "power of the inverter" annotation (Placement(
        transformation(extent={{-120,-54},{-80,-14}}),
                                                    iconTransformation(extent={{-100,
            -34},{-80,-14}})));
  Modelica.Blocks.Interfaces.RealInput P_elec_pv( unit="W")  "Power from PV" annotation (Placement(
        transformation(extent={{-120,-28},{-80,12}}),
                                                    iconTransformation(extent={{-100,12},
            {-80,32}})));
  Modelica.Blocks.Interfaces.RealInput P_em( unit="W")  "Power in the output of the electric machine" annotation (Placement(
        transformation(extent={{-120,-4},{-80,36}}),iconTransformation(extent={{-100,
            -88},{-80,-68}})));
  Modelica.Blocks.Interfaces.RealInput SOM "State of marche of the EV defines if the vehicle is on motion or at stop. if in motion SOM =1 else 0" annotation (Placement(transformation(
          extent={{-120,18},{-80,58}}),iconTransformation(extent={{-100,80},{-80,
            100}})));
  Modelica.Blocks.Interfaces.RealInput Prod_pv "Production PV of the PV panels" annotation (Placement(
        transformation(extent={{-120,44},{-80,84}}),iconTransformation(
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
  Modelica.Blocks.Interfaces.RealOutput Grid_Power "Grid power injected to charge the EVPower taken from grid to car"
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
  Modelica.Blocks.Interfaces.RealInput P_Grid(unit="W")  "To be injected to the grid" annotation (Placement(
        transformation(extent={{-120,70},{-80,110}}),
                                                    iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-90})));

  Modelica.Units.SI.Current I_inv;

  parameter Modelica.Units.SI.ElectricCharge Q_bat=25200
    "capacity of the battery [C]";
   parameter Real V_max=4.2 "Maximum voltage [V]";
  parameter Modelica.Units.SI.ElectricCurrent I_bat_1_cell=7
    "Nominal 1 h discharge current [A]";

  Modelica.Units.SI.ElectricCurrent I;
  Modelica.Units.SI.ElectricCurrent i_bat_eq_cell;
  Modelica.Units.SI.Voltage V(start=V_max, fixed=false);
   Real DoD_bat(start=0.1, fixed=true);
   Real R;
   Real Voc;
   Real SOC( start=0.9,fixed=true);
  Modelica.Units.SI.Power P_batt;
  Modelica.Units.SI.Energy E_batt;

   Real P_grid;
   Real P_surplus;
   Real E_surplus;
   Real Self_consumption_ratio;
   Real P_elec;
   Real I_batt;
   Real V_batt;
   Real P_con;
   Real E_con;

     Real P_grid_used;
     Real  Power_house;
     Real E_house_pv;
     Real Taux;
     Real P_pv_Cons;

     Real P_consumption_EV;
    Real E_consumption_EV;
    Real P_ev_House;
    Real E_grid_used;
    Real P_pv_ve;
    Real E_pv_ve;
     Real E_house;
    Real  Self_production_ratio1;
    Real Self_production_ratio2;
    Real P_bis;
    Real E_bis;
    Real t;
    Real Cost_bornes_VE;
    constant Real epsilon = 100*Modelica.Constants.eps;

  Modelica.Blocks.Interfaces.RealOutput P_ab_ba "absolute value of the battery power"
    annotation (Placement(transformation(extent={{80,-98},{100,-78}}),
        iconTransformation(extent={{80,-92},{92,-80}})));
  Modelica.Blocks.Math.Min min
    annotation (Placement(transformation(origin = {36, -14}, extent = {{-16, 14}, {4, 34}})));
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
        Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/Presence_home_.txt"))
     "presence habits in the weekdays for the EV"
    annotation (Placement(transformation(extent={{18,60},{38,80}})));
  Modelica.Blocks.Interfaces.RealInput Home_load(unit="W") annotation (
      Placement(transformation(extent={{-120,-138},{-80,-98}}),
        iconTransformation(extent={{-100,-118},{-80,-98}})));
  Modelica.Blocks.Sources.RealExpression abs_P_batt(y = abs(P_batt)) annotation(
    Placement(transformation(origin = {-38, -40}, extent = {{-26, -10}, {26, 10}})));
algorithm


    if (SOM>=1 and P_elec >= Home_load) then
          P_batt:=noEvent(if (SOC > 0.2) then P_inv + P_aux else 0);
          P_pv_Cons:= Home_load;
          P_grid_used:= 0;
          P_ev_House:=0;
          Power_house:= Home_load;
          P_pv_ve:=0;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=0;
  end if;

  if (SOM>=1 and P_elec<Home_load) then
          P_batt:=noEvent(if (SOC > 0.2) then P_inv + P_aux else 0);
          P_pv_Cons:=P_elec;
          P_ev_House:=0;
          P_grid_used:= Home_load - P_elec;
          Power_house:=P_elec + P_grid_used;
          P_pv_ve:=0;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=0;
  end if;

  if (SOM<1 and abs(habits_day_night.y[1]) < epsilon and P_elec >= Home_load and SOC>=0.9) then
          P_batt:=0;
          P_pv_Cons:= Home_load;
          P_grid_used:= 0;
          P_ev_House:=0;
          Power_house:= Home_load;
          P_pv_ve:=0;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=0;
  end if;
  if (SOM<1 and abs(habits_day_night.y[1]) < epsilon and P_elec >= Home_load and SOC<0.9) then
          P_batt:=noEvent(if (SOC > 0.60) then 0 else (-10000));//P_grid_work=-10000
          P_pv_Cons:= Home_load;
          P_grid_used:= 0;
          P_ev_House:=0;
          Power_house:= Home_load;
          P_pv_ve:=0;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=-P_batt;
  end if;

  if (SOM<1 and abs(habits_day_night.y[1]) < epsilon and P_elec < Home_load and SOC>=0.9) then

          P_batt:=0;
          P_pv_Cons:=P_elec;
          P_grid_used:= Home_load - P_elec;
          P_ev_House:=0;
          Power_house:=P_elec + P_grid_used;
          P_pv_ve:=0;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=0;

  end if;

  if (SOM<1 and abs(habits_day_night.y[1]) < epsilon and P_elec < Home_load and SOC<0.9 and SOC>=0.60) then

          P_batt:=0;
          P_pv_Cons:=P_elec;
          P_grid_used:= Home_load - P_elec;
          P_ev_House:=0;
          Power_house:=P_elec + P_grid_used;
          P_pv_ve:=0;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=0;

  end if;

  if (SOM<1 and abs(habits_day_night.y[1]) < epsilon and P_elec < Home_load and SOC<0.60) then

          P_batt:=-10000;
          P_pv_Cons:=P_elec;
          P_grid_used:= Home_load - P_elec;
          P_ev_House:=0;
          Power_house:=P_elec + P_grid_used;
          P_pv_ve:=0;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=-P_batt;

  end if;

  if (SOM<1 and abs(habits_day_night.y[1]-1) < epsilon and abs(habits_WE.y[1]) < epsilon and P_elec >= Home_load) then
          P_batt:=noEvent(if (SOC > 0.9) then 0 else -(P_elec - Home_load)); //P_grid_house
          P_pv_Cons:= Home_load;
          P_ev_House:=0;
          P_grid_used:= 0;
          Power_house:= Home_load;
          P_pv_ve:=-P_batt;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=0;
  end if;

   if (SOM<1 and abs(habits_day_night.y[1]-1) < epsilon and abs(habits_WE.y[1]) < epsilon and P_elec < Home_load) then
          P_batt:=noEvent(if (SOC > 0.45) then P_ev_House else (0));//P_grid_house
          P_pv_Cons:=P_elec;
          P_ev_House:=noEvent(if (SOC < 0.45) then 0 else Home_load
       - P_elec);
          P_grid_used:= noEvent(if (SOC<0.45)  then Home_load - P_elec else  0);
          Power_house:=P_elec + P_grid_used+P_ev_House;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=0;
   end if;

   if (SOM<1 and abs(habits_day_night.y[1]-1) < epsilon and abs(habits_WE.y[1]-1) < epsilon and SOC<0.5) then
          P_batt:=-P_elec;//P_grid_house
          P_pv_Cons:=0;
          P_ev_House:=0;
          P_grid_used:=Home_load;
          Power_house:=Home_load;
          P_pv_ve:=-P_batt;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=0;
   end if;

   if (SOM<1 and abs(habits_day_night.y[1]-1) < epsilon and abs(habits_WE.y[1]-1) < epsilon and P_elec < Home_load) then
          P_batt:=noEvent(if (SOC > 0.45) then P_ev_House else 0);//P_grid_house
          P_pv_Cons:=P_elec;
          P_ev_House:=noEvent(if (SOC < 0.45) then 0 else Home_load
       - P_elec);
          P_grid_used:=noEvent(if (SOC<0.45)  then Home_load - P_elec else  0);
          Power_house:=Home_load;
          P_pv_ve:=0;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=0;
   end if;

   if (SOM<1 and abs(habits_day_night.y[1]-1) < epsilon and abs(habits_WE.y[1]-1) < epsilon and  P_elec >= Home_load) then
          P_batt:=noEvent(if (SOC > 0.9) then 0 else -(P_elec - Home_load)); //P_grid_house
          P_pv_Cons:=Home_load;
          P_ev_House:=0;
          P_grid_used:=0;
          Power_house:=Home_load;
          P_pv_ve:=-P_batt;
          Taux:=noEvent(if (Prod_pv > 0) then (E_house_pv+E_pv_ve)/Prod_pv else 0);
          P_bis:=0;
  end if;
equation

    der(E_house_pv)=P_pv_Cons/3.6e6;
    der(E_pv_ve)=P_pv_ve/3.6e6;

     I_inv =(P_em + P_inv_loss)/(V*216);
     I=P_batt/(V*6*216);

     P_grid=P_Grid;
     if Grid_charging then
     P_elec=0;
     else
     P_elec=P_elec_pv;
     end if;
      der(E_grid_used)=P_grid_used;

    if abs(habits_WE.y[1]-1.0) < epsilon then
      P_con=noEvent( if (abs(SOM-1) < epsilon) then 0 else min.y);
    else  P_con=0;
    end if;
   der(E_con)=P_con/3600/1000;
   P_surplus=noEvent( if abs(SOM-1) < epsilon then P_elec else (P_elec - min.y));
   der(E_surplus)=P_surplus/3600/1000;
   der(E_house)=Power_house/3600/1000;
     Self_production_ratio1=noEvent(if (E_house>0) then (E_house_pv)/E_house else 0);
     Self_production_ratio2=noEvent(if (E_house+E_consumption_EV>0 or E_house+E_consumption_EV<0) then (E_con+E_house_pv)/(E_house+E_consumption_EV) else 0);

     der(E_bis)=P_bis/3600/1000;
     t=E_bis/10;
     Cost_bornes_VE=t*12*0.6;

  Self_consumption_ratio =noEvent(if (Prod_pv>0) then (E_con+E_house_pv)/Prod_pv else 0);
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

   der(E_batt)=P_batt/3600/1000;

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

  connect(P_elec_pv, min.u1) annotation (Line(points={{-100,-8},{-60,-8},{-60,16},
          {18,16}}, color={0,0,127}));
  connect(abs_P_batt.y, min.u2) annotation(
    Line(points = {{-10, -40}, {0, -40}, {0, 4}, {18, 4}}, color = {0, 0, 127}));
  connect(abs_P_batt.y, P_ab_ba) annotation(
    Line(points = {{-10, -40}, {0, -40}, {0, -88}, {90, -88}}, color = {0, 0, 127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-160,-120},
            {100,100}}), graphics={Bitmap(extent={{-90,-82},{64,88}},
            fileName=
              "modelica://BuildSysPro/Resources/Images/VE/car-battery.jpg")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false, extent={{-160,-120},{100,100}})),
    Documentation(info="<html>
<p>Battery with management and reverse system</p>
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
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author :  Hassan Ait Khald, EDF (2018)<br>
--------------------------------------------------------------</b></p>
</html>"));
end Battery_reverse;
