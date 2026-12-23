within BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV;
record Param2DiodesModulePW2500F =
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsPV.Param2DiodesModulePV
    (
    Np=1,
    Ns=60,
    Scell=0.02374,
    Alpha=0.06,
    Eg=1.12,
    ms=3.0,
    mr=2.5,
    nDs=1.0,
    nDr=2.0,
    cs=3179.7270041252277,
    cr=8.86402062860725e-13,
    Rserie=0.00011767044178439878,
    Rshunt=0.13943597591054013,
    Isc=8.7,
    Voc=37.613585953177264) "PhotoWatt (250W) PW2500F" annotation (
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p><i><b>Record for the module PW2500F : PhotoWatt PW2500F- 250 W – 60 cells SiMono</b></i></p>
<p>Parameters for the 2-diodes model</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Model validated - Emmanuel Boyère (07/2019)</p>

<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Emmanuel BOYERE, EDF (2019)<br>
--------------------------------------------------------------</b></p>
</html>"));
