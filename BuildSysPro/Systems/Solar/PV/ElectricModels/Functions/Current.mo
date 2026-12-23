within BuildSysPro.Systems.Solar.PV.ElectricModels.Functions;
function Current
  "Function calculating the current in a photovoltaic module from its voltage, the received irradiance, and the module temperature"
  extends
    BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Interfaces.f;
  input Real V "voltage", T "temperature", E "irradiance";
  input
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV
    param2diodes "2 diodes parameters";

protected
  constant Real k=Modelica.Constants.k "Boltzmann constant";
  constant Real q=1.6021765e-19 "electron charge";
  Real I=u;
  Real VT,Iph,Is,Ir,ID1,ID2,Irsh;

algorithm
  VT:=k*T/q;

  Iph:=(1 + param2diodes.Alpha*(T-298.15)/100)*E*param2diodes.Isc/1000;

  Is:=param2diodes.cs*param2diodes.Scell*T^(param2diodes.ms)*exp(-param2diodes.Eg/(param2diodes.nDs*VT));

  Ir:=param2diodes.cr*param2diodes.Scell*T^(param2diodes.mr)*exp(-param2diodes.Eg/(param2diodes.nDr*VT));

  ID1:=Is*param2diodes.Np*(exp((V + I*((param2diodes.Rserie*param2diodes.Ns)/(param2diodes.Scell*param2diodes.Np)))/(param2diodes.Ns*param2diodes.nDs*VT)) - 1);
  ID2:=Ir*param2diodes.Np*(exp((V + I*((param2diodes.Rserie*param2diodes.Ns)/(param2diodes.Scell*param2diodes.Np)))/(param2diodes.Ns*param2diodes.nDr*VT)) - 1);
  Irsh:=(V + I*((param2diodes.Rserie*param2diodes.Ns)/(param2diodes.Scell*param2diodes.Np)))/((param2diodes.Rshunt*param2diodes.Ns)/(param2diodes.Scell*param2diodes.Np));

  y:=I-(Iph-ID1-ID2-Irsh);
  annotation (Documentation(info="<html>
<p><i><b>Function calculating the current in a photovoltaic module from its voltage, the received irradiance and the module temperature</b></i></p>
<p><u><b>Assumptions and equations</b></u></p>
<p>This function calculates the current in a photovoltaic module from its voltage, the received irradiance and the module temperature, using the 2 diodes parameters of a photovoltaic cell stored in a record of type <a href=\"modelica://BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV\">Param2DiodesModulePV</a>.</p>
<p><br>This function is based on the equivalent electrical circuit of a photovoltaic cell, summarized in the diagram below:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/images/2_diodes.jpg\"/></p>
<p><br>See the documentation of the record <a href=\"modelica://BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV\">Param2DiodesModulePV</a> for more details regarding the electrical equations of the circuit.</p>
<p>NB: to go from a two diodes equivalent circuit of a photovoltaic cell to a two diodes equivalent circuit of a photovoltaic module, the currents IPV, ID1 and ID2 should be multiplied by the number of parallel cell strings in a module Np, and the following formula should be applied for the series and shunt resistances:</p>
<p align=\"center\"><i>R</i><sub>s,Panneau</sub> = <i>N</i><sub>s</sub> &middot; <i>R</i><sub>s</sub> / <i>N</i><sub>p</sub></p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2012-02022-FR_Modelisation_d_une_centrale_photovoltaique.pdf\">Braisaz, B., & Dupeyrat, P. (2012). <i>Modélisation d'une centrale photovoltaïque</i>, H-E16-2012-02022-FR, EDF R&D.</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2013-00785-FR_Modele_de_centrale_photovoltaique_sous_Dymola.pdf\">Braisaz, B., Lindsay, A., & Dupeyrat, P. (2014). <i>Modèle de centrale photovoltaïque sous Dymola (Version 1)</i>, H-E16-2013-00785-FR, EDF R&D.</a></p>
<p>A cell-to-module-to-array detailed model for photovoltaic panels, H. Tian, F. Mancilla-David, K. Ellis, E. Muljadi and P. Jenkins, Solar Energy Vol.86, pp.2695&ndash;2706, 2012</p>
<p><br><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><br><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>none</p>
<p><br><u><b>Validations performed</b></u></p>
<p>Model validated - Amy Lindsay 11/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end Current;
