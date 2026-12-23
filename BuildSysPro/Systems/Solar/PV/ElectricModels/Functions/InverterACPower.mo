within BuildSysPro.Systems.Solar.PV.ElectricModels.Functions;
function InverterACPower
  "Function calculating the AC power at the inverter output from the DC power at the inverter input and the DC voltage"
  extends
    BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Interfaces.f;
  input Real Pdc "DC power";
  input
    BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter.ParamInverter
    paramond "inverter parameters";
protected
  Real Vdc;
  Real A,B,C;
algorithm
  Vdc:=u;
  A := paramond.Pdco*(1 + paramond.C1*(Vdc - paramond.Vdco));
  B := paramond.Pso*(1 + paramond.C2*(Vdc - paramond.Vdco));
  C := paramond.Co*(1 + paramond.C3*(Vdc - paramond.Vdco));
  y :=((paramond.Paco/(A - B)) - C*(A - B))*(Pdc - B) + C*(Pdc - B)^2;

  annotation (Documentation(info="<html>
<p><i><b>Function calculating the AC power at the inverter output from the DC power at the inverter input and the DC voltage</b></i></p>
<p><u><b>Assumptions and equations</b></u></p>
<p>The model consists of 4 equations and determines the power at the inverter output on the AC side from the input power on the DC side. All documentation of the model is in the documentation of <a href=\"modelica://BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter.ParamInverter\">ParamInverter</a>.</p>
<p><u><b>Bibliography</b></u></p>
<p>Performance Model for Grid-Connected Photovoltaic Inverters, D.L. King, S. Gonzalez, G.M. Galbraith and W.E. Boyson, Sandia Report SAND2007-5036, 2007</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2013-00785-FR_Modele_de_centrale_photovoltaique_sous_Dymola.pdf\">Braisaz, B., Lindsay, A., & Dupeyrat, P. (2014). <i>Modèle de centrale photovoltaïque sous Dymola (Version 1)</i>, H-E16-2013-00785-FR, EDF R&D.</a></p>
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
end InverterACPower;
