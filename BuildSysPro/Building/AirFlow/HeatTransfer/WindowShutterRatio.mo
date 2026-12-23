within BuildSysPro.Building.AirFlow.HeatTransfer;
block WindowShutterRatio

  parameter Real Pocc = 0.5 "Proportion of bays in the occupied group for which an occupant can act manually";
  parameter Real Vvent_lim_manu = 10 "Wind speed threshold at which the (external) roller blind protection is raised [m/s]";
  parameter Real Top_max_lim= 299.65 "Maximum limit of operative temperature [K]";

        parameter Real matrice[8,  5]=
    [0.1, 100000, 0.1, 100000, 0.1;
     0.1, 80000, 0.1, 80000, 0.1;
     0.15, 60000, 0.15, 30000, 0.1;
     0.7, 40000, 0.7, 30000, 0.5;
     0.1, -9, 0.1, -9, 0.2;
     0.2, -9, 0.2, -9, 0.2;
     0.3, -9, 0.3, -9, 0.2;
     0.7, -9, 0.7, -9, 0.5];

  Real partGPM(start=Pocc)
                          "Percentage of the bay surface area belonging either to the areas actually occupied by a group during the occupancy period";
  Integer saison_GPM(start=1)
                             "Season indicator (1-winter / 2-mid-season / 3-summer)";
  Integer iocc_GPM(start=1)
                           "Occupancy index of the zone for the management of mobile protections
-1 = zone unoccupied at night or during holidays
0 = zone unoccupied during the day
1 = zone occupied";
  Integer jour(start=1);
  Real Rprot_partGPM(start=0.0)
                               "Position of the first mobile protection of the glazed bay b in the 'partGPM' of the areas (0 – open, 1 – closed)";
  Real Rprot1_partGPM(start=0.0)
                                "Position of the first mobile protection of the glazed bay b in the '1- partGPM' section of the areas (0 – open, 1 – closed)";
  Real hour;
  Real t = time;
  Real Ecl, Rprot0_Occ, Rprot0_inOcc;
  Integer ligne;

  parameter Real t0 = 0;

   Modelica.Blocks.Interfaces.RealInput Vvent "Wind speed [m/s]" annotation (Placement(transformation(extent={{-46,150},
             {-4,192}}), iconTransformation(
         extent={{21,-21},{-21,21}},
         rotation=90,
         origin={9,161})));
  Modelica.Blocks.Interfaces.IntegerInput iocc "Occupancy indicator" annotation (Placement(transformation(extent={{-46,150},
            {-4,192}}), iconTransformation(
        extent={{21,-21},{-21,21}},
        rotation=90,
        origin={75,161})));
  Modelica.Blocks.Interfaces.RealInput Etot "Incident illumination on the oriented bays [lux]" annotation (Placement(transformation(extent={{-46,150},
            {-4,192}}), iconTransformation(
        extent={{21,-21},{-21,21}},
        rotation=90,
        origin={-45,161})));
  Modelica.Blocks.Interfaces.IntegerInput saison "The season specific to the group on day j, in integer form:
1: cooling season;
2: mid-season;
3: heating season with cooling prohibited;
4: heating season with cooling allowed." annotation (Placement(transformation(extent={{-46,150},
            {-4,192}}), iconTransformation(
        extent={{21,21},{-21,-21}},
        rotation=90,
        origin={-111,161})));
   Modelica.Blocks.Interfaces.RealOutput Rprot "Closure ratio of a mobile protection" annotation (Placement(transformation(extent={{124,20},
            {168,64}}), iconTransformation(extent={{124,20},{168,64}})));
  Modelica.Blocks.Interfaces.RealInput Top_max "Maximum operating temperature [K]" annotation (Placement(transformation(extent={{-184,28},
            {-140,72}}), iconTransformation(extent={{-184,28},{-140,72}})));

algorithm

  // Heure de calcul
  hour :=BuildSysPro.Utilities.Time.Hour(t0, t);

  // Creating the partGPM variable
  partGPM :=if iocc == 1 then Pocc else 0; // = iocc*Pocc;

  // Creation of the seasonal_GPM variable
  saison_GPM :=if saison == 2 then 1 else (if saison == 1 then 2 else 3);  // = 3-saison;

  // Creating the iocc_GPM variable
  iocc_GPM :=if iocc == 1 then 1 else (if (hour >= 22 or hour < 6) then -1 else 0);

  // Definition of the dayb variable per facade depending on the lighting (Ecl >= 0)
  //jour :=if iocc_GPM > -1 then 1 else 0;
  jour :=if (hour >= 22 or hour < 6) then 0 else 1;

  // Calculation by orientation of Rprot (Rprot_partGM and part1_GPM)
  if iocc == 1 then
    if Vvent >= Vvent_lim_manu then
      Rprot_partGPM :=0;
      Rprot1_partGPM :=0;
    else
      ligne :=if saison_GPM == 1 then 1 else (if saison_GPM == 2 then 2 else (
        if (saison_GPM == 3 and Top_max < Top_max_lim) then 3 else 4));
      if jour == 1 then
        Ecl :=matrice[ligne, 2];
        Rprot0_Occ :=matrice[ligne, 1];
        Rprot0_inOcc :=matrice[ligne + 4, 1];
      //  Rprot0_inOcc :=matrice[ligne + 8, 1];
        if Etot >= Ecl then
          Rprot_partGPM := 1;
          Rprot1_partGPM := Rprot0_inOcc;
        else
          Rprot_partGPM := Rprot0_Occ + (1-Rprot0_Occ)*Etot/Ecl;
          Rprot1_partGPM := Rprot0_inOcc;
        end if;
      else
          Rprot_partGPM := matrice[ligne, 5];
          Rprot1_partGPM := matrice[ligne+4, 5];
        //  Rprot1_partGPM := matrice[ligne+8, 5];
      end if;
    end if;
  else
    Rprot_partGPM := 0;
    Rprot1_partGPM := if jour==1 then matrice[ligne+4, 1] else matrice[ligne+4, 5];
   // Rprot1_partGPM := if jour==1 then matrice[ligne+8, 1] else matrice[ligne+8, 5];
  end if;

  // Rprot ratio = 0 in degraded management
  // Rprot := 0;
 Rprot :=partGPM*Rprot_partGPM + (1 - partGPM)*Rprot1_partGPM;

//    if (hour >= 22 or hour <= 6) then

  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-140,-100},{120,
            140}})),
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-140,-100},{120,140}}),
        graphics={Rectangle(
          extent={{-140,140},{120,-100}},
          lineColor={28,108,200},
          fillColor={0,140,72},
          fillPattern=FillPattern.Solid), Text(
          extent={{-138,140},{120,-100}},
          lineColor={0,0,0},
          fillColor={117,244,255},
          fillPattern=FillPattern.Solid,
          fontSize=48,
          textString="Rprot(h)")}),
    Documentation(info="<html>
<p><i><b> Ratios of window shutter</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p> This model involves implementing the algorithm to calculate the closure ratios Rprotb for all oriented bays. These closure ratios include the closure ratios of the bays located in areas actually occupied during the occupancy period (RprotGPM), and the bays in areas not occupied during this same period (Rprot1-GPM).</p>
<p><u><b>Bibliography</b></u></p>
<p>MEDDE–METL, <i>Th‑BCE 2012 calculation method</i>, annex to the decree, instr. No. 2013/9, May 25, 2013, CSTB, <i>Chap. 7.12 C__BAT_management / regulation of the opening of the bays</i></p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Hassan Bouia, 07/2024</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Kods GRISSA, EDF (2021))<br>
--------------------------------------------------------------</b></p>
</html>"),
    experiment(
      StopTime=31536000,
      Interval=3600,
      __Dymola_Algorithm="Cvode"));
end WindowShutterRatio;
