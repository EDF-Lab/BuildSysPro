within BuildSysPro.Systems.DHW.HeatPump;
model HPWaterHeater

public
  Modelica.Blocks.Interfaces.RealInput debit(start=0) "Drawing rate" annotation (
      Placement(transformation(extent={{-140,-80},{-100,-40}}),
        iconTransformation(extent={{-100,-90},{-80,-70}})));

  //import SI=Modelica.SIunits;
  discrete Integer Hyst(start=1);
  Real T[nc](start=fill(T_sp,nc));
  Real perte[nc](start=fill(0,nc));
  Real puis[nc](start=fill(0,nc));
  Real Masse_Eau(start=0);
  Real Conso_eau(start=0);
  Real Conso_eau_tot(start=0);
  Real perte_bal(start=0);
  Real perte_bal_tot(start=0);
  Real Conso_tot(start=0);
  Real sigma_puis(start=0);
  Real sigma_perte(start=0);
  Real delta_t;
  Integer nMA(start=0);
  Real Qevap;
  Real Qcond;
  Real Conso_PAC "Heatpump electric consumption";
  Real Conso_aux "Auxiliary heater electric consumption";
  Real W;

  parameter Integer TypeCOP=1 annotation(choices(choice=0 "variable COP", choice=1
        "constant COP", radioButtons=true));
  parameter Real COPc=2.74 "Constant COP" annotation(Dialog(enable = TypeCOP==1));
  parameter Real C1=0.0535 "Coefficient of correlation COP = C1*Text + C2" annotation (Dialog(enable= TypeCOP==0));
  parameter Real C2=1.8973 "Coefficient of correlation COP = C1*Text + C2" annotation (Dialog(enable= TypeCOP==0));
  discrete Integer OnOffPAC(start=1);
  parameter Integer nc=10 "Number of layers of the tank";
  parameter Integer ncInj=9 "Number of the layer of electric power injection";
  parameter Modelica.Units.SI.Volume volume(displayUnit="l") = 0.3
    "Tank capacity";
  parameter Modelica.Units.SI.Length hauteur=1.8 "Tank height";
  parameter Modelica.Units.SI.ThermalConductivity lambda=0.62
    "Water conductivity";
  parameter Modelica.Units.SI.Density rho=1000 "Water density";
  parameter Modelica.Units.SI.SpecificHeatCapacity cp=4185
    "Water specific heat capacity";
  parameter Modelica.Units.SI.SurfaceCoefficientOfHeatTransfer U=1
    "Transmission coefficient of the tank";
  parameter Modelica.Units.SI.Power Pmax=1600 "Power";
  parameter Modelica.Units.SI.Temperature T_cold=283.15
    "Cold water temperature";
 // parameter Modelica.SIunits.Temperature Tamb=285.15 "Ambient air temperature";
  parameter Modelica.Units.SI.Temperature T_sp=333.15 "Setpoint temperature";
  parameter Real BP=3 "Hysteresis on both sides of T_sp";
  parameter Real ku=1.5e6 "Higher convection coefficient";
  parameter Real kd=10 "Higher convection coefficient";
  //parameter Real COP=2.74 "COP of the machine";
  //parameter Modelica.SIunits.Power W=1600/COP "Electric power";
  parameter Integer ncInjI=3 "Lower layer where the condenser ends";
  parameter Integer ncInjS=7 "Lower layer where the condenser begins";
  Real heure=mod(time/3600,24);
protected
  parameter Integer i=1;
  Real diametre=sqrt(4*(volume/1000)/(pi*hauteur));
  Real dz=hauteur/nc;
  //Integer ncInj=integer(hInj/dz)+1;
    //"Layer number of the power injection";
  Real dv=(volume/1000)/nc;
  Real pi=Modelica.Constants.pi;
  Real sint=pi*diametre*hauteur+2*sbase;
  Real sbase=pi*diametre^2/4;
  Real rovcp= rho*dv*cp;
  Real MCp=debit/3600*cp;
  Boolean HC[3]={heure>=0 and heure<=6,heure>=12 and heure<=14, heure>=16 and heure<=18};
  //Integer OnOff=if HC[1] or HC[2] then 1 else 0;
  //Integer Mu=1;
  Real OnOffPmax=OnOff*Pmax;
  Real cond=lambda*sbase/dz;
  Real Slat[2];
  Real conv[nc];
  parameter Real dncInj=(ncInjS-ncInjI+1);
  parameter Real coef36=1/3.6e6;

public
  Modelica.Blocks.Interfaces.RealOutput Pelec "Total electric power" annotation (Placement(
        transformation(extent={{100,60},{120,80}}), iconTransformation(extent={{
            100,60},{120,80}})));
  Modelica.Blocks.Interfaces.RealOutput Cons "Total electric consumption" annotation (
      Placement(transformation(extent={{100,24},{120,44}}), iconTransformation(
          extent={{100,24},{120,44}})));
  Modelica.Blocks.Interfaces.RealOutput Perte "Tank losses"
    annotation (Placement(transformation(extent={{36,-8},{56,12}}),
        iconTransformation(extent={{100,-60},{120,-40}})));

  Modelica.Blocks.Interfaces.RealInput T_int(start=20)
    "Ambient temperature [K]"
    annotation (Placement(transformation(extent={{-140,40},{-100,80}}),
        iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={20,110})));

  Modelica.Blocks.Interfaces.RealInput OnOff(start=20) "OnOff"           annotation (
      Placement(transformation(extent={{-140,70},{-100,110}}),
        iconTransformation(extent={{-100,40},{-80,60}})));

  Modelica.Blocks.Interfaces.RealInput T_ext(start=20) if TypeCOP==0
    "Outside temperature (air intake used on variable COP) [K]"
    annotation (
      Placement(transformation(extent={{-140,12},{-100,52}}),
        iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-20,110})));

  Modelica.Blocks.Interfaces.RealOutput COP(
                                           start=20)                                   annotation (
      Placement(transformation(extent={{100,-110},{140,-70}}),
        iconTransformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={110,-90})));

  Modelica.Blocks.Math.Add CopVariable(k1=C1, k2=C2) if TypeCOP==0
    annotation (Placement(transformation(extent={{-106,4},{-92,18}})));
  Modelica.Blocks.Sources.Constant const1(k=1) if TypeCOP==0
    annotation (Placement(transformation(extent={{-130,0},{-120,10}})));
  Modelica.Blocks.Sources.Constant constCOPc(k=COPc) if TypeCOP==1
    annotation (Placement(transformation(extent={{-110,-22},{-100,-12}})));
algorithm
  //  COP := if (TypeCOP==0) then C1*Text + C2 else COPc; // Calculation done by blocks in the assembly - no other option because of the condition on Text
  W:=Pmax/COP;

equation
  delta_t=if debit>0 then hauteur/(debit*coef36/sbase) else 0;
  when initial() then
    if nc==1 then
      Slat[1]=sint;
      Slat[2]=sint;
    else
      Slat[1]=pi*diametre*dz;
      Slat[2]=Slat[1]+sbase;
    end if;
  end when;
  when Hyst<>pre(Hyst) then
      nMA=pre(nMA)+1;
  end when;
     Hyst=if T[ncInj]<=T_sp-BP then 1 else (if T[ncInj]>= T_sp+BP then 0 else pre(Hyst));
     OnOffPAC=if T[ncInjS]<=T_sp-0.5 then 1 else (if T[ncInjS]>= T_sp+0.5 then 0 else pre(OnOffPAC));
     //OnOffPAC=if T[ncInjI]<=T_sp then 1 else 0;
     Qevap=OnOffPAC*(COP-1)*W;
     Qcond=OnOffPAC*COP*W;
    for i in 1:nc loop
        //puis[i]=OnOffPmax*(if i <> ncInj then 0 else Hyst);
        if i>=ncInjI and i<=ncInjS then
            puis[i]=OnOffPAC*COP*W/dncInj;
        else
          if i==ncInj then
            puis[i]=OnOffPmax*Hyst;
          else
            puis[i]=0;
          end if;
        end if;

    end for;
  perte[1]=U*Slat[2]*(T[1] - T_int);
  if nc>=2 then
    conv[1]=(if T[1]>T[2] then ku else kd)*(T[2]-T[1]);
  else
    conv[1]=0;
  end if;
  rovcp*der(T[1]) = puis[1] - perte[1] + MCp*(T_cold-T[1]) + conv[1]
                           + (if nc==1 then 0 else cond*(T[2]-T[1]));
  if nc>1 then
    for i in 2:nc-1 loop
        perte[i]=U*Slat[1]*(T[i] - T_int);
    conv[i]=(if T[i]>T[i+1] then ku else kd)*(T[i+1]-T[i]);
        rovcp*der(T[i]) = puis[i] - perte[i] + MCp *(T[i-1]-T[i]) + conv[i]-conv[i-1]
                           + cond*(T[i-1]+T[i+1]-2*T[i]);
    end for;
    perte[nc]=U*Slat[2]*(T[nc] - T_int);
    conv[nc]=0;//*(if T[nc-1]>T[nc] then ku else kd)*(T[nc-1]-T[nc]);
    rovcp*der(T[nc]) = puis[nc] - perte[nc] + MCp*(T[nc-1]-T[nc]) + 0 - conv[nc-1]
                           + cond*(T[nc-1]-T[nc]);
  end if;

  der(Masse_Eau)=debit*coef36;
  Conso_eau=MCp*(T[nc]-T_cold);
  perte_bal=sum(perte);
  der(Conso_eau_tot)=Conso_eau*coef36;
  der(perte_bal_tot)=perte_bal*coef36;
  der(Conso_tot)=sigma_puis*coef36;
  der(Conso_PAC)=Qcond/COP*coef36;
  Conso_aux=Conso_tot-Conso_PAC;
  //sigma_puis=sum(puis);
  sigma_puis=puis[ncInj]+Qcond/COP;
  sigma_perte=Conso_eau_tot+perte_bal_tot;
  Pelec = sigma_puis;
  Cons = Conso_tot;
  Perte=perte_bal-Qevap;

  connect(T_ext, CopVariable.u1) annotation (Line(
      points={{-120,32},{-110,32},{-110,15.2},{-107.4,15.2}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(CopVariable.y, COP) annotation (Line(
      points={{-91.3,11},{-80.65,11},{-80.65,-90},{120,-90}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(const1.y, CopVariable.u2) annotation (Line(
      points={{-119.5,5},{-112,5},{-112,6.8},{-107.4,6.8}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(constCOPc.y, COP) annotation (Line(
      points={{-99.5,-17},{-85.75,-17},{-85.75,-90},{120,-90}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,
            -100},{100,100}}), graphics={
        Rectangle(
          extent={{-48,80},{52,-100}},
          lineColor={0,0,0},
          fillColor={0,128,255},
          fillPattern=FillPattern.Solid,
          lineThickness=0.5),
        Rectangle(
          extent={{-48,100},{52,18}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          lineThickness=0.5),
        Line(
          points={{-48,18},{52,18}},
          color={255,85,85},
          smooth=Smooth.None)}),         Diagram(coordinateSystem(
          preserveAspectRatio=true, extent={{-100,-100},{100,100}}),
        graphics={
        Rectangle(
          extent={{-60,80},{0,-80}},
          lineColor={0,0,0},
          fillColor={0,128,255},
          fillPattern=FillPattern.Solid,
          lineThickness=0.5),
        Rectangle(
          extent={{-60,80},{0,20}},
          lineColor={0,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          lineThickness=0.5),
        Line(
          points={{-60,20},{0,20}},
          color={255,85,85},
          thickness=0.5,
          smooth=Smooth.None)}),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Hassan Bouia 10/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hassan BOUIA, EDF (2011)<br>
--------------------------------------------------------------</b></p>
</html>",
revisions="<html>
<p>Aurelia Esteve & Sila Filfli 05/2012 : Added the choice between a constant COP and COP as a function of the outside temperature in the parameters list</p>
<p>Aurélie Kaemmerlen 07/2012 : Modification of the conditional calculation of the COP: in the assembly instead of the text and constant COP by default</p>
<p>Benoît Charrier 01/2018 : Added computation of auxiliary heater electric consumption</p>
</html>"));
end HPWaterHeater;
