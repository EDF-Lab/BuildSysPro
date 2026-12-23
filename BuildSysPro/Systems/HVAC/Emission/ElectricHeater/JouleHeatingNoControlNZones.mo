within BuildSysPro.Systems.HVAC.Emission.ElectricHeater;
model JouleHeatingNoControlNZones

protected
  BuildSysPro.Systems.HVAC.Emission.ElectricHeater.JouleHeatingNoControl
    Convecteur[n](Pnom=Pnom)
    annotation (Placement(transformation(extent={{-10,10},{10,30}})));
public
  BuildSysPro.Utilities.Interfaces.ControlBus controlBus
    annotation (Placement(transformation(extent={{-102,-22},{-58,22}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b P_zones[n]
    annotation (Placement(transformation(extent={{70,-10},{90,10}})));

  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor
    temperatureSensor[n]
    annotation (Placement(transformation(extent={{8,-38},{-8,-22}})));
  parameter Integer n=2 "Number of thermal zones";
  parameter Modelica.Units.SI.Power Pnom[n]=fill(1500, n)
    "Nominal power of the convectors";
equation

  connect(Convecteur.port_b, P_zones)
    annotation (Line(points={{10.2,20},{80,20},{80,0}}, color={191,0,0}));
  connect(Convecteur.Commande_conv, controlBus.Commande)
    annotation (Line(points={{-11,20},{-80,20},{-80,0}}, color={0,0,127}));
  connect(Convecteur.Pelec, controlBus.Pelec) annotation (Line(points={{11,24.6},
          {20,24.6},{20,40},{-80,40},{-80,0}}, color={0,0,127}));
  connect(P_zones, temperatureSensor.port) annotation (Line(points={{80,0},{80,0},
          {80,-28},{80,-30},{8,-30}}, color={191,0,0}));
  connect(temperatureSensor.T, controlBus.Tint) annotation (Line(
        points={{-8,-30},{-38,-30},{-80,-30},{-80,0}}, color={0,0,127}));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-80,-80},
            {80,80}})),                        Icon(coordinateSystem(
          extent={{-80,-80},{80,80}},   preserveAspectRatio=false),
        graphics={                        Text(
          extent={{-39,17},{39,-17}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          textString="Heating",
          origin={-1,61},
          rotation=0),
        Bitmap(extent={{-66,-50},{62,52}}, fileName="modelica://BuildSysPro/Resources/Images/convecteur.gif"),
                                          Text(
          extent={{-39,17},{39,-17}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          origin={1,-63},
          rotation=0,
          textString="N Zones")}),
    Documentation(info="<html>
<p><b>Joule heating system for N thermal zones</b></p>
<p><u><b>Assumptions and equations</b></u></p>
<p>None.</p>
<p><u><b>Bibliography</b></u></p>
<p>None.</p>
<p><u><b>Instructions for use</b></u></p>
<p>The Pnom parameter must fill in all nominal powers of the convectors.</p>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>None.</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Frédéric Gastiger 11/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2015)<br>
--------------------------------------------------------------</b></p>
</html>"));
end JouleHeatingNoControlNZones;
