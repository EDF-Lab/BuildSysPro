within BuildSysPro.Systems.Solar.PV.BaseClasses.Electric.ElecRecordsInverter;
record ParamInverter
  "Record allowing to save for each PV inverter a set of characteristics used in the inverter model"

  // Declaration of model parameters

  parameter Modelica.Units.SI.Power Paco
    "Maximum output power under nominal operating conditions";
  parameter Modelica.Units.SI.Power Pdco
    "Input power corresponding to Paco";
  parameter Modelica.Units.SI.Power Pso
    "DC power self-consumed by the inverter";
  parameter Modelica.Units.SI.Voltage Vdco
    "Input voltage corresponding to Paco";
  parameter Real Co=0 "degree of curvature connecting Pac and Pdc";
  parameter Real C1=0 "linear coefficient connecting Pdco and Vdc";
  parameter Real C2=0 "linear coefficient connecting Pso and Vdc";
  parameter Real C3=0 "linear coefficient connecting Co and Vdc";

  //Inverter operating range
  parameter Modelica.Units.SI.Power Pdcmax
    "Max input power of the inverter";
  parameter Modelica.Units.SI.Voltage Vdcmin
    "Min input voltage of the inverter";
  parameter Modelica.Units.SI.Voltage Vdcmax
    "Max input voltage of the inverter";
  parameter Modelica.Units.SI.Current Idcmax
    "Max input current of the inverter";
  annotation (Documentation(info="<html>
<p><i><b>Record allowing to save for each PV inverter a set of characteristics used in the inverter model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>The Sandia model is composed of 4 equations and allows determining the power at the inverter output on the AC side from the input power on the DC side, as described by the main equation: </p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/equation_onduleur_sandia.png\" alt=\"P_ac=((P_aco/(A-B))-C*(A-B))*(P_dc-B)+C*(P_dc-B)^2\"/></p>
<p><a name=\"_x0000_i1025\">W</a>here: </p>
<p>Paco: maximum output power under nominal or reference operating conditions [W]. </p>
<p>A, B, C: parameters determined by the following equations </p>
<p align=\"center\"><i>A</i> = <i>P</i><sub>dco</sub> &middot; [1 + <i>C</i><sub>1</sub>&middot;(<i>V</i><sub>dc</sub> - <i>V</i><sub>dco</sub>)]</p>
<p align=\"center\"><i>B</i> = <i>P</i><sub>so</sub> &middot; [1 + <i>C</i><sub>2</sub>&middot;(<i>V</i><sub>dc</sub> - <i>V</i><sub>dco</sub>)]</p>
<p align=\"center\"><i>C</i> = <i>C</i><sub>0</sub> &middot; [1 + <i>C</i><sub>3</sub>&middot;(<i>V</i><sub>dc</sub> - <i>V</i><sub>dco</sub>)]</p>
<p><a name=\"_x0000_i1025\">W</a>ith: </p>
<p>Pdco: DC input power corresponding to Paco [W] </p>
<p>Pso: DC power self-consumed by the inverter [W] </p>
<p>Vdco: DC input voltage of the inverter corresponding to the output power Paco [V] </p>
<p>Co: parameter defining the (parabolic) curvature of the relationship connecting the output power to the input power under reference operating conditions [1/W], default value 0 (linear relationship). </p>
<p>C1: empirical coefficient that allows Pdco to vary linearly with respect to the input voltage [1/V], default value 0. </p>
<p>C2: empirical coefficient that allows Pso to vary linearly with respect to the input voltage [1/V], default value 0. </p>
<p>C3: empirical coefficient that allows Co to vary linearly with respect to the input voltage [1/V], default value 0. </p>
<p><br>Furthermore, the PV inverter is characterized by some other quantities:</p>
<p>Pdcmax: the maximum DC power at the inverter input [W]</p>
<p>Vdcmin: the minimum DC voltage at the inverter input [V]</p>
<p>Vdcmax: the maximum DC voltage at the inverter input [V]</p>
<p>Idcmax: the maximum DC current at the inverter input [A]</p>
<p><br>The parameters saved in this record are therefore:</p>
<p>Paco, Pdco, Pso, Vdco, Co, C1, C2, C3, Pdcmax, Vdcmin, Vdcmax and Idcmax</p>
<p><br><br>The methodology for determining these parameters is explained in the note below.</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E16-2013-00785-FR_Modele_de_centrale_photovoltaique_sous_Dymola.pdf\">Braisaz, B., Lindsay, A., & Dupeyrat, P. (2014). <i>Modèle de centrale photovoltaïque sous Dymola (Version 1)</i>, H-E16-2013-00785-FR, EDF R&D (part on inverter modeling).</a></p>
<p>Performance Model for Grid-Connected Photovoltaic Inverters, D.L. King, S. Gonzalez, G.M. Galbraith and W.E. Boyson, Sandia Report SAND2007-5036, 2007</p>
<p><br><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Sophie-Ana&iuml;s PAUL 09/13</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Sophie-Ana&iuml;s PAUL, EDF (2013)<br>
--------------------------------------------------------------</b></p></html>"));
end ParamInverter;
