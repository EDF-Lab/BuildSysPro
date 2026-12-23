within BuildSysPro.BaseClasses.HeatTransfer.Components;
model MaterialLayer_DynProp

    //Parameters//
  parameter Boolean ThermalConductivity=true "Type of thermal conductivity" annotation(Evaluate=true,HideResult=true,Dialog(group="Material property"),choices(choice=true
        "constant",choice=false "variable",   radioButtons=true));
  parameter Modelica.Units.SI.ThermalConductivity lambda
    "Constant thermal conductivity"
    annotation (Dialog(group="Material property", enable=ThermalConductivity));
  parameter String fileName_lambda="NoName"
    "File where variable thermal conductivity matrix is stored"
    annotation (Dialog(
      group="Material property",
      enable=not ThermalConductivity,
      loadSelector(filter="Text files (*.txt);;MATLAB MAT-files (*.mat)",
          caption="Open file in which table is present")));

  parameter Boolean Density=true "Type of density" annotation(Evaluate=true,HideResult=true,Dialog(group="Material property"),choices(choice=true
        "constant",choice=false "variable",   radioButtons=true));
  parameter Modelica.Units.SI.Density rho "Constant density"
    annotation (Dialog(group="Material property", enable=Density));
  parameter String fileName_rho="NoName"
    "File where variable density matrix is stored"
    annotation (Dialog(
      group="Material property",
      enable=not Density,
      loadSelector(filter="Text files (*.txt);;MATLAB MAT-files (*.mat)",
          caption="Open file in which table is present")));

  parameter Boolean HeatCapacity=true "Type of heat capacity" annotation(Evaluate=true,HideResult=true,Dialog(group="Material property"),choices(choice=true
        "constant",choice=false "variable",   radioButtons=true));
  parameter Modelica.Units.SI.SpecificHeatCapacity c
    "Constant material heat capacity"
    annotation (Dialog(group="Material property", enable=HeatCapacity));
  parameter String fileName_c="NoName"
    "File where variable heat capacity matrix is stored"
    annotation (Dialog(
      group="Material property",
      enable=not HeatCapacity,
      loadSelector(filter="Text files (*.txt);;MATLAB MAT-files (*.mat)",
          caption="Open file in which table is present")));

  parameter Modelica.Units.SI.Length e=0.05 "Thickness in m";
  parameter Modelica.Units.SI.Area S=1 "Surface in m²";

  parameter Modelica.Units.SI.Temperature Tinit=293.15 "Initial temperature";
  parameter BuildSysPro.Utilities.Types.InitCond InitType=BuildSysPro.Utilities.Types.InitCond.SteadyState
    "Initialization type";

  //Variables//
  Modelica.Units.SI.Temperature T(start=Tinit, displayUnit="degC");
  Modelica.Units.SI.ThermalConductivity Lambda "Thermal conductivity";
  Modelica.Units.SI.Density Rho "Density";
  Modelica.Units.SI.SpecificHeatCapacity Cp "Heat capacity";

  //Models used//
public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
     Placement(transformation(extent={{-100,-10},{-80,10}}), iconTransformation(
          extent={{-100,-10},{-80,10}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b port_b annotation (
     Placement(transformation(extent={{80,-10},{100,10}}), iconTransformation(
          extent={{80,-10},{100,10}})));

public
  Modelica.Blocks.Tables.CombiTable1Ds MaterialLambda(
    tableOnFile=not ThermalConductivity,
    table=[0, 0; 1, 1],
    tableName="data",
    smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    columns=2:2,
    fileName=fileName_lambda)  annotation (Placement(transformation(
        extent={{-8,-8},{8,8}},
        rotation=0,
        origin={8,0})));

protected
  Modelica.Blocks.Sources.RealExpression Tm(y=T) "Material temperature"
   annotation (Placement(
        transformation(
        extent={{10,-10},{-10,10}},
        rotation=180,
        origin={-24,0})));
public
  Modelica.Blocks.Tables.CombiTable1Ds MaterialHeatCapacity(
    tableOnFile=not HeatCapacity,
    table=[0, 0; 1, 1],
    tableName="data",
    smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    columns=2:2,
    fileName=fileName_c)   annotation (Placement(transformation(
        extent={{-8,-8},{8,8}},
        rotation=0,
        origin={8,22})));

public
  Modelica.Blocks.Tables.CombiTable1Ds MateriaDensity(
    tableOnFile=not Density,
    table=[0, 0; 1, 1],
    tableName="data",
    smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    columns=2:2,
    fileName=fileName_rho)  annotation (Placement(transformation(
        extent={{-8,-8},{8,8}},
        rotation=0,
        origin={8,-24})));

initial equation
  if InitType == BuildSysPro.Utilities.Types.InitCond.SteadyState then
    der(T)=0;
//   elseif InitType ==BuildSysPro.Utilitaires.Types.InitCond.Value then
//     T=Tinit;
  end if;

equation

  connect(Tm.y, MaterialLambda.u);
  connect(Tm.y, MateriaDensity.u);
  connect(Tm.y, MaterialHeatCapacity.u);

  if ThermalConductivity then Lambda = lambda;
  else
    Lambda = MaterialLambda.y[1];
  end if;

   if Density then Rho = rho;
   else
     Rho = MateriaDensity.y[1];
   end if;

  if HeatCapacity then Cp = c;
  else
    Cp = MaterialHeatCapacity.y[1];
  end if;

  port_a.Q_flow=(2*Lambda*S)/e*(port_a.T-T);
  port_b.Q_flow=(2*Lambda*S)/e*(port_b.T-T);
  Rho*Cp*e*S*der(T)=port_a.Q_flow+port_b.Q_flow;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}), graphics={       Line(
          points={{-80,0},{80,0}},
          color={0,0,255},
          smooth=Smooth.None),     Rectangle(
          extent={{-20,80},{20,-80}},
          lineColor={0,0,255},
          fillColor={215,215,215},
          fillPattern=FillPattern.HorizontalCylinder),
        Text(
          extent={{-50,136},{70,96}},
          lineColor={0,0,255},
          textString="%name")}), Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Compared to <a href=\"modelica://BuildSysPro.BaseClasses.HeatTransfer.Components.MaterialLayer\">MaterialLayer</a> model, added the possibility to use constant or variable material properties, via a boolean choice, so that the calculation can take into account a variation in thermo-physical properties of the material depending on the temperature :
<ul><li>Thermal conductivity <img src=\"modelica://StorageHeater_vf/Images/equations/equation-e8B8HDcZ.png\" alt=\"lambda\"/> [W/m.K]</li>
<li>Density <img src=\"modelica://StorageHeater_vf/Images/equations/equation-11vLw2ak.png\" alt=\"rho\"/> [kg/<img src=\"modelica://StorageHeater_vf/Images/equations/equation-ppk63iPl.png\" alt=\"m^3\"/> ]</li>
<li>Specific heat capacity <img src=\"modelica://StorageHeater_vf/Images/equations/equation-UXVbT65D.png\" alt=\"C_p\"/> [J/kg.K]</li></ul>
</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>First choose for each physical property if it is a constant or variable property.</p>
<p>If constant property, define the value.</p>
<p>Else, create a 2-column table (1 - temperature, 2 - value) and browse it from the parameter window.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Naixin Chen 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Naixin CHEN, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
</html>"),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
            100}})));
end MaterialLayer_DynProp;
