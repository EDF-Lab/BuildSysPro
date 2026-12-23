within BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer;
model WallIAQ

  extends BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall;

  replaceable parameter BuildSysPro.Media.Pure_Air AirType constrainedby
    BuildSysPro.Media.GenericAirType
    "Air quality profile: select the record matching the number/type of pollutants to track"
    annotation (choicesAllMatching=true, Dialog(group="Media"));

  //=======================================================================
  // IAQ parameters
  //************************************* Medium **************************************//
  //*************************************************************************************//
     parameter Boolean use_C_flow_interaction = false
    "Set to true to enable air/wall interaction for traces"
   annotation(Evaluate=true, Dialog(group="Media"));

     parameter Boolean two_sides_C_flow_interaction = false
       "Set to true to enable two sides air/wall interaction for traces"
       annotation( Dialog(group="Media"));

  replaceable package Medium = Modelica.Media.Interfaces.PartialMedium
    "Medium in the component"
      annotation (Dialog(tab="General IAQ",group="General parameters"), choicesAllMatching = true);
  //************************************* Wall parameters ********************************//
  //*************************************************************************************//
  parameter BuildSysPro.Utilities.Data.SolidsIAQ.Materials Mat_int=
      BuildSysPro.Utilities.Data.SolidsIAQ.Concrete()
    "Material used for sorption" annotation (Dialog(tab="General IAQ", group=
          "Wall parameters"), choicesAllMatching=true);
  parameter BuildSysPro.Utilities.Data.SolidsIAQ.Materials Mat_ext=
      BuildSysPro.Utilities.Data.SolidsIAQ.Concrete()
    "Material used for sorption" annotation (Dialog(tab="General IAQ", group=
          "Wall parameters"), choicesAllMatching=true);

   parameter Real nature=0
     "Wall inclination to calculate the particular deposit / 1: horeizontal low (floor), 0: vertical, -1: horizontal above (ceiling), No intermediate inclination for the moment" annotation (Dialog(tab="General IAQ",group="Wall parameters"));
   parameter Modelica.Units.SI.Velocity u_fric_int=0.03 "Rate of friction m/s" annotation (Dialog(tab="General IAQ",group="Wall parameters"));
   parameter Modelica.Units.SI.Velocity u_fric_ext=0.03 "Rate of friction m/s" annotation (Dialog(tab="General IAQ",group="Wall parameters"));

  //************************************* Gas traces *************************************//
  //*************************************************************************************//
    parameter Modelica.Units.SI.Velocity ka[6,9]={
    {4.1e-5,4.2e-5,4.3e-5,4.4e-5,4.5e-5,4.6e-5,4.6e-5,4.6e-5,4.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5}}
    "Matrix of the coefficients of adsorption for both the entity i and material, in m.s-1"
    annotation (Dialog(tab="Gazuous Interaction",compact=true));
   parameter Real kd[6,9](each unit="1/s")={
    {4.1e-5,4.2e-5,4.3e-5,4.4e-5,4.5e-5,4.6e-5,4.6e-5,4.6e-5,4.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5},
    {5.1e-5,5.2e-5,5.3e-5,5.4e-5,5.5e-5,5.6e-5,5.6e-5,5.6e-5,5.6e-5}}
    "Matrix of the coefficients of desorption for both the entity i and material, in s-1"
    annotation (Dialog(tab="Gazuous Interaction",compact=true));

  //************************************* Particle traces ********************************//
  //*************************************************************************************//
   parameter Modelica.Units.SI.Density Rhop=2000 "theoric density of all particles kg/m3" annotation (Dialog(tab="Inert Particle Interaction"));
   parameter Boolean use_constant_deposition_rate = false
     "Set to true to use constant deposition velocities VdepPM_ref, false to compute them from nature, u_fric and Rhop"
     annotation(Evaluate=true, Dialog(tab="Inert Particle Interaction"));
   parameter Modelica.Units.SI.Velocity VdepPM_ref[3]={3e-5,5e-5,2e-4}
     "Constant deposition velocities of PM1, PM2.5, PM10, averaged over all room surfaces"
     annotation (Dialog(tab="Inert Particle Interaction",enable=use_constant_deposition_rate));
   parameter Real Vrs[AirType.nb_particles](each unit="1/s")=1.0e-10*fill(1, AirType.nb_particles)
     "Particle resuspension rates, in s-1" annotation (Dialog(tab="Inert Particle Interaction"));
   parameter Modelica.Units.SI.Diameter d[4]={1e-8,1e-6,2.5e-6,1e-5} "Diameter of the particles m" annotation (Dialog(tab="Inert Particle Interaction"));

  //************************************* EMPD model *************************************//
  //*************************************************************************************//
  parameter Modelica.Units.SI.Time tp[2]={24*3600,9*24*3600}
    "1 = short period of hulidity in the volume, default =1 day //2 = long period of humidity in the volume, default = 1 year" annotation (Dialog(tab="Humidity Interaction",compact=true));
  parameter Real Rwater=461.9
    "Specific constants of the water = R/Mwater (m3.Pa/mol)" annotation (Dialog(tab="Humidity Interaction",compact=true));
  parameter Real h_conv=10
    "Coefficient of thermal convection (W.m−2.K−1) of the room" annotation (Dialog(tab="Humidity Interaction",compact=true));

  //===========================================================================================

  BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions
    airWallInteractions1(
    AirType=AirType,
    redeclare package Medium = Medium,
    S=S,
    Mat=Mat_int,
    nature=nature,
    u_fric=u_fric_int,
    ka=ka,
    kd=kd,
    Rhop=Rhop,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    Vrs=Vrs,
    d=d,
    tp=tp,
    Rwater=Rwater,
    h_conv=h_conv) if use_C_flow_interaction
    annotation (Placement(transformation(extent={{56,-8},{80,10}})));

  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_a port_IAQ_int(
      redeclare package Medium = Medium) if use_C_flow_interaction
    annotation (Placement(transformation(extent={{96,-10},{116,10}})));
  BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions
    airWallInteractions(
    AirType=AirType,
    redeclare package Medium = Medium,
    S=S,
    Mat=Mat_ext,
    nature=nature,
    u_fric=u_fric_ext,
    ka=ka,
    kd=kd,
    Rhop=Rhop,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    Vrs=Vrs,
    d=d,
    tp=tp,
    Rwater=Rwater,
    h_conv=h_conv) if use_C_flow_interaction and two_sides_C_flow_interaction
    annotation (Placement(transformation(extent={{-40,-8},{-70,12}})));
  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_b port_IAQ_ext(
      redeclare package Medium = Medium)
    if use_C_flow_interaction and two_sides_C_flow_interaction
    annotation (Placement(transformation(extent={{-120,-10},{-100,12}})));
equation

  connect(airWallInteractions1.portC_b1, port_IAQ_int) annotation (Line(
      points={{81.2,1},{92,1},{92,0},{106,0}},
      color={28,108,200},
      thickness=0.5));
  if ParoiActive==2 then
  end if;
  if ParoiActive==3 then
  end if;
  connect(airWallInteractions.portC_b1, port_IAQ_ext) annotation (Line(
      points={{-71.5,2},{-110,1}},
      color={28,108,200},
      thickness=0.5));
  connect(airWallInteractions.heatPort, Ts_ext)
    annotation (Line(points={{-39.7,2},{-30,2},{-30,-30}}, color={191,0,0}));
  connect(airWallInteractions1.heatPort, Ts_int)
    annotation (Line(points={{55.76,1},{40,1},{40,-30}}, color={191,0,0}));
  annotation (
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>WallIAQ is the BuildSysPro thermal wall with interactions between its surfaces and the air. Besides transmitting heat, wall surfaces take up and release pollutants and moisture, which smooths the concentrations and the humidity of the room. The model combines:</p>
<ol>
<li><b>Heat:</b> conduction and storage through the layers of the wall, from <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall\">Wall</a> (BuildSysPro), unchanged. See its documentation.</li>
<li><b>Interactions on the inner face</b> (if <code>use_C_flow_interaction = true</code>), computed by <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a> with the surface temperature <code>Ts_int</code>: </li>
<ul>
<li>gases: adsorption on the surface and desorption back to the air; </li>
<li>particles: deposition on the surface and resuspension; deposition depends on the orientation of the surface (<code>nature</code>); </li>
<li>moisture: absorption and release of water vapour by the material (EMPD model, moisture buffering). </li>
</ul></li>
<li><b>Interactions on the outer face</b> (if, in addition, <code>two_sides_C_flow_interaction = true</code>): the same interactions on the other face, for an internal wall between two rooms.</li>
</ol>
<p><u><b>Bibliography</b></u></p>
<p>See <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall\">Wall</a> and <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>.</p>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li>Thermal parameters and connections: see <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall\">Wall</a>.</li>
<li><code>use_C_flow_interaction</code>: <code>true</code> to compute the interactions with the room air; <code>false</code> for a purely thermal wall.</li>
<li><code>two_sides_C_flow_interaction</code>: <code>true</code> only for an internal wall with room air on both sides; then connect <code>port_IAQ_ext</code> to the other room. Keep <code>false</code> for an external wall.</li>
<li><code>nature</code>: 0 = vertical wall, 1 = floor, -1 = ceiling (no other value).</li>
<li><code>Mat_int</code> (and <code>Mat_ext</code> if two sides): material of the surface in contact with the air.</li>
<li><code>S</code> is used both for heat transfer and for the surface interactions.</li>
<li><code>AirType</code> must be the profile used to build <code>Medium</code>: pass it from the model above.</li>
<li>Connect the IAQ port to <code>portC_X_a</code> of the room <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>, with <code>use_C_flow_interaction = true</code> in the volume.</li>
<li>To add the moisture exchanged with the surfaces to the room, set <code>use_mWat_flow_interaction = true</code> in the volume (see the known limits of <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>).</li>
<li>The interaction coefficients (tabs <i>General IAQ</i>, <i>Gazuous Interaction</i>, <i>Inert Particle Interaction</i>, <i>Humidity Interaction</i>) have default values; replace them with values of the material when they are known.</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>See the known limits of <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall\">Wall</a> and <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>.</p>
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
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the WallIAQ model.</li>
</ul>
</html>"),Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-20,100},{20,-100}},
          lineColor={28,108,200},
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid),
        Line(
          points={{20,0},{92,0}},
          color={0,140,72},
          thickness=0.5),
        Line(
          points={{-94,-30},{-22,-30}},
          color={238,46,47},
          thickness=0.5),
        Line(
          points={{22,-30},{94,-30}},
          color={238,46,47},
          thickness=0.5)}),
                          Diagram(coordinateSystem(preserveAspectRatio=false)));
end WallIAQ;
