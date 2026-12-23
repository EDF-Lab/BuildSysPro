within BuildSysPro.BaseClasses.HeatTransfer.Components;
model HomogeneousConductionPCM "1-D thermal conduction for homogeneous medium with phase change"

  parameter Integer n=1 "Number of states";
  // Geometrical parameters
  parameter Modelica.Units.SI.Area S "Surface of the element";
  parameter Modelica.Units.SI.Length e
    "Thickness of the element (in the direction of the T gradient)";

  parameter BuildSysPro.Utilities.Records.GenericPCM mcp
    "Phase-change material constituting the element"
    annotation (choicesAllMatching=true);

  parameter BuildSysPro.Utilities.Types.InitCond InitType=BuildSysPro.Utilities.Types.InitCond.SteadyState;

  final parameter Modelica.Units.SI.SpecificHeatCapacity c=mcp.c
    "Specific heat capacity";
  final parameter Modelica.Units.SI.ThermalConductivity lambda=mcp.lambda
    "Heat conductivity";
  final parameter Modelica.Units.SI.SpecificEnergy L=mcp.L "Latent heat of fusion";
  final parameter Modelica.Units.SI.Temperature Tfusion=mcp.Tfusion
    "Melting temperature";
  final parameter Modelica.Units.SI.Density rho=mcp.rho "Density";

  final parameter Modelica.Units.SI.ThermalConductance g=lambda*S*2*n/e
    "Thermal conductance of discretized elements";
  final parameter Modelica.Units.SI.Mass masse=e*S/2/n*rho
    "Mass of phase-change material of discretized elements";

public
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor[2*n] Gi(each G=g);

  BuildSysPro.BaseClasses.HeatTransfer.Components.HeatCapacitorPCM[n] Ci(
    each m=masse,
    each Cpliq=c,
    each Cpsol=c,
    each L=L,
    each Tfusion=Tfusion);

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
     Placement(transformation(extent={{-70,-10},{-50,10}}, rotation=0),
        iconTransformation(extent={{-70,-10},{-50,10}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b port_b annotation (
     Placement(transformation(extent={{50,-10},{70,10}}, rotation=0),
        iconTransformation(extent={{50,-10},{70,10}})));
initial equation
  if InitType == BuildSysPro.Utilities.Types.InitCond.SteadyState then

for i in 1:n loop
der(Ci[i].port.T)=0;
end for;

end if;

equation
  for i in 1:(2*n - 1) loop
    connect(Gi[i].port_b,Gi[i + 1].port_a);
  end for;
  for i in 1:n loop
    connect(Ci[i].port,Gi[2*i-1].port_b);
  end for;
  connect(Gi[1].port_a,port_a);
   connect(Gi[2*n].port_b,port_b);

  annotation (Icon(
      coordinateSystem(preserveAspectRatio=true,  extent={{-100,-100},{100,
            100}}),     graphics={Rectangle(extent={{-50,100},{50,-100}},
            lineColor={0,0,0},
          fillColor={255,170,85},
          fillPattern=FillPattern.Solid),
                                Line(
          points={{-46,-86},{-18,-86},{-10,0},{-4,6},{2,2},{8,-84},{46,-86}},
          color={255,0,0},
          smooth=Smooth.Bezier,
          thickness=1),
        Text(
          extent={{-40,72},{40,46}},
          lineColor={127,0,0},
          lineThickness=1,
          fillColor={255,213,107},
          fillPattern=FillPattern.Solid,
          textString="PCM")}),
      DymolaStoredErrors, Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Non validated model - Mathieu Schumann 12/2010</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Mathieu SCHUMANN, EDF (2010)<br>
--------------------------------------------------------------</b></p>
</html>",                                                                    revisions="<html>
<p>Gilles Plessis 02/2011 : </p>
<p><ul>
<li>Merger of the ParoiNCouchesHomogenesMCP &amp; ConductionHomogeneMCP models, which do not need to be separated because PCM = homogeneous material not placed in series with another PCM,</li>
<li>Parameterization of materials by creating a PCM record based on a Solids record (Utilities.Materials) to which we add properties specific to PCMs (Latent heat of fusion, melting temperature, ...).</li>
</ul></p>
<p>NB: In the future, plan to differentiate the characteristics according to the phases.</p>
<p>Aurélie Kaemmerlen 07/2012 : removal of a superfluous connection - connect(port_b,port_b) </p>
</html>"));
end HomogeneousConductionPCM;
