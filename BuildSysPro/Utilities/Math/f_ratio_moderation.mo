within BuildSysPro.Utilities.Math;
function f_ratio_moderation "Moderation ratio function"

  input Real x, a, b, c;
  output Real y;

algorithm

  if x <= a then // Text=x and Low_Text=a
    y:=0; // y = Mod_ext_man
  elseif x>a and x<= b then // b  = High_Text
    y:=(x - a)/(b - a);
  elseif x>b then
   if x<=c then // c=Top_moy(h-1)-DText_int
     y:=1;
   else   //else // Warning : Discontinuity !!!
     y:=0;
   end if;
  end if;

  annotation (Documentation(info="<html>
<p><i><b> Moderation ratio</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>MEDDE–METL, <i>Th‑BCE 2012 calculation method</i>, annex to the decree, instr. No. 2013/9, May 25, 2013, CSTB, <i>Chap. 7.12 C__BAT_gestion / control of bay openings</i></p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Hassan Bouia, 07/2024</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Hassan Bouia, Kods GRISSA NACIB EDF (2024)<br>
--------------------------------------------------------------</b></p>
</html>"));
end f_ratio_moderation;
