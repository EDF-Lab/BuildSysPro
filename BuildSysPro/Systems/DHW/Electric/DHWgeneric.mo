within BuildSysPro.Systems.DHW.Electric;
model DHWgeneric
  "Stratified electric DHW tank with possibility of direct injection of electricity (e.g. PV) and heat exchanger"


//----------------------------------------------------------------------------------------------------------------------------------------------//
//----- Declarative section -----//

  // Outlet mixed water temperature
  parameter Boolean mitigeur=true
    "Withdrawal after mixer = true; before mixer = false";
  parameter Modelica.Units.SI.Temperature Tmit=313.15
    "Desired mixed water temperature at outlet (draw; default 40°C)"
    annotation (Dialog(enable=mitigeur));

  // Use of external regulation
  parameter Boolean regul_externe=false "Use of external regulation"
    annotation(Dialog(group="Type of regulation"));
  parameter Integer nSonde(max=nc)=1 "Number of the layer where the temperature sensor is placed (case of external regulation: a single probe)"
    annotation(Dialog(group="Type of regulation",enable=regul_externe));

  // Description of the balloon
  parameter Boolean res_elec=true
      annotation (Dialog(
      compact=true,
      tab="Description of the balloon",
      group="Heating elements"), choices(
      choice=true "Presence of electrical resistance",
      choice=false "Absence of electrical resistance",
      radioButtons=true));
  parameter Boolean injection_elec=false
      annotation (Dialog(
      compact=true,
      tab="Description of the balloon",
      group="Heating elements"), choices(
      choice=true
        "Presence of direct injection of electricity (example: photovoltaic production)",
      choice=false "Absence of direct injection of electricity",
      radioButtons=true));
  parameter Boolean echangeur=false
      annotation (Dialog(
      compact=true,
      tab="Description of the balloon",
      group="Heating elements"), choices(
      choice=true "Presence of an exchanger in the tank (e.g. CESI)",
      choice=false "Absence of exchanger",
      radioButtons=true));


  // Ball geometry
public
  parameter Modelica.Units.SI.Volume V=0.200 "Volume"
    annotation (Dialog(tab="Description of the balloon", group="Geometry"));
  parameter Modelica.Units.SI.Length d=0.5 "Diameter"
    annotation (Dialog(tab="Description of the balloon", group="Geometry"));
  parameter Integer nc=10 "Number of layers considered in the balloon "
    annotation (Dialog(tab="Description of the balloon",group="Geometry"));

  // Loss
  parameter Modelica.Units.SI.Length e=0.04 "Epaisseur de l'isolant"
    annotation (Dialog(tab="Description of the balloon", group="Losses"));
  parameter Modelica.Units.SI.ThermalConductivity lambda=0.04
    "Thermal conductivity of the insulation"
    annotation (Dialog(tab="Description of the balloon", group="Losses"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer he=10
    "Global external exchange coefficient"
    annotation (Dialog(tab="Description of the balloon", group="Losses"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer U=(1.1 + 0.05/V)/(e/
      lambda + 1/he) "Transmission coefficient (default AICVF formula)"
    annotation (Dialog(tab="Description of the balloon", group="Losses"));

  // Fluide
  parameter Modelica.Units.SI.Density rho=1000 "Density"
    annotation (Dialog(tab="Description of the balloon", group="Fluide"));
  parameter Modelica.Units.SI.SpecificHeatCapacity Cp=4185 "Chaleur massique"
    annotation (Dialog(tab="Description of the balloon", group="Fluide"));
  parameter Modelica.Units.SI.ThermalConductivity lambda_eau=0.62
    "Conductivity"
    annotation (Dialog(tab="Description of the balloon", group="Fluide"));

  // Limiting convective exchange coefficients in water
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer kup=1e6
    "Coef. superior" annotation (Dialog(tab="Description of the balloon", group=
          "Convection in the fluid"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer kdown=1
    "Coef. lower" annotation (Dialog(tab="Description of the balloon", group=
          "Convection in the fluid"));


  // Cold water supply
  parameter Integer n_cold=1 "Cold water injection layer number"
    annotation (Dialog(tab="Cold water"));


  // Electrical resistance
  parameter Integer nInj1=1
    "Power injection layer number (electrical resistance)"
    annotation (Dialog(tab="Electrical resistance", enable=(res_elec==true or regul_externe==true)));
  parameter Integer nSonde1=1
    "Number of the layer where the corresponding temperature probe is located"
    annotation (Dialog(tab="Electrical resistance", enable=(res_elec==true and regul_externe==false)));

  parameter Modelica.Units.SI.Power Pres=2500
    "Electrical power of the resistance connected to the network in W"
    annotation (Dialog(tab="Electrical resistance", enable=res_elec == true or
          regul_externe == true));
  parameter Modelica.Units.SI.Temperature T_sp1=328.15
    "Setpoint temperature" annotation (Dialog(
      tab="Electrical resistance",
      group="Regulation",
      enable=(res_elec == true or regul_externe == true)));
  parameter Modelica.Units.SI.Temperature Tinit[nc]= fill(T_sp1,nc);

  parameter Modelica.Units.SI.TemperatureDifference dT1=3
    "half-band hysteresis" annotation (Dialog(
      tab="Electrical resistance",
      group="Regulation",
      enable=(res_elec == true and regul_externe == false)));


  // Direct Electric Injection
  parameter Integer nInj2=1
    "Direct power injection layer number"
    annotation (Dialog(tab="Direct Electric Injection", enable=(injection_elec==true and regul_externe==false)));
  parameter Integer nSonde2=1
    "Number of the layer where the corresponding temperature probe is located"
    annotation (Dialog(tab="Direct Electric Injection", enable=(injection_elec==true and regul_externe==false)));

  parameter Modelica.Units.SI.Temperature T_sp2=353.15
    "Setpoint temperature" annotation (Dialog(
      tab="Direct Electric Injection",
      group="Regulation",
      enable=(injection_elec == true and regul_externe == false)));
  parameter Modelica.Units.SI.TemperatureDifference dT2=3
    "half-band hysteresis" annotation (Dialog(
      tab="Direct Electric Injection",
      group="Regulation",
      enable=(injection_elec == true and regul_externe == false)));


  // Echangeur
  parameter Integer nInj_haut=1
    "Exchanger location upper layer number"
    annotation (Dialog(tab="Echangeur", enable=(echangeur==true or regul_externe==true)));
  parameter Integer nInj_bas=1
    "Lower layer number of exchanger location"
    annotation (Dialog(tab="Echangeur", enable=(echangeur==true or regul_externe==true)));
  parameter Integer nSonde3=1
    "Number of the layer where the corresponding temperature probe is located"
    annotation (Dialog(tab="Echangeur", enable=(echangeur==true and regul_externe==false)));

  parameter Modelica.Units.SI.Temperature T_sp3=353.15
    "Setpoint temperature" annotation (Dialog(
      tab="Echangeur",
      group="Regulation",
      enable=(echangeur == true and regul_externe == false)));
  parameter Modelica.Units.SI.TemperatureDifference dT3=3
    "half-band hysteresis" annotation (Dialog(
      tab="Echangeur",
      group="Regulation",
      enable=(echangeur == true and regul_externe == false)));
  parameter Modelica.Units.SI.TemperatureDifference dT4=7
    "if the inlet temperature in the exchanger is higher than the temperature of the probe + dT4, the fluid in the exchanger circulates"
    annotation (Dialog(
      tab="Echangeur",
      group="Regulation",
      enable=(echangeur == true and regul_externe == false)));
  parameter Modelica.Units.SI.TemperatureDifference dT5=4
    "if the inlet temperature in the exchanger is lower than the temperature of the probe + dT5, the fluid in the exchanger does not circulate"
    annotation (Dialog(
      tab="Echangeur",
      group="Regulation",
      enable=(echangeur == true and regul_externe == false)));

  parameter Modelica.Units.SI.Volume vol_echangeur=0.0062
    "Exchanger volume" annotation (Dialog(
      tab="Echangeur",
      group="Exchanger sizing",
      enable=(echangeur == true or regul_externe == true)));
  parameter Modelica.Units.SI.Area surf_echangeur=1 "Exchanger surface"
    annotation (Dialog(
      tab="Echangeur",
      group="Exchanger sizing",
      enable=(echangeur == true or regul_externe == true)));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer h_echangeur=600
    "Heat transfer coefficient of the exchanger" annotation (Dialog(
      tab="Echangeur",
      group="Exchanger sizing",
      enable=(echangeur == true or regul_externe == true)));

  parameter Modelica.Units.SI.Density rho2=1000 "Density" annotation (
      Dialog(
      tab="Echangeur",
      group="Fluide",
      enable=(echangeur == true or regul_externe == true)));
  parameter Modelica.Units.SI.SpecificHeatCapacity Cp2=3500 "Chaleur massique"
    annotation (Dialog(
      tab="Echangeur",
      group="Fluide",
      enable=(echangeur == true or regul_externe == true)));
  parameter Modelica.Units.SI.ThermalConductivity lambda2=0.47 "Conductivity"
    annotation (Dialog(
      tab="Echangeur",
      group="Fluide",
      enable=(echangeur == true or regul_externe == true)));

  Modelica.Units.SI.Temperature T[nc];
  Modelica.Units.SI.Temperature T_fluide_ech[nInj_haut - nInj_bas + 2];
  Real E_perte_kWh "Energy loss through the tank envelope in kWh";
  Real E_Chauffage_eau_kWh "Tank water heating energy in kWh";
  Modelica.Units.SI.MassFlowRate debit_reel
    "actual drawing flow at DHW temperature";

protected
  constant Real pi=Modelica.Constants.pi;
  constant Real coef36=1.0/3.6e6;

  parameter Modelica.Units.SI.Area Sb=pi*d*d/4 "Balloon base surface";
  parameter Modelica.Units.SI.Length H=V/Sb "Ball Height";
  parameter Modelica.Units.SI.Area Slat=(pi*d*H)/nc "Side surface of a layer";
  parameter Modelica.Units.SI.Area S1=Sb + Slat
    "Layer 1 exchange surface";
  parameter Modelica.Units.SI.Area St=2*Sb + nc*Slat
    "Total ball exchange surface";

  parameter Modelica.Units.SI.Length d2=4*vol_echangeur/surf_echangeur
    "Diameter of the exchanger tubes";
  parameter Modelica.Units.SI.Length L=surf_echangeur/(Modelica.Constants.pi*d2)
    "length of the exchanger tube";

  parameter Modelica.Units.SI.HeatCapacity C=rho*Cp*V/nc;
  parameter Modelica.Units.SI.HeatCapacity C2=rho2*Cp2*vol_echangeur/(nInj_haut
       - nInj_bas + 1);
  parameter Real cond=lambda_eau*Sb/(H/nc);

  parameter Integer nS1 = if regul_externe then nSonde else nSonde1
    "Number of the layer where the temperature probe for the electrical resistance is located (internal variable)";
  parameter Integer nS2 = nSonde2
    "Number of the layer where the temperature probe for electrical injection is located (internal variable)";
  parameter Integer nS3 = if regul_externe then nSonde else nSonde3
    "Number of the layer where the temperature probe for the exchanger is located (internal variable)";

  Integer Hyst1(start=0) "Hysteresis 1";
  Integer Hyst2(start=0) "Hysteresis 2";
  Integer Hyst3_1(start=0) "Hysteresis 3 bis1";
  Integer Hyst3_2(start=0) "Hysteresis 3 bis2";
  Integer Hyst3(start=0) "Hysteresis 3";

  Real sigma_perte=sum(perte) "Loss through the balloon envelope in W";
  Real sigma_puis=sum(puis) "Power injected into the tank in W";
  Modelica.Units.SI.Power puis[nc];
  Modelica.Units.SI.Power perte[nc];
  Modelica.Units.SI.Power conv[nc];
  Modelica.Units.SI.Power ech[nc];
  Modelica.Units.SI.Power eaufroide[nc];
  Real Tamb=T_int.T;
  Real MC;
  Real MC2;
  Real pourcentage_eau_chaude;


// Connecteurs publics
// Inputs optionnels (selon configuration)
public
  Modelica.Blocks.Interfaces.RealInput OnOff if res_elec
    "On(1)/Off(0) signal of the electrical resistance"
    annotation (Placement(transformation(extent={{-100,46},{-80,66}}),
        iconTransformation(extent={{-80,50},{-60,70}})));

  Modelica.Blocks.Interfaces.RealInput P_injection if injection_elec
    "Electrical power directly injected into the balloon"
    annotation (Placement(transformation(extent={{-100,6},{-80,26}}),
        iconTransformation(extent={{-80,10},{-60,30}})));

  Modelica.Blocks.Interfaces.RealInput Tentree_echangeur if echangeur
    "Exchanger inlet temperature [K]"
    annotation (Placement(
        transformation(extent={{-100,-30},{-80,-10}}),iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-70,-30})));

  Modelica.Blocks.Interfaces.RealInput debit_echangeur if echangeur
    "Flow rate of fluid in the exchanger [kg/s]"
     annotation (Placement(
        transformation(extent={{-100,-50},{-80,-30}}),iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-70,-10})));

// Inputs / Ports
public
  Modelica.Blocks.Interfaces.RealInput T_cold "Cold water temperature [K]"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={0,-120}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-90})));

  Modelica.Blocks.Interfaces.RealInput debit_mitige "drawing rate [kg/s]"
      annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-20,90}),
        iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-10,90})));

  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b T_int "Ambient air"
    annotation (Placement(transformation(extent={{-44,-116},{-24,-96}}),
        iconTransformation(extent={{-40,-100},{-20,-80}})));


// Outputs
public
  Modelica.Blocks.Interfaces.RealOutput Pelec
    "Electrical power by electrical resistance [W]"
    annotation (Placement(
        transformation(extent={{60,50},{80,70}}), iconTransformation(
          extent={{60,60},{80,80}})));

  Modelica.Blocks.Interfaces.RealOutput Consoelec_reseau_kWh
    "Network electricity consumption [kWh]"
    annotation (Placement(transformation(extent={{60,32},{80,52}}),
         iconTransformation(
         extent={{60,40},{80,60}})));

  Modelica.Blocks.Interfaces.RealOutput P_injection_conso
    "Directly injected power actually consumed [W]"
    annotation (Placement(
        transformation(extent={{60,8},{80,28}}),
        iconTransformation(
          extent={{60,10},{80,30}})));

  Modelica.Blocks.Interfaces.RealOutput Utilisation_injection_kWh
    "Utilisation de l'injection directe [kWh]"
    annotation (Placement(transformation(
          extent={{60,-18},{80,2}}),
          iconTransformation(extent={{60,-10},{80,10}})));

  Modelica.Blocks.Interfaces.RealOutput Pertes_injection_kWh
    "Losses of directly injected electricity [kWh]"
    annotation (Placement(transformation(
          extent={{60,-44},{80,-24}}), iconTransformation(extent={{60,-30},{80,-10}})));

  Modelica.Blocks.Interfaces.RealOutput Tsortie_echangeur(start=T_sp1)
    "Exchanger outlet temperature [K]"  annotation (Placement(
        transformation(extent={{-80,-68},{-96,-52}}),
        iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-70,-50})));

  Modelica.Blocks.Interfaces.RealOutput E_Echangeur_kWh
    "Thermal inputs via the exchanger [kWh_th]"
     annotation (Placement(
        transformation(extent={{60,-78},{80,-58}}), iconTransformation(
          extent={{60,-80},{80,-60}})));

  Modelica.Blocks.Interfaces.RealOutput P_Echangeur
    "Thermal inputs (power) via the exchanger [W]"
    annotation (Placement(
        transformation(extent={{60,-96},{80,-76}}), iconTransformation(
          extent={{60,-60},{80,-40}})));


  Modelica.Blocks.Interfaces.BooleanOutput OnOff_echangeur
    "Fluid circulating in the exchanger [true] or not circulating [false]"
    annotation (
      Placement(transformation(extent={{-80,-88},{-96,-72}}),
        iconTransformation(extent={{-60,-80},{-80,-60}})));

  Modelica.Blocks.Interfaces.RealOutput T_out
    "Water temperature in the tank [K]" annotation (Placement(
        transformation(extent={{-10,-10},{10,10}},
        rotation=90,
        origin={16,90}),iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={16,90})));

  Modelica.Blocks.Interfaces.RealOutput T_sensor if regul_externe
    "Water temperature in the nSonde layer [K]"
    annotation (Placement(
        transformation(extent={{-10,-10},{10,10}}, rotation=90,  origin={-70,90}),
        iconTransformation(
        extent={{-10,-10},{10,10}}, rotation=90, origin={-48,90})));


// Connecteurs internes
protected
  Modelica.Blocks.Interfaces.RealInput OnOff_internal
    "On(1)/Off(0) signal of the electrical resistance (Internal connector for optional configuration)";
  Modelica.Blocks.Interfaces.RealInput P_injection_internal
    "Electrical power directly injected into the tank (Internal connector for optional configuration)";
  Modelica.Blocks.Interfaces.RealInput debit_echangeur_internal
    "Fluid flow rate in the exchanger [kg/s] (Internal connector for optional configuration)";
  Modelica.Blocks.Interfaces.RealInput Tentree_echangeur_internal
    "Exchanger inlet temperature [K] (Internal connector for optional configuration)";
  Modelica.Blocks.Interfaces.RealOutput T_sensor_internal
    "Water temperature in the nSonde layer [K] (Internal connector for optional configuration)";


//----------------------------------------------------------------------------------------------------------------------------------------------//
//----- Section of algorithms and equations -----//
equation

  connect(OnOff, OnOff_internal);
  if not res_elec then
    OnOff_internal=1;
  end if;

  connect(P_injection, P_injection_internal);
  if not injection_elec then
    P_injection_internal=1;
  end if;

  connect(debit_echangeur, debit_echangeur_internal);
  if not  echangeur then
    debit_echangeur_internal=1;
  end if;

  connect(Tentree_echangeur, Tentree_echangeur_internal);
  if not  echangeur then
    Tentree_echangeur_internal=1;
  end if;

  pourcentage_eau_chaude =if mitigeur then (if noEvent(T_out > Tmit) then (Tmit -
    T_cold)/(T_out - T_cold) else 1) else 1;
  debit_reel = pourcentage_eau_chaude*debit_mitige;
  MC = debit_reel*Cp;
  Hyst1 = if (res_elec and not regul_externe) then (if T[nS1] < T_sp1 - dT1 then 1 elseif T[nS1] > T_sp1 + dT1
     then 0 else pre(Hyst1)) else 0;
  Hyst2 = if (injection_elec and not regul_externe) then (if T[nS2] < T_sp2 - dT2 then 1 elseif T[nS2] > T_sp2 + dT2
     then 0 else pre(Hyst2)) else 0;
  Hyst3_1=if (echangeur and not regul_externe) then (if T[nS3] < T_sp3 - dT3 then 1 elseif T[nS3] > T_sp3 + dT3
     then 0 else pre(Hyst3_1)) else 0;
  Hyst3_2=if (echangeur and not regul_externe) then (if Tentree_echangeur_internal>T[nS3]+dT4 then 1 elseif Tentree_echangeur_internal<T[nS3]+dT5 then 0 else pre(Hyst3_2)) else 0;
  Hyst3 = Hyst3_1*Hyst3_2;
  MC2 = if regul_externe then debit_echangeur_internal*Cp2 elseif  echangeur then Hyst3*debit_echangeur_internal*Cp2 else 0;
  OnOff_echangeur = if Hyst3==1 then true else false;
  Pelec = if regul_externe then OnOff_internal*Pres else OnOff_internal*Pres*Hyst1;
  P_injection_conso = Hyst2*P_injection_internal;
  for i in 1:nc loop
    puis[i] = Pelec*(if i == nInj1 then 1 else 0)+ P_injection_conso*(if i == nInj2 then 1 else 0);
  end for;

  T_fluide_ech[nInj_haut-nInj_bas+2]=Tentree_echangeur_internal;

  for i in 1:nc loop
    if nInj_bas<=i and i<=nInj_haut then
      ech[i]=if  echangeur then h_echangeur*surf_echangeur*(T_fluide_ech[i-nInj_bas+1]-T[i])/(nInj_haut-nInj_bas+1) else 0;
    else
      ech[i]=0;
    end if;
  end for;

  if nInj_haut-nInj_bas+1>=1 then
    for i in nInj_bas+1:nInj_haut+1 loop
        MC2*(T_fluide_ech[i-nInj_bas]-T_fluide_ech[i-nInj_bas+1])=-C2*der(T_fluide_ech[i-nInj_bas])-ech[i-1];
    end for;
  end if;

  Tsortie_echangeur=T_fluide_ech[1];

  eaufroide[n_cold]=MC*(T_cold - T[n_cold]);
  if n_cold>1 then
    for j in 1:n_cold-1 loop
      eaufroide[j]=0;
    end for;
  end if;
  if n_cold<nc then
    for j in n_cold+1:nc loop
      eaufroide[j]=MC*(T[j-1]-T[j]);
    end for;
  end if;

  if nc > 1 then
    perte[1] = U*S1*(T[1] - Tamb);
    conv[1] = (if T[1] > T[2] then kup else kdown)*Sb*(T[2] - T[1]);
    C*der(T[1]) = puis[1] + ech[1] - perte[1] + eaufroide[1] + conv[1] + cond*(
      T[2] - T[1]);
  else
    perte[1] = U*St*(T[1] - Tamb);
    conv[1] = 0.0;
    C*der(T[1]) = puis[1] - perte[1] + eaufroide[1] + conv[1] + ech[1];
  end if;
  if nc > 1 then
    for i in 2:nc - 1 loop
      perte[i] = U*Slat*(T[i] - Tamb);
      conv[i] = (if T[i] > T[i + 1] then kup else kdown)*Sb*(T[i + 1] - T[
        i]);
      C*der(T[i]) = puis[i] - perte[i] + eaufroide[i] + conv[i]
         - conv[i - 1] + cond*(T[i - 1] + T[i + 1] - 2*T[i]) + ech[i];
    end for;
    perte[nc] = U*S1*(T[nc] - Tamb);
    conv[nc] = 0;
    C*der(T[nc]) = puis[nc] - perte[nc] + eaufroide[nc] + 0 -
      conv[nc - 1] + cond*(T[nc - 1] - T[nc]) + ech[nc];
  end if;

  T_out = T[nc];

  T_sensor_internal = T[nSonde];
  if regul_externe then
    connect(T_sensor, T_sensor_internal);
  //T_sensor = T[nSonde];
  end if;

  der(Consoelec_reseau_kWh) = Pelec*coef36;
  der(Utilisation_injection_kWh) = P_injection_conso*coef36;
  der(Pertes_injection_kWh) = (P_injection_internal - P_injection_conso)*coef36;
  der(E_Chauffage_eau_kWh) = MC*(T[nc] - T_cold)*coef36;
  der(E_Echangeur_kWh) = MC2*(Tentree_echangeur_internal - Tsortie_echangeur)*coef36;
  P_Echangeur = MC2*(Tentree_echangeur_internal - Tsortie_echangeur);
  der(E_perte_kWh) = sigma_perte*coef36;
  T_int.Q_flow = -sigma_perte;


initial equation
  //  der(T)=fill(0,nc);
  T = Tinit;
  E_Chauffage_eau_kWh = 0.0;
  E_perte_kWh = 0.0;

  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}}),  graphics={
        Rectangle(
          extent={{-104,70},{100,34}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash),
        Text(
          extent={{-22,58},{16,50}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          textString="Network electricity consumption"),
        Polygon(
          points={{-104,0},{-104,30},{100,30},{100,-50},{40,-50},{40,0},{-104,0}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          smooth=Smooth.None),
        Text(
          extent={{-30,24},{24,12}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          textString="Direct injection 
electricity (e.g. PV)"),
        Line(
          points={{-104,-4},{-104,-92},{100,-92},{100,-56},{20,-56},{20,-4},{-104,
              -4}},
          color={0,0,0},
          smooth=Smooth.None,
          pattern=LinePattern.Dash),
        Text(
          extent={{-20,-56},{14,-62}},
          lineColor={0,0,0},
          pattern=LinePattern.Dash,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          textString="Echangeur")}),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                         graphics={Rectangle(
                extent={{-60,0},{60,-40}},
                lineColor={0,0,255},
                fillColor={255,170,170},
                fillPattern=FillPattern.Solid),Rectangle(
                extent={{-60,80},{60,0}},
                lineColor={0,0,255},
                fillColor={255,85,85},
                fillPattern=FillPattern.Solid),Text(
                extent={{-60,16},{60,-14}},
                lineColor={0,0,255},
                fillColor={255,85,85},
                fillPattern=FillPattern.Solid,
                textString="ECS
laminate"),
       Text(    extent={{-12,80},{48,62}},
                lineColor={0,0,255},
                textString="T_out"),Rectangle(
                extent={{-60,-40},{60,-80}},
                lineColor={0,0,255},
                fillColor={0,0,255},
                fillPattern=FillPattern.Solid)}),
    Documentation(info="<html>
<h4>Stratified electric DHW tank with possibility of direct injection of electricity (e.g. PV) and heat exchanger </h4>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This generic DHW tank allows you to take into account:</p>
<ul>
<li>a resistance <b>electric</b> connected to the <b>network</b></li>
<li>an electrical resistance with<b> direct injection of electricity</b> (PV origin for example)</li>
<li><b>a heat exchanger</b> (if the DHW is connected to solar thermal or PVT for example)</li>
</ul>
<p>The balloon is assumed to be cylindrical: diameter d and height H.</p>
<p>The insulation (lambda conductivity and thickness e) is distributed uniformly on the exterior surface of the balloon.</p>
<p>The water mass is assumed to be stratified in the height direction by taking into account convective coefficients accounting for the necessary upward stratification of temperatures.</p>
<p>Heat storage in the tank results from the superposition of 3 heat flows:</p>
<ul>
<li>the electrical power of the network injected into the water using a power resistor Pres to maintain the setpoint T_sp1 following an On/Off signal (OnOff),</li>
<ul><li>The regulation is hysteresis with a half-band dT1 on either side of the setpoint: Hyst1 = if Tsonde1&lt;T_sp1-dT1 then 1 elseif Tsonde1&gt;T_sp1+dT1 then 0 else pre(Hyst1)</li>
<li>The electrical power of the network injected into the water is equal to: Pelec = OnOff x Pres x Hyst1 </li></ul>

<li>the electrical power directly injected into the water to maintain a set point T_sp2</li>
<ul><li>The regulation is hysteresis with a half-band dT2 on either side of the setpoint: Hyst2 = if Tsonde2&lt;T_sp2-dT2 then 1 elseif Tsonde2&gt;T_sp2+dT2 then 0 else pre(Hyst2)</li>
<li> The electrical power directly injected into the water is equal to: Pelec = P_injection x Hyst2</li></ul>

<li>the thermal power provided by the heat exchanger to maintain a set point T_sp3</li>
<ul><li>The regulation is hysteresis with a half-band dT3 on either side of the setpoint: Hyst3 = if Tsonde3&lt;T_sp3-dT3 then 1 elseif Tsonde3&gt;T_sp3+dT3 then 0 else pre(Hyst3)</li>
<li>The circulation of the fluid in the exchanger is subject to hysteresis regulation</li></ul>

<li>the power participating in the heating of the drawing flow which enters the tank with a temperature T_cold (cold water) and leaves at the temperature T,</li>
<ul><li>The water heating power is equal to: debit.Cp.(T - T_cold) </li></ul>

<li>the losses of the tank through its envelope calculated according to reference [1]:</li>
<ul><li>We admit an average external exchange coefficient he = 10 W/(m&sup2;.K)</li>
<li>The loss coefficient is worth as a first approximation: KS = (1.1 +0.05/V).h.S with 1/h = 1/he + e/lambda, S = pi.d.(H + d/2) and V = pi.d&sup2;.H/4 </li></ul>
</ul>

<p><b><u><i>Use of an external regulation:</i></u></b><br>
It is possible to use this ball with a <b>external regulation</b>. The model has been adapted for a dual-use heat pump. 
In this case, the heat flows come from an exchanger and an additional electrical resistance (to be clearly indicated in the model configuration HMI, cf. <i>Instructions for use</i> below). 
Hysteresis regulation is therefore not used in this case. 
In addition, it is considered that a single temperature probe is used whose temperature is reported at the output of the model for use in external regulation. </p>


<p><u><b>Bibliography</b></u></p>
<p>[1]: E.C.S. : domestic hot water in residential and tertiary buildings - Design and calculation of installations, <i>Collection of AICVF guides</i>, pyc edition, first edition, 1991</p>

<p><u><b>Instructions for use</b></u></p>
<p>The case of using external regulation is only intended for a tank operating with an electrical resistance and an exchanger, without power injection.<br>
<b>Be careful in this case</b> to indicate in the HMI that there is an electrical resistance and an exchanger (tab \"Description of the tank\") to display the correct inputs.</p>

<p>See example: 
<ul><li><a href=\"modelica://BuildSysPro.Systems.DHW.Examples.DHWGeneric\"><code>BuildSysPro.Systems.DHW.Examples.DHWGeneric</code></a></li>
<li><a href=\"modelica://BuildSysPro.Systems.HVAC.Production.HeatPump.VariableSpeed.Examples.MozartAWHPDoubleService\"><code>BuildSysPro.Systems.HVAC.Production.HeatPump.VariableSpeed.Examples.MozartAWHPDoubleService</code></a></li>
</ul></p>

<p><u><b>Known limits / Use precautions</b></u></p>
<p>none, see instructions for use above</p>
<p><u><b>Validations</b></u></p>
<p>Hassan Bouia, Amy Lindsay 03/2014</p>
<p>Alberto Tejeda, Antoine Plotton 2015-2018</p>

<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Hassan BOUIA, Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>05/2014 Alberto Tejeda: correction of an error in the calculation of the diameter of the exchanger tubes d2=4*vol_echangeur/surf_echangeur and not d2=4*vol_echangeur</p>
<p>11/2014 Amy Lindsay: correction of the default values ​​of the thermal power injection and thermal probe layers (value set to 1 by default) so as not to have errors when changing the number of layers of the tank</p>
<p>08/2018 Stéphanie Froidurot: modifications to take into account external regulation for use in a dual-use heat pump.</p>
</html>"));
end DHWgeneric;
