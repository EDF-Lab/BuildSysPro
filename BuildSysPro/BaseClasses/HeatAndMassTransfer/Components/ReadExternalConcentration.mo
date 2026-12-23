within BuildSysPro.BaseClasses.HeatAndMassTransfer.Components;
model ReadExternalConcentration

  replaceable parameter BuildSysPro.Media.GenericAirType AirType "Record with parameters for Medium 
     " annotation (choicesAllMatching=true);
  parameter String file=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/IAQ/measurements/externalConcentrations_gen.txt")
    "Path and name of the data file";

  Modelica.Blocks.Sources.CombiTimeTable combiTimeTable(
    tableOnFile=true,
    tableName="data",
    fileName=file,
    columns=columns,
    smoothness=Modelica.Blocks.Types.Smoothness.ContinuousDerivative,
    extrapolation=Modelica.Blocks.Types.Extrapolation.Periodic)
                                                               if nTotal > 0;

  protected
parameter Integer nTotal = AirType.nb_pollutants;

parameter Integer columns[AirType.nb_pollutants] =
  if AirType.nb_gases == 0 and AirType.nb_particles == 0 then
    fill(0, 0)
  elseif AirType.nb_gases == 0 then
    {1 + size(AirType.available_gases, 1) + AirType.index_particles[j] for j in 1:AirType.nb_particles}
  elseif AirType.nb_particles == 0 then
    {1 + AirType.index_gases[j] for j in 1:AirType.nb_gases}
  else
    cat(1,
        {1 + AirType.index_gases[j]       for j in 1:AirType.nb_gases},
        {1 + size(AirType.available_gases, 1) + AirType.index_particles[j] for j in 1:AirType.nb_particles});

public
  Modelica.Blocks.Interfaces.RealOutput ExternalConcentrations[nTotal]
    "Be aware units fixed in your file"
    annotation (Placement(transformation(extent={{100,-10},{120,10}}), iconTransformation(extent={{100,-10},{120,10}})));

equation
  connect(combiTimeTable.y, ExternalConcentrations);

  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>ReadExternalConcentration reads outdoor pollutant concentrations from a data file and gives them as signals, to be imposed on the outdoor boundaries of the air flow models (natural ventilation, infiltration, air inlets).</p>
<p>It is a CombiTimeTable that keeps only the columns of the pollutants of <code>AirType</code>. The file has the time [s] in column 1, then one column per pollutant of <a href=\"modelica://BuildSysPro.Media.GenericAirType\">GenericAirType</a>, always in the same order:</p>
<ul>
<li>columns 2 to 7: CO2, CO, Benzene, Formaldehyde, Ozone, NOx;</li>
<li>columns 8 to 10: PM1, PM2.5, PM10.</li>
</ul>
<p>The output <code>ExternalConcentrations</code> has one value per pollutant of <code>AirType</code>, in the order of the medium. The values are interpolated with a continuous derivative, and the data are repeated periodically after the end of the file (a file of one year is repeated every year).</p>
<p><b>Default file</b></p>
<p>The default file is an <b>example</b>, given so that the model runs out of the box. It represents one year (2021) at one urban background station near Paris. For a study, users should use outdoor data for their own site and period (see <i>Using your own data</i> below).</p>
<p>The default file <code>externalConcentrations_gen.txt</code> contains the hourly measurements of 2021 at the Airparif station <b>Gennevilliers</b> (Hauts-de-Seine, near Paris), an urban background station, away from heavy traffic. Source: Airparif open data (<a href=\"https://data-airparif-asso.opendata.arcgis.com/\">data-airparif-asso.opendata.arcgis.com</a>).</p>
<ul>
<li>PM10, PM2.5 and NOx are the Airparif measurements, converted to kg/kg. NOx is expressed as NO2 equivalent (NOx = NO2 + 46/30 NO).</li>
<li>CO2 is constant: 400 ppm (6.07e-4 kg/kg).</li>
<li>CO, Benzene, Formaldehyde, Ozone and PM1 are not measured at Gennevilliers: they are set to 0.</li>
<li>Time is in UTC; the value at time t is the mean of the hour ending at t; the row t = 0 repeats the first hour.</li>
<li>Missing hours were filled as follows. Gaps of up to 6 hours: linear interpolation between the measured values just before and just after the gap. Longer gaps: each missing hour takes the average of the values measured at the same hour of the day on the closest earlier day and the closest later day where that hour was measured. For example, a missing value at 14:00 on 10 March is the average of 14:00 on 9 March and 14:00 on 11 March. This keeps the daily cycle of the concentrations, which linear interpolation over a long gap would flatten. On the filled hours, NOx was computed from the filled NO2 and NO.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>Airparif, hourly measurements of the station Gennevilliers, 2021: <a href=\"https://data-airparif-asso.opendata.arcgis.com/\">data-airparif-asso.opendata.arcgis.com</a></p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li><code>AirType</code>: the air profile of the model (same as the one used for <code>Medium</code>). The default profile has no pollutant.</li>
<li><code>file</code>: data file with a table named <code>data</code> and the 10 columns above. Only the columns of the pollutants of <code>AirType</code> are read, but each pollutant is always read in its own column: the file must contain all the columns up to the last pollutant used. The simplest is to always give the 10 columns, with 0 for the pollutants not available; the same file then works with every profile.</li>
<li>Connect <code>ExternalConcentrations</code> to the input <code>C_in</code> of the outdoor boundary (<a href=\"modelica://BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT\">Boundary_pT</a> with <code>use_C_in = true</code>).</li>
<li>Units: the values are used as they are in the file. For <code>C_in</code> of an IBPSA boundary, they must be contents per unit mass of air, in <b>kg/kg</b> (kg of substance per kg of air), not in &mu;g/m3 or kg/m3.</li>
</ul>
<p><b>Using your own data</b></p>
<p>Users are free to use their own data, provided the file keeps the structure of the default file:</p>
<ul>
<li>CombiTimeTable text format: <code>#1</code>, then <code>double data(n, 10)</code>; lines starting with <code>#</code> are comments (use them to give the source and the method).</li>
<li>10 columns: time [s], CO2, CO, Benzene, Formaldehyde, Ozone, NOx, PM1, PM2.5, PM10; no empty values.</li>
<li>Concentrations in kg/kg.</li>
<li>0 for the pollutants not available.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The default file is an example: one year at one station near Paris. Results obtained with it are not representative of another location, another year, or a building next to a busy road.</li>
<li>With the default file, the outdoor concentrations of CO, Benzene, Formaldehyde, Ozone and PM1 are 0: the indoor levels of these pollutants come only from indoor sources. This matters mostly for ozone, which indoors comes almost entirely from outdoor air.</li>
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
</html>
",        revisions="<html>
<ul>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the ReadExternalConcentration model.</li>
</ul>
</html>"),Icon(graphics={   Rectangle(
        extent={{-100,-100},{100,100}},
        lineColor={0,0,127},
        fillColor={255,255,255},
        fillPattern=FillPattern.Solid), Text(
        extent={{-150,150},{150,110}},
        textString="%name",
        lineColor={0,0,255}),
        Polygon(
          points={{-80,90},{-88,68},{-72,68},{-80,90}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-80,68},{-80,-80}}, color={192,192,192}),
        Line(points={{-90,-70},{82,-70}}, color={192,192,192}),
        Polygon(
          points={{90,-70},{68,-62},{68,-78},{90,-70}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-48,70},{2,-50}},
          lineColor={255,255,255},
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid),
        Line(points={{-48,-50},{-48,70},{52,70},{52,-50},{-48,-50},{-48,-20},{52,
              -20},{52,10},{-48,10},{-48,40},{52,40},{52,70},{2,70},{2,-51}},
                       color={0,0,0})}));

end ReadExternalConcentration;
