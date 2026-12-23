within BuildSysPro.Building.AirFlow.HeatTransfer.CeilingFan;
model Ceiling_fan

//Room characteristics
parameter Real L = 5 "Room length to import";
parameter Real l = 3 "Room width to import";
parameter Real H = 2.5 "Room height";
parameter Real A = L*l "Room area";
parameter Real Aspect_Ratio = L/l "Characteristic value of the room shape";
parameter Real R = sqrt(A)
                          "Characteristic length of the room";
parameter Real Vol= A*H "Room volume";
parameter Real Marge = 0.6 "Required clearance between the air circulator blades and the walls";

//Variables related to air circulation
String Reference "Fan reference";
Real D " Diameter of the selected fan";
Real Qv_max "Maximum airflow";
Real Qv "Effective airflow";

//Variables related to RE2020
Real Rat_br "Air circulation ratio relative to the room surface";
Real Tau "Air volume circulation rate in the room";
Real v "Average air velocity defined by RE2020";

//Variables related to CBE fan tool calculation
Real SOavg "Area-weighted average air speed: the sum of each seated or standing average measurement location
 weighted by the fraction of floor area which that location best represents";
Real Vbr "Circulation velocity";
Real Vmoy "Average air velocity in the room";

Real dTmTi "Temperature difference between circulated air and the average temperature";
// Integer BSP_Mozart_avec_BA_mozartMultizone_zoneSejour3_1_iocc;
// Integer IOCC;
// IOCC = BSP_Mozart_avec_BA_mozartMultizone_zoneSejour3_1_iocc;

  Modelica.Blocks.Interfaces.RealInput T_rm
    annotation (Placement(transformation(extent={{-140,0},{-100,40}}),
        iconTransformation(extent={{-8,-8},{8,8}},
        rotation=0,
        origin={-108,40})));
  Modelica.Blocks.Interfaces.RealInput Ti
    annotation (Placement(transformation(extent={{-140,-40},{-100,0}}),
        iconTransformation(extent={{-116,-48},{-100,-32}})));
  Modelica.Blocks.Interfaces.RealOutput DT_RE2020 annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={110,20})));
  Modelica.Blocks.Discrete.UnitDelay Trmh1(samplePeriod=3600, startTime=0)
    annotation (Placement(transformation(extent={{-80,10},{-60,30}})));
  Modelica.Blocks.Discrete.UnitDelay Tih1(samplePeriod=3600, startTime=0)
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));

  Modelica.Blocks.Interfaces.RealOutput DT_CBE annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={110,-20})));
  Modelica.Blocks.Interfaces.RealInput Regime annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={0,-120}),iconTransformation(extent={{8,-8},{-8,8}},
        rotation=90,
        origin={0,94})));
  Modelica.Blocks.Interfaces.RealOutput Puissance annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={110,-68}), iconTransformation(extent={{-10,-10},{10,10}},
          origin={110,-76})));
  Modelica.Blocks.Interfaces.IntegerInput iocc annotation (Placement(transformation(extent={{21,-21},
            {-21,21}},
        rotation=90,
        origin={-77,121}),    iconTransformation(
        extent={{-21,-21},{21,21}},
        rotation=-90,
        origin={-97,161})));
equation
    //selected setting (notice)
  if l<=3 then
    Reference="A";
    D=1.22;
    Qv_max=2.61;
  else
    Reference="D";
    D=1.52;
    Qv_max=3.83;
  end if;
  if iocc == 1 then
    Qv=Qv_max*Regime;
  else
    Qv=0;
  end if;
  dTmTi = Trmh1.y-Tih1.y;

     //method proposed by RE2020
  Rat_br = min(15/A,1);
  Tau = Qv/(Vol*Rat_br);
  v = 0.0032 *Tau*3600;
  if v<0.2 then
    DT_RE2020 = 0;
  else
    DT_RE2020 = (1.8322*Modelica.Math.exp(0.0361*dTmTi)*Modelica.Math.log(v) + 3.0498
        *Modelica.Math.exp(0.0368*dTmTi))*Rat_br annotation (Icon(
            coordinateSystem(preserveAspectRatio=false)), Diagram(
            coordinateSystem(preserveAspectRatio=false)));
  end if;
   //method taking into account the air speed calculation proposed by CBE, same resolution scheme as RE2020
  SOavg = 0.99*(D/R)-0.06*(H/D)+0.11*D/1.7+0.250+ 0.024;
  Vbr = 4*Qv/(Modelica.Constants.pi*D*D); //OG : rated speed
  Vmoy = Vbr*SOavg;  // OG :estimated area-weighted average air speed
  if iocc == 1 then
    if Vmoy<0.2 then
      DT_CBE = 0;
    else
      DT_CBE = (1.8322*Modelica.Math.exp(0.0361*dTmTi)*Modelica.Math.log(Vmoy) + 3.0498
        *Modelica.Math.exp(0.0368*dTmTi))*Rat_br annotation (Icon(
            coordinateSystem(preserveAspectRatio=false)), Diagram(
            coordinateSystem(preserveAspectRatio=false)));

    end if;
  else
    DT_CBE = 0;
  end if;
  if iocc == 1 then
    if Reference=="A" then
      if Regime < 0.1 then
        Puissance = 0;
      elseif Regime < 0.3 then
        Puissance = 70*0.2;
      elseif Regime < 0.7 then
        Puissance = 70*0.4;
      else
        Puissance = 70;
      end if;
    else
      if Regime < 0.1 then
        Puissance = 0;
      elseif Regime < 0.3 then
        Puissance = 102*0.1;
      elseif Regime < 0.7 then
        Puissance = 102*0.25;
      else
        Puissance = 102;
      end if;
    end if;
  else
   Puissance = 0;
  end if;

  connect(T_rm, Trmh1.u) annotation (Line(points={{-120,20},{-82,20}},
                color={0,0,127}));
  connect(Ti, Tih1.u) annotation (Line(points={{-120,-20},{-82,-20}},
        color={0,0,127}));
   annotation (
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-140,-120},{
            100,100}}),                               graphics={
                                                               Rectangle(
            extent={{-96,80},{100,-102}},
                                        lineColor={28,108,200}), Bitmap(extent={
              {-128,-100},{140,78}}, fileName="modelica://BuildSysPro/Resources/Images/ceilingfan2.jpg")},
                                            lineColor={28,108,200}), Line(
          points={{-60,-40},{-40,-40},{-40,-20},{-20,-20},{-20,0},{0,0},{0,20},{
              40,20}},
          color={28,108,200},
          thickness=0.5),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This model allows for the calculation, at any given moment, of the impact of air circulation on the perceived temperature in the room. This is done through the calculations defined in the previous sections, depending on the operating mode, the room's internal temperature, and the average radiative temperature.</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/Ceilingfan.png\"/></p>
<p>This model is detailed in <a href=\"modelica://BuildSysPro/Resources/Documentation/6125-2406-2026-38361-FR_Modelisation_thermique_dynamique_systemes_confort_ete_residentiel.pdf\">6125-2406-2026-38361</a> (part 4, section 4.5.2).</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/6125-2406-2026-38361-FR_Modelisation_thermique_dynamique_systemes_confort_ete_residentiel.pdf\">Vial, R. (2022). <i>Modélisation thermique dynamique des systèmes dédiés au confort d'été en résidentiel</i>, 6125-2406-2026-38361-FR, EDF R&D.</a></p>
<p>For more details, see part 4.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p> At the output of this function, the value of the differential between the indoor temperature and the perceived temperature in the room is provided. This is done for both calculation methods (CBE and RE2020), along with the power required for the operation of the air circulator.</p>
<p><u><b>Validations</b></u></p>
<p>Non validated model - Rudy VIAL </p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Kods GRISSA NACIB, EDF (2024)<br>
--------------------------------------------------------------</b></p>
</html>"));
end Ceiling_fan;
