within BuildSysPro.Systems.Storage.Thermal.Components;
model MicroResistiveWaterHeater "Micro resistive water heater"

  parameter Modelica.Units.SI.SpecificHeatCapacity Cpeau=4185
    "Water Specific heat capacity, J/(kg.K)";

  Modelica.Blocks.Interfaces.RealInput WaterIn[2]
    "Input Vector with: 1- Fluid temperature (K), 2- Mass Flow (kg/s)"
    annotation (Placement(transformation(extent={{-140,-26},{-100,14}}),
        iconTransformation(extent={{-126,-12},{-100,14}})));
  Modelica.Blocks.Interfaces.RealOutput WaterOut[2]
    "Output Vector with: 1- Fluid temperature (K), 2- Mass Flow (kg/s)"
    annotation (Placement(transformation(extent={{100,-10},{120,10}}),
        iconTransformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Interfaces.RealInput P( unit="W") "Electric power (W)"
                                                                        annotation (
      Placement(transformation(extent={{-11,100},{9,120}}),  iconTransformation(
          extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={1,110})));

equation
  //First law of thermodynamics

P =-WaterIn[2]*Cpeau*(WaterIn[1] - WaterOut[1]);
  connect(WaterIn[2], WaterOut[2])
    annotation (Line(points={{-120,4},{2,5},{110,5}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}), graphics={Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Backward), Text(
          extent={{-88,50},{90,-26}},
          lineColor={0,0,0},
          fillColor={215,215,215},
          fillPattern=FillPattern.Backward,
          textStyle={TextStyle.Bold},
          textString="resistive water heater")}),
                          Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}})),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>Used in <a href=\"BuildSysPro.Systems.DHW.PCMLatentHeatStorage\">SunampPV (PCM heat latent storage system)</a> model.</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - bastien Maumy, Rémi Le Berre 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Bastien MAUMY, Rémi LE BERRE, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>"));
end MicroResistiveWaterHeater;
