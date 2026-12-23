within BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartZones;
model ZoneEntranceIAQ

    // IAQ
  //=======

  replaceable parameter BuildSysPro.Media.GenericAirType AirType "Record with parameters for Medium 
    " annotation (choicesAllMatching=true, Dialog(group="Media"));

   replaceable package Medium = Modelica.Media.Interfaces.PartialMedium;

         parameter Boolean use_C_flow_interaction = false
    "Set to true to enable air/wall interaction for traces"
    annotation(Evaluate=true, Dialog(group="Media"));

 parameter Boolean use_constant_deposition_rate = false
    "Set to true to use constant deposition velocities VdepPM_ref, false to compute them from orientation, u_fric and Rhop"
    annotation(Evaluate=true, Dialog(tab="Inert Particle Interaction"));
 parameter Modelica.Units.SI.Velocity VdepPM_ref[3]={3e-5,5e-5,2e-4}
    "Constant deposition velocities of PM1, PM2.5, PM10, averaged over all room surfaces"
    annotation (Dialog(tab="Inert Particle Interaction",enable=use_constant_deposition_rate));
 parameter Modelica.Units.SI.Velocity u_fric=0.03
    "Friction velocity of the air along the surfaces"
    annotation (Dialog(tab="Inert Particle Interaction",enable=not use_constant_deposition_rate));

      //=======

  // Choice of RT (French building regulation)
  replaceable parameter
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.IndividualHousing.BuildingDataMOZART.BuildingType
    paraMaisonRT "French building regulation to use" annotation (
      choicesAllMatching=true, Dialog(group="Choice of RT"));

  // Thermal flows
parameter Boolean GLOEXT=false
    "Integration of LW radiation (infrared) toward the environment and the sky"                         annotation(Dialog(tab="Thermal flows"));

  // Walls
  parameter Modelica.Units.SI.Temperature Tp=293.15
    "Initial temperature of walls" annotation (Dialog(tab="Walls"));
  parameter BuildSysPro.Utilities.Types.InitCond InitType=BuildSysPro.Utilities.Types.InitCond.SteadyState
    "Type of initialization for walls"
    annotation (Dialog(tab="Walls"));

  // Thermal bridges
  parameter Modelica.Units.SI.ThermalConductance G_ponts=
      BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
      ValeursK=paraMaisonRT.ValeursK,
      LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.LongueursPontsEntree,
      TauPonts=paraMaisonRT.TauPonts) "Thermal bridges"
    annotation (Dialog(tab="Thermal bridges"));

    // Weighting coefficients
protected
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.B_Coefficient TauPlancher(b=
        paraMaisonRT.bPlancher)
    annotation (Placement(transformation(extent={{-58,-100},{-38,-80}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.B_Coefficient TauPlafond(b=
        paraMaisonRT.bSousCombles)
    annotation (Placement(transformation(extent={{-58,80},{-38,100}})));

// Horizontal walls
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    ParoiSousCombles(
    ParoiInterne=true,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntHorHaut,
    hs_int=paraMaisonRT.hsIntHorHaut,
    caracParoi(
      n=paraMaisonRT.ParoiSousCombles.n,
      m=paraMaisonRT.ParoiSousCombles.m,
      e=paraMaisonRT.ParoiSousCombles.e,
      mat=paraMaisonRT.ParoiSousCombles.mat,
      positionIsolant=paraMaisonRT.ParoiSousCombles.positionIsolant),
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondEntree,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium,
    nature=-1) annotation (Placement(transformation(extent={{-7,82},{7,96}})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ PlancherBas(
    ParoiInterne=true,
    Tp=Tp,
    hs_ext=paraMaisonRT.hsIntHorBas,
    hs_int=paraMaisonRT.hsIntHorBas,
    caracParoi(
      n=paraMaisonRT.PlancherBas.n,
      m=paraMaisonRT.PlancherBas.m,
      e=paraMaisonRT.PlancherBas.e,
      mat=paraMaisonRT.PlancherBas.mat,
      positionIsolant=paraMaisonRT.PlancherBas.positionIsolant),
    InitType=InitType,
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondEntree,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium,
    nature=1) annotation (Placement(transformation(
        extent={{-7,-7},{7,7}},
        rotation=90,
        origin={51,-92})));

// Exterior vertical walls
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ Porte(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PorteEntree,
    Tp=Tp,
    InitType=InitType,
    GLOext=GLOEXT,
    hs_int=paraMaisonRT.hsIntVert,
    alpha_ext=paraMaisonRT.alphaExt,
    eps=paraMaisonRT.eps,
    hs_ext=paraMaisonRT.hsExtVert,
    caracParoi(
      n=paraMaisonRT.Porte.n,
      m=paraMaisonRT.Porte.m,
      e=paraMaisonRT.Porte.e,
      mat=paraMaisonRT.Porte.mat,
      positionIsolant=paraMaisonRT.Porte.positionIsolant),
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-7,61},{7,76}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ MurEst(
    RadExterne=false,
    Tp=Tp,
    InitType=InitType,
    GLOext=GLOEXT,
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    alpha_ext=paraMaisonRT.alphaExt,
    eps=paraMaisonRT.eps,
    caracParoi(
      n=paraMaisonRT.Mur.n,
      m=paraMaisonRT.Mur.m,
      e=paraMaisonRT.Mur.e,
      mat=paraMaisonRT.Mur.mat,
      positionIsolant=paraMaisonRT.Mur.positionIsolant),
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurEstEntree,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-7,42},{7,56}})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ MurSud(
    Tp=Tp,
    InitType=InitType,
    GLOext=GLOEXT,
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    alpha_ext=paraMaisonRT.alphaExt,
    eps=paraMaisonRT.eps,
    caracParoi(
      n=paraMaisonRT.Mur.n,
      m=paraMaisonRT.Mur.m,
      e=paraMaisonRT.Mur.e,
      mat=paraMaisonRT.Mur.mat,
      positionIsolant=paraMaisonRT.Mur.positionIsolant),
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurSudEntree,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-7,-18},{7,-4}})));

// Internal vertical walls

// Glazings

// Thermal bridges
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor PontsThermiques(G=G_ponts)
    annotation (Placement(transformation(extent={{-58,-80},{-43,-65}})));

// Components for LW/SW radiations
public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_sky if GLOEXT
     == true annotation (Placement(transformation(extent={{-100,0},{-80,20}}),
        iconTransformation(extent={{40,-100},{60,-80}})));

public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext annotation (
      Placement(transformation(extent={{-100,30},{-80,50}}), iconTransformation(
          extent={{0,-100},{20,-80}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_entrance
    annotation (Placement(transformation(extent={{80,-29},{100,-9}}),
        iconTransformation(extent={{-75,6},{-55,26}})));

  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput FluxIncExtSouth[3]
    annotation (Placement(transformation(extent={{-108,76},{-84,100}}),
        iconTransformation(
        extent={{-12,-12},{12,12}},
        rotation=90,
        origin={-62,-88})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput FluxIncExtEast[3]
    annotation (Placement(transformation(extent={{-108,56},{-84,80}}),
        iconTransformation(
        extent={{-12,-12},{12,12}},
        rotation=90,
        origin={-40,-88})));

  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_b
    C_int_entrance(redeclare package Medium = Medium) if use_C_flow_interaction
    annotation (Placement(transformation(extent={{80,-9},{100,11}}),
        iconTransformation(extent={{-73,-20},{-53,0}})));
equation
  if GLOEXT==true then
    connect(T_sky, MurEst.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,42.7},{-6.3,42.7}},
        color={191,0,0},
        smooth=Smooth.None));
    connect(T_sky, MurSud.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,-17.3},{-6.3,-17.3}},
        color={191,0,0},
        smooth=Smooth.None));
    connect(T_sky, Porte.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,61.75},{-6.3,61.75}},
        color={191,0,0},
        smooth=Smooth.None));
  end if;

  connect(T_ext, MurEst.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,46.9},{-6.3,46.9}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, MurSud.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,-13.1},{-6.3,-13.1}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, Porte.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,66.25},{-6.3,66.25}},
      color={191,0,0},
      smooth=Smooth.None));
    connect(TauPlafond.Tponder, ParoiSousCombles.T_ext) annotation (Line(
      points={{-44,90},{-6.3,90},{-6.3,86.9}},
      color={191,0,0},
      smooth=Smooth.None));
    connect(TauPlancher.Tponder, PlancherBas.T_ext) annotation (Line(
      points={{-44,-90},{34,-90},{34,-98.3},{53.1,-98.3}},
      color={191,0,0},
      smooth=Smooth.None));
    connect(ParoiSousCombles.T_int, T_int_entrance) annotation (Line(
      points={{6.3,86.9},{40,86.9},{40,40},{90,40},{90,-19}},
      color={255,0,0},
      smooth=Smooth.None));
    connect(Porte.T_int, T_int_entrance) annotation (Line(
      points={{6.3,66.25},{40,66.25},{40,40},{90,40},{90,-19}},
      color={255,0,0},
      smooth=Smooth.None));
    connect(MurEst.T_int, T_int_entrance) annotation (Line(
      points={{6.3,46.9},{40,46.9},{40,40},{90,40},{90,-19}},
      color={255,0,0},
      smooth=Smooth.None));
    connect(MurSud.T_int, T_int_entrance) annotation (Line(
      points={{6.3,-13.1},{40,-13.1},{40,40},{90,40},{90,-19}},
      color={255,0,0},
      smooth=Smooth.None));
    connect(PlancherBas.T_int, T_int_entrance) annotation (Line(
      points={{53.1,-85.7},{53.1,-60},{40,-60},{40,40},{90,40},{90,-19}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(T_ext, TauPlancher.port_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,-46},{-64,-46},{-64,-86},{-56,-86}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, TauPlafond.port_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,80},{-64,80},{-64,94},{-56,94}},
      color={191,0,0},
      smooth=Smooth.None));

  connect(T_ext, PontsThermiques.port_a) annotation (Line(
      points={{-90,40},{-52,40},{-52,-46},{-64,-46},{-64,-72.5},{-57.25,-72.5}},
      color={191,0,0},
      smooth=Smooth.None));

  connect(TauPlancher.port_int, T_int_entrance) annotation (Line(
      points={{-56,-94},{-60,-94},{-60,-98},{30,-98},{30,-60},{40,-60},{40,40},
          {90,40},{90,-19}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(TauPlafond.port_int, T_int_entrance) annotation (Line(
      points={{-56,86},{-60,86},{-60,82},{40,82},{40,40},{90,40},{90,-19}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(PontsThermiques.port_b, T_int_entrance) annotation (Line(
      points={{-43.75,-72.5},{-36,-72.5},{-36,-98},{30,-98},{30,-60},{40,-60},{
          40,40},{90,40},{90,-19}},
      color={255,0,0},
      smooth=Smooth.None));

  connect(FluxIncExtSouth, Porte.FluxIncExt) annotation (Line(
      points={{-96,88},{-70,88},{-70,75.25},{-2.1,75.25}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(FluxIncExtSouth, MurSud.FluxIncExt) annotation (Line(
      points={{-96,88},{-70,88},{-70,-4.7},{-2.1,-4.7}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(FluxIncExtEast, MurEst.FluxIncExt) annotation (Line(
      points={{-96,68},{-70,68},{-70,55.3},{-2.1,55.3}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(ParoiSousCombles.port_IAQ_int, C_int_entrance) annotation (Line(
      points={{7.42,89},{106,89},{106,1},{90,1}},
      color={28,108,200},
      thickness=0.5));
  connect(Porte.port_IAQ_int, C_int_entrance) annotation (Line(
      points={{7.42,68.5},{106,68.5},{106,1},{90,1}},
      color={28,108,200},
      thickness=0.5));
  connect(MurEst.port_IAQ_int, C_int_entrance) annotation (Line(
      points={{7.42,49},{106,49},{106,1},{90,1}},
      color={28,108,200},
      thickness=0.5));
  connect(MurSud.port_IAQ_int, C_int_entrance) annotation (Line(
      points={{7.42,-11},{74,-11},{74,1},{90,1}},
      color={28,108,200},
      thickness=0.5));
  connect(PlancherBas.port_IAQ_int, C_int_entrance) annotation (Line(
      points={{51,-84.58},{51,-12},{74,-12},{74,1},{90,1}},
      color={28,108,200},
      thickness=0.5));
annotation (Placement(transformation(extent={{-12,-50},{8,-25}})),
Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,120}}),
graphics={
        Bitmap(extent={{87,93},{-87,-93}},  fileName="modelica://BuildSysPro/Resources/Images/Batiments/Batiments_types/Mozart/Entree.png",
          origin={7,13},
          rotation=180),
        Ellipse(extent={{-14,10},{14,-18}}, lineColor={0,0,0}),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={0,26},
          rotation=360),
        Ellipse(
          extent={{-2,-2},{2,-6}},
          lineColor={0,0,0},
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-52,-48},{-40,-38},{-22,-46}},
          color={0,0,255},
          smooth=Smooth.Bezier,
          origin={-38,-60},
          rotation=180),
        Line(
          points={{-16,6},{0,14},{14,6}},
          color={0,0,255},
          smooth=Smooth.Bezier),
        Polygon(
          points={{14,8},{16,4},{12,6},{14,8}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={-30,-4},
          rotation=90),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={0,-34},
          rotation=180),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={30,-4},
          rotation=270),
        Polygon(
          points={{0,-2},{2,2},{-2,0},{0,-2}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          origin={-15,-14},
          rotation=90)}),
           Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}})),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>ZoneEntranceIAQ is the envelope of the <b>hall</b> of the Mozart multizone house (single-storey house, floor above an unheated space, unheated attic). It is used inside <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneBase\">MozartMultizoneBase</a>.</p>
<p>It contains the walls of the zone that are on the outside of the house:</p>
<ul>
<li>the ceiling under the attic and the floor above an unheated space, weighted by the coefficients <code>bSousCombles</code> and <code>bPlancher</code> of the record;</li>
<li>exterior walls east and south, and the entrance door (modelled as a wall);</li>
<li>the thermal bridges of the zone (<code>G_ponts</code>, computed from the record).</li>
</ul><p>The walls are <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>: their inner face can exchange pollutants with the air of the zone.</p>
<p>The zone does <b>not</b> contain its air volume, its windows, the internal walls and the internal doors: they are in <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneBase\">MozartMultizoneBase</a>.</p>

<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<p>The zone is normally used through <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV\">MozartMultizoneMEV</a>, which sets all the parameters and connections. Change the parameters at the level of the house, not here.</p>
<p><b>Connectors</b></p>
<ul>
<li><code>T_ext</code>: outdoor temperature (heat port).</li>
<li><code>T_int_entrance</code>: indoor air of the zone (heat port), connected to the heat port of the air volume <code>Entrance</code> (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>) and to the heating.</li>
<li>Solar fluxes on the facades: south and east (<code>FluxIncExtSouth</code>, <code>FluxIncExtEast</code>).</li>
<li><code>C_int_entrance</code>: IAQ port of the walls, connected to <code>portC_X_a</code> of the air volume. It exists only if <code>use_C_flow_interaction</code> = true.</li>
<li><code>T_sky</code>: sky temperature, only if <code>GLOEXT</code> = true.</li>
</ul><p><b>Parameters</b> (given by the house)</p>
<ul>
<li><code>paraMaisonRT</code>: building regulation record: composition of the walls, coefficients b, thermal bridges.</li>
<li><code>AirType</code>, <code>Medium</code>: air profile and medium of the house. <code>use_C_flow_interaction</code>: true to compute the exchanges of pollutants between the walls and the air.</li>
<li><code>GLOEXT</code>: long-wave radiation towards the sky. <code>Tp</code>, <code>InitType</code>: initial temperature and initialisation of the walls.</li>
<li><code>use_constant_deposition_rate</code>, <code>VdepPM_ref</code>, <code>u_fric</code>: particle deposition on the walls of the zone (see <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The zone has one indoor temperature: the walls of the zone all exchange with the same air node.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Used in <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneBase\">MozartMultizoneBase</a> and <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV\">MozartMultizoneMEV</a>.</p>

<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>",                                                                    revisions="<html>
<ul>
<li>2026, Hiba AJIB: <code>use_constant_deposition_rate</code>, <code>VdepPM_ref</code> and <code>u_fric</code> passed to all walls.</li>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the ZoneEntranceIAQ model.</li>
</ul>
</html>"));
end ZoneEntranceIAQ;
