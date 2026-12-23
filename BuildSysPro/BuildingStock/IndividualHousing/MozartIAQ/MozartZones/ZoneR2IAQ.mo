within BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartZones;
model ZoneR2IAQ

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
parameter Boolean CLOintPlancher=true
    "True : solar fluxes are absorbed by the floor; False : solar fluxes are absorbed by all the walls and partition walls in proportion of surfaces"
                                                                                                        annotation(Dialog(tab="Thermal flows"));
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
      LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.LongueursPontsC2,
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
    RadInterne=not CLOintPlancher,
    hs_ext=paraMaisonRT.hsIntHorHaut,
    hs_int=paraMaisonRT.hsIntHorHaut,
    caracParoi(
      n=paraMaisonRT.ParoiSousCombles.n,
      m=paraMaisonRT.ParoiSousCombles.m,
      e=paraMaisonRT.ParoiSousCombles.e,
      mat=paraMaisonRT.ParoiSousCombles.mat,
      positionIsolant=paraMaisonRT.ParoiSousCombles.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondC2,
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
    RadInterne=true,
    hs_ext=paraMaisonRT.hsIntHorBas,
    hs_int=paraMaisonRT.hsIntHorBas,
    caracParoi(
      n=paraMaisonRT.PlancherBas.n,
      m=paraMaisonRT.PlancherBas.m,
      e=paraMaisonRT.PlancherBas.e,
      mat=paraMaisonRT.PlancherBas.mat,
      positionIsolant=paraMaisonRT.PlancherBas.positionIsolant),
    InitType=InitType,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondC2,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium,
    nature=1) annotation (Placement(transformation(
        extent={{-5.5,-6},{5.5,6}},
        rotation=90,
        origin={52,-90.5})));

// Exterior vertical walls
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ MurEst(
    RadExterne=false,
    Tp=Tp,
    InitType=InitType,
    GLOext=GLOEXT,
    RadInterne=not CLOintPlancher,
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
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurEstC2,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-7,42},{7,56}})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ MurNord(
    Tp=Tp,
    InitType=InitType,
    GLOext=GLOEXT,
    RadInterne=not CLOintPlancher,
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
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurNordC2,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-7,22},{7,36}})));

// Internal vertical walls

// Glazings

// Thermal bridges
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor PontsThermiques(G=G_ponts)
    annotation (Placement(transformation(extent={{-58,-80},{-43,-65}})));

// Components for LW/SW radiations
public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_sky if GLOEXT
     == true annotation (Placement(transformation(extent={{-100,0},{-80,20}}),
        iconTransformation(extent={{80,-60},{100,-40}})));
  BuildSysPro.BoundaryConditions.Radiation.PintRadDistrib PintdistriRad(
    np=7,
    nf=1,
    Sp={BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondC2,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurNordC2,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_CloisonLegEntreeC2,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurEstC2,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_CloisonLegC1C2,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondC2,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PorteIntEntreeC2},
    Sf={BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageEstC2}) if not
    CLOintPlancher
    annotation (Placement(transformation(extent={{-2,-92},{18,-72}})));

public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext annotation (
      Placement(transformation(extent={{-100,30},{-80,50}}), iconTransformation(
          extent={{80,-20},{100,0}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_room2
    annotation (Placement(transformation(extent={{80,-29},{100,-9}}),
        iconTransformation(extent={{-21,-28},{-1,-8}})));

  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput FluxIncExtNorth[3]
    annotation (Placement(transformation(extent={{-108,76},{-84,100}}),
        iconTransformation(extent={{100,68},{76,92}})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput FluxIncExtEast[3]
    annotation (Placement(transformation(extent={{-108,56},{-84,80}}),
        iconTransformation(extent={{100,48},{76,72}})));
  Modelica.Blocks.Interfaces.RealOutput FLUXcloisonEntree if not CLOintPlancher
    annotation (Placement(transformation(extent={{86,66},{106,86}}),
        iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-10,-70})));
  Modelica.Blocks.Interfaces.RealOutput FLUXcloisonC1 if not CLOintPlancher
    annotation (Placement(transformation(extent={{86,48},{106,68}}),
        iconTransformation(extent={{-60,10},{-80,30}})));
  Modelica.Blocks.Interfaces.RealOutput FLUXporteEntree   if not CLOintPlancher
    annotation (Placement(transformation(extent={{86,84},{106,104}}),
        iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-40,-70})));

  BuildSysPro.BaseClasses.HeatAndMassTransfer.Interfaces.portC_X_b C_int_room2(
      redeclare package Medium = Medium) if use_C_flow_interaction annotation (
      Placement(transformation(extent={{80,-11},{100,9}}), iconTransformation(
          extent={{-21,16},{-1,36}})));
  Modelica.Blocks.Interfaces.RealInput RadiativeHeat
    annotation (Placement(transformation(
        extent={{-12,-12},{12,12}},
        rotation=90,
        origin={4,-116}),  iconTransformation(extent={{-12,-12},{12,12}},
        rotation=90,
        origin={34,-68})));
equation
  if CLOintPlancher==false then
    connect(PintdistriRad.FLUXParois[1], ParoiSousCombles.FluxAbsInt) annotation (
     Line(
      points={{19,-84.4286},{26,-84.4286},{26,92.5},{2.1,92.5}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[2], MurNord.FluxAbsInt) annotation (Line(
      points={{19,-84.2857},{26,-84.2857},{26,32.5},{2.1,32.5}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[3], FLUXcloisonEntree) annotation (Line(
      points={{19,-84.1429},{26,-84.1429},{26,76},{96,76}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[4], MurEst.FluxAbsInt) annotation (Line(
      points={{19,-84},{26,-84},{26,52.5},{2.1,52.5}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[5], FLUXcloisonC1) annotation (Line(
      points={{19,-83.8571},{26,-83.8571},{26,58},{96,58}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[6], PlancherBas.FluxAbsInt) annotation (Line(
      points={{19,-83.7143},{49,-83.7143},{49,-88.85}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[7], FLUXporteEntree) annotation (Line(points={{19,
            -83.5714},{26,-83.5714},{26,94},{96,94}},   color={0,0,127}));
  else
  end if;

  if GLOEXT==true then
    connect(T_sky, MurEst.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,42.7},{-6.3,42.7}},
        color={191,0,0},
        smooth=Smooth.None));
    connect(T_sky, MurNord.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,22.7},{-6.3,22.7}},
        color={191,0,0},
        smooth=Smooth.None));
  end if;

  connect(T_ext, MurEst.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,46.9},{-6.3,46.9}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, MurNord.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,26.9},{-6.3,26.9}},
      color={191,0,0},
      smooth=Smooth.None));
    connect(TauPlafond.Tponder, ParoiSousCombles.T_ext) annotation (Line(
      points={{-44,90},{-6.3,90},{-6.3,86.9}},
      color={191,0,0},
      smooth=Smooth.None));
    connect(TauPlancher.Tponder, PlancherBas.T_ext) annotation (Line(
      points={{-44,-90},{34,-90},{34,-95.45},{53.8,-95.45}},
      color={191,0,0},
      smooth=Smooth.None));
    connect(ParoiSousCombles.T_int, T_int_room2) annotation (Line(
      points={{6.3,86.9},{40,86.9},{40,40},{90,40},{90,-19}},
      color={255,0,0},
      smooth=Smooth.None));
    connect(MurEst.T_int, T_int_room2) annotation (Line(
      points={{6.3,46.9},{40,46.9},{40,40},{90,40},{90,-19}},
      color={255,0,0},
      smooth=Smooth.None));
    connect(MurNord.T_int, T_int_room2) annotation (Line(
      points={{6.3,26.9},{40,26.9},{40,40},{90,40},{90,-19}},
      color={255,0,0},
      smooth=Smooth.None));
    connect(PlancherBas.T_int, T_int_room2) annotation (Line(
      points={{53.8,-85.55},{53.8,-60},{40,-60},{40,40},{90,40},{90,-19}},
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

  connect(TauPlancher.port_int, T_int_room2) annotation (Line(
      points={{-56,-94},{-60,-94},{-60,-98},{30,-98},{30,-60},{40,-60},{
          40,40},{90,40},{90,-19}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(TauPlafond.port_int, T_int_room2) annotation (Line(
      points={{-56,86},{-60,86},{-60,82},{40,82},{40,40},{90,40},{90,-19}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(PontsThermiques.port_b, T_int_room2) annotation (Line(
      points={{-43.75,-72.5},{-36,-72.5},{-36,-98},{30,-98},{30,-60},{40,
          -60},{40,40},{90,40},{90,-19}},
      color={255,0,0},
      smooth=Smooth.None));

  connect(FluxIncExtNorth, MurNord.FluxIncExt) annotation (Line(
      points={{-96,88},{-68,88},{-68,35.3},{-2.1,35.3}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(FluxIncExtEast, MurEst.FluxIncExt) annotation (Line(
      points={{-96,68},{-68,68},{-68,55.3},{-2.1,55.3}},
      color={255,192,1},
      smooth=Smooth.None));

  connect(ParoiSousCombles.port_IAQ_int, C_int_room2) annotation (Line(
      points={{7.42,89},{52,89},{52,-2},{90,-2},{90,-1}},
      color={28,108,200},
      thickness=0.5));
  connect(MurEst.port_IAQ_int, C_int_room2) annotation (Line(
      points={{7.42,49},{52,49},{52,-2},{90,-2},{90,-1}},
      color={28,108,200},
      thickness=0.5));
  connect(MurNord.port_IAQ_int, C_int_room2) annotation (Line(
      points={{7.42,29},{52,29},{52,-2},{90,-2},{90,-1}},
      color={28,108,200},
      thickness=0.5));
  connect(PlancherBas.port_IAQ_int, C_int_room2) annotation (Line(
      points={{52,-84.67},{52,-2},{90,-2},{90,-1}},
      color={28,108,200},
      thickness=0.5));
  connect(RadiativeHeat, PintdistriRad.RayEntrant) annotation (Line(
        points={{4,-116},{4,-96},{-6,-96},{-6,-82},{-1,-82}}, color={0,0,
          127}));
  connect(RadiativeHeat, PlancherBas.FluxAbsInt) annotation (Line(points=
          {{4,-116},{4,-96},{28,-96},{28,-84},{49,-84},{49,-88.85}},
        color={0,0,127}));
annotation (Placement(transformation(extent={{-12,-50},{8,-25}})),
Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,120}}),
graphics={
        Bitmap(extent={{49,66},{-49,-66}}, fileName="modelica://BuildSysPro/Resources/Images/Batiments/Batiments_types/Mozart/Chambre2.png",
          origin={-7,14},
          rotation=180),
        Ellipse(extent={{-34,66},{-6,38}},  lineColor={0,0,0}),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={-20,82},
          rotation=360),
        Ellipse(
          extent={{-22,54},{-18,50}},
          lineColor={0,0,0},
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-52,-48},{-40,-38},{-22,-46}},
          color={0,0,255},
          smooth=Smooth.Bezier,
          origin={-58,-4},
          rotation=180),
        Line(
          points={{-36,62},{-20,70},{-6,62}},
          color={0,0,255},
          smooth=Smooth.Bezier),
        Polygon(
          points={{-6,64},{-4,60},{-8,62},{-6,64}},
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
          origin={-50,52},
          rotation=90),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={-20,22},
          rotation=180),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={10,52},
          rotation=270),
        Polygon(
          points={{0,-2},{2,2},{-2,0},{0,-2}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          origin={-35,42},
          rotation=90)}),
           Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}})),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>ZoneR2IAQ is the envelope of the <b>bedroom 2</b> of the Mozart multizone house (single-storey house, floor above an unheated space, unheated attic). It is used inside <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneBase\">MozartMultizoneBase</a>.</p>
<p>It contains the walls of the zone that are on the outside of the house:</p>
<ul>
<li>the ceiling under the attic and the floor above an unheated space, weighted by the coefficients <code>bSousCombles</code> and <code>bPlancher</code> of the record;</li>
<li>exterior walls north and east;</li>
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
<li><code>T_int_room2</code>: indoor air of the zone (heat port), connected to the heat port of the air volume <code>Room2</code> (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>) and to the heating.</li>
<li>Solar fluxes on the facades: north and east (<code>FluxIncExtNorth</code>, <code>FluxIncExtEast</code>).</li>
<li><code>RadiativeHeat</code>: solar flux transmitted by the windows of the zone [W]. With <code>CLOintPlancher</code> = true it is absorbed by the floor.</li>
<li><code>C_int_room2</code>: IAQ port of the walls, connected to <code>portC_X_a</code> of the air volume. It exists only if <code>use_C_flow_interaction</code> = true.</li>
<li><code>T_sky</code>: sky temperature, only if <code>GLOEXT</code> = true.</li>
<li><code>FLUX...</code> outputs (only if <code>CLOintPlancher</code> = false): part of the solar flux sent to the internal walls of the base model.</li>
</ul><p><b>Parameters</b> (given by the house)</p>
<ul>
<li><code>paraMaisonRT</code>: building regulation record: composition of the walls, coefficients b, thermal bridges.</li>
<li><code>AirType</code>, <code>Medium</code>: air profile and medium of the house. <code>use_C_flow_interaction</code>: true to compute the exchanges of pollutants between the walls and the air.</li>
<li><code>GLOEXT</code>: long-wave radiation towards the sky. <code>CLOintPlancher</code>: true = the solar flux of the windows is absorbed by the floor; false = by all the walls. <code>Tp</code>, <code>InitType</code>: initial temperature and initialisation of the walls.</li>
<li><code>use_constant_deposition_rate</code>, <code>VdepPM_ref</code>, <code>u_fric</code>: particle deposition on the walls of the zone (see <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.AirWallInteractions\">AirWallInteractions</a>).</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The zone has one indoor temperature: the walls of the zone all exchange with the same air node.</li>
<li>Keep <code>CLOintPlancher</code> = true (default), the option false is not available yet in the zone models.</li>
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
<li>2024, Hasan Sayegh: Initial implementation of the ZoneR2IAQ model.</li>
</ul>
</html>"));
end ZoneR2IAQ;
