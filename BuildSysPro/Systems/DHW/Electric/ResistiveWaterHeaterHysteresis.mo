within BuildSysPro.Systems.DHW.Electric;
model ResistiveWaterHeaterHysteresis

public
  Modelica.Blocks.Interfaces.RealInput debit(start=0) "Drawing flow" annotation (
      Placement(transformation(extent={{-100,-60},{-60,-20}}),
        iconTransformation(extent={{-100,-60},{-60,-20}})));

public
  Modelica.Blocks.Interfaces.RealInput OnOff(start=1) annotation (Placement(
        transformation(extent={{-100,20},{-60,60}}), iconTransformation(extent={{-100,20},
            {-60,60}})));

  //import SI=Modelica.SIunits;
  discrete Integer Hyst[nc](start=fill(0,nc));
  Real T[nc](start=fill(60,nc));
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
  parameter Integer nc=10 "Number of layers of the balloon";
  //parameter Integer ncInj=1 "Power injection layer number";
  parameter Real hInj=0.10 "Power injection height";
  parameter Real volume=300 "Tank capacity in liters";
  parameter Real hauteur=1.8 "Height of the balloon in m";
  parameter Real lambda=0.62 "Water conductivity in W/(m.K)";
  parameter Real rho=1000 "Density of water";
  parameter Real cp=4185 "Specific heat of water in J/(kg.K)";
  parameter Real U=0.883 "Balloon transmission coefficient in W/(m².K)";
  parameter Real Pmax=3000 "Power in W";
  parameter Real T_cold=10 "Cold water temperature in °C";
  parameter Real T_int=20 "Ambient air temperature in °C";
  parameter Real T_sp=60 "Setpoint temperature in °C";
  parameter Real BP=3 "Hysteresis on both sides T_sp";
protected
  parameter Integer i=1;
  Real diametre=sqrt(4*(volume/1000)/(pi*hauteur));
  Real dz=hauteur/nc;
  Integer ncInj=integer(hInj/dz)+1;
    //"Power injection layer number";
  Real dv=(volume/1000)/nc;
  Real pi=Modelica.Constants.pi;
  Real heure=mod(time/3600,24);
  Real sint=pi*diametre*hauteur+2*sbase;
  Real sbase=pi*diametre^2/4;
  Real rovcp= rho*dv*cp;
  Real MCp=debit/3600*cp;
  Real OnOffPmax=OnOff*Pmax/(nc-ncInj+1);
  Real cond=lambda*sbase/dz;
  Real Slat[2];
  parameter Real coef36=1/3.6e6;
equation
  //ncInj=integer(hInj/dz)+1;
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
    for i in 1:nc loop
  //     puis[i]=OnOffPmax*(if i <> ncInj then 0 else min(1,max(0,(T_sp-T[nc])/BP)));
       puis[i]=OnOffPmax*(if i < ncInj then 0 else min(1,max(0,(T_sp-T[i])/BP)));
  //      puis[i]=OnOffPmax*(if i < ncInj then 0 else Hyst[i]);
        Hyst[i]=if T[i]<T_sp-0.1 then 1 else (if T[i]>T_sp+0.1 then 0 else pre(Hyst[i]));
    end for;
  perte[1]=U*Slat[2]*(T[1]-T_int);
  rovcp*der(T[1]) = puis[1] - perte[1] + MCp*(T_cold-T[1])
                           + (if nc==1 then 0 else cond*(T[2]-T[1]));
  if nc>1 then
    for i in 2:nc-1 loop
        perte[i]=U*Slat[1]*(T[i]-T_int);
        rovcp*der(T[i]) = puis[i] - perte[i] + MCp *(T[i-1]-T[i])
                           + cond*(T[i-1]+T[i+1]-2*T[i]);
    end for;
    perte[nc]=U*Slat[2]*(T[nc]-T_int);
    rovcp*der(T[nc]) = puis[nc] - perte[nc] + MCp*(T[nc-1]-T[nc])
                           + cond*(T[nc-1]-T[nc]);
  end if;

  der(Masse_Eau)=debit*coef36;
  Conso_eau=MCp*(T[nc]-T_cold);
  perte_bal=sum(perte);
  der(Conso_eau_tot)=Conso_eau*coef36;
  der(perte_bal_tot)=perte_bal*coef36;
  der(Conso_tot)=sum(puis)*coef36;
  sigma_puis=sum(puis);
  sigma_perte=Conso_eau_tot+perte_bal_tot;
  annotation (Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,
            -100},{100,100}}), graphics={Bitmap(extent={{-100,100},{100,-100}},
            fileName="modelica://BuildSysPro/Resources/Images/icone_ECS.jpg")}), Documentation(info="<html>
<p><i><b><font style=\"color: #ff0000; \">Description of the model to add + fill in the &quot;how&quot; of the model </font></b></i></p>
<p><u><b>Assumptions and equations</b></u></p>
<p>nothing</p>
<p><u><b>Bibliography</b></u></p>
<p>nothing</p>
<p><u><b>Instructions for use</b></u></p>
<p>nothing</p>
<p><u><b>Known limitations of the model / Precautions for use</b></u></p>
<p>nothing</p>
<p><u><b>Validations carried out</b></u></p>
<p>Validated model - Hassan Bouia 10/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Hassan BOUIA, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>"));
end ResistiveWaterHeaterHysteresis;
