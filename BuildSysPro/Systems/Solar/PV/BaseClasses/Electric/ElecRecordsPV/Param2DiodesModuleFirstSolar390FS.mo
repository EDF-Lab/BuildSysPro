within BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV;
record Param2DiodesModuleFirstSolar390FS =
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV
    (
    Np=2,
    Ns=77,
    Scell=0.00452,
    ms=3.0,
    nDs=1.0,
    cs=464370.3657,
    mr=2.5,
    nDr=2.0,
    cr=43.1971,
    Eg=1.49,
    Rshunt=0.1028,
    Rserie=0.00025,
    Isc=2.06,
    Voc=63.31603618,
    Alpha=0.046) annotation (Documentation(info="<html>
<p><i><b>Record for the First Solar 390 FS modules</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Two-diode model parameters extracted from module flash tests (I-V) at PV LAB, explanations of the methodology in the note below</p>
<p>Parameters obtained experimentally at Renardières</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2012-02022-FR_Modelisation_d_une_centrale_photovoltaique.pdf\">Braisaz, B., & Dupeyrat, P. (2012). <i>Modélisation d'une centrale photovoltaïque</i>, H-E16-2012-02022-FR, EDF R&D, pp. 35-36.</a></p>
<p><br><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p><b>Warning! </b>Some parameters are specific to the 2-diode model equivalent to <u>a photovoltaic cell</u>: </p>
<p>- cell surface Scell</p>
<p>- recombination coefficients cs, cr</p>
<p>- shunt resistance Rshunt</p>
<p>- series resistance Rserie</p>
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
