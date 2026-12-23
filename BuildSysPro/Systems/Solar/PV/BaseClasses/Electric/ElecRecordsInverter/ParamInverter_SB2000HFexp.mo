within BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter;
record ParamInverter_SB2000HFexp =
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter.ParamInverter
    (
    Paco=2000,
    Pdco=2089.441449,
    Pso=22.42897828,
    Vdco=275,
    Co=-8.64462E-06,
    C1=-5.87E-05,
    C2=-1.65E-04,
    C3=-2.41E-03,
    Pdcmax=2100,
    Vdcmin=175,
    Vdcmax=700,
    Idcmax=12) annotation (Documentation(info="<html>
<p><i><b>Record for the SB 2000HF inverter</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Explanations of the methodology for obtaining the inverter parameters in the note below</p>
<p>Parameters obtained from experimental data at Renardières</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2013-00785-FR_Modele_de_centrale_photovoltaique_sous_Dymola.pdf\">Braisaz, B., Lindsay, A., & Dupeyrat, P. (2014). <i>Modèle de centrale photovoltaïque sous Dymola (Version 1)</i>, H-E16-2013-00785-FR, EDF R&D (part on inverter modeling).</a></p>
<p><br><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Sophie-Ana&iuml;s PAUL 09/13</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sophie-Ana&iuml;s PAUL, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
