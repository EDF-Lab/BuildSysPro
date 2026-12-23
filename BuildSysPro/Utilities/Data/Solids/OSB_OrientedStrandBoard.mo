within BuildSysPro.Utilities.Data.Solids;
record OSB_OrientedStrandBoard
           = BuildSysPro.Utilities.Records.GenericSolid (
    lambda=0.13,
    rho=650,
    c=1700) "OSB (Oriented Strand Board) (standard ISO 10456, RT2012, RE2020)"
                                                  annotation (Documentation(info="<html>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
