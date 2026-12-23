within BuildSysPro.EnergyUsage.EV.DetailedModel.Components;
model Ev_Choice

  parameter Boolean VHR_TOYOTA=true  annotation (Dialog(enable=not (
          MICROCAR or FLUENCE or Test_car)));
  parameter Boolean MICROCAR=false annotation (Dialog(enable=not (
          VHR_TOYOTA or FLUENCE or Test_car)));
  parameter Boolean FLUENCE=false annotation (Dialog(enable=not (
          VHR_TOYOTA or MICROCAR or Test_car)));
 parameter Boolean Test_car= false annotation (Dialog(enable=not (
          VHR_TOYOTA or MICROCAR or FLUENCE)));

  Modelica.Blocks.Interfaces.RealOutput Mass "Car mass"
    annotation (Placement(transformation(extent={{40,38},{62,60}}),
        iconTransformation(extent={{40,42},{60,62}})));
  Modelica.Blocks.Interfaces.RealOutput Drag "Drag coefficient"
    annotation (Placement(transformation(extent={{40,2},{64,26}}),
        iconTransformation(extent={{40,2},{60,22}})));
  Modelica.Blocks.Interfaces.RealOutput Area "Frontal area of  the car "
    annotation (Placement(transformation(extent={{40,-26},{64,-2}}),
        iconTransformation(extent={{40,-38},{60,-18}})));
  Modelica.Blocks.Interfaces.RealOutput Radius "Wheel Radius"
    annotation (Placement(transformation(extent={{40,-72},{62,-50}}),
        iconTransformation(extent={{40,-78},{60,-58}})));

  parameter Modelica.Units.SI.Mass m_VHR_TOYOTA=1650 "Car mass"
    annotation (Dialog(compact=true, tab="VHR_TOYOTA"));
     parameter Real Cx_VHR_TOYOTA=0.31 "Drag coefficient " annotation (Dialog(compact=true, tab="VHR_TOYOTA"));
  parameter Modelica.Units.SI.Area S_VHR_TOYOTA=2 "Front Area of car"
    annotation (Dialog(compact=true, tab="VHR_TOYOTA"));
  parameter Modelica.Units.SI.Radius Rw_VHR_TOYOTA=0.2785 "Radius of the wheel"
    annotation (Dialog(compact=true, tab="VHR_TOYOTA"));

  parameter Modelica.Units.SI.Mass m_MICROCAR=765 "Car mass"
    annotation (Dialog(compact=true, tab="MICROCAR"));
     parameter Real Cx_MICROCAR=0.51 "Drag coefficient " annotation (Dialog(compact=true, tab="MICROCAR"));
  parameter Modelica.Units.SI.Area S_MICROCAR=1.5 "Front Area of car"
    annotation (Dialog(compact=true, tab="MICROCAR"));
  parameter Modelica.Units.SI.Radius Rw_MICROCA=0.2785 "Radius of the wheel"
    annotation (Dialog(compact=true, tab="MICROCAR"));

  parameter Modelica.Units.SI.Mass m_FLUENCE=1694 "Car mass"
    annotation (Dialog(compact=true, tab="FLUENCE"));
     parameter Real Cx_FLUENCE=0.31 "Drag coefficient " annotation (Dialog(compact=true, tab="FLUENCE"));
  parameter Modelica.Units.SI.Area S_FLUENCE=2 "Front Area of car"
    annotation (Dialog(compact=true, tab="FLUENCE"));
  parameter Modelica.Units.SI.Radius Rw_FLUENCE=0.2785 "Radius of the wheel"
    annotation (Dialog(compact=true, tab="FLUENCE"));

  parameter Modelica.Units.SI.Mass m_Test_car=670 "Car mass"
    annotation (Dialog(compact=true, tab="Test_car"));
     parameter Real Cx_Test_car=0.3 "Drag coefficient " annotation (Dialog(compact=true, tab="Test_car"));
  parameter Modelica.Units.SI.Area S_Test_car=1.68 "Front Area of car"
    annotation (Dialog(compact=true, tab="Test_car"));
  parameter Modelica.Units.SI.Radius Rw_Test_car=0.2785 "Radius of the wheel"
    annotation (Dialog(compact=true, tab="Test_car"));

equation
  if VHR_TOYOTA then
    Mass = m_VHR_TOYOTA;
    Drag = Cx_VHR_TOYOTA;
    Area = S_VHR_TOYOTA;
    Radius = Rw_VHR_TOYOTA;

  elseif MICROCAR then
    Mass= m_MICROCAR;
    Drag = Cx_MICROCAR;
    Area = S_MICROCAR;
    Radius = Rw_MICROCA;
  elseif FLUENCE then
    Mass = m_FLUENCE;
    Drag = Cx_FLUENCE;
    Area = S_FLUENCE;
    Radius = Rw_FLUENCE;
elseif Test_car then
    Mass = m_Test_car;
    Drag = Cx_Test_car;
    Area = S_Test_car;
    Radius = Rw_Test_car;
  end if;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-96,-92},{76,72}}, fileName=
              "modelica://BuildSysPro/Resources/Images/VE/Electric-Car-Batteries.jpg"),
          Text(
          extent={{-64,-62},{52,-102}},
          lineColor={28,108,200},
          textString="Ev Choice")}),                             Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p><i><b>The choise of the electrical vehicle</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Vehicle choice and the driving cycles in the basic model are given here:</p>

<table>
  <tr>
    <td><b>Vehicle choice</td>
    <td><b>Driving cycles</b></td>
  </tr>
  <tr>
    <td>VHR TOYOTA</td>
    <td>MVEG</td>
  </tr>
  <tr>
    <td>MICROCAR</td>
    <td>ARTEMIS URBAN</td>
  </tr>
  <tr>
    <td>FLUENCE</td>
    <td>ARTEMIS ROAD</td>
  </tr>
</table>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations </b></u></p>
<p>not validated model </p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author :  Hassan Ait Khald, EDF (2018)<br>
--------------------------------------------------------------</b></p>
</html>"));
end Ev_Choice;
