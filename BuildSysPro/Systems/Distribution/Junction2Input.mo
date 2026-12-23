within BuildSysPro.Systems.Distribution;
model Junction2Input

  // Parameters
  parameter Modelica.Units.SI.Mass M_water=0.1 "Water mass in the junction";
  parameter Modelica.Units.SI.SpecificHeatCapacity cp_water=4185 "water specific heat capacity";
  parameter Modelica.Units.SI.Temperature T_initial=35+273.15;

  // Variables
  Modelica.Units.SI.HeatCapacity C=M_water*cp_water "Heat capacity of the water volume";
  Modelica.Units.SI.Temperature T(start=T_initial) "Mixed temperature in the junction";

  Modelica.Blocks.Interfaces.RealInput WaterIn[2]
    "Vector containing 1- the input fluid temperature (K), 2- the input fluid flow rate (kg/s)"
    annotation (Placement(transformation(extent={{-112,-12},{-92,8}})));
  Modelica.Blocks.Interfaces.RealOutput WaterOut[2]
    "Vector containing 1- the output fluid temperature (K), 2- the output fluid flow rate (kg/s)"
    annotation (Placement(transformation(extent={{94,-8},{114,12}}),
        iconTransformation(extent={{94,-8},{114,12}})));
  Modelica.Blocks.Interfaces.RealInput WaterIn1
                                              [2]
    "Vector containing 1- the input fluid temperature (K), 2- the input fluid flow rate (kg/s)"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-104})));

equation
  WaterIn[2] + WaterIn1[2] - WaterOut[2] = 0;

  C*der(T)=WaterIn[2]*cp_water*(WaterIn[1]-T) + WaterIn1[2]*cp_water*(WaterIn1[1]-T) + WaterOut[2]*cp_water*(WaterOut[1]-T);

  WaterOut[1]=T;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={Rectangle(
          extent={{-100,20},{100,-20}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid), Rectangle(
          extent={{-20,20},{20,-100}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid)}), Diagram(coordinateSystem(
          preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Junction model which evaluates temperature and flow rate of water output.</p>
</html>"));
end Junction2Input;
