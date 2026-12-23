within BuildSysPro.Systems.Solar.PV;
package ElectricModels "Electric Models"

annotation (Documentation(info="<html>
<p><i><b>Models allowing electrical characterization of the PV system (I, V, P, prod kWh) requiring additional data compared to the supplier's data (datasheet)</b></i></p>
<p>In addition to the energy yield and power, they make it possible to determine the voltage and current at the system output, which is very important for certain studies (grid impact, battery charging, etc.). For the electrical modeling of photovoltaic panels, experimental flash tests (I-V) are required to determine the so-called \"2 diodes\" parameters. For the electrical modeling of the inverter, a PV array simulator is required to experimentally determine the efficiency curves at different voltage levels, and from there extract the necessary parameters for the Sandia model.</p>
</html>"));
end ElectricModels;
