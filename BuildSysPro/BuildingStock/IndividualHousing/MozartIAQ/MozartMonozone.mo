within BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ;
model MozartMonozone
  import BuildSysPro;

  // Choice of RT (French building regulation)
  replaceable parameter
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.IndividualHousing.BuildingDataMOZART.BuildingType
    paraMaisonRT "French building regulation to use" annotation (
      choicesAllMatching=true, Dialog(group="Choice of RT"));

  replaceable parameter BuildSysPro.Media.GenericAirType AirType "Record with parameters for Medium 
    " annotation (choicesAllMatching=true, Dialog(group="Media"));

    package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames=AirType.pollutants_list);

  parameter Boolean use_C_flow_interaction = false
    "Set to true with polluted air to enable air/wall interaction for traces, set to false with Pure Air"
  annotation(Evaluate=true, Dialog(group="Media"));

protected
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.IndividualHousing.BuildingDataMOZART.MozartRenoExisting
    paraMaisonRenoRTExistant "French building regulation to use";

   // Choice of renovated elements
public
  parameter Boolean renoPlafond=false
    "Ceiling renovation according to RT Existing"
     annotation(Dialog(group="Building renovation according to RT Existing"),
     choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Boolean renoPlancher=false
    "Floor renovation according to RT Existing"
    annotation(Dialog(group="Building renovation according to RT Existing"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Boolean renoFenetre=false
    "Windows renovation according to RT Existing"
    annotation(Dialog(group="Building renovation according to RT Existing"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Boolean renoMurExt=false
    "Exterior walls renovation according to RT Existing"
    annotation(Dialog(group="Building renovation according to RT Existing"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));

    parameter Boolean internal_vapor_source=false
    "Internal production of vapor" annotation(Dialog(group="Boundary conditions"));
    parameter Boolean internal_traces_source=false
    "Internal production of traces  (4 pollutants, 3 particles)"
                                                                annotation(Dialog(group="Boundary conditions"));
      parameter Boolean use_external_pollution=false
    "External concentration of pollutants (4 pollutants, 3 particles)"
                                                                      annotation(Dialog(group="Boundary conditions"));

  parameter Real Q_extract(unit="m3/h", min=0) = 20
    "Flow extracted by the mechanical ventilation (whole house) [m3/h]"
    annotation (Dialog(group="Ventilation"));

  // particle parameters
  parameter Boolean use_constant_deposition_rate = false
    "Set to true to use constant deposition velocities VdepPM_ref, false to compute them from nature, u_fric and Rhop"
    annotation(Evaluate=true, Dialog(tab="Inert Particle Interaction", group="Particle deposition"));
  parameter Modelica.Units.SI.Velocity VdepPM_ref[3]={3e-5,5e-5,2e-4}
    "Constant deposition velocities of PM1, PM2.5, PM10 (average over all room surfaces)"
    annotation (Dialog(tab="Inert Particle Interaction", group="Particle deposition",
      enable=use_constant_deposition_rate));
  parameter Modelica.Units.SI.Velocity u_fric=0.03
    "Friction velocity of the air along the surfaces (computed deposition)"
    annotation (Dialog(tab="Inert Particle Interaction", group="Particle deposition",
      enable=not use_constant_deposition_rate));

  // Orientation of the house
  parameter Real beta=0
    "Correction of azimuth for vertical walls such as azimuth=beta+azimuth, {beta=0 : N=180,S=0,E=-90,O=90}";

  // Thermal flows
  parameter Boolean GLOEXT=false
    "Integration of LW radiation (infrared) toward the environment and the sky"
    annotation(Dialog(tab="Thermal flows"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Boolean CLOintPlancher=true
    "Floor : solar fluxes are absorbed only by the floor; All walls : solar fluxes are absorbed by all the walls and partition walls in proportion of surfaces"
    annotation(Dialog(tab="Thermal flows"),
    choices(choice=true "Floor", choice=false "All walls", radioButtons=true));

  // Walls
  parameter Modelica.Units.SI.Temperature Tp=293.15
    "Initial temperature of walls" annotation (Dialog(tab="Walls"));
  parameter BuildSysPro.Utilities.Types.InitCond InitType=BuildSysPro.Utilities.Types.InitCond.SteadyState
    "Type of initialization for walls"
    annotation (Dialog(tab="Walls"));

  // Windows
  parameter Boolean useVolet=false "Use of window shutters"
    annotation(Dialog(tab="Windows"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Boolean useOuverture=false "Control of windows opening"
    annotation(Dialog(tab="Windows"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Boolean useReduction=false
    "Implementation of solar reduction factors (masking, frame)"
    annotation (Dialog(tab="Windows"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Integer TypeFenetrePF=1 "Choice of type of window"
    annotation (Dialog(tab="Windows",enable=useReduction,group="Parameters"),
    choices( choice= 1 "I do not know - no frame",
             choice= 2 "Wood window sashes",
             choice= 3 "Metal window sashes",
             choice= 4 "French window sashes with wood bedrock",
             choice= 5 "French window sashes without wood bedrock",
             choice= 6 "French window sashes without metal bedrock",
             choice= 7 "Wood sliding window",
             choice= 8 "Metal sliding window",
             choice= 9 "Sliding French window with wood bedrock",
             choice= 10 "Sliding French window without wood bedrock",
             choice= 11 "Sliding French window without metal bedrock"));
  parameter Real voilage=0.95
    "Presence of net curtains : = 0.95 if yes and = 1 if not"
    annotation (Dialog(tab="Windows",enable=useReduction,group="Parameters"));
  parameter Real position=0.90
    "Glazing position: = 0.9 if inner and = 1 if outer"
    annotation (Dialog(tab="Windows",enable=useReduction,group="Parameters"));
  parameter Real rideaux=0.85
    "Presence of curtains: = 0.85 if yes and = 1 if not"
    annotation (Dialog(tab="Windows",enable=useReduction,group="Parameters"));
  parameter Real ombrages=0.85
    "Obstacles shading (vegetation, neighborhood): = 0.85 if yes et = 1 if not"
    annotation (Dialog(tab="Windows",enable=useReduction,group="Parameters"));
  parameter Real r1=paraMaisonRT.transmissionMenuiserieFenetres
    "Reduction factor for direct radiation if useReduction = false"
    annotation (Dialog(tab="Windows",group="Reduction factor if useReduction = false",
    enable=not useReduction));
  parameter Real r2=paraMaisonRT.transmissionMenuiserieFenetres
    "Reduction factor for diffuse radiation if useReduction = false"
    annotation (Dialog(tab="Windows",group="Reduction factor if useReduction = false",
    enable=not useReduction));

  // French windows
  parameter Boolean useVoletPF=false "Use of window shutters"
    annotation(Dialog(tab="French windows"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Boolean useOuverturePF=false "Control of windows opening"
    annotation(Dialog(tab="French windows"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Boolean useReduction1=false
    "Implementation of solar reduction factors (masking, frame)"
    annotation (Dialog(tab="French windows"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Integer TypeFenetrePF1=1 "Choice of type of French window"
    annotation (Dialog(tab="French windows",enable=useReduction1,group="Parameters"),
    choices( choice= 1 "I do not know - no frame",
             choice= 2 "Wood window sashes",
             choice= 3 "Metal window sashes",
             choice= 4 "French window sashes with wood bedrock",
             choice= 5 "French window sashes without wood bedrock",
             choice= 6 "French window sashes without metal bedrock",
             choice= 7 "Wood sliding window",
             choice= 8 "Metal sliding window",
             choice= 9 "Sliding French window with wood bedrock",
             choice= 10 "Sliding French window without wood bedrock",
             choice= 11 "Sliding French window without metal bedrock"));
  parameter Real voilage1=0.95
    "Presence of net curtains : = 0.95 if yes and = 1 if not"
    annotation (Dialog(tab="French windows",enable=useReduction1,group="Parameters"));
  parameter Real position1=0.90
    "Glazing position: = 0.9 if inner and = 1 if outer"
    annotation (Dialog(tab="French windows",enable=useReduction1,group="Parameters"));
  parameter Real rideaux1=0.85
    "Presence of curtains: = 0.85 if yes and = 1 if not"
    annotation (Dialog(tab="French windows",enable=useReduction1,group="Parameters"));
  parameter Real ombrages1=0.85
    "Obstacles shading (vegetation, neighborhood): = 0.85 if yes et = 1 if not"
    annotation (Dialog(tab="French windows",enable=useReduction1,group="Parameters"));
  parameter Real r11=paraMaisonRT.transmissionMenuiseriePortesFenetres
    "Reduction factor for direct radiation if useReduction = false"
    annotation (Dialog(tab="French windows",group="Reduction factor if useReduction = false",
    enable=not useReduction1));
  parameter Real r21=paraMaisonRT.transmissionMenuiseriePortesFenetres
    "Reduction factor for diffuse radiation if useReduction = false"
    annotation (Dialog(tab="French windows",group="Reduction factor if useReduction = false",
    enable=not useReduction1));

  // Ponts thermiques
  parameter Modelica.Units.SI.ThermalConductance G_ponts=
      BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
      ValeursK=paraMaisonRT.ValeursK,
      LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.LongueursPonts,
      TauPonts=paraMaisonRT.TauPonts) "Thermal bridges"
    annotation (Dialog(tab="Thermal bridges"));

    // Weighting coefficients
protected
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.B_Coefficient TauPlancher(
      b=paraMaisonRT.bPlancher)
    annotation (Placement(transformation(extent={{-58,-100},{-38,-80}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.B_Coefficient TauLNC(b=
        paraMaisonRT.bLNC)
    annotation (Placement(transformation(extent={{-58,-60},{-38,-40}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.B_Coefficient TauPlafond(
      b=paraMaisonRT.bSousCombles)
    annotation (Placement(transformation(extent={{-50,80},{-30,100}})));

// Horizontal walls
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    ParoiSousCombles(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_ParoiSousCombles,
    ParoiInterne=true,
    Tp=Tp,
    InitType=InitType,
    RadInterne=not CLOintPlancher,
    hs_ext=paraMaisonRT.hsIntHorHaut,
    hs_int=paraMaisonRT.hsIntHorHaut,
    AirType=AirType,
    caracParoi(
      n=if not (renoPlafond) then paraMaisonRT.ParoiSousCombles.n else
          paraMaisonRenoRTExistant.ParoiSousCombles.n,
      m=if not (renoPlafond) then paraMaisonRT.ParoiSousCombles.m else
          paraMaisonRenoRTExistant.ParoiSousCombles.m,
      e=if not (renoPlafond) then paraMaisonRT.ParoiSousCombles.e else
          paraMaisonRenoRTExistant.ParoiSousCombles.e,
      mat=if not (renoPlafond) then paraMaisonRT.ParoiSousCombles.mat else
          paraMaisonRenoRTExistant.ParoiSousCombles.mat,
      positionIsolant=if not (renoPlafond) then paraMaisonRT.ParoiSousCombles.positionIsolant
           else paraMaisonRenoRTExistant.ParoiSousCombles.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium,
    nature=-1) annotation (Placement(transformation(extent={{-7,82},{7,96}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ PlancherBas(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherBas,
    ParoiInterne=true,
    Tp=Tp,
    RadInterne=true,
    hs_ext=paraMaisonRT.hsIntHorBas,
    hs_int=paraMaisonRT.hsIntHorBas,
    AirType=AirType,
    caracParoi(
      n=if not (renoPlancher) then paraMaisonRT.PlancherBas.n else
          paraMaisonRenoRTExistant.PlancherBas.n,
      m=if not (renoPlancher) then paraMaisonRT.PlancherBas.m else
          paraMaisonRenoRTExistant.PlancherBas.m,
      e=if not (renoPlancher) then paraMaisonRT.PlancherBas.e else
          paraMaisonRenoRTExistant.PlancherBas.e,
      mat=if not (renoPlancher) then paraMaisonRT.PlancherBas.mat else
          paraMaisonRenoRTExistant.PlancherBas.mat,
      positionIsolant=if not (renoPlancher) then paraMaisonRT.PlancherBas.positionIsolant
           else paraMaisonRenoRTExistant.PlancherBas.positionIsolant),
    InitType=InitType,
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
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ Porte(
    use_C_flow_interaction=use_C_flow_interaction,
    two_sides_C_flow_interaction=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PorteEntree,
    Tp=Tp,
    InitType=InitType,
    GLOext=GLOEXT,
    hs_int=paraMaisonRT.hsIntVert,
    alpha_ext=paraMaisonRT.alphaExt,
    eps=paraMaisonRT.eps,
    hs_ext=paraMaisonRT.hsExtVert,
    AirType=AirType,
    caracParoi(
      n=paraMaisonRT.Porte.n,
      m=paraMaisonRT.Porte.m,
      e=paraMaisonRT.Porte.e,
      mat=paraMaisonRT.Porte.mat,
      positionIsolant=paraMaisonRT.Porte.positionIsolant),
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium,
    LClo=1E-4) annotation (Placement(transformation(extent={{-7,61},{7,76}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ MurEst(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurEst,
    Tp=Tp,
    InitType=InitType,
    GLOext=GLOEXT,
    RadInterne=not CLOintPlancher,
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    alpha_ext=paraMaisonRT.alphaExt,
    eps=paraMaisonRT.eps,
    AirType=AirType,
    caracParoi(
      n=if not (renoMurExt) then paraMaisonRT.Mur.n else
          paraMaisonRenoRTExistant.Mur.n,
      m=if not (renoMurExt) then paraMaisonRT.Mur.m else
          paraMaisonRenoRTExistant.Mur.m,
      e=if not (renoMurExt) then paraMaisonRT.Mur.e else
          paraMaisonRenoRTExistant.Mur.e,
      mat=if not (renoMurExt) then paraMaisonRT.Mur.mat else
          paraMaisonRenoRTExistant.Mur.mat,
      positionIsolant=if not (renoMurExt) then paraMaisonRT.Mur.positionIsolant
           else paraMaisonRenoRTExistant.Mur.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-7,42},{7,56}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ MurNord(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurNord,
    Tp=Tp,
    InitType=InitType,
    GLOext=GLOEXT,
    RadInterne=not CLOintPlancher,
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    alpha_ext=paraMaisonRT.alphaExt,
    eps=paraMaisonRT.eps,
    AirType=AirType,
    caracParoi(
      n=if not (renoMurExt) then paraMaisonRT.Mur.n else
          paraMaisonRenoRTExistant.Mur.n,
      m=if not (renoMurExt) then paraMaisonRT.Mur.m else
          paraMaisonRenoRTExistant.Mur.m,
      e=if not (renoMurExt) then paraMaisonRT.Mur.e else
          paraMaisonRenoRTExistant.Mur.e,
      mat=if not (renoMurExt) then paraMaisonRT.Mur.mat else
          paraMaisonRenoRTExistant.Mur.mat,
      positionIsolant=if not (renoMurExt) then paraMaisonRT.Mur.positionIsolant
           else paraMaisonRenoRTExistant.Mur.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-7,22},{7,36}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ MurOuest(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurOuest,
    Tp=Tp,
    InitType=InitType,
    GLOext=GLOEXT,
    RadInterne=not CLOintPlancher,
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    alpha_ext=paraMaisonRT.alphaExt,
    eps=paraMaisonRT.eps,
    AirType=AirType,
    caracParoi(
      n=if not (renoMurExt) then paraMaisonRT.Mur.n else
          paraMaisonRenoRTExistant.Mur.n,
      m=if not (renoMurExt) then paraMaisonRT.Mur.m else
          paraMaisonRenoRTExistant.Mur.m,
      e=if not (renoMurExt) then paraMaisonRT.Mur.e else
          paraMaisonRenoRTExistant.Mur.e,
      mat=if not (renoMurExt) then paraMaisonRT.Mur.mat else
          paraMaisonRenoRTExistant.Mur.mat,
      positionIsolant=if not (renoMurExt) then paraMaisonRT.Mur.positionIsolant
           else paraMaisonRenoRTExistant.Mur.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-7,2},{7,16}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ MurSud(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurSud,
    Tp=Tp,
    InitType=InitType,
    GLOext=GLOEXT,
    RadInterne=not CLOintPlancher,
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    alpha_ext=paraMaisonRT.alphaExt,
    eps=paraMaisonRT.eps,
    AirType=AirType,
    caracParoi(
      n=if not (renoMurExt) then paraMaisonRT.Mur.n else
          paraMaisonRenoRTExistant.Mur.n,
      m=if not (renoMurExt) then paraMaisonRT.Mur.m else
          paraMaisonRenoRTExistant.Mur.m,
      e=if not (renoMurExt) then paraMaisonRT.Mur.e else
          paraMaisonRenoRTExistant.Mur.e,
      mat=if not (renoMurExt) then paraMaisonRT.Mur.mat else
          paraMaisonRenoRTExistant.Mur.mat,
      positionIsolant=if not (renoMurExt) then paraMaisonRT.Mur.positionIsolant
           else paraMaisonRenoRTExistant.Mur.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-7,-18},{7,-4}})));

// Internal vertical walls
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ MurLNC(
    ParoiInterne=true,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurLNC3,
    Tp=Tp,
    InitType=InitType,
    RadInterne=not CLOintPlancher,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    AirType=AirType,
    caracParoi(
      n=if not (renoMurExt) then paraMaisonRT.Mur.n else
          paraMaisonRenoRTExistant.Mur.n,
      m=if not (renoMurExt) then paraMaisonRT.Mur.m else
          paraMaisonRenoRTExistant.Mur.m,
      e=if not (renoMurExt) then paraMaisonRT.Mur.e else
          paraMaisonRenoRTExistant.Mur.e,
      mat=if not (renoMurExt) then paraMaisonRT.Mur.mat else
          paraMaisonRenoRTExistant.Mur.mat,
      positionIsolant=if not (renoMurExt) then paraMaisonRT.Mur.positionIsolant
           else paraMaisonRenoRTExistant.Mur.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-6,-56},{7,-44}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ Cloisons(
    ParoiInterne=true,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_Cloison,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    AirType=AirType,
    caracParoi(
      n=paraMaisonRT.Cloisons.n,
      m=paraMaisonRT.Cloisons.m,
      e=paraMaisonRT.Cloisons.e,
      mat=paraMaisonRT.Cloisons.mat,
      positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={51,20})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ Refends(
    ParoiInterne=true,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_Refends,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    AirType=AirType,
    caracParoi(
      n=paraMaisonRT.Refends.n,
      m=paraMaisonRT.Refends.m,
      e=paraMaisonRT.Refends.e,
      mat=paraMaisonRT.Refends.mat,
      positionIsolant=paraMaisonRT.Refends.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={51,0})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ PortesInt(
    use_C_flow_interaction=use_C_flow_interaction,
    ParoiInterne=true,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PorteSeparation,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    AirType=AirType,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    redeclare package Medium = Medium,
    LClo=1E-4) "Internal doors" annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={51,-18})));

// Glazings
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageEst(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageEst,
    RadInterne=not CLOintPlancher,
    GLOext=GLOEXT,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageEst,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageEst
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageEst,
    useVolet=useVoletPF,
    k=if not (renoFenetre) then 1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert
         - 1/paraMaisonRT.hsIntVert) else 1/(1/paraMaisonRenoRTExistant.UvitrageAF
         - 1/paraMaisonRenoRTExistant.hsExtVert - 1/paraMaisonRenoRTExistant.hsIntVert),
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    eps=paraMaisonRT.eps_vitrage,
    useReduction=useReduction1,
    TypeFenetrePF=TypeFenetrePF1,
    voilage=voilage1,
    position=position1,
    rideaux=rideaux1,
    ombrages=ombrages1,
    r1=r11,
    r2=r21,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-37,42},{-23,56}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageNord(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageNord,
    GLOext=GLOEXT,
    RadInterne=not CLOintPlancher,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageNord,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageNord
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageNord,
    useVolet=useVolet,
    k=if not (renoFenetre) then 1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert
         - 1/paraMaisonRT.hsIntVert) else 1/(1/paraMaisonRenoRTExistant.UvitrageAF
         - 1/paraMaisonRenoRTExistant.hsExtVert - 1/paraMaisonRenoRTExistant.hsIntVert),
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    eps=paraMaisonRT.eps_vitrage,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    r1=r1,
    r2=r2,
    DifDirOut=false,
    useReduction=useReduction,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-37,22},{-23,36}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageOuest(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageOuest,
    GLOext=GLOEXT,
    RadInterne=not CLOintPlancher,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageOuest,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageOuest
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageOuest,
    useVolet=useVoletPF,
    k=if not (renoFenetre) then 1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert
         - 1/paraMaisonRT.hsIntVert) else 1/(1/paraMaisonRenoRTExistant.UvitrageAF
         - 1/paraMaisonRenoRTExistant.hsExtVert - 1/paraMaisonRenoRTExistant.hsIntVert),
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    eps=paraMaisonRT.eps_vitrage,
    useReduction=useReduction1,
    TypeFenetrePF=TypeFenetrePF1,
    voilage=voilage1,
    position=position1,
    rideaux=rideaux1,
    ombrages=ombrages1,
    r1=r11,
    r2=r21,
    DifDirOut=false,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-36,2},{-22,16}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageSudSF(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudSF,
    GLOext=GLOEXT,
    RadInterne=not CLOintPlancher,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageSudSF,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudSF
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageSudSF,
    useVolet=useVolet,
    k=if not (renoFenetre) then 1/(1/paraMaisonRT.UvitrageSF - 1/paraMaisonRT.hsExtVert
         - 1/paraMaisonRT.hsIntVert) else 1/(1/paraMaisonRenoRTExistant.UvitrageSF
         - 1/paraMaisonRenoRTExistant.hsExtVert - 1/paraMaisonRenoRTExistant.hsIntVert),
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    eps=paraMaisonRT.eps_vitrage,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    r1=r1,
    r2=r2,
    DifDirOut=false,
    useReduction=useReduction,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-36,-18},{-22,-4}})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageSudAF(
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudAF,
    GLOext=GLOEXT,
    RadInterne=not CLOintPlancher,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageSudAF,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudAF
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageSudAF,
    useVolet=useVoletPF,
    k=if not (renoFenetre) then 1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert
         - 1/paraMaisonRT.hsIntVert) else 1/(1/paraMaisonRenoRTExistant.UvitrageAF
         - 1/paraMaisonRenoRTExistant.hsExtVert - 1/paraMaisonRenoRTExistant.hsIntVert),
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    eps=paraMaisonRT.eps_vitrage,
    useReduction=useReduction1,
    TypeFenetrePF=TypeFenetrePF1,
    voilage=voilage1,
    position=position1,
    rideaux=rideaux1,
    ombrages=ombrages1,
    r1=r11,
    r2=r21,
    DifDirOut=false,
    redeclare package Medium = Medium)
    annotation (Placement(transformation(extent={{-36,-38},{-22,-24}})));

// Thermal bridges
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor
    PontsThermiques(G=G_ponts)
    annotation (Placement(transformation(extent={{-58,-80},{-43,-65}})));

// Components for LW/SW radiations
public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_sky                     if GLOEXT==true
    annotation (Placement(transformation(extent={{-100,0},{-80,20}}),
        iconTransformation(extent={{20,100},{40,120}})));
  BuildSysPro.BoundaryConditions.Radiation.PintRadDistrib PintdistriRad(
    nf=5,
    Sf={BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageNord,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudSF,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudAF,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageEst,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageOuest},
    np=7,
    Sp={BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_ParoiSousCombles,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurNord,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurSud,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurEst,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurOuest,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherBas,
        BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_MurLNC3})      if not CLOintPlancher
    annotation (Placement(transformation(extent={{-2,-92},{18,-72}})));

// Base components
Modelica.Blocks.Interfaces.RealInput G[10]
    "DIFH, DIRN, DIRH, GLOH, t0, CosDir[1:3], Solar azimuth angle , Solar elevation angle"
      annotation (Placement(transformation(extent={{-140,70},{-100,110}}),
        iconTransformation(extent={{-140,70},{-100,110}})));
protected
  BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXzone fLUXzone(beta=beta)
    annotation (Placement(transformation(extent={{-86,56},{-66,76}})));
  Modelica.Blocks.Math.MultiSum multiSum(nu=5)
    annotation (Placement(transformation(extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-14,-66})));

public
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX noeudAir(
    redeclare package Medium = Medium,
    m_flow_nominal=0.001,
    V=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.VolumeMozart,
    use_C_flow=internal_traces_source,
    use_mX_flow=internal_vapor_source,
    use_C_flow_interaction=use_C_flow_interaction,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    p_start=101300,
    T_start=293.15,
    nPorts=18) annotation (Placement(transformation(extent={{70,16},{88,34}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext annotation (
      Placement(transformation(extent={{-100,30},{-80,50}}), iconTransformation(
          extent={{-120,0},{-100,20}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int annotation (
      Placement(transformation(extent={{80,-29},{100,-9}}), iconTransformation(
          extent={{37,-40},{57,-20}})));

  Modelica.Blocks.Interfaces.RealInput V[2] if useOuverture or useOuverturePF
    "Wind speed (m/s) and  direction (from 0° - North, 90° - East, 180° - South, 270 ° - West)"
    annotation (Placement(transformation(extent={{-140,-40},{-100,0}}),
        iconTransformation(extent={{-140,20},{-100,60}})));
  Modelica.Blocks.Interfaces.RealInput fermetureVolets[4] if useVoletPF or useVolet
    "Closing of north, south, east, west shutters (0 = open , 1 = closed)"
    annotation (Placement(transformation(extent={{-120,-100},{-80,-60}}),
        iconTransformation(extent={{8,-14},{-14,8}})));
  BuildSysPro.BoundaryConditions.Weather.ZoneWind vENTzone(beta=beta)
                                                               if useOuverture or useOuverturePF
    annotation (Placement(transformation(extent={{-92,-26},{-72,-6}})));
  BuildSysPro.IBPSA.Airflow.Multizone.Orifice ori_outlet(
    redeclare package Medium = Medium,
    A=0.01,
    m=0.5) annotation (Placement(transformation(extent={{-97,16},{-117,36}})));
  BuildSysPro.IBPSA.Fluid.Sources.Boundary_pT bou(
    redeclare package Medium = Medium,
    use_C_in=use_external_pollution,
    p=103100,
    use_T_in=true,
    use_Xi_in=true,
    nPorts=14)
    annotation (Placement(transformation(extent={{-166,50},{-146,70}})));
Modelica.Blocks.Interfaces.RealInput T_external "External temperature [K]"
    annotation (Placement(transformation(extent={{-198,56},{-182,72}}),
        iconTransformation(extent={{140,-58},{100,-18}})));
Modelica.Blocks.Interfaces.RealInput x_ext
    "External mass fraction of vapor [kg/kg]" annotation (Placement(
        transformation(extent={{-198,48},{-182,64}}), iconTransformation(extent
          ={{140,-98},{100,-58}})));
  Modelica.Blocks.Sources.Constant const7(k=0)
    annotation (Placement(transformation(extent={{-46,-4},{-40,2}})));
  Modelica.Blocks.Sources.Constant const8(k=0)
    annotation (Placement(transformation(extent={{-56,-10},{-52,-6}})));
 Modelica.Blocks.Interfaces.RealInput Opening_door
    "0-closed 1-open" annotation (Placement(transformation(
        extent={{12,-12},{-12,12}},
        rotation=-90,
        origin={-70,-112}), iconTransformation(extent={{10,-10},{-10,10}},
        rotation=-90,
        origin={-78,-110})));
 Modelica.Blocks.Interfaces.RealInput Opening_internal_doors
    "0-closed 1-open" annotation (Placement(transformation(
        extent={{12,-12},{-12,12}},
        rotation=-90,
        origin={-60,-112}), iconTransformation(extent={{10,-10},{-10,10}},
        rotation=-90,
        origin={-58,-110})));
 Modelica.Blocks.Interfaces.RealInput Opening_window_north
    "0-closed 1-open" annotation (Placement(transformation(
        extent={{12,-12},{-12,12}},
        rotation=-90,
        origin={0,-112}), iconTransformation(extent={{10,-10},{-10,10}},
        rotation=-90,
        origin={22,-110})));
 Modelica.Blocks.Interfaces.RealInput Opening_window_south
    "0-closed 1-open" annotation (Placement(transformation(
        extent={{12,-12},{-12,12}},
        rotation=-90,
        origin={16,-112}), iconTransformation(extent={{10,-10},{-10,10}},
        rotation=-90,
        origin={42,-110})));
 Modelica.Blocks.Interfaces.RealInput Opening_window_east
    "0-closed 1-open" annotation (Placement(transformation(
        extent={{12,-12},{-12,12}},
        rotation=-90,
        origin={32,-112}), iconTransformation(extent={{10,-10},{-10,10}},
        rotation=-90,
        origin={62,-110})));
 Modelica.Blocks.Interfaces.RealInput Opening_window_west
    "0-closed 1-open" annotation (Placement(transformation(
        extent={{12,-12},{-12,12}},
        rotation=-90,
        origin={46,-112}), iconTransformation(extent={{10,-10},{-10,10}},
        rotation=-90,
     origin={82,-110})));

 // Extract outlet of the whole house: self-regulating, constant flow Q_extract, no boost
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationOutlet
    extractOutlet(
    redeclare package Medium = Medium,
    outletType=1,
    Qnom=Q_extract,
    Qforce=0,
    boost=0,
    A=0.031416)
    annotation (Placement(transformation(extent={{85,-56},{65,-36}})));
 Modelica.Blocks.Interfaces.RealInput vapor_source_internal[Medium.nXi]
    if internal_vapor_source
    "Trace substance mass flow rate added to the zone [Kg/s]" annotation (
      Placement(transformation(extent={{140,42},{100,82}}), iconTransformation(
          extent={{140,40},{100,80}})));
 Modelica.Blocks.Interfaces.RealInput traces_source_internal[Medium.nC]
    if internal_traces_source "Vapor mass flow rate added to the zone [Kg/s]"
    annotation (Placement(transformation(extent={{140,14},{100,54}}),
        iconTransformation(extent={{140,80},{100,120}})));
Modelica.Blocks.Interfaces.RealInput C_ext[Medium.nC] if use_external_pollution
    "External mass fraction of traces [kg/kg] (4 gases, 3 particles)"
    annotation (Placement(transformation(extent={{-198,38},{-182,54}}),
        iconTransformation(extent={{-140,-60},{-100,-20}})));

equation
  if CLOintPlancher==false then
    connect(multiSum.y, PintdistriRad.RayEntrant) annotation (Line(
      points={{-14,-73.02},{-14,-82},{-1,-82}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXFenetres[1], VitrageNord.FluxAbsInt)
                                                   annotation (Line(
      points={{19,-80.4},{19,35.02},{-27.9,35.02}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXFenetres[2], VitrageSudSF.FluxAbsInt)
                                                   annotation (Line(
      points={{19,-80.2},{19,-4.98},{-26.9,-4.98}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXFenetres[3], VitrageSudAF.FluxAbsInt)
                                                     annotation (Line(
      points={{19,-80},{19,-24.98},{-26.9,-24.98}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXFenetres[4], VitrageEst.FluxAbsInt)
                                                    annotation (Line(
      points={{19,-79.8},{19,55.02},{-27.9,55.02}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXFenetres[5], VitrageOuest.FluxAbsInt)
                                                        annotation (Line(
      points={{19,-79.6},{19,15.02},{-26.9,15.02}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[1], ParoiSousCombles.FluxAbsInt)
                                                   annotation (Line(
      points={{19,-84.4286},{19,92.5},{2.1,92.5}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[2], MurNord.FluxAbsInt)
                                                   annotation (Line(
      points={{19,-84.2857},{19,32.5},{2.1,32.5}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[3], MurSud.FluxAbsInt)
                                                     annotation (Line(
      points={{19,-84.1429},{19,-7.5},{2.1,-7.5}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[4], MurEst.FluxAbsInt)
                                                    annotation (Line(
      points={{19,-84},{19,52.5},{2.1,52.5}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[5], MurOuest.FluxAbsInt)
                                                        annotation (Line(
      points={{19,-83.8571},{19,12},{2.1,12},{2.1,12.5}},
      color={0,0,127},
      smooth=Smooth.None));
    connect(PintdistriRad.FLUXParois[6], PlancherBas.FluxAbsInt) annotation (Line(
      points={{19,-83.7143},{19,-89.9},{47.5,-89.9}},
      color={0,0,127},
      smooth=Smooth.None));
      connect(PintdistriRad.FLUXParois[7], MurLNC.FluxAbsInt)          annotation (Line(
      points={{19,-83.5714},{19,-47},{2.45,-47}},
      color={0,0,127},
      smooth=Smooth.None));

else
    connect(multiSum.y, PlancherBas.FluxAbsInt) annotation (Line(
      points={{-14,-73.02},{48,-73.02},{48,-89.9},{47.5,-89.9}},
      color={0,0,127},
      smooth=Smooth.None));
  end if;

  if GLOEXT==true then
    connect(T_sky, VitrageEst.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,42.7},{-36.3,42.7}},
        color={191,0,0},
        smooth=Smooth.None));
    connect(T_sky, VitrageNord.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,22.7},{-36.3,22.7}},
        color={191,0,0},
        smooth=Smooth.None));
    connect(T_sky, VitrageOuest.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,2.7},{-35.3,2.7}},
        color={191,0,0},
        smooth=Smooth.None));
    connect(T_sky, VitrageSudSF.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,-17.3},{-35.3,-17.3}},
        color={191,0,0},
        smooth=Smooth.None));
    connect(T_sky, VitrageSudAF.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,-37.3},{-35.3,-37.3}},
        color={191,0,0},
        smooth=Smooth.None));
    connect(T_sky, MurEst.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,42.7},{-6.3,42.7}},
        color={191,0,0},
        smooth=Smooth.None));
    connect(T_sky, MurNord.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,22.7},{-6.3,22.7}},
        color={191,0,0},
        smooth=Smooth.None));
    connect(T_sky, MurOuest.T_sky) annotation (Line(
        points={{-90,10},{-64,10},{-64,2.7},{-6.3,2.7}},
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

 connect(fLUXzone.G, G) annotation (Line(
      points={{-86.3,66.5},{-86.3,90},{-120,90}},
      color={0,0,127},
      smooth=Smooth.None));

if useVolet then
  connect(fermetureVolets[1], VitrageNord.ClosingVolet) annotation (
      Line(
      points={{-100,-87.5},{-76,-87.5},{-76,33.9},{-36.3,33.9}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dash));
  connect(fermetureVolets[2], VitrageSudSF.ClosingVolet) annotation (
      Line(
      points={{-100,-82.5},{-76,-82.5},{-76,-6.1},{-35.3,-6.1}},
      color={0,0,127},
      smooth=Smooth.None));
end if;

if useVoletPF then
  connect(fermetureVolets[3], VitrageEst.ClosingVolet) annotation (Line(
      points={{-100,-77.5},{-76,-77.5},{-76,53.9},{-36.3,53.9}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dash));
  connect(fermetureVolets[4], VitrageOuest.ClosingVolet) annotation (
      Line(
      points={{-100,-72.5},{-76,-72.5},{-76,13.9},{-35.3,13.9}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dash));
  connect(fermetureVolets[2], VitrageSudAF.ClosingVolet) annotation (
      Line(
      points={{-100,-82.5},{-76,-82.5},{-76,-26.1},{-35.3,-26.1}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dash));
end if;

  connect(fLUXzone.FluxIncExtNorth, MurNord.FluxIncExt) annotation (Line(
      points={{-65,70.2},{-44,70.2},{-44,32},{-10,32},{-10,35.3},{-2.1,35.3}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtSouth, MurSud.FluxIncExt) annotation (Line(
      points={{-65,66.4},{-44,66.4},{-44,-8},{-10,-8},{-10,-4.7},{-2.1,-4.7}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtEast, MurEst.FluxIncExt) annotation (Line(
      points={{-65,62.4},{-44,62.4},{-44,52},{-10,52},{-10,55.3},{-2.1,55.3}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtWest, MurOuest.FluxIncExt) annotation (Line(
      points={{-65,58.4},{-44,58.4},{-44,12},{-10,12},{-10,15.3},{-2.1,15.3}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtSouth, Porte.FluxIncExt) annotation (Line(
      points={{-65,66.4},{-44,66.4},{-44,75.25},{-2.1,75.25}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(T_ext, MurEst.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,46.9},{-6.3,46.9}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, MurNord.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,26.9},{-6.3,26.9}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, MurOuest.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,6.9},{-6.3,6.9}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, MurSud.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,-13.1},{-6.3,-13.1}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, Porte.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,68.5},{-6.16,68.5}},
      color={191,0,0},
      smooth=Smooth.None));
    connect(TauPlafond.Tponder, ParoiSousCombles.T_ext) annotation (Line(
      points={{-36,90},{-6.3,90},{-6.3,86.9}},
      color={191,0,0},
      smooth=Smooth.None));
    connect(TauLNC.Tponder, MurLNC.T_ext) annotation (Line(
      points={{-44,-50},{-5.35,-50},{-5.35,-51.8}},
      color={191,0,0},
      smooth=Smooth.None));
    connect(TauPlancher.Tponder, PlancherBas.T_ext) annotation (Line(
      points={{-44,-90},{-44,-98.3},{53.1,-98.3}},
      color={191,0,0},
      smooth=Smooth.None));
    connect(Cloisons.T_int, Cloisons.T_ext) annotation (Line(
      points={{52.8,25.4},{52,25.4},{52,26},{64,26},{64,10},{52.8,10},{52.8,14.6}},
      color={255,0,0},
      smooth=Smooth.None));
    connect(Refends.T_int, Refends.T_ext) annotation (Line(
      points={{52.8,5.4},{52.8,10},{64,10},{64,-10},{52.8,-10},{52.8,-5.4}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtNorth, VitrageNord.FluxIncExt) annotation (Line(
      points={{-65,70.2},{-44,70.2},{-44,32.5},{-32.1,32.5}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtSouth, VitrageSudSF.FluxIncExt) annotation (Line(
      points={{-65,66.4},{-44,66.4},{-44,-7.5},{-31.1,-7.5}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtEast, VitrageEst.FluxIncExt) annotation (Line(
      points={{-65,62.4},{-44,62.4},{-44,52.5},{-32.1,52.5}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtWest, VitrageOuest.FluxIncExt) annotation (Line(
      points={{-65,58.4},{-44,58.4},{-44,12.5},{-31.1,12.5}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(fLUXzone.FluxIncExtSouth, VitrageSudAF.FluxIncExt) annotation (Line(
      points={{-65,66.4},{-44,66.4},{-44,-27.5},{-31.1,-27.5}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(T_ext, VitrageEst.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,48.86},{-36.3,48.86}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, VitrageNord.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,28.86},{-36.3,28.86}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, VitrageOuest.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,8.86},{-35.3,8.86}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, VitrageSudSF.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,-11.14},{-35.3,-11.14}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, VitrageSudAF.T_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,-31.14},{-35.3,-31.14}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, TauPlancher.port_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,-46},{-64,-46},{-64,-86},{-56,-86}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, TauLNC.port_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,-46},{-56,-46}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, TauPlafond.port_ext) annotation (Line(
      points={{-90,40},{-52,40},{-52,94},{-48,94}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(VitrageEst.CLOTr, multiSum.u[1]) annotation (Line(
      points={{-23.7,52.5},{-15.68,52.5},{-15.68,-60}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(VitrageNord.CLOTr, multiSum.u[2]) annotation (Line(
      points={{-23.7,32.5},{-14.84,32.5},{-14.84,-60}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(VitrageOuest.CLOTr, multiSum.u[3]) annotation (Line(
      points={{-22.7,12.5},{-14,12.5},{-14,-60}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(VitrageSudSF.CLOTr, multiSum.u[4]) annotation (Line(
      points={{-22.7,-7.5},{-13.16,-7.5},{-13.16,-60}},
      color={255,192,1},
      smooth=Smooth.None));
  connect(VitrageSudAF.CLOTr, multiSum.u[5]) annotation (Line(
      points={{-22.7,-27.5},{-12.32,-27.5},{-12.32,-60}},
      color={255,192,1},
      smooth=Smooth.None));

  connect(T_ext, PontsThermiques.port_a) annotation (Line(
      points={{-90,40},{-52,40},{-52,-46},{-64,-46},{-64,-72.5},{-57.25,-72.5}},
      color={191,0,0},
      smooth=Smooth.None));

  connect(V, vENTzone.V) annotation (Line(
      points={{-120,-20},{-108,-20},{-108,-16.1},{-92.9,-16.1}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(vENTzone.VENTNord, VitrageNord.V) annotation (Line(
      points={{-71,-11.8},{-66,-11.8},{-66,31.52},{-36.3,31.52}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(vENTzone.VENTSud, VitrageSudAF.V) annotation (Line(
      points={{-71,-15.6},{-66,-15.6},{-66,-28.48},{-35.3,-28.48}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(vENTzone.VENTEst, VitrageEst.V) annotation (Line(
      points={{-71,-19.6},{-66,-19.6},{-66,51.52},{-36.3,51.52}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(vENTzone.VENTOuest, VitrageOuest.V) annotation (Line(
      points={{-71,-23.6},{-66,-23.6},{-66,11.52},{-35.3,11.52}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(noeudAir.ports[1], ori_outlet.port_a)
    annotation (Line(points={{77.29,16},{76,16},{76,4},{-76,4},{-76,26},{-97,26}},
                                                     color={0,127,255}));
  connect(bou.ports[1], ori_outlet.port_b) annotation (Line(points={{-146,
          58.1667},{-124,58.1667},{-124,26},{-117,26}},
                                color={0,127,255}));
  connect(ParoiSousCombles.T_int, noeudAir.heatPort) annotation (Line(points={{6.3,
          86.9},{6.3,86},{6,86},{6,84},{64,84},{64,24.1818},{70,24.1818}},
                                                                      color={191,
          0,0}));
  connect(Porte.T_int, noeudAir.heatPort) annotation (Line(points={{6.3,68.65},
          {6,68.65},{6,84},{64,84},{64,24.1818},{70,24.1818}},
        color={191,0,0}));
  connect(MurEst.T_int, noeudAir.heatPort) annotation (Line(points={{6.3,46.9},
          {64,46.9},{64,24.1818},{70,24.1818}},                color={191,0,0}));
  connect(MurNord.T_int, noeudAir.heatPort) annotation (Line(points={{6.3,26.9},
          {36,26.9},{36,26},{64,26},{64,24.1818},{70,24.1818}}, color={191,0,0}));
  connect(MurOuest.T_int, noeudAir.heatPort) annotation (Line(points={{6.3,6.9},
          {36,6.9},{36,26},{64,26},{64,24.1818},{70,24.1818}},
        color={191,0,0}));
  connect(MurSud.T_int, noeudAir.heatPort) annotation (Line(points={{6.3,-13.1},
          {36,-13.1},{36,26},{64,26},{64,24.1818},{70,24.1818}},
        color={191,0,0}));
  connect(VitrageSudAF.T_int, noeudAir.heatPort) annotation (Line(points={{-22.7,
          -31},{-12,-31},{-12,-32},{36,-32},{36,26},{64,26},{64,24.1818},{70,
          24.1818}},
        color={191,0,0}));
  connect(Cloisons.T_int, noeudAir.heatPort) annotation (Line(points={{52.8,
          25.4},{52,25.4},{52,26},{64,26},{64,24.1818},{70,24.1818}},
                                                        color={191,0,0}));
  connect(Refends.T_int, noeudAir.heatPort) annotation (Line(points={{52.8,5.4},
          {52.8,10},{64,10},{64,24.1818},{70,24.1818}}, color={191,0,0}));
  connect(PortesInt.T_ext, noeudAir.heatPort) annotation (Line(points={{51,
          -23.28},{51,-28},{64,-28},{64,24.1818},{70,24.1818}},           color=
         {191,0,0}));
  connect(TauLNC.port_int, TauPlancher.port_int) annotation (Line(points={{-56,-54},
          {-64,-54},{-64,-94},{-56,-94}}, color={191,0,0}));
  connect(TauPlancher.port_int, noeudAir.heatPort) annotation (Line(points={{-56,-94},
          {-64,-94},{-64,-98},{56,-98},{56,-28},{64,-28},{64,24.1818},{70,
          24.1818}},                                  color={191,0,0}));
  connect(PontsThermiques.port_b, noeudAir.heatPort) annotation (Line(points={{-43.75,
          -72.5},{-43.75,-86},{-44,-86},{-44,-98},{56,-98},{56,-28},{64,-28},{
          64,24.1818},{70,24.1818}},              color={191,0,0}));
  connect(MurLNC.T_int, noeudAir.heatPort) annotation (Line(points={{6.35,-51.8},
          {56,-51.8},{56,-28},{64,-28},{64,24.1818},{70,24.1818}},
        color={191,0,0}));
  connect(PlancherBas.T_int, noeudAir.heatPort) annotation (Line(points={{53.1,
          -85.7},{53.1,-66},{56,-66},{56,-28},{64,-28},{64,24.1818},{70,24.1818}},
                     color={191,0,0}));
  connect(TauPlafond.port_int, noeudAir.heatPort) annotation (Line(points={{-48,86},
          {-52,86},{-52,84},{64,84},{64,24.1818},{70,24.1818}},       color={191,
          0,0}));
  connect(noeudAir.heatPort, T_int) annotation (Line(points={{70,24.1818},{64,
          24.1818},{64,-6},{90,-6},{90,-19}},                    color={191,0,0}));
  connect(bou.T_in, T_external)
    annotation (Line(points={{-168,64},{-190,64}}, color={0,0,127}));
  connect(bou.Xi_in[1], x_ext)
    annotation (Line(points={{-168,56},{-190,56}}, color={0,0,127}));
  connect(ParoiSousCombles.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{7.42,89},{22,89},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(MurEst.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{7.42,49},{22,49},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(MurNord.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{7.42,29},{22,29},{22,28},{46,28},{46,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(MurOuest.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{7.42,9},{22,9},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(MurSud.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{7.42,-11},{7.42,-12},{22,-12},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));

  connect(MurLNC.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{7.39,-50},{22,-50},{22,28},{69.82,28},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(Cloisons.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{51,26.36},{51,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(Cloisons.port_IAQ_ext, noeudAir.portC_X_a) annotation (Line(
      points={{50.94,13.4},{22,13.4},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(Refends.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{51,6.36},{22,6.36},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(Refends.port_IAQ_ext, noeudAir.portC_X_a) annotation (Line(
      points={{50.94,-6.6},{22,-6.6},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(PlancherBas.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{51,-84.58},{51,-66},{52,-66},{52,-32},{22,-32},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));

  connect(Porte.port_int_lower, noeudAir.ports[2]) annotation (Line(points={{6.44,
          61.75},{8,61.75},{8,62},{10,62},{10,4},{77.47,4},{77.47,16}},
                                                                   color={0,127,
          255}));
  connect(Porte.port_int_upper, noeudAir.ports[3]) annotation (Line(points={{6.44,
          64.9},{10,64.9},{10,4},{77.65,4},{77.65,16}},
        color={0,127,255}));
  connect(Porte.port_ext_lower, bou.ports[13]) annotation (Line(points={{-6.3,
          61.6},{-12,61.6},{-12,26},{-124,26},{-124,62.1667},{-146,62.1667}},
          color={0,127,255}));
  connect(Porte.port_ext_upper, bou.ports[14]) annotation (Line(points={{-6.16,
          64.45},{-12,64.45},{-12,26},{-124,26},{-124,62.5},{-146,62.5}},
          color={0,127,255}));
  connect(Porte.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{6.16,72.4},{14,72.4},{14,72},{22,72},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(PortesInt.port_int_upper, noeudAir.ports[4]) annotation (Line(points={{53.88,
          -12.48},{53.88,4},{82,4},{82,16},{78.19,16}},              color={0,
          127,255}));
  connect(PortesInt.port_int_lower, noeudAir.ports[5]) annotation (Line(points={{56.4,
          -12.48},{82,-12.48},{82,16},{78.37,16}},
                color={0,127,255}));
  connect(PortesInt.port_ext_upper, noeudAir.ports[6]) annotation (Line(points={{54.24,
          -23.28},{54.24,-30},{82,-30},{82,16},{78.55,16}},
                                               color={0,127,255}));
  connect(PortesInt.port_ext_lower, noeudAir.ports[7]) annotation (Line(points={{56.52,
          -23.4},{56.52,-30},{82,-30},{82,16},{78.73,16}},
                                              color={0,127,255}));
  connect(PortesInt.port_IAQ_int, noeudAir.portC_X_a) annotation (Line(
      points={{47.88,-12.72},{22,-12.72},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(PortesInt.port_IAQ_ext, noeudAir.portC_X_a) annotation (Line(
      points={{48.06,-23.4},{48.06,-32},{22,-32},{22,27.7},{69.82,27.7}},
      color={28,108,200},
      thickness=0.5));
  connect(VitrageEst.port_int_upper, noeudAir.ports[8]) annotation (Line(
        points={{-23.7,46.9},{-23.7,54},{-24,54},{-24,4},{82,4},{82,16},{78.91,16}},
                                                   color={0,127,255}));
  connect(VitrageEst.port_int_lower, noeudAir.ports[9]) annotation (Line(
        points={{-23.7,44.24},{-18,44.24},{-18,4},{82,4},{82,16},{79.09,16}},
        color={0,127,255}));
  connect(VitrageEst.port_ext_lower, bou.ports[2]) annotation (Line(points={{-36.16,
          44.38},{-52,44.38},{-52,44},{-66,44},{-66,26},{-124,26},{-124,58.5},{-146,
          58.5}},
                color={0,127,255}));
  connect(VitrageEst.port_ext_upper, bou.ports[3]) annotation (Line(points={{-36.16,
          46.76},{-66,46.76},{-66,26},{-124,26},{-124,58.8333},{-146,58.8333}},
        color={0,127,255}));
  connect(VitrageNord.port_int_upper, noeudAir.ports[10]) annotation (Line(
        points={{-23.7,26.9},{-23.7,44},{-24,44},{-24,4},{82,4},{82,16},{79.27,16}},
                                                   color={0,127,255}));
  connect(VitrageNord.port_int_lower, noeudAir.ports[11]) annotation (Line(
        points={{-23.7,24.24},{-18,24.24},{-18,4},{80,4},{80,16},{79.45,16}},
        color={0,127,255}));
  connect(VitrageNord.port_ext_upper, bou.ports[4]) annotation (Line(points={{-36.16,
          26.76},{-124,26.76},{-124,59.1667},{-146,59.1667}},
                                       color={0,127,255}));
  connect(VitrageNord.port_ext_lower, bou.ports[5]) annotation (Line(points={{-36.16,
          24.38},{-76,24.38},{-76,26},{-124,26},{-124,59.5},{-146,59.5}},
                                                      color={0,127,255}));
  connect(VitrageOuest.port_int_upper, noeudAir.ports[12]) annotation (Line(
        points={{-22.7,6.9},{-18,6.9},{-18,4},{82,4},{82,16},{79.63,16}},
        color={0,127,255}));
  connect(VitrageOuest.port_int_lower, noeudAir.ports[13]) annotation (Line(
        points={{-22.7,4.24},{-18,4.24},{-18,4},{82,4},{82,16},{79.81,16}},
        color={0,127,255}));
  connect(VitrageOuest.port_ext_upper, bou.ports[6]) annotation (Line(points={{-35.16,
          6.76},{-56,6.76},{-56,6},{-76,6},{-76,26},{-124,26},{-124,59.8333},{
          -146,59.8333}},                                            color={0,
          127,255}));
  connect(VitrageOuest.port_ext_lower, bou.ports[7]) annotation (Line(points={{-35.16,
          4.38},{-56,4.38},{-56,4},{-76,4},{-76,26},{-124,26},{-124,60.1667},{
          -146,60.1667}},
                     color={0,127,255}));
  connect(VitrageSudAF.port_int_upper, noeudAir.ports[14]) annotation (Line(
        points={{-22.7,-33.1},{-18,-33.1},{-18,4},{82,4},{82,16},{79.99,16}},
        color={0,127,255}));
  connect(VitrageSudAF.port_int_lower, noeudAir.ports[15]) annotation (Line(
        points={{-22.7,-35.76},{-18,-35.76},{-18,4},{82,4},{82,16},{80.17,16}},
        color={0,127,255}));
  connect(VitrageSudAF.port_ext_upper, bou.ports[8]) annotation (Line(points={{-35.16,
          -33.24},{-76,-33.24},{-76,26},{-124,26},{-124,60.5},{-146,60.5}},
                                       color={0,127,255}));
  connect(VitrageSudAF.port_ext_lower, bou.ports[9]) annotation (Line(points={{-35.16,
          -35.62},{-76,-35.62},{-76,26},{-124,26},{-124,60.8333},{-146,60.8333}},
                                                          color={0,127,255}));
  connect(VitrageSudSF.port_int_upper, noeudAir.ports[16]) annotation (Line(
        points={{-22.7,-13.1},{-18,-13.1},{-18,4},{82,4},{82,16},{80.35,16}},
        color={0,127,255}));
  connect(VitrageSudSF.port_int_lower, noeudAir.ports[17]) annotation (Line(
        points={{-22.7,-15.76},{-20,-15.76},{-20,-16},{-18,-16},{-18,4},{82,4},{
          82,16},{80.53,16}},
        color={0,127,255}));
  connect(VitrageSudSF.port_ext_upper, bou.ports[10]) annotation (Line(points={{-35.16,
          -13.24},{-76,-13.24},{-76,26},{-124,26},{-124,61.1667},{-146,61.1667}},
                                                                         color=
          {0,127,255}));
  connect(VitrageSudSF.port_ext_lower, bou.ports[11]) annotation (Line(points={{-35.16,
          -15.62},{-70,-15.62},{-70,-16},{-76,-16},{-76,26},{-124,26},{-124,61.5},
          {-146,61.5}},   color={0,127,255}));
  connect(const7.y, VitrageSudSF.OpeningWindow) annotation (Line(points={{-39.7,-1},{
          -39.7,-2.6},{-35.3,-2.6}}, color={0,0,127}));
  connect(const8.y, VitrageSudSF.V) annotation (Line(points={{-51.8,-8},{-50,-8},
          {-50,-8.48},{-35.3,-8.48}},              color={0,0,127}));
  connect(VitrageEst.T_int, noeudAir.heatPort) annotation (Line(points={{-23.7,
          49},{-12,49},{-12,-32},{36,-32},{36,26},{64,26},{64,24.1818},{70,
          24.1818}}, color={191,0,0}));
  connect(VitrageNord.T_int, noeudAir.heatPort) annotation (Line(points={{-23.7,
          29},{-12,29},{-12,-32},{36,-32},{36,26},{64,26},{64,24.1818},{70,
          24.1818}}, color={191,0,0}));
  connect(VitrageOuest.T_int, noeudAir.heatPort) annotation (Line(points={{-22.7,9},
          {-12,9},{-12,-32},{36,-32},{36,26},{64,26},{64,24.1818},{70,24.1818}},
                                                                          color=
         {191,0,0}));
  connect(VitrageSudSF.T_int, noeudAir.heatPort) annotation (Line(points={{-22.7,
          -11},{-22.7,-12},{-12,-12},{-12,-32},{36,-32},{36,26},{64,26},{64,
          24.1818},{70,24.1818}},
                     color={191,0,0}));
  connect(Opening_door, Porte.Opening) annotation (Line(points={{-70,-112},{-70,
          -30},{-60,-30},{-60,12},{-42,12},{-42,74.5},{-6.3,74.5}}, color={0,0,127}));
  connect(Opening_internal_doors, PortesInt.Opening) annotation (Line(points={{-60,
          -112},{-60,-62},{-28,-62},{-28,-52},{-26,-52},{-26,-42},{-8,-42},{-8,
          -30},{46.2,-30},{46.2,-23.4}},
                                    color={0,0,127}));
  connect(Opening_window_east, VitrageEst.OpeningWindow) annotation (Line(points={{32,
          -112},{32,-26},{-20,-26},{-20,40},{-38,40},{-38,54},{-36.3,54},{-36.3,
          57.4}}, color={0,0,127}));
  connect(Opening_window_north, VitrageNord.OpeningWindow) annotation (Line(points={{0,
          -112},{0,-96},{-24,-96},{-24,-40},{-18,-40},{-18,-20},{-20,-20},{-20,20},
          {-38,20},{-38,34},{-36.3,34},{-36.3,37.4}}, color={0,0,127}));
  connect(Opening_window_west, VitrageOuest.OpeningWindow) annotation (Line(points={{46,
          -112},{46,-28},{-20,-28},{-20,18},{-32,18},{-32,20},{-40,20},{-40,17.4},
          {-35.3,17.4}}, color={0,0,127}));
  connect(Opening_window_south, VitrageSudAF.OpeningWindow) annotation (Line(points={{
          16,-112},{16,-96},{-6,-96},{-6,-84},{-22,-84},{-22,-40},{-20,-40},{-20,
          -22.6},{-35.3,-22.6}}, color={0,0,127}));
  connect(extractOutlet.port_b, bou.ports[12]) annotation (Line(points={{65,-46},
          {62,-46},{62,-128},{-146,-128},{-146,46},{-142,46},{-142,61.8333},{-146,
          61.8333}}, color={0,127,255}));
  connect(extractOutlet.port_a, noeudAir.ports[18]) annotation (Line(points={{
          85,-46},{82,-46},{82,16},{80.71,16}}, color={0,127,255}));
  connect(vapor_source_internal, noeudAir.X_flow) annotation (Line(points={{120,
          62},{62,62},{62,29.9091},{68.2,29.9091}}, color={0,0,127}));
  connect(traces_source_internal, noeudAir.C_flow) annotation (Line(points={{120,34},
          {92,34},{92,38},{68.2,38},{68.2,32.3636}},         color={0,0,127}));
  connect(C_ext, bou.C_in) annotation (Line(points={{-190,46},{-176,46},{-176,
          52},{-168,52}}, color={0,0,127}));
  connect(PortesInt.T_int, noeudAir.heatPort) annotation (Line(points={{50.88,
          -12.6},{42,-12.6},{42,10},{64,10},{64,24.1818},{70,24.1818}}, color
        ={191,0,0}));
annotation (Placement(transformation(extent={{-12,-50},{8,-25}})),
Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,120}}),
graphics={
        Polygon(
          points={{-100,20},{100,20},{0,98},{-100,20}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={226,98,12},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-100,20},{100,-100}},
          lineColor={0,0,255},
          fillColor={197,133,81},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-76,4},{-14,-32}},
          lineColor={170,213,255},
          fillColor={170,213,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-97,-65},{94,-89}},
          lineColor={0,0,0},
          textString="Mozart Monozone"),
        Ellipse(
          extent={{-99,119},{-39,63}},
          lineColor={255,255,0},
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid),
        Ellipse(extent={{70,16},{98,-12}},  lineColor={0,0,0}),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={84,32},
          rotation=360),
        Ellipse(
          extent={{82,4},{86,0}},
          lineColor={0,0,0},
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-52,-48},{-40,-38},{-22,-46}},
          color={0,0,255},
          smooth=Smooth.Bezier,
          origin={46,-54},
          rotation=180),
        Line(
          points={{68,12},{84,20},{98,12}},
          color={0,0,255},
          smooth=Smooth.Bezier),
        Polygon(
          points={{98,14},{100,10},{96,12},{98,14}},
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
          origin={54,2},
          rotation=90),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={84,-28},
          rotation=180),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={114,2},
          rotation=270),
        Polygon(
          points={{0,-2},{2,2},{-2,0},{0,-2}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          origin={69,-8},
          rotation=90),
        Rectangle(
          extent={{-76,4},{-14,0}},
          lineThickness=0.5,
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-76,-2},{-14,-6}},
          lineThickness=0.5,
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-76,-8},{-14,-12}},
          lineThickness=0.5,
          fillColor={95,95,95},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{-76,4},{-76,-32},{-32,-54},{-32,-20},{-76,4}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          lineThickness=0.5)}),
           Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}})),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>MozartMonozone is the Mozart house of BuildSysPro (single-storey detached house, floor above an unheated space, unheated attic) modelled as <b>one zone</b>: the whole house is one perfectly mixed air volume.</p>
<p>It is the IAQ version of the BuildSysPro model MozartMonozone. The thermal part (walls, windows, thermal bridges, building regulation records) is the same: see the BuildSysPro documentation. This version adds:</p>
<ul>
<li><b>The air of the house:</b> one air volume <code>noeudAir</code> (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>). It computes the temperature, the humidity and the pollutant concentrations of the indoor air.</li>
<li><b>The air flows:</b> outdoor air enters through an opening of 100 cm&sup2; (<code>ori_outlet</code>) and through the windows. The air is extracted by a self-regulating outlet (<code>ori_outlet2</code>, <a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.VentilationOutlet\">VentilationOutlet</a>) at the constant flow <code>Q_extract</code>.</li>
<li><b>The outdoor air:</b> the boundary <code>bou</code> gives the outdoor temperature, humidity and, as an option, pollutant concentrations.</li>
<li><b>Walls, doors and windows of the IAQ package</b> (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>, <a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ\">WindowIAQ</a>): they can exchange pollutants with the indoor air, and the windows let air in when they are open.</li>
<li><b>Optional internal sources</b> of water vapour and pollutants.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<p>The parameters are organised in tabs in the Dymola dialog. Only the parameters that need a choice are described below; the others are explained by their description in the dialog. Inputs that appear when an option is set to true must be connected.</p>

<p><b>1. Inputs that are always present</b></p>
<ul>
<li><code>G</code> (solar data) and <code>T_ext</code> (outdoor temperature, heat port): from <code>MeteofileIAQ</code> (<code>G</code>, <code>T_dry</code>).</li>
<li><code>T_external</code> (K) and <code>x_ext</code> (kg/kg): temperature and water vapour mass fraction of the outdoor air that enters the house, from <code>MeteofileIAQ</code> (<code>T</code>, <code>X[1]</code>).</li>
<li>Opening, 0 = closed, 1 = open: windows <code>Opening_window_north</code>, <code>_south</code>, <code>_east</code>, <code>_west</code> (the south window without shutter is always closed), <code>Opening_door</code> (entrance door) and <code>Opening_internal_doors</code>.</li>
<li><code>T_int</code>: heat port of the indoor air. The house has no heating: connect here the heating or a fixed temperature. If it is not connected, the temperature changes freely.</li>
</ul>

<p><b>2. Tab <i>General</i></b></p>
<ul>
<li><code>paraMaisonRT</code>: building regulation record (e.g. <code>Mozart2020</code>): walls, windows, thermal bridges.</li>
<li><code>renoPlafond</code>, <code>renoPlancher</code>, <code>renoFenetre</code>, <code>renoMurExt</code>: true for an element renovated according to the RT Existing; it then takes the values of the record <code>MozartRenoExisting</code>.</li>
<li><code>AirType</code>: air profile, i.e. the pollutants followed (<code>Pure_Air</code>: humidity only). <code>use_C_flow_interaction</code> = true computes the exchanges of pollutants with the walls: only with a profile that has pollutants, keep false with <code>Pure_Air</code>.</li>
<li>Sources (group <i>Boundary conditions</i>), each one adds an input to connect:
<ul>
<li><code>internal_vapor_source</code>: input <code>vapor_source_internal</code>, water vapour production [kg/s];</li>
<li><code>internal_traces_source</code>: input <code>traces_source_internal</code>, production of each pollutant of <code>AirType</code> [kg/s];</li>
<li><code>use_external_pollution</code>: input <code>C_ext</code>, outdoor concentration of each pollutant [kg/kg], from <a href=\"modelica://BuildSysPro.BaseClasses.HeatAndMassTransfer.Components.ReadExternalConcentration\">ReadExternalConcentration</a>.</li>
</ul></li>
<li><code>Q_extract</code>: air flow extracted by the ventilation [m&sup3;/h] (default 20). The outdoor air enters through an opening of 100 cm&sup2; and through the windows.</li>
</ul>

<p><b>3. Tabs <i>Windows</i> and <i>French windows</i></b>: as in BuildSysPro, the house has two kinds of windows: windows (north, and south without shutter) and French windows, i.e. glazed doors down to the floor (east, west, and south with shutter). The parameters ending with PF or 1 are those of the French windows.</p>
<ul>
<li>Shutters: <code>useVolet</code>, <code>useVoletPF</code>. The input <code>fermetureVolets[4]</code> appears: shutters north, south, east, west; 0 = open, 1 = closed.</li>
<li>Wind: set <code>useOuverture</code> or <code>useOuverturePF</code> = true and connect the input <code>V</code> that appears to <code>MeteofileIAQ.V</code>. The windows of this model always use the wind speed (heat exchange of an open window).</li>
<li>Solar reduction factors: <code>useReduction</code>, <code>useReduction1</code> = true computes them from the frame, curtains and shading; otherwise <code>r1</code>, <code>r2</code> (<code>r11</code>, <code>r21</code>) are used.</li>
</ul>

<p><b>4. Other tabs</b>: <i>Thermal flows</i>, <i>Walls</i>, <i>Thermal bridges</i>: usually left at their default values. With <code>GLOEXT</code> = true, connect <code>T_sky</code>. Detail of the thermal bridge vectors <code>TauPonts</code> and <code>ValeursK</code> of <code>paraMaisonRT</code>: [1] exterior wall / exterior wall, [2] exterior wall / supporting wall, [3] exterior wall / floor, [4] floor / crawl space, [5] supporting wall / floor, [6] exterior wall / attic wall, [7] attic wall / attic, [8] door, [9] windows.</p>

<p><b>5. Main results</b></p>
<ul>
<li><code>noeudAir.T</code>: indoor temperature; <code>noeudAir.RH_zone[1]</code>: indoor relative humidity (0&ndash;1).</li>
<li><code>ori_outlet2.V_flow_m3h</code>: extracted flow [m&sup3;/h].</li>
</ul>

<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>One zone: the house has one temperature, one humidity and one concentration per pollutant. For room-by-room results, use <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV\">MozartMultizoneMEV</a>.</li>
<li>All the openings to the outdoors (air inlet, outlet, windows) are connected to the same outdoor boundary, at constant pressure: the wind is not taken into account. The temperature difference between indoor and outdoor air is taken into account through the open windows (warm air leaves at the top, cold air enters at the bottom).</li><li>For dates of construction from 1974 to 1989, the insulation thicknesses of the floors differ between the building stock data and Clim 2000 (see the documentation of <code>BuildSysPro.BuildingStock.Utilities.Records.WallData.IndividualHousing</code>).</li>
</ul>
<p><u><b>Validations</b></u></p>
<ul>
<li>Thermal part: validated in BuildSysPro by comparison of GV with Clim 2000 (A. Hautefeuille, G. Plessis, A. Lindsay, 04/2014).</li>
<li>Example of use: <a href=\"modelica://BuildSysPro.BuildingStock.Examples.MozartIAQGV\">MozartIAQGV</a>.</li>
</ul>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Alexandre HAUTEFEUILLE, Gilles PLESSIS, Amy LINDSAY, EDF (2014); IAQ version: Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2026, Hiba AJIB: ori_outlet2 replaced by VentilationOutlet (self-regulating, flow given by the parameter Q_extract in m3/h instead of the input forced_flow_rate in m3/s).</li>
<li>2024, Hasan Sayegh: Initial implementation of the MozartMonozone IAQ model.</li>
<li>10/2020, St&eacute;phanie Froidurot: internal doors added.</li>
<li>04/2016, B&eacute;atrice Suplice, Fr&eacute;d&eacute;ric Gastiger: renovation of each element independently.</li>
</ul>
</html>"));
end MozartMonozone;
