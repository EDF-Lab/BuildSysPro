within BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV;
record Param2DiodesModulePV
  "Record allowing to save for each PV module a set of characteristics used in the two-diode model"

  parameter Integer Np=1 "Number of parallel cell strings";
  parameter Integer Ns=72 "Number of cells in series in each string";
  parameter Modelica.Units.SI.Area Scell "Cell surface";

  // Diode 1

  parameter Real ms "Temperature exponent in the saturation current";
  parameter Real nDs "Ideality factor of the saturation diode";
  parameter Real cs
    "Recombination coefficient of the saturation diode (A/m²K^3)";

  // Diode 2

  parameter Real mr "Temperature exponent in the saturation current";
  parameter Real nDr "Ideality factor of the saturation diode";
  parameter Real cr
    "Recombination coefficient of the saturation diode (A/m²K^3)";

  // Other parameters of the PV module

  parameter Modelica.Units.SI.GapEnergy Eg "Gap energy";
  parameter Modelica.Units.SI.Resistance Rshunt
    "Shunt resistance of a module (Ohm.m²)";
  parameter Modelica.Units.SI.Resistance Rserie
    "Series resistance of a module (Ohm.m²)";
  parameter Modelica.Units.SI.ElectricCurrent Isc
    "Short-circuit current of a module";
  parameter Modelica.Units.SI.ElectricPotential Voc=44.9
    "Open-circuit voltage of a module";
  parameter Real Alpha "Temperature coefficient on current (%/K)";

  annotation (Documentation(info="<html>
<p><i><b>Record allowing to save for each PV module a set of characteristics used in the two-diode model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This record allows saving all variables used to characterize the 2-diode equivalent circuit below for a given module:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/images/2_diodes.jpg\"/></p>
<p><br>Indeed, Kirchhoff's laws indicate that:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/2_diodes_kirchhoff.png\" alt=\"I=I_PV-I_D1-I_D2-(V+I*R_s)/R_p\"/></p>
<p>where</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/courant_photoelec.png\" alt=\"I_PV=(1+alpha_T*(T_cell-T_STC))*I_SC*E/(E_STC*N_p)\"/> is the photoelectric current</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/courant_diode1.png\" alt=\"I_D1=I_s*(exp((V+I*R_s)/(nDs*V_T))-1)\"/> is the current in diode 1</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/courant_sat1.png\" alt=\"I_s=c_s*S_cell*T^m_s*exp(-E_g/(nDs*V_T))\"/> is the saturation current of diode 1</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/courant_diode2.png\" alt=\"I_D2=I_r*(exp((V+I*R_s)/(nDr*V_T))-1)\"/> is the current in diode 2</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/courant_sat2.png\" alt=\"I_r=c_r*S_cell*T^m_r*exp(-E_g/(nDr*V_T))\"/>  is the saturation current of diode 2</p>
<p align=\"center\"><i>V</i><sub>T</sub> = <i>k</i>&middot;<i>T</i> / <i>q</i></p>
<p>The &quot;2-diode parameters&quot; recorded in this record are therefore:</p>
<p>- &alpha;<sub>T</sub> is the temperature coefficient on the short-circuit current Isc (about 0.04 &#37;/&deg;C)</p>
<p>- Isc the short-circuit current of the <u>module</u></p>
<p>- Np is the number of cell strings in parallel in a module</p>
<p>- Ns is the number of cells in series in a module string</p>
<p>- nDs and nDr are the ideality factors of the two diodes</p>
<p>- cs and cr are the recombination coefficients of the two diodes for the <u>cell</u></p>
<p>- ms and mr are the temperature coefficients in the saturation current of the two diodes</p>
<p>- Eg is the gap energy</p>
<p>- Rshunt and Rserie are the resistances (ohm.m&sup2;) for the <u>cell</u></p>
<p>- Voc is the open-circuit voltage of the <u>module</u></p>
<p><br>The other expressions appearing in these formulas are:</p>
<p>- E is the irradiance received by the cells (E_STC is 1000W/m&sup2;)</p>
<p>- k is the Boltzmann constant</p>
<p>- q is the elementary charge</p>
<p><br>The parameter extraction methodology is explained in the note below.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2012-02022-FR_Modelisation_d_une_centrale_photovoltaique.pdf\">Braisaz, B., & Dupeyrat, P. (2012). <i>Modélisation d'une centrale photovoltaïque</i>, H-E16-2012-02022-FR, EDF R&D, pp. 35-36.</a></p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p><b>Warning! </b>Some parameters are specific to the 2-diode model equivalent to <u>a photovoltaic cell</u>: </p>
<p>- the cell surface Scell</p>
<p>- the recombination coefficients cs, cr</p>
<p>- the shunt resistance Rshunt</p>
<p>- the series resistance Rserie</p>
<p>On the other hand, some parameters are specific to <u>the complete module</u>: </p>
<p>- short-circuit current Isc</p>
<p>- open-circuit voltage Voc</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 03/2013</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end Param2DiodesModulePV;
