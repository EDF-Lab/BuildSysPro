within BuildSysPro.EnergyUsage.Examples.PV_Grid_EV.Components;
model load_curve_house

  parameter Boolean Maison_1=true "low" annotation(Dialog(enable=not (Maison_2)));
  parameter Boolean Maison_2=false "high" annotation(Dialog(enable=not (Maison_1)));

  Modelica.Blocks.Sources.CombiTimeTable combiTimeTable1(tableOnFile=true,
   smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    fileName=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/scenario_courbe_charge_1.txt"),
    columns=2:2,
    tableName="Consommation")  annotation(Dialog(compact=true,tab="Maison_1"));

    Modelica.Blocks.Sources.CombiTimeTable combiTimeTable2(tableOnFile=true,
   smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments,
    fileName=Modelica.Utilities.Files.loadResource("modelica://BuildSysPro/Resources/Donnees/Scenarios/VE_Habits/scenario_courbe_charge_2.txt"),
    columns=2:2,
    tableName="Consommation")  annotation(Dialog(compact=true,tab="Maison_2"));

 Real E_home "energy consumed by the house";
public
  Modelica.Blocks.Interfaces.RealOutput Home_power(unit="W") annotation (Placement(transformation(extent={{20,-10},
            {80,50}}),                                                                                          iconTransformation(extent={{40,-32},
            {70,-2}})));

  Modelica.Blocks.Interfaces.RealInput Prod_pv annotation (Placement(
        transformation(extent={{-106,-20},{-66,20}}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={20,90})));
  Modelica.Blocks.Interfaces.RealInput Pv_power annotation (Placement(
        transformation(extent={{-106,52},{-66,92}}), iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-20,90})));
equation

   if Maison_1 then
    connect(combiTimeTable1.y[1], Home_power);
   elseif Maison_2 then
    connect(combiTimeTable2.y[1], Home_power);
   end if;

der(E_home)=Home_power/3600/1000;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-76,-70},{70,82}}, fileName="modelica://BuildSysPro/Resources/Images/VE/house.png"),
          Text(
          extent={{-54,-64},{60,-92}},
          lineColor={28,108,200},
          textString="House")}),                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end load_curve_house;
