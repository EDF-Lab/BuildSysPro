within BuildSysPro.Utilities.Data.Solids;
record GlassWool38 =
                BuildSysPro.Utilities.Records.GenericSolid (
    lambda=0.038,
    rho=60,
    c=1030) "Glass Wool 38 (RE2020)"                   annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<p>Benoît Charrier 12/2015 : Correction of values for consistency with standard ISO 10456 and RT2012 (rho 2700 > 2500 kg/m3, C 900 > 750 J/kg.K)</p>
</html>"));
