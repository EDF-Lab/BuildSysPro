within BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.Components;
model internalSourcesMozart

  replaceable parameter BuildSysPro.Media.GenericAirType AirType
    "Record with parameters for Medium" annotation (choicesAllMatching=true);

  parameter String file = Modelica.Utilities.Files.loadResource(
    "modelica://BuildSysPro/Resources/IAQ/measurements/internalsources.txt")
    "Path and name of the data file";

  parameter Integer nRooms = 7 "Number of rooms (fixed order in the file)";

  Modelica.Blocks.Sources.CombiTimeTable combiTimeTable(
    tableOnFile=true,
    tableName="data",
    fileName=file,
    columns=columns,
    smoothness=Modelica.Blocks.Types.Smoothness.ContinuousDerivative,
    extrapolation=Modelica.Blocks.Types.Extrapolation.Periodic);

protected
  parameter Integer nGas  = AirType.nb_gases;
  parameter Integer nPart = AirType.nb_particles;
  parameter Integer nPerRoom = nGas + nPart + 1
    "Columns per room in the file: vapor, gases, particles";
  parameter Integer nTotal = nRooms*nPerRoom;

  //parameter Integer columns[nTotal] = {1 + i for i in 1:nTotal};

  // File layout per room: vapor, all available gases, all available particles
  parameter Integer columns[nTotal] =
    {1 + div(i - 1, nPerRoom)*(1 + size(AirType.available_gases, 1) + size(AirType.available_particles, 1))
       + (if mod(i - 1, nPerRoom) == 0 then 1
          elseif mod(i - 1, nPerRoom) <= nGas
            then 1 + AirType.index_gases[mod(i - 1, nPerRoom)]
          else 1 + size(AirType.available_gases, 1) + AirType.index_particles[mod(i - 1, nPerRoom) - nGas])
       for i in 1:nTotal};

public
  Modelica.Blocks.Interfaces.RealOutput GasProduction[nRooms, nGas]
    "Gas production [room, gas]. Be aware units fixed in your file"
    annotation (Placement(transformation(extent={{100,40},{120,60}}),
                iconTransformation(extent={{100,40},{120,60}})));

  Modelica.Blocks.Interfaces.RealOutput ParticleProduction[nRooms, nPart]
    "Particle production [room, particle]. Be aware units fixed in your file"
    annotation (Placement(transformation(extent={{100,-10},{120,10}}),
                iconTransformation(extent={{100,-10},{120,10}})));

  Modelica.Blocks.Interfaces.RealOutput VaporProduction[nRooms]
    "Vapor production [room]. Be aware units fixed in your file"
    annotation (Placement(transformation(extent={{100,-60},{120,-40}}),
                iconTransformation(extent={{100,-60},{120,-40}})));

equation
  for r in 1:nRooms loop
    VaporProduction[r] = combiTimeTable.y[(r-1)*nPerRoom + 1];
    for g in 1:nGas loop
      GasProduction[r, g] = combiTimeTable.y[(r-1)*nPerRoom + 1 + g];
    end for;
    for p in 1:nPart loop
      ParticleProduction[r, p] = combiTimeTable.y[(r-1)*nPerRoom + 1 + nGas + p];
    end for;
  end for;

  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>internalSourcesMozart reads from a text file the internal production of water vapour, gases and particles in the 7 zones of the Mozart multizone house, and gives it as outputs. Only the columns of the pollutants of <code>AirType</code> are read.</p>
<p><b>File format</b> (table <code>data</code>, as for a <code>CombiTimeTable</code>):</p>
<ul>
<li>column 1: time [s];</li>
<li>then 10 columns per room: water vapour, the 6 gases (CO<sub>2</sub>, CO, benzene, formaldehyde, ozone, NO<sub>x</sub>), the 3 particle fractions (PM1, PM2.5, PM10);</li>
<li>rooms in this order: 1 Living, 2 Kitchen, 3 Bathroom, 4 Room1, 5 Room2, 6 Room3, 7 Entrance. The file has 71 columns in total.</li>
</ul><p>The values are interpolated between the lines of the file, and the file is repeated after its last line (periodic).</p>

<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li><code>AirType</code>: the same air profile as the house.</li>
<li><code>file</code>: path of the data file. The values must be in kg/s, since the outputs are used directly as mass sources.</li>
<li>Outputs: <code>VaporProduction[7]</code>, <code>GasProduction[7, nb_gases]</code>, <code>ParticleProduction[7, nb_particles]</code> [kg/s], one row per room in the order above. Connect them to <code>internal_prod_vap</code>, <code>internal_prod_gas</code> and <code>internal_prod_part</code> of <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV\">MozartMultizoneMEV</a> (with <code>use_Vapor_source</code>, <code>use_Vapor_source_file</code> and <code>use_traces_source_file</code> = true).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The file must contain all the 71 columns, even for the pollutants that are not tracked (they can be 0).</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Example of use: <a href=\"modelica://BuildSysPro.BuildingStock.Examples.MozartAeraulicMEV\">MozartAeraulicMEV</a>.</p>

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
<li>2024, Hasan Sayegh: Initial implementation of the internalSourcesMozart model.</li>
</ul>
</html>"));
end internalSourcesMozart;
