within BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components;
model Grid

  Modelica.Blocks.Interfaces.RealOutput P_grid annotation (Placement(
        transformation(extent={{60,40},{80,60}}),iconTransformation(extent={{60,40},
            {80,60}})));
  Modelica.Blocks.Sources.CombiTimeTable combiTimeTable(
    tableOnFile=true,
    tableName="power",
    smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    fileName=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/Grid_power.txt"))
    annotation (Placement(transformation(extent={{-46,4},{-26,24}})));
equation

  connect(combiTimeTable.y[1], P_grid) annotation (Line(points={{-25,14},{
          18,14},{18,50},{70,50}},
                            color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-70,-58},{72,82}}, fileName=
              "modelica://BuildSysPro/Resources/Images/VE/grid.png"),
          Text(
          extent={{-56,-66},{54,-94}},
          lineColor={28,108,200},
          textString="Grid")}),                                  Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end Grid;
