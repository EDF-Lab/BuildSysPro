within BuildSysPro.BaseClasses.HeatAndMassTransfer.Components;
model AirWallInteractions

  replaceable parameter BuildSysPro.Media.Pure_Air AirType constrainedby
    BuildSysPro.Media.GenericAirType
    "Air quality profile: select the record matching the number/type of pollutants to track"
    annotation (choicesAllMatching=true, Dialog(group="Media"));

  //************************************* Medium **************************************//
  //*************************************************************************************//
  replaceable package Medium = Modelica.Media.Interfaces.PartialMedium
    "Medium in the component"
    annotation (Dialog(tab="General",group="General parameters"));

  //************************************* Connectors *************************************//
  //*************************************************************************************//
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a heatPort
    "Heat port for heat exchange with the wall surface"
    annotation (Placement(transformation(extent={{-112,-10},{-92,10}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_b portC_b1(
      redeclare each package Medium = Medium)
    "IAQ port for air components exchange with the control volume" annotation (
      Placement(transformation(extent={{100,-10},{120,10}}), iconTransformation(
          extent={{100,-10},{120,10}})));

  //************************************* Wall parameters ********************************//
  //*************************************************************************************//
  parameter Modelica.Units.SI.Area S=15 "Wall surface area" annotation (Dialog(tab="General",group="Wall parameters"));
  parameter BuildSysPro.Utilities.Data.SolidsIAQ.Materials Mat=
      BuildSysPro.Utilities.Data.SolidsIAQ.Concrete()
    "Material used for sorption" annotation (Dialog(tab="General", group=
          "Wall parameters"), choicesAllMatching=true);
   parameter Real nature=0
     "Orientation of the surface for particle deposition: 1 = floor, 0 = vertical, -1 = ceiling (no intermediate inclination)" annotation (Dialog(tab="General",group="Wall parameters"));
   parameter Modelica.Units.SI.Velocity u_fric=0.03 "Friction velocity of the air along the surface" annotation (Dialog(tab="General",group="Wall parameters"));

  //************************************* Gas traces *************************************//
  //*************************************************************************************//
   final parameter Integer nbr_gases=AirType.nb_gases;
   final parameter Integer nbr_particles=AirType.nb_particles;
protected
  parameter Integer nbr_traces= nbr_gases+nbr_particles;

public
    Real mCs[nbr_gases](start=0*fill(1, nbr_gases)) "Surface concentration of the gas trace kg/m2";
  // ka, kd values are placeholders, replace them with real values
  parameter Modelica.Units.SI.Velocity ka[6,9]={
    {4.1e-5,4.2e-5,4.3e-5,4.4e-5,4.5e-5,4.6e-5,4.6e-5,4.6e-5,4.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5}}
    "Adsorption coefficients [gas, material] (PLACEHOLDER values: give measured values)"
    annotation (Dialog(tab="Gazuous Interaction",compact=true));
  parameter Real kd[6,9](each unit="1/s")={
    {4.1e-5,4.2e-5,4.3e-5,4.4e-5,4.5e-5,4.6e-5,4.6e-5,4.6e-5,4.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5}}
    "Desorption coefficients [gas, material] (PLACEHOLDER values: give measured values)"
    annotation (Dialog(tab="Gazuous Interaction",compact=true));

  //************************************* Particle traces ********************************//
  //*************************************************************************************//
   parameter Boolean use_constant_deposition_rate = false
    "Set to true to use the constant deposition velocities VdepPM_constant, false to compute them from nature, u_fric and Rhop"
    annotation(Evaluate=true, Dialog(tab="Inert Particle Interaction"));
   parameter Modelica.Units.SI.Density Rhop=2000 "Particle density (same for all fractions)" annotation (Dialog(tab="Inert Particle Interaction"));
   parameter Real Vrs[nbr_particles](each unit="1/s")=1.0e-10*fill(1, nbr_particles)
     "Particle resuspension rates" annotation (Dialog(tab="Inert Particle Interaction"));
   parameter Modelica.Units.SI.Velocity VdepPM_ref[3]={3e-5,5e-5,2e-4}
     "Reference constant deposition velocities of PM1, PM2.5 and PM10 (order of available_particles), averaged over all room surfaces"
     annotation (Dialog(tab="Inert Particle Interaction",enable=use_constant_deposition_rate));
   parameter Modelica.Units.SI.Velocity VdepPM_constant[nbr_particles]={
      VdepPM_ref[AirType.index_particles[i]] for i in 1:nbr_particles}
     "Constant deposition velocity of each active particle fraction (default: taken from VdepPM_ref)"
     annotation (Dialog(tab="Inert Particle Interaction",enable=use_constant_deposition_rate));
   Modelica.Units.SI.Velocity VdepPM[nbr_particles](start=0*fill(1, nbr_particles))  "Computed particle deposition velocities";
   Real mCps[nbr_particles](start=0*fill(1, nbr_particles)) "Surface concentration of the particulate trace kg/m2";
   Modelica.Units.SI.Velocity Vdep_used[nbr_particles](start=0*fill(1, nbr_particles)) "Deposition velocity used (constant or computed)";
   parameter Modelica.Units.SI.Diameter d[4]={1e-8,1e-6,2.5e-6,1e-5} "Diameters used for the average: d[1] lower bound, d[2], d[3], d[4] upper diameter of PM1, PM2.5, PM10" annotation (Dialog(tab="Inert Particle Interaction"));

  //************************************* EMPD model *************************************//
  //*************************************************************************************//
  parameter Modelica.Units.SI.Time tp[2]={24*3600,9*24*3600}
    "1 = short period of humidity in the volume, default =1 day //2 = long period of humidity in the volume, default = 1 year" annotation (Dialog(tab="Humidity Interaction",compact=true));
  parameter Real Rwater=461.9
    "Specific constants of the water = R/Mwater (J/kg.K)" annotation (Dialog(tab="Humidity Interaction",compact=true));
  parameter Real h_conv=10
    "Coefficient of thermal convection (W.m−2.K−1) of the room" annotation (Dialog(tab="Humidity Interaction",compact=true));

  Modelica.Units.SI.Density Rhov[2]
    "Density of the vapor: 1=EMPD1 layer (short period), 2=EMPD2 layer (long period)";
  Modelica.Units.SI.Density Rhov_zone
    "Density of the vapor in the zone";
  Modelica.Units.SI.Length dEMPD[2]
    "Equivalent zone thickness 1= EMPD1 layer (short period), 2= EMPD2 layer (long period)";
  Modelica.Units.SI.Pressure Psat_paroi
    "Pressure of saturated vapor=f(Tparoi)";
  Real RH[2]
    "Relative humidity 1= EMPD1 layer, 2= EMPD2 layer";
  Real Re_conv "Convective resistance of vapor flow";
  Real Re[2]
    "Resistance equivalent to density flow of vapor:1=EMPD1 layer, 2=EMPD2 layer";
  Real Re_rev=0
    "Resistance equivalent to vapor density of the surface coating";
  Real VSMF[2]
    "Density flow of water 1= towards EMPD1 layer, 2 =towards EMPD2 layer";
  Real u[2](start={0.3*Mat.sorpslope,0.3*Mat.sorpslope}, each fixed=true)
    "Water content (kg(water)kg(mat)) 1= EMPD1 layer, 2= EMPD2 layer";
  Real u_lec[2](start={0.3*Mat.sorpslope,0.3*Mat.sorpslope}, each fixed=true)
    "Water content (kg(water)kg(mat)) 1= EMPD1 layer, 2= EMPD2 layer - to allow display in simu tool";
  constant Modelica.Units.SI.SpecificHeatCapacity Cp_air=1004 "Specific heat capacity(J/(kg⋅K)) 1atm of air";

  Integer j;
initial algorithm
  j :=
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Mati_to_j(
    Mat);
equation
    j = pre(j);

  //************************************* Humidity **************************************//
  //*************************************************************************************//
  Psat_paroi =
    BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.AirWallInteractionFunctions.Psat_T(
    heatPort.T);
    Rhov_zone=portC_b1.mX[Medium.nXi];

    Re_conv=1.2*Cp_air/h_conv; //relation of Lewis, Re_conv (s/m), 1.2 : Density of air
    //Zone 1
    //******
    RH[1]= u[1]/Mat.sorpslope;
    dEMPD[1]= sqrt(Mat.delta*Psat_paroi*tp[1]/Mat.solid.rho/Mat.sorpslope/3.14159);
    Re[1]= dEMPD[1]/2/Rwater/heatPort.T/Mat.delta;
    Rhov[1]= RH[1]*Psat_paroi/Rwater/heatPort.T;
    VSMF[1]= (Rhov_zone-Rhov[1])/(Re[1]+Re_conv+Re_rev);
    //Zone 2
    //******
    RH[2]= u[2]/Mat.sorpslope;
    dEMPD[2]= sqrt(Mat.delta*Psat_paroi*tp[2]/Mat.solid.rho/Mat.sorpslope/3.14159);
    Re[2]=(dEMPD[1]+dEMPD[2])/2/Rwater/heatPort.T/Mat.delta;
    Rhov[2]= RH[2]*Psat_paroi/Rwater/heatPort.T;
    VSMF[2]= (Rhov[1]-Rhov[2])/Re[2];
    //Mass balance
    //************
    der(u[1])=(VSMF[1]-VSMF[2])/Mat.solid.rho/dEMPD[1];
    der(u[2])=VSMF[2]/Mat.solid.rho/dEMPD[2];

    u_lec[1]=u[1];
    u_lec[2]=u[2];
  //************************************* Traces **************************************//
  //***********************************************************************************//
  //**********Gas traces************************//
  //********************************************//
  //Tichnor equation
  //****************
  if nbr_gases>=1 then
    for i in 1:nbr_gases loop
      portC_b1.mC_flow[i]= (ka[AirType.index_gases[i],j]*portC_b1.mC[i] - kd[AirType.index_gases[i],j]*mCs[i])*S;
      der(mCs[i]) = portC_b1.mC_flow[i]/S;
    end for;
  else

  end if;
  //************Particle traces*****************//
  //********************************************//
  //Average speed of deposite
  //*************************
 if nbr_particles>=1 then
   for i in 1:nbr_particles loop

   if (nature == 1) then
        VdepPM[i] = (1/6)*((
          BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocityFloor(
          heatPort.T,
          Rhop,
          d[1],
          u_fric)) + 4*(
          BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocityFloor(
          heatPort.T,
          Rhop,
          (d[1] + d[AirType.index_particles[i] + 1])/2,
          u_fric)) + (
          BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocityFloor(
          heatPort.T,
          Rhop,
          d[AirType.index_particles[i] + 1],
          u_fric)));
   elseif (nature == -1) then
        VdepPM[i] = (1/6)*((
          BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocityCeiling(
          heatPort.T,
          Rhop,
          d[1],
          u_fric)) + 4*(
          BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocityCeiling(
          heatPort.T,
          Rhop,
          (d[1] + d[AirType.index_particles[i] + 1])/2,
          u_fric)) + (
          BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocityCeiling(
          heatPort.T,
          Rhop,
          d[AirType.index_particles[i] + 1],
          u_fric)));
   else
        VdepPM[i] = (1/6)*((
          BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocity_ss_sedimentation(
          heatPort.T,
          Rhop,
          d[1],
          u_fric)) + 4*(
          BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocity_ss_sedimentation(
          heatPort.T,
          Rhop,
          (d[1] + d[AirType.index_particles[i] + 1])/2,
          u_fric)) + (
          BuildSysPro.BaseClasses.HeatAndMassTransfer.Functions.ParticlesDepositFunctions.DepositVelocity_ss_sedimentation(
          heatPort.T,
          Rhop,
          d[AirType.index_particles[i] + 1],
          u_fric)));
    end if;
 end for;

   //Nazaroff equation
   //*****************

   if  use_constant_deposition_rate then
    Vdep_used= VdepPM_constant;
   else
     Vdep_used=VdepPM;
   end if;

   for i in nbr_gases+1:nbr_traces loop
         portC_b1.mC_flow[i]= (Vdep_used[i-nbr_gases]*portC_b1.mC[i] - Vrs[i-nbr_gases]*mCps[i-nbr_gases])*S;
         der(mCps[i-nbr_gases]) = portC_b1.mC_flow[i]/S;
   end for;
  end if;

   //*******All traces********************//
   //*************************************//

   portC_b1.mX_flow[Medium.nXi]=0;

   //**************heat*************************//
  //********************************************//
  heatPort.Q_flow= 0;
  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Building surfaces are not only thermal boundaries: they act as sinks and sources that exchange pollutants and moisture with the room air. AirWallInteractions computes these exchanges between one surface of area <code>S</code> and the room air. It is used inside <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.FloorOnSlabIAQ\">FloorOnSlabIAQ</a> and <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>, and couples three phenomena:</p>
<ol>
<li><b>Gases: adsorption and desorption</b> (linear sink model of Tichenor). The gas is adsorbed at a rate proportional to its concentration in the air, and desorbed at a rate proportional to the mass already on the surface:<br>mC_flow = (k<sub>a</sub> &middot; C &minus; k<sub>d</sub> &middot; C<sub>s</sub>) &middot; S &nbsp;&nbsp;and&nbsp;&nbsp; dC<sub>s</sub>/dt = mC_flow / S<br>where C is the concentration in the room air [kg/m&sup3;], C<sub>s</sub> the mass on the surface [kg/m&sup2;], k<sub>a</sub> [m/s] and k<sub>d</sub> [s<sup>-1</sup>] the adsorption and desorption coefficients of the gas on the material. The surface buffers the peaks: it takes up pollutants when the concentration is high and releases them when the room air becomes cleaner.</li>
<li><b>Particles: deposition and resuspension</b>:<br>mC_flow = (V<sub>dep</sub> &middot; C<sub>p</sub> &minus; V<sub>rs</sub> &middot; C<sub>ps</sub>) &middot; S &nbsp;&nbsp;and&nbsp;&nbsp; dC<sub>ps</sub>/dt = mC_flow / S<br>where V<sub>dep</sub> is the deposition velocity [m/s] and V<sub>rs</sub> the resuspension rate [s<sup>-1</sup>]. V<sub>dep</sub> is either a constant given by the user, or computed from the orientation of the surface, the friction velocity of the air and the particle density. Deposition is highest on a floor (gravity brings the particles onto the surface), lower on a vertical wall, and lowest on a ceiling (gravity pulls the particles away). For each particle fraction, the computed V<sub>dep</sub> is averaged over the diameters from <code>d[1]</code> (0.01 &mu;m) to the upper diameter of the fraction (<code>d[2]</code> = 1 &mu;m for PM1, <code>d[3]</code> = 2.5 &mu;m for PM2.5, <code>d[4]</code> = 10 &mu;m for PM10).</li>
<li><b>Moisture buffering</b> (two-layer EMPD model, Effective Moisture Penetration Depth). The material is represented by two layers that store water vapour: a thin surface layer for fast variations (period <code>tp[1]</code>, 1 day by default) and a deeper layer for slow variations (period <code>tp[2]</code>, 9 days by default). The depth of each layer is d<sub>EMPD</sub> = &radic;(&delta; &middot; P<sub>sat</sub> &middot; tp / (&pi; &middot; &rho; &middot; du/d&phi;)), from the vapour permeability &delta;, the density &rho; and the slope of the sorption curve du/d&phi; of the material. Vapour goes from the air to the surface layer through a convective resistance (Lewis relation with <code>h_conv</code>), then to the deep layer.</li>
</ol>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>W. W. Nazaroff, G. R. Cass. Mathematical modeling of indoor aerosol dynamics. Environmental Science &amp; Technology, 23(2), p. 157-166, 1989 (particles).</li>
<li>A. C. K. Lai, W. W. Nazaroff. Modeling indoor particle deposition from turbulent flow onto smooth surfaces. Journal of Aerosol Science, 31(4), p. 463-476, 2000 (deposition velocity on floor, wall and ceiling).</li>
<li>T. L. Thatcher, A. C. K. Lai, R. Moreno-Jackson, R. G. Sextro, W. W. Nazaroff. Effects of room furnishings and air speed on particle deposition rates indoors. Atmospheric Environment, 36(11), p. 1811-1819, 2002 (measured deposition loss rates).</li>
<li>C. H. Reed, L. A. Wallace, S. J. Emmerich. Deposition rates of fine and coarse particles in residential buildings: literature review and measurements in an occupied townhouse. NISTIR 7068, 2003 (measured deposition loss rates).</li>
<li>J. Woods, J. Winkler. Effective moisture penetration depth model for residential buildings: sensitivity analysis and guidance on model inputs. Energy and Buildings, 165, p. 216-232, 2018 (two-layer EMPD model).</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>It is usually used through <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.FloorOnSlabIAQ\">FloorOnSlabIAQ</a> or <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>, which set the area, the orientation and the surface temperature. To use it directly: connect <code>heatPort</code> to the surface temperature of the wall and <code>portC_b1</code> to <code>portC_X_a</code> of the room <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>. <code>AirType</code> and <code>Medium</code> must be those of the room.</li>
<li><code>S</code>: area of the surface [m&sup2;]. <code>nature</code>: orientation of the surface: 1 = floor, 0 = vertical wall, -1 = ceiling.</li>
<li><code>Mat</code>: material in contact with the air, from <code>BuildSysPro.Utilities.Data.SolidsIAQ</code>. It gives the properties used for moisture buffering and selects the column of <code>ka</code> and <code>kd</code>.</li>
<li>Gases: <code>ka[6,9]</code> and <code>kd[6,9]</code> have one row per gas (in the order CO2, CO, Benzene, Formaldehyde, Ozone, NOx) and one column per material. Give values for the gases and the material of the study.</li>
<li>Particles: with <code>use_constant_deposition_rate = true</code>, the deposition velocity of each active fraction is <code>VdepPM_constant</code> [m/s]. By default it is taken from <code>VdepPM_ref</code> = {3e-5, 5e-5, 2e-4} m/s for PM1, PM2.5 and PM10, using <code>AirType.index_particles</code> (with <code>Air_PM25</code>, <code>VdepPM_constant</code> = {5e-5}). These values are deposition velocities averaged over all the surfaces of a room (floor, walls, ceiling). They correspond to the deposition loss rates measured in houses (about 0.2&ndash;0.4 h<sup>-1</sup> for PM1, 0.3&ndash;0.6 h<sup>-1</sup> for PM2.5, 1&ndash;3 h<sup>-1</sup> for PM10) with a volume/surface ratio of 0.5 m (v = &beta; &middot; V/S). They are orders of magnitude only: measured rates vary from house to house by a factor of 2 or more (furnishings, air speed). Give measured values when available, either for the three classes in <code>VdepPM_ref</code> or directly for the active fractions in <code>VdepPM_constant</code>. Set <code>use_constant_deposition_rate = false</code> (default) to compute the deposition velocity from <code>nature</code>, <code>u_fric</code> (friction velocity of the air along the surface) and <code>Rhop</code> (particle density). <code>Vrs</code>: resuspension rate of each fraction [s<sup>-1</sup>].</li>
<li>Moisture: <code>tp</code> (periods of the two layers) and <code>h_conv</code> (convective coefficient of the room, used for vapour transfer). The material starts in equilibrium with 30 &percnt; relative humidity.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>When the material takes up or releases water vapour, it releases or absorbs heat. This heat is not taken into account: the model only reads the temperature of the surface.</li><li>In the current version, the moisture exchanged with the material is computed (variables <code>u</code>, <code>VSMF</code>) but not sent to the room air (<code>portC_b1.mX_flow = 0</code>). To be fixed.</li>
<li>Sorption is linear: k<sub>a</sub>, k<sub>d</sub> and the slope of the sorption curve do not depend on the concentration or the humidity. In reality, materials take up less as they become loaded.</li>
<li>The computed deposition velocity is a simple average over the diameter range of each fraction; it is not weighted by the size distribution of the particles.</li>
<li>The constant deposition velocities (<code>use_constant_deposition_rate = true</code>) are the same for all orientations. In reality deposition is much higher on floors than on ceilings, especially for PM10.</li>
<li>The default values of <code>ka</code> and <code>kd</code> are placeholders, not measured values. They are not zero: by default every surface adsorbs every active gas, including CO2. Give measured values for the gases and the material of the study, or set <code>ka</code> to 0 to disable sorption.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Example of use: <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.Examples.OneRoomWallIAQ\">OneRoomWallIAQ</a>.</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Diameter of each particle fraction taken from its position in <code>available_particles</code> (<code>AirType.index_particles</code>); before, it used its position among the active particles, which was wrong when not all three fractions were active; deposition velocity computed by default (<code>use_constant_deposition_rate = false</code>, was true with 1e-10 m/s); default constant velocities per class (<code>VdepPM_ref</code>); <code>Vrs</code> declared in s<sup>-1</sup> (was m/s); <code>S</code> declared as an area; descriptions and typos corrected; kd declared in s⁻¹ (was m/s)</li>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the AirWallInteractions model.</li>
</ul>
</html>"),Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-100,40},{102,-40}},
          lineColor={28,108,200},
          lineThickness=0.5,
          fillPattern=FillPattern.Sphere,
          fillColor={170,170,255}), Text(
          extent={{-74,80},{74,52}},
          textColor={28,108,200},
          textString="Interactions")}),                          Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    experiment(
      StopTime=144000,
      Interval=3600,
      Tolerance=1e-06,
      __Dymola_Algorithm="Esdirk23a"));
end AirWallInteractions;
