within BuildSysPro.Systems.HVAC.HeatExchangers;
function HeatExNUT
  "Heat Exchanger: NTU-effectiveness model in enthalpy or temperature"

// Restrictions : exchanger with 1 or 2 rows;

// INPUTS

  input Real C1
    "Capacity of fluid 1 (W/°C if X is a temperature, kg/s if X is an enthalpy)";
  input Real C2
    "Capacity of fluid 2 (W/°C if X is a temperature, kg/s if X is an enthalpy)";
  input Real X1e "Inlet variable of fluid 1 (temperature or enthalpy)";
  input Real X2e "Inlet variable of fluid 2 (temperature or enthalpy)";
  input Real UA "Heat transfer coefficient (W/°C)";
  input Real ConfigHX
    "Exchanger configuration: 1 counterflow _ 2 parallel flow _ 3 cross flow (both fluids unmixed) _ 4 cross flow (both fluids mixed) _ 5 cross flow (fluid 1 unmixed) _ 6 cross flow (fluid 2 unmixed)";

 // OUTPUT VARIABLES

  output Real X1s
    "outlet variable of fluid 1 (°C if X is a temperature, J/kg if X is an enthalpy)";
  output Real X2s
    "outlet variable of fluid 2 (°C if X is a temperature, J/kg if X is an enthalpy)";

protected
    Real cMin;
    Real cMax;
    Real cRatio;
    Real ntu;
    Real mode;
    Real effectiveness;
    Real qMax;
    Real e;
    Real eta;

algorithm
// Ntu and Cmin/Cmax (cRatio) calculations

   cMin :=min(C1,C2);
   cMax :=max(C1,C2);

       if (cMax == 0) then
         cRatio :=1;
       else
         cRatio :=cMin/cMax;
       end if;

       if ( cMin == 0.) then
         ntu :=1e30;
       else
         ntu :=UA/cMin;
       end if;

 //Calculate effectiveness for special limiting cases

       mode := ConfigHX;

       if (ntu <= 0) then

       effectiveness :=0;

       elseif (cRatio < 0) then

 //Cmin/Cmax = 0 and effectiveness is independent of configuration

       effectiveness :=1 - exp(-ntu);

       end if;

 // Calculate effectiveness depending on heat exchanger configuration

 // Counterflow
      if (mode == 1) then
        if (abs(cRatio-1) == 0) then
         effectiveness :=ntu/(ntu + 1.);
         else
         e:=exp(-ntu*(1 - cRatio));
         effectiveness :=(1 - e)/(1 - cRatio*e);
         end if;
      end if;

 // Parallel flow

       if (mode == 2) then
       effectiveness :=(1 - exp(-ntu*(1 + cRatio)))/(1 + cRatio);
       end if;

 // Cross flow, both streams unmixed

       if (mode == 3) then
       eta :=ntu^(-0.22);
       effectiveness :=1 - exp((exp(-ntu*cRatio*eta) - 1)/(cRatio*eta));
       end if;

 // Cross flow, both streams mixed

       if (mode == 4) then
       effectiveness := ((1/(1-exp(-ntu)))+(cRatio/(1-exp(-ntu*cRatio)))-(1/(ntu)))^(-1);
       end if;

 // One stream is mixed and one is unmixed.  Determine whether the
 // minimum or maximum capacity rate stream is mixed.

       if ( (abs(C1-cMin)<0 and mode==5) or
                                          (abs(C2-cMin)<0 and mode==6)) then
 //Cross flow, stream with minimum capacity rate unmixed

       effectiveness := (1-exp(-cRatio*(1-exp(-ntu))))/cRatio;

 // Cross flow, stream with maximum capacity rate unmixed
       else
       effectiveness := 1-exp(-(1-exp(-ntu*cRatio))/cRatio);
       end if;

 // Determine leaving conditions for the two streams

       qMax :=max(cMin, 0)*(X1e - X2e);
       X1s :=X1e - effectiveness*qMax/max(C1, 0);
       X2s :=X2e + effectiveness*qMax/max(C2, 0);

  annotation (Documentation(info="<html>
  <p><b><a name=\"_Toc292700566\">A</a><u>pplication domain</b> </u></p>
  <p>The model used to represent heat and mass transfers calculates outlet conditions for a simple heat exchanger using the NTU-effectiveness analysis method. </p>
  <p>Six configurations are possible: </p>
  <p>Exchanger configuration: 1 counterflow _ 2 parallel flow _ 3 cross flow (both fluids unmixed) _ 4 cross flow (both fluids mixed) _ 5 cross flow (fluid 1 unmixed) _ 6 cross flow (fluid 2 unmixed)</p>
  <p><u><b>Bibliography</b></u></p>
  <p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.2.</a></p>
  <p><u><b>Validations performed</b></u></p>
  <p>Model validated - Sila Filfli 01/2011</p>
  <p><b>--------------------------------------------------------------<br>
  Copyright &copy; EDF 2009 - 2026<br>
  BuildSysPro version 4.0.0<br>
  Author : Sila FILFLI, EDF (2011)<br>
  --------------------------------------------------------------</b></p></html>",
  revisions="<html>
  <p>Sila Filfli - 05/2012 : Update of BuildSysPro documentation</p>
  </html>"));
end HeatExNUT;
