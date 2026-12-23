within BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors;
model IAQSensor "Ideal one-port sensor for relative humidity and pollutant concentrations"
  extends
    BuildSysPro.IBPSA.Fluid.Sensors.RelativeHumidity;

  replaceable parameter BuildSysPro.Media.GenericAirType AirType
    "Record with parameters for Medium" annotation (choicesAllMatching=true);

  Modelica.Blocks.Interfaces.RealOutput GasConcentration[AirType.nb_gases]
    "Gas concentrations in port medium (same unit as Medium.C)"
    annotation (Placement(transformation(extent={{100,30},{120,50}})));

  Modelica.Blocks.Interfaces.RealOutput ParticleConcentration[AirType.nb_particles]
    "Particle concentrations in port medium (same unit as Medium.C)"
    annotation (Placement(transformation(extent={{100,-50},{120,-30}})));

  Real C[Medium.nC] "Trace substances of the medium: gases then particles";
  Modelica.Units.SI.SpecificEnthalpy h "Specific enthalpy of the medium";

    Modelica.Units.SI.Density d "Density of the medium";

initial equation
  assert(Medium.nC == AirType.nb_gases + AirType.nb_particles,
    "Medium.nC must equal AirType.nb_gases + AirType.nb_particles");

equation
  C  = inStream(port.C_outflow);
  h  = inStream(port.h_outflow);
  d = Medium.density_phX(p=port.p, h=h, X=Xi);

  for g in 1:AirType.nb_gases loop
    GasConcentration[g] = C[g]*d;
  end for;

  for p in 1:AirType.nb_particles loop
    ParticleConcentration[p] = C[AirType.nb_gases + p]*d;
  end for;

annotation (defaultComponentName="senRelHum",
  Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={
        Line(points={{0,-70},{0,-100}}, color={0,0,127}),
        Text(
          extent={{-150,80},{150,120}},
          textString="%name",
          lineColor={0,0,255}),
        Text(
          extent={{160,-30},{60,-60}},
          lineColor={0,0,0},
          textString="phi"),
        Line(points={{70,0},{100,0}}, color={0,0,127})}),
  Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>IAQSensor measures the air quality at a fluid port. It extends <a href=\"modelica://BuildSysPro.IBPSA.Fluid.Sensors.RelativeHumidity\">IBPSA RelativeHumidity</a>, which gives the relative humidity <code>phi</code> [0&ndash;1], and adds the concentration of each gas and each particle fraction [kg/m&sup3;].</p>
<p>The medium gives the pollutants as contents per unit mass of air C [kg/kg], gases first, then particles. They are multiplied by the density of the air d:</p>
<ul>
<li>GasConcentration[g] = C[g] &middot; d, for each gas g of <code>AirType</code>;</li>
<li>ParticleConcentration[p] = C[nb_gases + p] &middot; d, for each particle fraction p of <code>AirType</code>.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li><code>Medium</code> and <code>AirType</code>: the same as the room. The model checks that the medium has <code>AirType.nb_gases + AirType.nb_particles</code> pollutants.</li>
<li>Connect <code>port</code> to a fluid port of the room <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>. As all IBPSA one-port sensors, it gives the state of the volume it is connected to; to measure in a flow path (duct, opening), use a two-port sensor.</li>
<li>The outputs are in the order of <code>AirType</code>. To get &mu;g/m&sup3; (usual unit for particles), multiply by 10<sup>9</sup>.</li>
<li>To read the concentrations on the IAQ port of the room instead, see <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Sensors.MassConcentrationSensor\">MassConcentrationSensor</a>. IAQSensor connects to a fluid port of the room and always works; it also gives the relative humidity. MassConcentrationSensor connects to the IAQ port of the room, which exists only if <code>use_C_flow_interaction = true</code>; it also gives the water vapour density. Use IAQSensor unless you need the vapour density.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>Ideal sensor: it gives the value of the room air instantly, without the response delay of a real sensor.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>none</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the IAQSensor model.</li>
</ul>
</html>"));
end IAQSensor;
