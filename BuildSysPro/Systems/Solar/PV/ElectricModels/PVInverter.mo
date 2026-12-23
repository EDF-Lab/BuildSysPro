within BuildSysPro.Systems.Solar.PV.ElectricModels;
model PVInverter "Photovoltaic inverter model"

//PV
  // Electrical part

  replaceable parameter
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV
    param2diodes constrainedby BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV
    "choice of PV module technology" annotation (
       choicesAllMatching=true, Dialog(
       tab="PV Panels",
       group="electrical characteristics"));
  parameter Integer N_modules_serie=5 "Number of modules in series"
     annotation (Dialog(tab="PV Panels", group=
           "electrical characteristics"));
  parameter Integer N_chaines_modules_para=2
    "Number of parallel module strings" annotation (Dialog(tab=
          "PV Panels", group="electrical characteristics"));

  // Thermal part

  replaceable parameter
    BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    technoPV constrainedby BuildSysPro.Systems.Solar.PV.BaseClasses.Thermal.ThermalRecordsPV.RecordTechnoPV
    "choice of PV technology" annotation (
       choicesAllMatching=true, Dialog(
       tab="PV Panels",
       group="thermal characteristics"));

  // installation PV

  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "inclination of the PV panel with respect to the horizontal (0° upwards, 180° towards the ground)"
    annotation (Dialog(tab="PV Panels", group="PV installation"));
  parameter Modelica.Units.NonSI.Angle_deg azimut=0
    "azimuth of the PV panel - orientation with respect to the South (S=0°, E=-90°, W=90°, N=180°)"
    annotation (Dialog(tab="PV Panels", group="PV installation"));
  parameter Integer salete=0
    "0 - Clean panels, 1 - Slightly dirty panels, 2 - Moderately dirty panels, 3 - Very dirty panels"   annotation (Dialog(
      tab="PV Panels",
      group="PV installation"), choices(
      choice=0 "Clean panels",
      choice=1 "Slightly dirty panels",
      choice=2 "Moderately dirty panels",
      choice=3 "Very dirty panels",
      radioButtons=true));

  // Nonlinear equations resolution

  parameter Real tol=10e-6 "tolerance in the MPPT voltage estimation" annotation (Dialog(tab="Nonlinear equations resolution"));
  parameter Real eps=10e-4 "for the approximate calculation of the derivative" annotation (Dialog(tab="Nonlinear equations resolution"));

//Onduleur

  replaceable parameter
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter.ParamInverter
    paramond constrainedby BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter.ParamInverter
    "Choice of inverter model" annotation (
      choicesAllMatching=true, Dialog(
      tab="PV Inverter",
      group="inverter characteristics"));

 parameter Boolean BridageAC=false
   "AC power limitation at the inverter output"                                annotation(Dialog(tab="Clipping"));

  parameter Boolean tableauDeBridageSurFichier=false
    "= true, if the AC power limitation setpoint table is defined in a file"
    annotation(Dialog(tab="Clipping",enable=BridageAC));
  parameter Real tableauDeBridage[:, :] = [0, 1e20]
    "Limitation table: 1st column, time; 2nd column: the imposed AC power at the inverter output as a function of time"
       annotation(Dialog(tab="Clipping", enable = BridageAC and not tableauDeBridageSurFichier));
  parameter String nomTableau="NoName" "Table name in the file"
       annotation(Dialog(tab="Clipping", enable = BridageAC and tableauDeBridageSurFichier));
  parameter String nomFichier="NoName"
    "File containing the AC limitation setpoint table"
        annotation(Dialog(tab="Clipping", enable = BridageAC and tableauDeBridageSurFichier,
                          __Dymola_loadSelector(filter="Text files (*.txt);;Matlab files (*.mat)",
                          caption="Open the file with the AC limitation setpoints")));
  parameter Modelica.Blocks.Types.Smoothness smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments
    "Interpolation type of data in the table"
  annotation(Dialog(tab="Clipping", enable=BridageAC));
  parameter Modelica.Blocks.Types.Extrapolation extrapolation=Modelica.Blocks.Types.Extrapolation.HoldLastPoint
    "Extrapolation outside the definition domain of the table"
  annotation(Dialog(tab="Clipping", enable=BridageAC));

// Model internal variables

Real E=pVmodeleCapacitif.E;
Real T=pVmodeleCapacitif.T;

  BaseClasses.Thermal.PVTemperatureEstimation pVmodeleCapacitif(
    surface=param2diodes.Scell*param2diodes.Np*param2diodes.Ns*N_modules_serie*
        N_chaines_modules_para,
    incl=incl,
    azimut=azimut,
    salete=salete,
    technoPV=technoPV)
    annotation (Placement(transformation(extent={{-62,-14},{-34,14}})));
  Modelica.Blocks.Interfaces.RealInput Vit[2]
    "1- wind speed 2- wind direction (relative to South, in °)"
    annotation (Placement(transformation(extent={{-120,0},{-80,40}}),
        iconTransformation(extent={{-120,40},{-80,80}})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput G[10]
    "Solar flux: {DIFH, DIRN, DIRH, GLOH, t0, CosDir[1:3], Azimuth, Height}"
    annotation (Placement(transformation(extent={{-120,-24},{-80,16}}),
        iconTransformation(extent={{-120,-20},{-80,20}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "ambient temperature" annotation (Placement(transformation(extent={{-72,
            26},{-52,46}}), iconTransformation(extent={{-80,100},{-60,120}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ciel
    "sky temperature" annotation (Placement(transformation(extent={{-44,26},
            {-24,46}}), iconTransformation(extent={{-40,100},{-20,120}})));
  Modelica.Blocks.Interfaces.RealInput  Impp_DC "current at MPP (A)" annotation (Placement(
        transformation(extent={{-110,-50},{-90,-30}}),
                                                   iconTransformation(
          extent={{-80,10},{-60,30}})));
  Modelica.Blocks.Interfaces.RealInput  Vmpp_DC "voltage at MPP (V)" annotation (Placement(
        transformation(extent={{-110,-70},{-90,-50}}),
                                                   iconTransformation(
          extent={{-80,-30},{-60,-10}})));
  Modelica.Blocks.Interfaces.RealInput  Pmpp_DC "maximum MPP power (W)" annotation (Placement(
        transformation(extent={{-110,-90},{-90,-70}}),
                                                   iconTransformation(
          extent={{-80,-68},{-60,-48}})));

  Modelica.Blocks.Interfaces.RealOutput Prod_DC_kWh "DC production in kWh"
                                             annotation (Placement(
        transformation(extent={{30,-10},{50,10}}), iconTransformation(
          extent={{80,0},{100,20}})));
  Modelica.Blocks.Interfaces.RealOutput Prod_AC_kWh "AC production in kWh"
                                             annotation (Placement(
        transformation(extent={{30,-70},{50,-50}}),iconTransformation(
          extent={{80,-70},{100,-50}})));
  Modelica.Blocks.Interfaces.RealOutput P_AC "Actual AC power (W)"
                                             annotation (Placement(
        transformation(extent={{30,-50},{50,-30}}),iconTransformation(
          extent={{80,-50},{100,-30}})));
  Modelica.Blocks.Interfaces.RealOutput P_DC "Actual DC power (W)"
                                             annotation (Placement(
        transformation(extent={{30,10},{50,30}}),  iconTransformation(
          extent={{80,20},{100,40}})));
  Modelica.Blocks.Interfaces.RealOutput I_DC "Actual DC current (A)"
                                             annotation (Placement(
        transformation(extent={{30,50},{50,70}}),  iconTransformation(
          extent={{80,60},{100,80}})));
  Modelica.Blocks.Interfaces.RealOutput V_DC "Actual DC voltage (V)"
                                             annotation (Placement(
        transformation(extent={{30,30},{50,50}}),  iconTransformation(
          extent={{80,40},{100,60}})));

protected
  Real Pmpp_AC,Vdcond,Idcond;

public
  Modelica.Blocks.Sources.CombiTimeTable PacBrid(
    tableName=nomTableau,
    fileName=nomFichier,
    tableOnFile=tableauDeBridageSurFichier,
    columns={2},
    smoothness=smoothness,
    table=tableauDeBridage,
    extrapolation=extrapolation) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={0,82})));

algorithm
  Pmpp_AC:=Functions.InverterACPower(
    u=Vmpp_DC,
    Pdc=Vmpp_DC*Impp_DC,
    paramond=paramond);

  Vdcond:=Vmpp_DC;
  Idcond:=Impp_DC;

 if noEvent(Idcond>paramond.Idcmax) then
    Idcond:=paramond.Idcmax;
    Vdcond :=N_modules_serie*
      BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
      f=function Functions.Voltage(
        I=Idcond/N_chaines_modules_para,
        T=T,
        E=E,
        param2diodes=param2diodes),
      u=1.5*param2diodes.Voc,
      eps=eps,
      tol=tol);

    I_DC:=Idcond;
    V_DC:=Vdcond;
    P_DC:=I_DC*V_DC;
    P_AC:=Functions.InverterACPower(
      u=V_DC,
      Pdc=V_DC*I_DC,
      paramond=paramond);

 else
   if noEvent(Vdcond>paramond.Vdcmin) then
        //Voltage clipping condition if it is greater than the max input voltage
        if noEvent(Vdcond>paramond.Vdcmax) then
          Vdcond :=paramond.Vdcmax;
        else
          Vdcond :=Vdcond;
        end if;
      Idcond :=N_chaines_modules_para*
        BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
        f=function Functions.Current(
          E=E,
          T=T,
          V=Vdcond/N_modules_serie,
          param2diodes=param2diodes),
        u=1.5*param2diodes.Isc,
        eps=eps,
        tol=tol);
   I_DC:=Idcond;
   V_DC:=Vdcond;
   P_DC:=I_DC*V_DC;
   P_AC:=Functions.InverterACPower(
        u=V_DC,
        Pdc=V_DC*I_DC,
        paramond=paramond);
   else
      Idcond:=0;
      Vdcond:=Vdcond;
      I_DC:=Idcond;
      V_DC:=Vdcond;
      P_DC:=I_DC*V_DC;
      P_AC:=0;
   end if;
 end if;

 if noEvent(P_DC>paramond.Pdcmax) then
   P_DC:=paramond.Pdcmax;
    Vdcond :=N_modules_serie*
      BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
      f=function
        BuildSysPro.Systems.Solar.PV.ElectricModels.Functions.Voltage_KnownDCPower(
        T=T,
        E=E,
        tol=tol,
        eps=eps,
        Pdc_imposee=P_DC,
        N_chaines_modules_para=N_chaines_modules_para,
        N_modules_serie=N_modules_serie,
        param2diodes=param2diodes),
      u=1.5*param2diodes.Voc,
      eps=eps,
      tol=tol);
    Idcond :=N_chaines_modules_para*
      BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
      f=function Functions.Current(
        E=E,
        T=T,
        V=Vdcond/N_modules_serie,
        param2diodes=param2diodes),
      u=1.5*param2diodes.Isc,
      eps=eps,
      tol=tol);
   I_DC:=Idcond;
   V_DC:=Vdcond;
   P_DC:=I_DC*V_DC;
   P_AC:=Functions.InverterACPower(
      u=V_DC,
      Pdc=V_DC*I_DC,
      paramond=paramond);
 end if;

 if noEvent(P_AC>PacBrid.y[1]) then
   P_AC:=PacBrid.y[1];
    V_DC :=N_modules_serie*
      BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
      f=function
        BuildSysPro.Systems.Solar.PV.ElectricModels.Functions.Voltage_KnownACPower(
        T=T,
        E=E,
        tol=tol,
        eps=eps,
        Pac_imposee=PacBrid.y[1],
        N_chaines_modules_para=N_chaines_modules_para,
        N_modules_serie=N_modules_serie,
        paramond=paramond,
        param2diodes=param2diodes),
      u=1.5*param2diodes.Voc,
      eps=eps,
      tol=tol);
    I_DC :=N_chaines_modules_para*
      BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
      f=function Functions.Current(
        E=E,
        T=T,
        V=V_DC/N_modules_serie,
        param2diodes=param2diodes),
      u=1.5*param2diodes.Isc,
      eps=eps,
      tol=tol);
   P_DC:=I_DC*V_DC;
 end if;

 pVmodeleCapacitif.Pelec:=P_DC;



equation
  connect(Vit, pVmodeleCapacitif.Vit) annotation (Line(
      points={{-100,20},{-70,20},{-70,5.6},{-60.88,5.6}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(T_ext, pVmodeleCapacitif.T_ext) annotation (Line(
      points={{-62,36},{-62,23},{-51.08,23},{-51.08,9.8}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ciel, pVmodeleCapacitif.T_ciel) annotation (Line(
      points={{-34,36},{-34,23},{-45.2,23},{-45.2,9.8}},
      color={191,0,0},
      smooth=Smooth.None));

der( Prod_DC_kWh)=P_DC/(3600*1000);
der( Prod_AC_kWh)=P_AC/(3600*1000);

  connect(G, pVmodeleCapacitif.G) annotation (Line(
      points={{-100,-4},{-83,-4},{-83,0},{-59.76,0}},
      color={255,192,1},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),      graphics), Icon(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={
        Rectangle(
          extent={{-80,80},{100,-80}},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Text(
          extent={{-54,-52},{-2,-62}},
          lineColor={0,0,0},
          textString="MPP DC Power"),
        Text(
          extent={{46,-56},{84,-64}},
          lineColor={0,0,0},
          textString="kWh AC"),
        Text(
          extent={{-54,24},{-12,16}},
          lineColor={0,0,0},
          textString="MPP DC Current"),
        Text(
          extent={{-54,-14},{-12,-24}},
          lineColor={0,0,0},
          textString="MPP DC Voltage"),
        Text(
          extent={{-74,80},{-10,48}},
          lineColor={0,0,0},
          textString="Inverter"),
        Text(
          extent={{38,-36},{78,-44}},
          lineColor={0,0,0},
          textString="AC Power"),
        Text(
          extent={{42,74},{76,66}},
          lineColor={0,0,0},
          textString="DC Current"),
        Text(
          extent={{42,54},{76,46}},
          lineColor={0,0,0},
          textString="DC Voltage"),
        Text(
          extent={{38,36},{78,24}},
          lineColor={0,0,0},
          textString="DC Power"),
        Text(
          extent={{48,14},{80,6}},
          lineColor={0,0,0},
          textString="kWh DC")}),
    Documentation(info="<html>
<p><i><b>Photovoltaic inverter model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>The photovoltaic inverter model allows calculating the AC side power of a photovoltaic installation with inverter thanks to the Sandia model, explained in the <a href=\"modelica://BuildSysPro.Systems.Solar.PV.ElectricModels.Functions.InverterACPower\"><code>InverterACPower</code></a> function.</p>
<p>Furthermore, it is possible to indicate constraints on this output AC power, in other words an AC power limitation, forcing the photovoltaic installation to operate outside the maximum power point.</p>
<p>In addition, the intrinsic characteristics of the inverter - Pdcmax, Vdcmin, Vdcmax and Idcmax - will also impose a certain operation on the photovoltaic installation:</p>
<p>- If the DC power is beyond Pdcmax, the inverter will limit the photovoltaic installation to Pdcmax</p>
<p>- If the DC voltage is below Vdcmin, the output AC power will be zero</p>
<p>- If the DC voltage is beyond Vdcmax, the DC voltage will be imposed at Vdcmax</p>
<p>- If the DC current is beyond Idcmax, the DC current will be maintained at Idcmax</p>
<p>Thus, the inverter will act directly on the operation of the photovoltaic plant.</p>
<p>For this reason, the inverter model under Dymola also integrates the photovoltaic plant model, since, depending on the electrical characteristics calculated at the MPP in the <a href=\"modelica://BuildSysPro.Systems.Solar.PV.ElectricModels.PVField\"><code>PVField</code></a>, they will have to be recalculated to satisfy the conditions imposed by the inverter.</p>
<p>The model outputs are the &quot; real &quot; DC electrical characteristics of the photovoltaic installation (outside the maximum power point if necessary) - I, V and P - and the AC power at the inverter output.</p>
<p><u><b>Bibliography</b></u></p>
<p>A thermal model for photovoltaic systems, A.D. Jones and C.P. Underwood, Solar Energy Vol.70, pp.349-359, 2001</p>
<p>A thermal model for photovoltaic panels under varying atmospheric conditions, S. Armstrong and W.G. Hurley, Applied Thermal Engineering Vol.30, pp.1488-1495, 2010</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2012-02022-FR_Modelisation_d_une_centrale_photovoltaique.pdf\">Braisaz, B., & Dupeyrat, P. (2012). <i>Modélisation d'une centrale photovoltaïque</i>, H-E16-2012-02022-FR, EDF R&D, pp. 24-26 and 35-36.</a></p>
<p>A cell-to-module-to-array detailed model for photovoltaic panels, H. Tian, F. Mancilla-David, K. Ellis, E. Muljadi and P. Jenkins, Solar Energy Vol.86, 2012, pp. 2695-2706</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2013-00785-FR_Modele_de_centrale_photovoltaique_sous_Dymola.pdf\">Braisaz, B., Lindsay, A., & Dupeyrat, P. (2014). <i>Modèle de centrale photovoltaïque sous Dymola (Version 1)</i>, H-E16-2013-00785-FR, EDF R&D.</a></p>
<p>Performance Model for Grid-Connected Photovoltaic Inverters, D.L. King, S. Gonzalez, G.M. Galbraith and W.E. Boyson, Sandia Report SAND2007-5036, 2007</p>
<p><br><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p><b>Warning! </b>To date, this model can only be used for crystalline silicon technology in theory, for the thermal part. However, it can also be used for other technologies, with some errors in estimating module temperature.</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 12/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end PVInverter;
