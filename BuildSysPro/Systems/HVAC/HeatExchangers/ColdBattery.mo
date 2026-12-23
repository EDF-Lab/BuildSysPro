within BuildSysPro.Systems.HVAC.HeatExchangers;
function ColdBattery "Chilled water cold battery"

// INPUT VARIABLES  :
  input Modelica.Units.SI.MassFlowRate Me=2.3 "Water flow rate";
  input Modelica.Units.SI.MassFlowRate MeRat=4.2
    "Water flow rate at rated operating point";
  input Modelica.Units.NonSI.Temperature_degC Tee=7
    "Inlet water temperature";
  input Modelica.Units.SI.MassFlowRate Ma=3.2 "Specific air flow rate";
  input Modelica.Units.SI.VolumeFlowRate VaRat=5.53
    "Volumetric air flow rate at rated point";
  input Modelica.Units.NonSI.Temperature_degC Tae=28
    "Inlet air temperature";
   input Real Wae=0.015 "kg/kg as Air specific humidity at the inlet";
  input Modelica.Units.SI.ThermalConductance UAintRat=18005
    "Nominal fluid-side heat transfer coefficient";
  input Modelica.Units.SI.ThermalConductance UAextRat=8724
    "Nominal air-side heat transfer coefficient";

//OUTPUT VARIABLES :

  output Modelica.Units.NonSI.Temperature_degC Tes
    "Outlet water temperature";
  output Modelica.Units.NonSI.Temperature_degC Tas
    "Outlet air temperature";
  output Real Was "kg/kg as Air specific humidity at the outlet";
  output Modelica.Units.SI.Power Qtot "Total exchanged power";
  output Modelica.Units.SI.Power Qlat "Dehumidification power";

// PARAMETERS :

protected
  Modelica.Units.SI.VolumeFlowRate Va "Volumetric air flow rate";
  Modelica.Units.SI.Pressure Patm=101325;

  Modelica.Units.SI.SpecificHeatCapacity CpAir=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpAir;
  Modelica.Units.SI.SpecificHeatCapacity CpVap=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.cpSte;
  Modelica.Units.SI.SpecificHeatCapacity CpLiq=3800;
                                                   // Assume chilled water as a mixture 20% ethylen glycol and water

  Modelica.Units.SI.SpecificEnthalpy Hfg=BuildSysPro.IBPSA.Utilities.Psychrometrics.Constants.h_fg;
  Real Rv=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.rv;
  Real Ra=BuildSysPro.BaseClasses.Media.Psychro.AirConstants.CteAH.ra;
  Real deltaG=Ra/Rv; // 0.622

  Real Cair;
  Real Cliq;
  Real CpSat;                  //effective specific heat of satured air        (J/kg°C)
  Real c4;
  Real c5;       //        coefficients of line formed by inlet and outlet air conditions
  Real effectiveness;   //  coil effectiveness for infinite coil capacity (-)
  Real extResist;//           air-side resistance to heat transfert             (m²°C/W)
  Modelica.Units.SI.SpecificEnthalpy hae;    //         enthalpy at inlet air condition                 (J/kg)
  Modelica.Units.SI.SpecificEnthalpy has;       //      enthalpy at outlet air condition                 (J/kg)
  Modelica.Units.SI.SpecificEnthalpy heeSat;  //             fictitious enthalpy at saturation for Tee     (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hesSat;
                                           //           fictitious enthalpy at saturation for Tes     (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hcondSat;  //            saturated air enthalpy at condensate temperature  (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hr;  //                  enthalpy at saturation according to Tr         (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hsurfeSat;  //                  saturated air enthalpy at Tsurfe         (J/kg)
  Modelica.Units.SI.SpecificEnthalpy hsurfsSat;  //                  saturated air enthalpy at Tsurfs         (J/kg)
  Real intResist;  //liquid-side resistance to heat transfert          (m²°C/W)
  Real NTU; // number of heat transfert units
  Modelica.Units.SI.Pressure PeeSat;   //       vapor pressure at saturation for Tee                 (Pa)
  Modelica.Units.SI.Pressure Pae;     //          partial pressure at inlet air condition       (Pa)
  Modelica.Units.SI.Pressure Pas;   //          partial pressure at outlet air condition      (Pa)
  Modelica.Units.SI.Pressure Pv;  //                   vapor pressure for Wae                         (Pa)
  Real resistRatio;//   ratio of resistances
  Modelica.Units.SI.Density rhoa;
  Modelica.Units.NonSI.Temperature_degC Tcond;
                                 //condensate temperature
  Modelica.Units.NonSI.Temperature_degC Tr;
                                //                   dew point temperature at inlet air condition  (°C)
  Modelica.Units.NonSI.Temperature_degC Tsurfe;
                                    //                   coil surface temperature at entrance    (°C)
  Modelica.Units.SI.ThermalConductance UAint; // Fluid-side heat transfer coefficient
  Modelica.Units.SI.ThermalConductance UAext; // Air-side heat transfer coefficient"
  Modelica.Units.SI.ThermalConductance UAextdry; // air-side heat exchange coefficient"
  Modelica.Units.SI.ThermalConductance UAh; // overall enthalpy heat transfer coefficient"
  Modelica.Units.SI.ThermalConductance UA; //
  Real WeeSat;   //        humidity ratio at saturation for Tee                 (-)
  Modelica.Units.NonSI.Temperature_degC TesDry;
  Modelica.Units.NonSI.Temperature_degC TasDry;
  Modelica.Units.SI.Power QtotDry;
  Real WasDry;

algorithm
// If both flows are zero, set outputs to inputs and return
if (Ma ==0) and (Me ==0) then
         Tes :=Tee;
         Tas :=Tae;
         Was :=Wae;

else

//Calculate inlet air density and inlet dry air volumic flow rate

        rhoa:=Patm/Rv/(deltaG + Wae)/(Tae + 273.15);
        Va:=Ma/rhoa;

/* Calculate air-side heat transfert coefficient as a function of air face velocity
  assuming front face area is constant between rating point and working point
  Calculate water-side heat transfert coefficient as a function of water velocity in tubes
  assuming front face area and tube diameter are constant between rating point and
  real point. */
// Air side exchange coefficient is calculated supposed cooling coil completely wet.

        UAext :=(UAextRat/(VaRat^0.77))*Va^0.77;
        UAint :=(UAintRat/(MeRat^0.8))*Me^0.8;

/*Calculate dew point temperature at entering air condition for test on dry or wet air
Saturation curve equation is from AICVF Guideline (Association of Heating,
Ventilation and Air Conditioning Engineers of France) for T>0 °C*/

        if (Wae==0) then
                //display('it is dry air!')
        else    Pae :=Patm*Wae/(deltaG + Wae);
                Tr :=31.61/((1/(Modelica.Math.log10(Pae) - 2.7877)) - 0.13);
        end if;

// IF coil is completely dry THEN

        if (Tr <= Tee) then

// Calculate the leaving conditions and performance of dry coil
                UA :=1/(1/UAint + 1/UAext);

// Calculate air and liquid capacities

                Cair :=Ma*(CpAir + Wae*CpVap);
                Cliq :=Me*CpLiq;

// Determine the air and water outlet conditions using HEATEX function
// for a counterflow configuration (ConfigHX = 1) and for a dry coil

      (Tes,Tas) :=BuildSysPro.Systems.HVAC.HeatExchangers.HeatExNUT(
        C1=Cliq,
        X1e=Tee,
        C2=Cair,
        X2e=Tae,
        UA=UA,
        ConfigHX=1);
                Qtot :=Cair*(Tae - Tas);//>0
                Was :=Wae;
                Qlat :=0;

        else

// ELSE Assume external surface of coil is completely wet

                extResist :=1/max(UAext, 0);
                intResist :=1/max(UAint, 0);

// Calculate the leaving conditions and performance of wet coil
// First Calculate inlet air and water entahlpies

                hae :=CpAir*Tae + Wae*(Hfg + CpVap*Tae);
                PeeSat :=10^(7.625*Tee/(241.0 + Tee) + 2.7877);
                WeeSat :=deltaG*PeeSat/(Patm - PeeSat);
                heeSat :=CpAir*Tee + WeeSat*(Hfg + CpVap*Tee);

// CpSat estimation

                hr :=CpAir*Tr + Wae*(Hfg + CpVap*Tr);
                CpSat :=(hr - heeSat)/(Tr - Tee);

// Calculate global heat exchange coefficient based on enthalpy

                UAh :=1/(CpSat*intResist + CpAir*extResist);
                Cair :=Ma;
                Cliq :=Me*CpLiq/CpSat;

                //necessary to determine the min and max capacities to calculate effectiveness
                //AIR(l,1) = Ma(l,1)
                //EAU(l,1)= Me(l,1)*CpLiq/CpSat(l,1)

// Determine the air and water outlet conditions using HEATEX function
// for a counterflow configuration (ConfigHX = 1) and for a wet coil

      (hesSat,has) :=BuildSysPro.Systems.HVAC.HeatExchangers.HeatExNUT(
        C1=Cliq,
        X1e=heeSat,
        C2=Cair,
        X2e=hae,
        UA=UAh,
        ConfigHX=1);

// Calculate inlet outlet surface conditions considering air and water
// states and resistances

                resistRatio :=intResist/(intResist + (CpAir/CpSat)*extResist);
                hsurfeSat :=hesSat + resistRatio*(hae - hesSat);
                hsurfsSat :=heeSat + resistRatio*(has - heeSat);

// Calculate inlet surface temperature according to inlet surface enthalpy at
// Saturation. Method used needs no iteration. Saturation curve is approximated
// by three lines.

      Tsurfe := BuildSysPro.BaseClasses.Media.OLD_PSYCHRO.TENTSAT(hsurfeSat);

// Calculate energy flow rate and outlet conditions

                Qtot :=Ma*(hae - has); //>0
                Tes :=Tee + Qtot/max(Me, 0)/CpLiq;

// Calculate Tas Was and Qsen by determinate effectiveness considering
// condensate temperature is constant (means Cmin/Cmax=0) and
// considering that CpAir is constant

                Cair :=Ma*(CpAir + Wae*CpVap);
                NTU :=UAext/max(Cair, 0);
                effectiveness :=1 - exp(-NTU);

//Calculate coil surface enthalpy and temperature at the exit of the
// wet part of the coil using the effectiveness relation

                effectiveness :=max(effectiveness, 0);
                hcondSat  :=hae - (hae - has)/effectiveness;

// Calculate condensate temperature as the saturation temperature
// at given saturation enthalpy.

      Tcond := BuildSysPro.BaseClasses.Media.OLD_PSYCHRO.TENTSAT(hcondSat);

// Calculate leaving conditions

                if (Tcond<Tr) then
                        Tas :=Tae - (Tae - Tcond)*effectiveness;
                        Was :=(has - CpAir*Tas)/(Hfg + Tas*CpVap);
                else    Was :=Wae;
                        Tas :=(has - Was*Hfg)/(CpAir + Was*CpVap);
                end if;
                Qlat :=Ma*Hfg*(Wae - Was);//>0

// IF coil is only partially wet THEN

                if (Tr < Tsurfe) then

// Calculate the leaving conditions and performance of dry coil
                        UA :=1/(1/UAint + 1/UAext);

// Calculate air and liquid capacities

                        Cair :=Ma*(CpAir + Wae*CpVap);
                        Cliq :=Me*CpLiq;

        (TesDry,TasDry) :=BuildSysPro.Systems.HVAC.HeatExchangers.HeatExNUT(
          C1=Cliq,
          X1e=Tee,
          C2=Cair,
          X2e=Tae,
          UA=UAh,
          ConfigHX=1);

                        QtotDry :=Cair*(Tae - TasDry);//>0
                        WasDry :=Wae;

// IF heat transfer from drycoil calculations is greater than that
// from wetcoil calculations THEN approximate the coil as dry.

                          if (QtotDry >= Qtot) then
                                    Tes :=TesDry;
                                    Tas :=TasDry;
                                    Was :=WasDry;
                                    Qtot :=QtotDry;
                                    Qlat :=0;
                          end if;
                end if;
        end if;
end if;
  annotation (Documentation(info="<html>
<p><b>Application domain</b></p>
<p>The model represents a cold battery with continuous or circular flat fins composed of at least 4 rows, called counterflows. The considered cold battery has no control mode on outlet conditions. </p>
<p>To be able to parameterize this model, you must first launch the pre-processor <a href=\"modelica://BuildSysPro.Systems.HVAC.PreProcessors.PREPColdBat\">PREPColdBat</a>.</p>
<p>The preprocessor allows to determine the characteristics of the battery from a nominal point and a calculation model of outlet conditions as well as powers supplied at each time step. The first provides characteristic parameters of the battery to the second.</p>
<p>This model is called in both cold battery and hot battery models.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E14-2011-00959-FR_Integration_modeles_systemes_energetiques_sous_OSMOSYS.pdf\">Filfli, S. (2011). <i>Intégration des modèles de systèmes énergétiques sous OSMOSYS</i>, H-E14-2011-00959-FR, EDF R&D, paragraph 4.2.</a></p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Sila Filfli 02/2011</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sila FILFLI, EDF (2011)<br>
--------------------------------------------------------------</b></p></html>",
  revisions="<html>
<p>Sila Filfli - 05/2012 : Update of BuildSysPro documentation</p>
</html>"));
end ColdBattery;
