within BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ;
model MozartMultizoneBase
  import BuildSysPro;

  // Choice of RT (French building regulation)
  replaceable parameter
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.IndividualHousing.BuildingDataMOZART.BuildingType
    paraMaisonRT "French building regulation to use" annotation (
      choicesAllMatching=true, Dialog(group="Choice of RT"));

   //IAQ=======================================================
   //==========================================================
  replaceable parameter BuildSysPro.Media.GenericAirType AirType "Record with parameters for Medium 
    " annotation (choicesAllMatching=true, Dialog(group="Media"));

    package Medium = BuildSysPro.IBPSA.Media.Air(extraPropertiesNames=AirType.pollutants_list);

  parameter Boolean use_C_flow_interaction = false
  "Set to true with polluted air to enable air/wall interaction for traces, set to false with Pure Air"
  annotation(Evaluate=true, Dialog(group="Media"));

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
    annotation(Dialog(tab="Thermal flows"));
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
    annotation(Dialog(tab="Windows"));
  parameter Boolean useOuverture=false "Control of windows opening"
    annotation(Dialog(tab="Windows"));
  parameter Boolean useReduction=false
    "Implementation of solar reduction factors (masking, frame)"
    annotation (Dialog(tab="Windows"));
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
    annotation(Dialog(tab="French windows"));
  parameter Boolean useOuverturePF=false "Control of windows opening"
    annotation(Dialog(tab="French windows"));
  parameter Boolean useReduction1=false
    "Implementation of solar reduction factors (masking, frame)"
    annotation (Dialog(tab="French windows"));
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

    parameter Boolean use_traces_source_file=false "File of internal production of traces" annotation (Dialog(tab="Internal Sources",group="Traces"));
    parameter Boolean use_Vapor_source= false "At least one of the two below vapor sources should be true"  annotation (Dialog(tab="Internal Sources",group="Vapor"));
    parameter Boolean use_Vapor_source_file=true "File of internal production of vapor" annotation (Dialog(tab="Internal Sources",enable=use_Vapor_source,group="Vapor"));
    parameter Boolean use_AirAir_HP=false "Activate when using an Air Air heat pump for condensation" annotation (Dialog(tab="Internal Sources",enable=use_Vapor_source,group="Vapor"));
// Zones
protected
  MozartZones.ZoneLivingIAQ ZoneLiving(
    AirType=AirType,
    redeclare package Medium = Medium,
    use_C_flow_interaction=use_C_flow_interaction,
    paraMaisonRT(
      ParoiSousCombles(
        n=paraMaisonRT.ParoiSousCombles.n,
        m=paraMaisonRT.ParoiSousCombles.m,
        mat=paraMaisonRT.ParoiSousCombles.mat,
        e=paraMaisonRT.ParoiSousCombles.e,
        positionIsolant=paraMaisonRT.ParoiSousCombles.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        mat=paraMaisonRT.Porte.mat,
        e=paraMaisonRT.Porte.e,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PlancherBas(
        n=paraMaisonRT.PlancherBas.n,
        m=paraMaisonRT.PlancherBas.m,
        mat=paraMaisonRT.PlancherBas.mat,
        e=paraMaisonRT.PlancherBas.e,
        positionIsolant=paraMaisonRT.PlancherBas.positionIsolant),
      Mur(
        n=paraMaisonRT.Mur.n,
        m=paraMaisonRT.Mur.m,
        mat=paraMaisonRT.Mur.mat,
        e=paraMaisonRT.Mur.e,
        positionIsolant=paraMaisonRT.Mur.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        mat=paraMaisonRT.Cloisons.mat,
        e=paraMaisonRT.Cloisons.e,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        mat=paraMaisonRT.Refends.mat,
        e=paraMaisonRT.Refends.e,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        mat=paraMaisonRT.PorteInt.mat,
        e=paraMaisonRT.PorteInt.e,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      transmissionMenuiseriePortesFenetres=paraMaisonRT.transmissionMenuiseriePortesFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bSousCombles=paraMaisonRT.bSousCombles),
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric=u_fric,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.LongueursPontsSejour,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{-152,-8},{-104,50}})));

  MozartZones.ZoneKitchenIAQ ZoneKitchen(
    AirType=AirType,
    redeclare package Medium = Medium,
    use_C_flow_interaction=use_C_flow_interaction,
    paraMaisonRT(
      ParoiSousCombles(
        n=paraMaisonRT.ParoiSousCombles.n,
        m=paraMaisonRT.ParoiSousCombles.m,
        mat=paraMaisonRT.ParoiSousCombles.mat,
        e=paraMaisonRT.ParoiSousCombles.e,
        positionIsolant=paraMaisonRT.ParoiSousCombles.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        mat=paraMaisonRT.Porte.mat,
        e=paraMaisonRT.Porte.e,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PlancherBas(
        n=paraMaisonRT.PlancherBas.n,
        m=paraMaisonRT.PlancherBas.m,
        mat=paraMaisonRT.PlancherBas.mat,
        e=paraMaisonRT.PlancherBas.e,
        positionIsolant=paraMaisonRT.PlancherBas.positionIsolant),
      Mur(
        n=paraMaisonRT.Mur.n,
        m=paraMaisonRT.Mur.m,
        mat=paraMaisonRT.Mur.mat,
        e=paraMaisonRT.Mur.e,
        positionIsolant=paraMaisonRT.Mur.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        mat=paraMaisonRT.Cloisons.mat,
        e=paraMaisonRT.Cloisons.e,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        mat=paraMaisonRT.Refends.mat,
        e=paraMaisonRT.Refends.e,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        mat=paraMaisonRT.PorteInt.mat,
        e=paraMaisonRT.PorteInt.e,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      transmissionMenuiseriePortesFenetres=paraMaisonRT.transmissionMenuiseriePortesFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bSousCombles=paraMaisonRT.bSousCombles),
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric=u_fric,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.LongueursPontsCuisine,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{-67,46},{-33,80}})));

  MozartZones.ZoneR1IAQ ZoneRoom1(
    AirType=AirType,
    redeclare package Medium = Medium,
    use_C_flow_interaction=use_C_flow_interaction,
    paraMaisonRT(
      ParoiSousCombles(
        n=paraMaisonRT.ParoiSousCombles.n,
        m=paraMaisonRT.ParoiSousCombles.m,
        mat=paraMaisonRT.ParoiSousCombles.mat,
        e=paraMaisonRT.ParoiSousCombles.e,
        positionIsolant=paraMaisonRT.ParoiSousCombles.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        mat=paraMaisonRT.Porte.mat,
        e=paraMaisonRT.Porte.e,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PlancherBas(
        n=paraMaisonRT.PlancherBas.n,
        m=paraMaisonRT.PlancherBas.m,
        mat=paraMaisonRT.PlancherBas.mat,
        e=paraMaisonRT.PlancherBas.e,
        positionIsolant=paraMaisonRT.PlancherBas.positionIsolant),
      Mur(
        n=paraMaisonRT.Mur.n,
        m=paraMaisonRT.Mur.m,
        mat=paraMaisonRT.Mur.mat,
        e=paraMaisonRT.Mur.e,
        positionIsolant=paraMaisonRT.Mur.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        mat=paraMaisonRT.Cloisons.mat,
        e=paraMaisonRT.Cloisons.e,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        mat=paraMaisonRT.Refends.mat,
        e=paraMaisonRT.Refends.e,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        mat=paraMaisonRT.PorteInt.mat,
        e=paraMaisonRT.PorteInt.e,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      transmissionMenuiseriePortesFenetres=paraMaisonRT.transmissionMenuiseriePortesFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bSousCombles=paraMaisonRT.bSousCombles),
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric=u_fric,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.LongueursPontsC1,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{-8,46},{24,82}})));

  MozartZones.ZoneR2IAQ ZoneRoom2(
    AirType=AirType,
    redeclare package Medium = Medium,
    use_C_flow_interaction=use_C_flow_interaction,
    paraMaisonRT(
      ParoiSousCombles(
        n=paraMaisonRT.ParoiSousCombles.n,
        m=paraMaisonRT.ParoiSousCombles.m,
        mat=paraMaisonRT.ParoiSousCombles.mat,
        e=paraMaisonRT.ParoiSousCombles.e,
        positionIsolant=paraMaisonRT.ParoiSousCombles.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        mat=paraMaisonRT.Porte.mat,
        e=paraMaisonRT.Porte.e,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PlancherBas(
        n=paraMaisonRT.PlancherBas.n,
        m=paraMaisonRT.PlancherBas.m,
        mat=paraMaisonRT.PlancherBas.mat,
        e=paraMaisonRT.PlancherBas.e,
        positionIsolant=paraMaisonRT.PlancherBas.positionIsolant),
      Mur(
        n=paraMaisonRT.Mur.n,
        m=paraMaisonRT.Mur.m,
        mat=paraMaisonRT.Mur.mat,
        e=paraMaisonRT.Mur.e,
        positionIsolant=paraMaisonRT.Mur.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        mat=paraMaisonRT.Cloisons.mat,
        e=paraMaisonRT.Cloisons.e,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        mat=paraMaisonRT.Refends.mat,
        e=paraMaisonRT.Refends.e,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        mat=paraMaisonRT.PorteInt.mat,
        e=paraMaisonRT.PorteInt.e,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      transmissionMenuiseriePortesFenetres=paraMaisonRT.transmissionMenuiseriePortesFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bSousCombles=paraMaisonRT.bSousCombles),
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric=u_fric,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.LongueursPontsC2,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{54,43},{88,79}})));

  MozartZones.ZoneR3IAQ ZoneRoom3(
    AirType=AirType,
    redeclare package Medium = Medium,
    use_C_flow_interaction=use_C_flow_interaction,
    paraMaisonRT(
      ParoiSousCombles(
        n=paraMaisonRT.ParoiSousCombles.n,
        m=paraMaisonRT.ParoiSousCombles.m,
        mat=paraMaisonRT.ParoiSousCombles.mat,
        e=paraMaisonRT.ParoiSousCombles.e,
        positionIsolant=paraMaisonRT.ParoiSousCombles.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        mat=paraMaisonRT.Porte.mat,
        e=paraMaisonRT.Porte.e,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PlancherBas(
        n=paraMaisonRT.PlancherBas.n,
        m=paraMaisonRT.PlancherBas.m,
        mat=paraMaisonRT.PlancherBas.mat,
        e=paraMaisonRT.PlancherBas.e,
        positionIsolant=paraMaisonRT.PlancherBas.positionIsolant),
      Mur(
        n=paraMaisonRT.Mur.n,
        m=paraMaisonRT.Mur.m,
        mat=paraMaisonRT.Mur.mat,
        e=paraMaisonRT.Mur.e,
        positionIsolant=paraMaisonRT.Mur.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        mat=paraMaisonRT.Cloisons.mat,
        e=paraMaisonRT.Cloisons.e,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        mat=paraMaisonRT.Refends.mat,
        e=paraMaisonRT.Refends.e,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        mat=paraMaisonRT.PorteInt.mat,
        e=paraMaisonRT.PorteInt.e,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      transmissionMenuiseriePortesFenetres=paraMaisonRT.transmissionMenuiseriePortesFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bSousCombles=paraMaisonRT.bSousCombles),
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric=u_fric,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.LongueursPontsC3,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{62,-107},{90,-77}})));

  MozartZones.ZoneBathroomIAQ ZoneBathroom(
    AirType=AirType,
    redeclare package Medium = Medium,
    use_C_flow_interaction=use_C_flow_interaction,
    paraMaisonRT(
      ParoiSousCombles(
        n=paraMaisonRT.ParoiSousCombles.n,
        m=paraMaisonRT.ParoiSousCombles.m,
        mat=paraMaisonRT.ParoiSousCombles.mat,
        e=paraMaisonRT.ParoiSousCombles.e,
        positionIsolant=paraMaisonRT.ParoiSousCombles.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        mat=paraMaisonRT.Porte.mat,
        e=paraMaisonRT.Porte.e,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PlancherBas(
        n=paraMaisonRT.PlancherBas.n,
        m=paraMaisonRT.PlancherBas.m,
        mat=paraMaisonRT.PlancherBas.mat,
        e=paraMaisonRT.PlancherBas.e,
        positionIsolant=paraMaisonRT.PlancherBas.positionIsolant),
      Mur(
        n=paraMaisonRT.Mur.n,
        m=paraMaisonRT.Mur.m,
        mat=paraMaisonRT.Mur.mat,
        e=paraMaisonRT.Mur.e,
        positionIsolant=paraMaisonRT.Mur.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        mat=paraMaisonRT.Cloisons.mat,
        e=paraMaisonRT.Cloisons.e,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        mat=paraMaisonRT.Refends.mat,
        e=paraMaisonRT.Refends.e,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        mat=paraMaisonRT.PorteInt.mat,
        e=paraMaisonRT.PorteInt.e,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      transmissionMenuiseriePortesFenetres=paraMaisonRT.transmissionMenuiseriePortesFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bSousCombles=paraMaisonRT.bSousCombles),
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric=u_fric,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.LongueursPontsSDB,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{1,-107},{25,-81}})));

  MozartZones.ZoneEntranceIAQ ZoneEntrance(
    AirType=AirType,
    redeclare package Medium = Medium,
    use_C_flow_interaction=use_C_flow_interaction,
    paraMaisonRT(
      ParoiSousCombles(
        n=paraMaisonRT.ParoiSousCombles.n,
        m=paraMaisonRT.ParoiSousCombles.m,
        mat=paraMaisonRT.ParoiSousCombles.mat,
        e=paraMaisonRT.ParoiSousCombles.e,
        positionIsolant=paraMaisonRT.ParoiSousCombles.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        mat=paraMaisonRT.Porte.mat,
        e=paraMaisonRT.Porte.e,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PlancherBas(
        n=paraMaisonRT.PlancherBas.n,
        m=paraMaisonRT.PlancherBas.m,
        mat=paraMaisonRT.PlancherBas.mat,
        e=paraMaisonRT.PlancherBas.e,
        positionIsolant=paraMaisonRT.PlancherBas.positionIsolant),
      Mur(
        n=paraMaisonRT.Mur.n,
        m=paraMaisonRT.Mur.m,
        mat=paraMaisonRT.Mur.mat,
        e=paraMaisonRT.Mur.e,
        positionIsolant=paraMaisonRT.Mur.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        mat=paraMaisonRT.Cloisons.mat,
        e=paraMaisonRT.Cloisons.e,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        mat=paraMaisonRT.Refends.mat,
        e=paraMaisonRT.Refends.e,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        mat=paraMaisonRT.PorteInt.mat,
        e=paraMaisonRT.PorteInt.e,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      transmissionMenuiseriePortesFenetres=paraMaisonRT.transmissionMenuiseriePortesFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bSousCombles=paraMaisonRT.bSousCombles),
    GLOEXT=GLOEXT,
    Tp=Tp,
    InitType=InitType,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric=u_fric,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.LongueursPontsEntree,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{-14,-38},{34,10}})));

// Internal vertical walls
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    CloisonEntreeCuisine(
    ParoiInterne=true,
    RadInterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.Cloisons.n,
      m=paraMaisonRT.Cloisons.m,
      e=paraMaisonRT.Cloisons.e,
      mat=paraMaisonRT.Cloisons.mat,
      positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_CloisonLegEntreeCuisine,
    RadExterne=false,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    two_sides_C_flow_interaction=use_C_flow_interaction,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-4,-5},{4,5}},
        rotation=90,
        origin={-45,18})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    CloisonEntreeChambre1(
    ParoiInterne=true,
    RadInterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.Cloisons.n,
      m=paraMaisonRT.Cloisons.m,
      e=paraMaisonRT.Cloisons.e,
      mat=paraMaisonRT.Cloisons.mat,
      positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_CloisonLegEntreeC1,
    RadExterne=false,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    two_sides_C_flow_interaction=use_C_flow_interaction,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        rotation=90,
        origin={20,18})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    CloisonEntreeChambre2(
    ParoiInterne=true,
    RadInterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.Cloisons.n,
      m=paraMaisonRT.Cloisons.m,
      e=paraMaisonRT.Cloisons.e,
      mat=paraMaisonRT.Cloisons.mat,
      positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_CloisonLegEntreeC2,
    RadExterne=false,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    two_sides_C_flow_interaction=use_C_flow_interaction,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-4,-4.5},{4,4.5}},
        rotation=90,
        origin={78.5,18})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    CloisonChambre1Cuisine(
    ParoiInterne=true,
    RadInterne=not CLOintPlancher,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.Cloisons.n,
      m=paraMaisonRT.Cloisons.m,
      e=paraMaisonRT.Cloisons.e,
      mat=paraMaisonRT.Cloisons.mat,
      positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_CloisonLegC1Cuisine,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    two_sides_C_flow_interaction=use_C_flow_interaction,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-4,-5},{4,5}},
        rotation=0,
        origin={-22,53})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    CloisonChambre1Chambre2(
    ParoiInterne=true,
    RadInterne=not CLOintPlancher,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.Cloisons.n,
      m=paraMaisonRT.Cloisons.m,
      e=paraMaisonRT.Cloisons.e,
      mat=paraMaisonRT.Cloisons.mat,
      positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_CloisonLegC1C2,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    two_sides_C_flow_interaction=use_C_flow_interaction,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-4,-5},{4,5}},
        rotation=0,
        origin={40,53})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    CloisonChambre3SDB(
    ParoiInterne=true,
    RadInterne=not CLOintPlancher,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.Cloisons.n,
      m=paraMaisonRT.Cloisons.m,
      e=paraMaisonRT.Cloisons.e,
      mat=paraMaisonRT.Cloisons.mat,
      positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_CloisonLegC3SDB,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    two_sides_C_flow_interaction=use_C_flow_interaction,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-3,-2.5},{3,2.5}},
        rotation=0,
        origin={40.5,-89})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    CloisonEntreeChambre3(
    ParoiInterne=true,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.Cloisons.n,
      m=paraMaisonRT.Cloisons.m,
      e=paraMaisonRT.Cloisons.e,
      mat=paraMaisonRT.Cloisons.mat,
      positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_CloisonLegEntreeC3,
    RadInterne=false,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    two_sides_C_flow_interaction=use_C_flow_interaction,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-4,-5.5},{4,5.5}},
        rotation=90,
        origin={77.5,-46})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    CloisonEntreeSDB(
    ParoiInterne=true,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.Cloisons.n,
      m=paraMaisonRT.Cloisons.m,
      e=paraMaisonRT.Cloisons.e,
      mat=paraMaisonRT.Cloisons.mat,
      positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_CloisonLegEntreeSDB,
    RadInterne=false,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    two_sides_C_flow_interaction=use_C_flow_interaction,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-4,-5},{4,5}},
        rotation=90,
        origin={15,-46})));

  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    RefendSejourCuisine(
    ParoiInterne=true,
    RadInterne=not CLOintPlancher,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.Refends.n,
      m=paraMaisonRT.Refends.m,
      e=paraMaisonRT.Refends.e,
      mat=paraMaisonRT.Refends.mat,
      positionIsolant=paraMaisonRT.Refends.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_RefendSejourCuisine,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    two_sides_C_flow_interaction=use_C_flow_interaction,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-4,-5},{4,5}},
        rotation=0,
        origin={-84,53})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ
    RefendEntreeSejour(
    ParoiInterne=true,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.Refends.n,
      m=paraMaisonRT.Refends.m,
      e=paraMaisonRT.Refends.e,
      mat=paraMaisonRT.Refends.mat,
      positionIsolant=paraMaisonRT.Refends.positionIsolant),
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_RefendEntreeSejour,
    RadInterne=false,
    AirType=AirType,
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    two_sides_C_flow_interaction=use_C_flow_interaction,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        rotation=0,
        origin={-84,-30})));

// Components for LW/SW radiations
public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_sky                     if GLOEXT==true
    annotation (Placement(transformation(extent={{-228,-6},{-208,14}}),
        iconTransformation(extent={{-240,-28},{-220,-8}})));

// Base components
Modelica.Blocks.Interfaces.RealInput G[10]
    "DIFH, DIRN, DIRH, GLOH, t0, CosDir[1:3], Solar azimuth angle , Solar elevation angle"
      annotation (Placement(transformation(extent={{-260,92},{-220,132}}),
        iconTransformation(extent={{-260,92},{-220,132}})));
protected
  BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXzone fLUXzone(beta=beta)
    annotation (Placement(transformation(extent={{-206,60},{-186,80}})));

public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext annotation (
      Placement(transformation(extent={{-228,24},{-208,44}}),iconTransformation(
          extent={{-240,12},{-220,32}})));

  Modelica.Blocks.Interfaces.RealInput V[2] if useOuverture or useOuverturePF
    "Wind speed (m/s) and  direction (from 0° - North, 90° - East, 180° - South, 270 ° - West)"
    annotation (Placement(transformation(extent={{-242,-68},{-202,-28}}),
        iconTransformation(extent={{-260,42},{-220,82}})));

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_living
    annotation (Placement(transformation(extent={{-108,-142},{-98,-132}}),
        iconTransformation(extent={{-68,-8},{-60,0}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_kitchen
    annotation (Placement(transformation(extent={{-88,-142},{-78,-132}}),
        iconTransformation(extent={{-34,22},{-26,30}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_room1
    annotation (Placement(transformation(extent={{-68,-142},{-58,-132}}),
        iconTransformation(extent={{16,38},{24,46}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_room2
    annotation (Placement(transformation(extent={{-48,-142},{-38,-132}}),
        iconTransformation(extent={{64,36},{72,44}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_room3
    annotation (Placement(transformation(extent={{-28,-142},{-18,-132}}),
        iconTransformation(extent={{54,-42},{62,-34}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_bathroom
    annotation (Placement(transformation(extent={{-8,-142},{2,-132}}),
        iconTransformation(extent={{12,-54},{20,-46}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_entrance
    annotation (Placement(transformation(extent={{12,-142},{22,-132}}),
        iconTransformation(extent={{-30,-32},{-22,-24}})));
  BuildSysPro.BoundaryConditions.Weather.ZoneWind vENTzone(beta=beta)
                                                               if useOuverture or useOuverturePF
    annotation (Placement(transformation(extent={{-212,-26},{-194,-8}})));

   //IAQ=======================================================
   //==========================================================
public
      //=======
  parameter Real volume_living = BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondSejour
  *BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.HauteurMozart annotation (Dialog(tab="Envelope",group="Volumes"));

  parameter Real volume_kitchen = BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondCuisine
  *BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.HauteurMozart annotation (Dialog(tab="Envelope",group="Volumes"));

  parameter Real volume_room1=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondC1
  *BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.HauteurMozart annotation (Dialog(tab="Envelope",group="Volumes"));

  parameter Real volume_room2=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondC2
  *BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.HauteurMozart annotation (Dialog(tab="Envelope",group="Volumes"));

  parameter Real volume_room3=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondC3
  *BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.HauteurMozart annotation (Dialog(tab="Envelope",group="Volumes"));

  parameter Real volume_bathroom=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondSDB
  *BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.HauteurMozart annotation (Dialog(tab="Envelope",group="Volumes"));

  parameter Real volume_entrance=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PlancherPlafondEntree
  *BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.HauteurMozart annotation (Dialog(tab="Envelope",group="Volumes"));

  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX Living(
    redeclare package Medium = Medium,
    use_C_flow=use_traces_source_file,
    use_mX_flow=use_Vapor_source,
    use_C_flow_interaction=use_C_flow_interaction,
    nPorts=6,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    m_flow_nominal=0.01,
    V=volume_living) annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=0,
        origin={-124,-26})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX Kitchen(
    redeclare package Medium = Medium,
    use_C_flow=use_traces_source_file,
    use_mX_flow=use_Vapor_source,
    use_C_flow_interaction=use_C_flow_interaction,
    nPorts=4,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    m_flow_nominal=0.01,
    V=volume_kitchen) annotation (Placement(transformation(
        extent={{-6,-7},{6,7}},
        rotation=0,
        origin={-64,37})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX Room1(
    redeclare package Medium = Medium,
    use_C_flow=use_traces_source_file,
    use_mX_flow=use_Vapor_source,
    use_C_flow_interaction=use_C_flow_interaction,
    nPorts=4,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    m_flow_nominal=0.01,
    V=volume_room1) annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=0,
        origin={10,36})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX Room2(
    redeclare package Medium = Medium,
    use_C_flow=use_traces_source_file,
    use_mX_flow=use_Vapor_source,
    use_C_flow_interaction=use_C_flow_interaction,
    nPorts=4,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    m_flow_nominal=0.01,
    V=volume_room2) annotation (Placement(transformation(
        extent={{-5,-6},{5,6}},
        rotation=0,
        origin={69,38})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX Bathroom(
    redeclare package Medium = Medium,
    use_C_flow=use_traces_source_file,
    use_mX_flow=use_Vapor_source,
    use_C_flow_interaction=use_C_flow_interaction,
    nPorts=4,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    m_flow_nominal=0.01,
    V=volume_bathroom) annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=0,
        origin={2,-66})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX Room3(
    redeclare package Medium = Medium,
    use_C_flow=use_traces_source_file,
    use_mX_flow=use_Vapor_source,
    use_C_flow_interaction=use_C_flow_interaction,
    nPorts=6,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    m_flow_nominal=0.01,
    V=volume_room3) annotation (Placement(transformation(
        extent={{-7,-7},{7,7}},
        rotation=0,
        origin={61,-69})));
  BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX Entrance(
    redeclare package Medium = Medium,
    use_C_flow=use_traces_source_file,
    use_mX_flow=use_Vapor_source,
    use_C_flow_interaction=use_C_flow_interaction,
    nPorts=14,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    m_flow_nominal=0.01,
    V=volume_entrance) annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=0,
        origin={-26,-12})));
protected
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ
    doorR1Entrance(
    AirType=AirType,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    ParoiInterne=true,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PorteIntEntreeC1,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    Tp=Tp,
    InitType=InitType,
    RadExterne=not CLOintPlancher,
    redeclare package Medium = Medium,
    LClo=LClo_doors,
    CDOpe=0.78,
    CDClo=0.78,
    nCom=10,
    dp_turbulent(displayUnit="Pa") = 0.01,
    wOpe=0.9,
    hOpe=2.1,
    hA=2.5/2,
    hB=2.5/2,
    Mat_int=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood(),
    Mat_ext=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood())
    "Discretized door" annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        rotation=90,
        origin={32,18})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ
    doorR2Entrance(
    AirType=AirType,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    ParoiInterne=true,
    RadInterne=not CLOintPlancher,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PorteIntEntreeC2,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    Tp=Tp,
    InitType=InitType,
    redeclare package Medium = Medium,
    LClo=LClo_doors,
    CDOpe=0.78,
    CDClo=0.78,
    nCom=10,
    dp_turbulent(displayUnit="Pa") = 0.01,
    wOpe=0.9,
    hOpe=2.1,
    hA=2.5/2,
    hB=2.5/2,
    Mat_int=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood(),
    Mat_ext=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood())
    "Discretized door" annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        rotation=90,
        origin={92,18})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ
    doorR3Entrance(
    AirType=AirType,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    ParoiInterne=true,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PorteIntEntreeC3,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    RadInterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    redeclare package Medium = Medium,
    LClo=LClo_doors,
    CDOpe=0.78,
    CDClo=0.78,
    nCom=10,
    dp_turbulent(displayUnit="Pa") = 0.01,
    wOpe=0.9,
    hOpe=2.1,
    hA=2.5/2,
    hB=2.5/2,
    Mat_int=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood(),
    Mat_ext=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood())
    "Discretized door" annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        rotation=270,
        origin={92,-46})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ
    doorSDBEntrance(
    AirType=AirType,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    ParoiInterne=true,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PorteIntEntreeSDB,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    Tp=Tp,
    InitType=InitType,
    redeclare package Medium = Medium,
    LClo=LClo_doors,
    RadInterne=not CLOintPlancher,
    CDOpe=0.78,
    CDClo=0.78,
    nCom=10,
    dp_turbulent(displayUnit="Pa") = 0.01,
    wOpe=0.9,
    hOpe=2.1,
    hA=2.5/2,
    hB=2.5/2,
    Mat_int=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood(),
    Mat_ext=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood())
    "Discretized door" annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        rotation=90,
        origin={30,-46})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ
    doorkitchenEntrance(
    AirType=AirType,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    ParoiInterne=true,
    RadExterne=not CLOintPlancher,
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PorteIntEntreeCuisine,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    Tp=Tp,
    InitType=InitType,
    redeclare package Medium = Medium,
    LClo=LClo_doors,
    CDOpe=0.78,
    CDClo=0.78,
    nCom=10,
    dp_turbulent(displayUnit="Pa") = 0.01,
    wOpe=0.9,
    hOpe=2.1,
    hA=2.5/2,
    hB=2.5/2,
    Mat_int=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood(),
    Mat_ext=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood())
    "Discretized door" annotation (Placement(transformation(
        extent={{-4,-5},{4,5}},
        rotation=90,
        origin={-31,18})));
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ
    doorSejourEntrance(
    AirType=AirType,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    use_C_flow_interaction=use_C_flow_interaction,
    use_constant_deposition_rate=use_constant_deposition_rate,
    VdepPM_ref=VdepPM_ref,
    u_fric_int=u_fric,
    u_fric_ext=u_fric,
    ParoiInterne=true,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_PorteIntEntreeSejour,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    redeclare package Medium = Medium,
    LClo=LClo_doors,
    CDOpe=0.78,
    CDClo=0.78,
    nCom=10,
    dp_turbulent(displayUnit="Pa") = 0.01,
    wOpe=0.9,
    hOpe=2.1,
    hA=2.5/2,
    hB=2.5/2,
    Mat_int=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood(),
    Mat_ext=BuildSysPro.Utilities.Data.SolidsIAQ.VarnishedWood())
    "Discretized door" annotation (Placement(transformation(
        extent={{-4,-5},{4,5}},
        rotation=180,
        origin={-84,-47})));
  Modelica.Blocks.Sources.RealExpression Temps(y=time)
    annotation (Placement(transformation(extent={{50,-140},{66,-124}})));
public
    // Internal doors
  parameter Real hourDoorsOpen(min=0, max=24) = 6
    "Time at which the internal doors open [h]"
    annotation (Dialog(tab="Internal doors"));
  parameter Real hourDoorsClosed(min=0, max=24) = 23
    "Time at which the internal doors close [h]"
    annotation (Dialog(tab="Internal doors"));
  parameter Modelica.Units.SI.Area LClo_doors = 20e-4
    "Leakage area of each internal door when closed [m2]"
    annotation (Dialog(tab="Internal doors"));

  Real doorsOpen = portes_ouvertes_fermees.y
    "Internal doors: 1 = open, 0 = closed";
protected
  BuildSysPro.BoundaryConditions.Scenarios.StepFunctionSimpleXY portes_ouvertes_fermees(
    periode=86400,
    X={0,hourDoorsOpen*3600, hourDoorsClosed*3600},
    Y={0,1,0})
    annotation (Placement(transformation(extent={{82,-136},{90,-128}})));
public

  Modelica.Blocks.Math.Sum Vaporsource[7](each nin=nu) if use_Vapor_source
    annotation (Placement(transformation(extent={{126,-128},{114,-116}})));
  Modelica.Blocks.Interfaces.RealInput RR_HP_condensation[7] if use_AirAir_HP and use_Vapor_source
    "vapor mass flow due to HP condensation (kg/s)"                                                                          annotation (Placement(
        transformation(
        extent={{20,-20},{-20,20}},
        rotation=-90,
        origin={118,-164}), iconTransformation(
        extent={{10,-10},{-10,10}},
        rotation=-90,
        origin={92,-104})));

//-----------------------------------------
  parameter Integer nRooms = 7;

Modelica.Blocks.Interfaces.RealInput internal_prod_gas[nRooms, AirType.nb_gases]
  if use_traces_source_file
  "Gas mass flow per room [room, gas] (kg/s)"
  annotation (Placement(transformation(extent={{186,-148},{146,-108}}),
              iconTransformation(extent={{140,-96},{120,-76}})));

Modelica.Blocks.Interfaces.RealInput internal_prod_part[nRooms, AirType.nb_particles]
  if use_traces_source_file
  "Particle mass flow per room [room, particle] (kg/s)"
  annotation (Placement(transformation(extent={{186,-172},{146,-132}}),
              iconTransformation(extent={{140,-118},{120,-98}})));

Modelica.Blocks.Interfaces.RealInput internal_prod_vap[nRooms]
  if use_Vapor_source_file and use_Vapor_source
  "Vapor mass flow per room [room] (kg/s)"
  annotation (Placement(transformation(extent={{186,-196},{146,-156}}),
              iconTransformation(extent={{140,-140},{120,-120}})));

protected
  parameter Integer nG = AirType.nb_gases;
  parameter Integer nP = AirType.nb_particles;
//------------------------------------------------

protected
  parameter Integer  nu= if use_AirAir_HP and use_Vapor_source_file then 2 else 1;
protected
  Modelica.Blocks.Math.MultiSum multiSum(nu=2)
    annotation (Placement(transformation(extent={{-2,-2},{2,2}},
        rotation=0,
        origin={-146,-6})));
protected
  Modelica.Blocks.Math.MultiSum multiSum1(nu=1)
    annotation (Placement(transformation(extent={{-2,-2},{2,2}},
        rotation=0,
        origin={-52,44})));
protected
  Modelica.Blocks.Math.MultiSum multiSum2(nu=1)
    annotation (Placement(transformation(extent={{-2,-2},{2,2}},
        rotation=0,
        origin={0,48})));
protected
  Modelica.Blocks.Math.MultiSum multiSum3(nu=1)
    annotation (Placement(transformation(extent={{-2,-2},{2,2}},
        rotation=0,
        origin={62,48})));
protected
  Modelica.Blocks.Math.MultiSum multiSum4(nu=2)
    annotation (Placement(transformation(extent={{2,-2},{-2,2}},
        rotation=0,
        origin={90,-100})));
protected
  Modelica.Blocks.Math.MultiSum multiSum5(nu=1)
    annotation (Placement(transformation(extent={{2,-2},{-2,2}},
        rotation=0,
        origin={28,-92})));

public
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageSejourOuest(
    useEclairement=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageOuestSejour,
    RadInterne=false,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageOuestSejour,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageOuestSejour
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageOuestSejour,
    useVolet=useVoletPF,
    useOuverture=useOuverturePF,
    GLOext=GLOEXT,
    k=1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert - 1/paraMaisonRT.hsIntVert),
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
    annotation (Placement(transformation(extent={{-177,-22},{-163,-8}})));
  Modelica.Blocks.Interfaces.RealInput FenetreSejourOuest
    "Living room west French window opening (0 = closed, 1 = fully open)" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-152,120}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-121,35})));
public
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageSejourSudAF(
    useEclairement=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudSejour,
    RadInterne=false,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageSudSejour,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudSejour
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageSudSejour,
    useVolet=useVoletPF,
    useOuverture=useOuverturePF,
    GLOext=GLOEXT,
    k=1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert - 1/paraMaisonRT.hsIntVert),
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
    annotation (Placement(transformation(extent={{-177,-48},{-163,-34}})));
  Modelica.Blocks.Interfaces.RealInput FenetreSejourSud
    "Living room south French window opening (0 = closed, 1 = fully open)" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-174,120}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-121,21})));
  Modelica.Blocks.Interfaces.RealInput VoletSejourSud if useVoletPF
    "Living room south French window shutter (0 = open, 1 = closed). Must be connected if useVoletPF = true" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-180,120}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-121,35})));
  Modelica.Blocks.Interfaces.RealInput VoletSejourOuest if useVoletPF
    "Living room west French window shutter (0 = open, 1 = closed). Must be connected if useVoletPF = true" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-158,120}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=0,
        origin={-121,35})));
public
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageCuisineNord(
    useEclairement=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageNordCuisine,
    RadInterne=false,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageNordCuisine,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageNordCuisine
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageNordCuisine,
    useVolet=useVolet,
    useOuverture=useOuverture,
    GLOext=GLOEXT,
    k=1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert - 1/paraMaisonRT.hsIntVert),
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    eps=paraMaisonRT.eps_vitrage,
    useReduction=useReduction,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    r1=r1,
    r2=r2,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-6,-5.5},{6,5.5}},
        rotation=-90,
        origin={-29.5,78})));
  Modelica.Blocks.Interfaces.RealInput FenetreCuisineNord
    "Kitchen north window opening (0 = closed, 1 = fully open)" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-82,120}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={-67,71})));
  Modelica.Blocks.Interfaces.RealInput VoletCuisineNord if useVolet
    "Kitchen north window shutter (0 = open, 1 = closed). Must be connected if useVolet = true" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-88,120}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={-55,71})));
public
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageR1Nord(
    useEclairement=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageNordC1,
    RadInterne=false,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageNordC1,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageNordC1
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageNordC1,
    useVolet=useVolet,
    useOuverture=useOuverture,
    GLOext=GLOEXT,
    k=1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert - 1/paraMaisonRT.hsIntVert),
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    eps=paraMaisonRT.eps_vitrage,
    useReduction=useReduction,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    r1=r1,
    r2=r2,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-6,-5.5},{6,5.5}},
        rotation=-90,
        origin={-11.5,78})));
  Modelica.Blocks.Interfaces.RealInput FenetreR1Nord
    "Bedroom 1 north window opening (0 = closed, 1 = fully open)" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={38,120}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={-21,69})));
  Modelica.Blocks.Interfaces.RealInput VoletR1Nord if useVolet
    "Bedroom 1 north window shutter (0 = open, 1 = closed). Must be connected if useVolet = true" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={32,120}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={-11,69})));
public
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageR2Est(
    useEclairement=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageEstC2,
    RadInterne=false,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageEstC2,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageEstC2
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageEstC2,
    useVolet=useVoletPF,
    useOuverture=useOuverturePF,
    GLOext=GLOEXT,
    k=1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert - 1/paraMaisonRT.hsIntVert),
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
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-6,5.5},{6,-5.5}},
        rotation=180,
        origin={102.5,58})));
  Modelica.Blocks.Interfaces.RealInput FenetreR2Est
    "Bedroom 2 east French window opening (0 = closed, 1 = fully open)" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={110,120}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=180,
        origin={41,83})));
  Modelica.Blocks.Interfaces.RealInput VoletR2Est if useVoletPF
    "Bedroom 2 east French window shutter (0 = open, 1 = closed). Must be connected if useVoletPF = true" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={104,120}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=180,
        origin={41,73})));
public
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageR3Est(
    useEclairement=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageEstC3,
    RadInterne=false,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageEstC3,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageEstC3
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageEstC3,
    useVolet=useVoletPF,
    useOuverture=useOuverturePF,
    GLOext=GLOEXT,
    k=1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert - 1/paraMaisonRT.hsIntVert),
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
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-6,5.5},{6,-5.5}},
        rotation=180,
        origin={102.5,-60})));
  Modelica.Blocks.Interfaces.RealInput FenetreR3Est
    "Bedroom 3 east French window opening (0 = closed, 1 = fully open)" annotation (
      Placement(transformation(
        extent={{-6,6},{6,-6}},
        rotation=180,
        origin={134,-56}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=180,
        origin={39,-45})));
  Modelica.Blocks.Interfaces.RealInput VoletR3Est if useVoletPF
    "Bedroom 3 east French window shutter (0 = open, 1 = closed). Must be connected if useVoletPF = true" annotation (
      Placement(transformation(
        extent={{-6,6},{6,-6}},
        rotation=180,
        origin={134,-48}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=180,
        origin={39,-55})));
public
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageR3Sud(
    useEclairement=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudC3,
    RadInterne=false,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageSudC3,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudC3
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageSudC3,
    useVolet=useVoletPF,
    useOuverture=useOuverturePF,
    GLOext=GLOEXT,
    k=1/(1/paraMaisonRT.UvitrageAF - 1/paraMaisonRT.hsExtVert - 1/paraMaisonRT.hsIntVert),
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
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-6,5.5},{6,-5.5}},
        rotation=90,
        origin={48.5,-106})));
  Modelica.Blocks.Interfaces.RealInput FenetreR3Sud
    "Bedroom 3 south French window opening (0 = closed, 1 = fully open)" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={52,-152}), iconTransformation(
        extent={{5,-5},{-5,5}},
        rotation=270,
        origin={37,-81})));
  Modelica.Blocks.Interfaces.RealInput VoletR3Sud if useVoletPF
    "Bedroom 3 south French window shutter (0 = open, 1 = closed). Must be connected if useVoletPF = true" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={42,-152}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=90,
        origin={29,-81})));
public
  BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ
    VitrageSDBSud(
    useEclairement=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudSDB,
    RadInterne=false,
    H=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageSudSDB,
    L=BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.Surf_VitrageSudSDB
        /BuildSysPro.BuildingStock.Utilities.Records.Geometry.IndividualHousing.SettingsMozart.H_VitrageSudSDB,
    useVolet=useVolet,
    useOuverture=false,
    GLOext=GLOEXT,
    k=1/(1/paraMaisonRT.UvitrageSF - 1/paraMaisonRT.hsExtVert - 1/paraMaisonRT.hsIntVert),
    hs_ext=paraMaisonRT.hsExtVert,
    hs_int=paraMaisonRT.hsIntVert,
    eps=paraMaisonRT.eps_vitrage,
    useReduction=useReduction,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    r1=r1,
    r2=r2,
    redeclare package Medium = Medium) annotation (Placement(transformation(
        extent={{-6,5.5},{6,-5.5}},
        rotation=90,
        origin={30.5,-106})));
  Modelica.Blocks.Interfaces.RealInput VoletSDBSud
                                                  if useVolet
    "Bathroom south window shutter (0 = open, 1 = closed). Must be connected if useVolet = true" annotation (
      Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={2,-152}),  iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=90,
        origin={29,-81})));
  Modelica.Blocks.Sources.RealExpression ouvert(y=0) "Bathroom window always closed (opening fraction = 0)"
    annotation (Placement(transformation(extent={{16,-126},{32,-114}})));
equation
  if CLOintPlancher==false then
    connect(ZoneLiving.FLUXrefendCuisine, RefendSejourCuisine.FluxAbsExt);

    connect(ZoneKitchen.FLUXrefendSejour, RefendSejourCuisine.FluxAbsInt);
    connect(ZoneLiving.FLUXrefendEntree, RefendEntreeSejour.FluxAbsExt);
    connect(ZoneKitchen.FLUXcloisonEntree, CloisonEntreeCuisine.FluxAbsInt);
    connect(ZoneKitchen.FLUXcloisonC1, CloisonChambre1Cuisine.FluxAbsExt);
    connect(ZoneRoom1.FLUXcloisonCuisine, CloisonChambre1Cuisine.FluxAbsInt);
    connect(ZoneRoom1.FLUXcloisonC2, CloisonChambre1Chambre2.FluxAbsExt);
    connect(ZoneRoom2.FLUXcloisonC1, CloisonChambre1Chambre2.FluxAbsInt);
    connect(ZoneRoom2.FLUXcloisonEntree, CloisonEntreeChambre2.FluxAbsInt);

    connect(ZoneRoom3.FLUXcloisonEntree, CloisonEntreeChambre3.FluxAbsExt);

    connect(ZoneBathroom.FLUXcloisonC3, CloisonChambre3SDB.FluxAbsExt);

    connect(ZoneRoom3.FLUXcloisonSDB, CloisonChambre3SDB.FluxAbsInt);
    connect(ZoneBathroom.FLUXcloisonEntree, CloisonEntreeSDB.FluxAbsExt);
    connect(ZoneRoom1.FLUXcloisonEntree, CloisonEntreeChambre1.FluxAbsInt);

  end if;

  if GLOEXT==true then
    connect(T_sky,ZoneLiving. T_sky);
    connect(T_sky, ZoneEntrance.T_sky);
    connect(T_sky, ZoneBathroom.T_sky);
    connect(T_sky, ZoneRoom3.T_sky);
    connect(T_sky,ZoneKitchen. T_sky);

    connect(T_sky, ZoneRoom1.T_sky);
    connect(T_sky, ZoneRoom2.T_sky);

  end if;

 connect(fLUXzone.G, G);

  connect(FenetreSejourOuest, VitrageSejourOuest.OpeningWindow);

  connect(fLUXzone.FluxIncExtNorth,ZoneLiving. FluxIncExtNorth);
  connect(fLUXzone.FluxIncExtSouth,ZoneLiving. FluxIncExtSouth);
  connect(fLUXzone.FluxIncExtWest,ZoneLiving. FluxIncExtWest);
  connect(fLUXzone.FluxIncExtNorth,ZoneKitchen. FluxIncExtNorth);
  connect(fLUXzone.FluxIncExtNorth, ZoneRoom1.FluxIncExtNorth);
  connect(fLUXzone.FluxIncExtNorth, ZoneRoom2.FluxIncExtNorth);
  connect(fLUXzone.FluxIncExtEast, ZoneRoom2.FluxIncExtEast);
  connect(fLUXzone.FluxIncExtSouth, ZoneEntrance.FluxIncExtSouth);
  connect(fLUXzone.FluxIncExtEast, ZoneEntrance.FluxIncExtEast);
  connect(fLUXzone.FluxIncExtSouth, ZoneBathroom.FluxIncExtSouth);
  connect(fLUXzone.FluxIncExtSouth, ZoneRoom3.FluxIncExtSouth);
  connect(fLUXzone.FluxIncExtEast, ZoneRoom3.FluxIncExtEast);

  connect(T_ext,ZoneLiving. T_ext);
  connect(T_ext, ZoneEntrance.T_ext);
  connect(T_ext, ZoneBathroom.T_ext);

  connect(T_ext, ZoneRoom3.T_ext);
  connect(T_ext,ZoneKitchen. T_ext);
  connect(T_ext, ZoneRoom1.T_ext);
  connect(T_ext, ZoneRoom2.T_ext);

  connect(CloisonEntreeCuisine.T_int,ZoneKitchen. T_int_kitchen) annotation (
      Line(
      points={{-43.5,21.6},{-74,21.6},{-74,26},{-36,26},{-36,44},{-30,44},{-30,
          52},{-52.55,52},{-52.55,65.7818}},
      color={255,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(CloisonEntreeCuisine.T_ext, ZoneEntrance.T_int_entrance) annotation (
      Line(
      points={{-43.5,14.4},{-43.5,-21.85},{-5.6,-21.85},{-5.6,-12.6909}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(ZoneKitchen.T_int_kitchen, CloisonChambre1Cuisine.T_ext) annotation (
      Line(
      points={{-52.55,65.7818},{-52.55,51.5},{-25.6,51.5}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(CloisonChambre1Cuisine.T_int, ZoneRoom1.T_int_room1) annotation (Line(
      points={{-18.4,51.5},{-18.4,55.8182},{7.2,55.8182}},
      color={255,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(ZoneRoom1.T_int_room1, CloisonEntreeChambre1.T_int) annotation (Line(
      points={{7.2,55.8182},{7.2,21.6},{21.2,21.6}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(CloisonEntreeChambre1.T_ext, ZoneEntrance.T_int_entrance) annotation (
     Line(
      points={{21.2,14.4},{-5.6,14.4},{-5.6,-12.6909}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(ZoneRoom1.T_int_room1, CloisonChambre1Chambre2.T_ext) annotation (
      Line(
      points={{7.2,55.8182},{7.2,51.5},{36.4,51.5}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(CloisonChambre1Chambre2.T_int, ZoneRoom2.T_int_room2) annotation (
      Line(
      points={{43.6,51.5},{42,51.5},{42,92},{94,92},{94,56.4182},{69.13,56.4182}},
      color={255,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(ZoneRoom2.T_int_room2, CloisonEntreeChambre2.T_int) annotation (Line(
      points={{69.13,56.4182},{94,56.4182},{94,92},{42,92},{42,54},{52,54},{52,
          26},{79.85,26},{79.85,21.6}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(CloisonEntreeChambre2.T_ext, ZoneEntrance.T_int_entrance) annotation (
     Line(
      points={{79.85,14.4},{44,14.4},{44,-12.6909},{-5.6,-12.6909}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(ZoneEntrance.T_int_entrance, CloisonEntreeChambre3.T_int) annotation (
     Line(
      points={{-5.6,-12.6909},{54,-12.6909},{54,-40},{79.15,-40},{79.15,-42.4}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));

  connect(CloisonEntreeChambre3.T_ext, ZoneRoom3.T_int_room3) annotation (Line(
      points={{79.15,-49.6},{79.15,-60},{74.18,-60},{74.18,-88.1818}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(ZoneBathroom.T_int_bathroom, CloisonChambre3SDB.T_ext) annotation (
      Line(
      points={{13.84,-92.5818},{12,-92.5818},{12,-58},{26,-58},{26,-94},{37.8,
          -94},{37.8,-89.75}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(CloisonChambre3SDB.T_int, ZoneRoom3.T_int_room3) annotation (Line(
      points={{43.2,-89.75},{42,-89.75},{42,-108},{92,-108},{92,-74},{74.18,-74},
          {74.18,-88.1818}},
      color={255,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(ZoneEntrance.T_int_entrance, CloisonEntreeSDB.T_int) annotation (Line(
      points={{-5.6,-12.6909},{-5.6,-22},{-20,-22},{-20,-38},{-22,-38},{-22,-42.4},
          {16.5,-42.4}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(CloisonEntreeSDB.T_ext, ZoneBathroom.T_int_bathroom) annotation (Line(
      points={{16.5,-49.6},{-16,-49.6},{-16,-74},{-6,-74},{-6,-76},{13.84,-76},
          {13.84,-92.5818}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(ZoneLiving.T_int_living, RefendSejourCuisine.T_ext) annotation (Line(
      points={{-127.28,12.0364},{-122,12.0364},{-122,-12},{-88,-12},{-88,46},{
          -84,46},{-84,50},{-87.6,50},{-87.6,51.5}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(RefendSejourCuisine.T_int,ZoneKitchen. T_int_kitchen) annotation (
      Line(
      points={{-80.4,51.5},{-80,51.5},{-80,28},{-76,28},{-76,26},{-36,26},{-36,
          44},{-30,44},{-30,52},{-52.55,52},{-52.55,65.7818}},
      color={255,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(ZoneLiving.T_int_living, RefendEntreeSejour.T_ext) annotation (Line(
      points={{-127.28,12.0364},{-368,12.0364},{-368,-20},{-87.6,-20},{-87.6,
          -31.2}},
      color={191,0,0},
      smooth=Smooth.None,
      visible=false));
  connect(RefendEntreeSejour.T_int, ZoneEntrance.T_int_entrance) annotation (
      Line(
      points={{-80.4,-31.2},{2.375,-31.2},{2.375,-12.6909},{-5.6,-12.6909}},
      color={255,0,0},
      smooth=Smooth.None,
      visible=false));

  connect(T_int_living,ZoneLiving. T_int_living);

  connect(T_int_kitchen,ZoneKitchen. T_int_kitchen);
  connect(T_int_room1, ZoneRoom1.T_int_room1);
  connect(T_int_room2, ZoneRoom2.T_int_room2);

  connect(T_int_room3, ZoneRoom3.T_int_room3);
  connect(T_int_bathroom, ZoneBathroom.T_int_bathroom);
  connect(T_int_entrance, ZoneEntrance.T_int_entrance);

  connect(V, vENTzone.V);

  //QAI=========================================================
  //============================================================
   connect(Living.heatPort, T_int_living);
  connect(Kitchen.heatPort, T_int_kitchen);
  connect(T_int_room1,Room1. heatPort);
  connect(T_int_room2,Room2. heatPort);
  connect(Room3.heatPort, T_int_room3);
  connect(Bathroom.heatPort, T_int_bathroom);
  connect(Entrance.heatPort, T_int_entrance);
  connect(Temps.y,portes_ouvertes_fermees. x);

  //------------------------------------------------
if use_traces_source_file then
    for g in 1:nG loop
      connect(internal_prod_gas[1, g], Living.C_flow[g]);
      connect(internal_prod_gas[2, g], Kitchen.C_flow[g]);
      connect(internal_prod_gas[3, g], Bathroom.C_flow[g]);
      connect(internal_prod_gas[4, g], Room1.C_flow[g]);
      connect(internal_prod_gas[5, g], Room2.C_flow[g]);
      connect(internal_prod_gas[6, g], Room3.C_flow[g]);
      connect(internal_prod_gas[7, g], Entrance.C_flow[g]);
    end for;

    for p in 1:nP loop
      connect(internal_prod_part[1, p], Living.C_flow[nG + p]);
      connect(internal_prod_part[2, p], Kitchen.C_flow[nG + p]);
      connect(internal_prod_part[3, p], Bathroom.C_flow[nG + p]);
      connect(internal_prod_part[4, p], Room1.C_flow[nG + p]);
      connect(internal_prod_part[5, p], Room2.C_flow[nG + p]);
      connect(internal_prod_part[6, p], Room3.C_flow[nG + p]);
      connect(internal_prod_part[7, p], Entrance.C_flow[nG + p]);
    end for;
  end if;

  if use_Vapor_source_file and use_Vapor_source then
    for r in 1:nRooms loop
      connect(internal_prod_vap[r], Vaporsource[r].u[1]);
    end for;
  end if;
  //-------------------------------------------------------
  connect(ZoneLiving.C_int_sejour, Living.portC_X_a);
  connect(Kitchen.portC_X_a,ZoneKitchen. C_int_kitchen);
  connect(Entrance.portC_X_a, ZoneEntrance.C_int_entrance);
  connect(Room1.portC_X_a, ZoneRoom1.C_int_Room1);
  connect(Room2.portC_X_a, ZoneRoom2.C_int_room2);
  connect(Bathroom.portC_X_a, ZoneBathroom.C_int_SDB);
  connect(Room3.portC_X_a, ZoneRoom3.C_int_room3);

  if use_AirAir_HP then
  connect(RR_HP_condensation[1], Vaporsource[1].u[nu]);
  connect(RR_HP_condensation[2], Vaporsource[2].u[nu]);
  connect(RR_HP_condensation[3], Vaporsource[3].u[nu]);
  connect(RR_HP_condensation[4], Vaporsource[4].u[nu]);
  connect(RR_HP_condensation[5], Vaporsource[5].u[nu]);
  connect(RR_HP_condensation[6], Vaporsource[6].u[nu]);
  connect(RR_HP_condensation[7], Vaporsource[7].u[nu]);
  end if;

  if use_Vapor_source then
   connect(Vaporsource[1].y, Living.X_flow[1]);
  connect(Vaporsource[2].y,Kitchen. X_flow[1]);
    connect(Vaporsource[3].y,Bathroom. X_flow[1]);
    connect(Vaporsource[4].y,Room1. X_flow[1]);
    connect(Vaporsource[5].y,Room2. X_flow[1]);
   connect(Vaporsource[6].y,Room3. X_flow[1]);
   connect(Vaporsource[7].y,Entrance. X_flow[1]);

  end if;
  connect(CloisonEntreeCuisine.port_IAQ_int, Kitchen.portC_X_a);
  connect(CloisonEntreeCuisine.port_IAQ_ext, Entrance.portC_X_a);
  connect(RefendSejourCuisine.port_IAQ_int, Kitchen.portC_X_a);
  connect(RefendSejourCuisine.port_IAQ_ext, Living.portC_X_a);
  connect(CloisonChambre1Cuisine.port_IAQ_ext, Kitchen.portC_X_a);
  connect(CloisonChambre1Cuisine.port_IAQ_int, Room1.portC_X_a);
  connect(CloisonChambre1Chambre2.port_IAQ_ext, Room1.portC_X_a);
  connect(CloisonChambre1Chambre2.port_IAQ_int, Room2.portC_X_a);
  connect(CloisonEntreeChambre1.port_IAQ_ext, Entrance.portC_X_a);
  connect(CloisonEntreeChambre1.port_IAQ_int, Room1.portC_X_a);
  connect(RefendEntreeSejour.port_IAQ_int, Entrance.portC_X_a);
  connect(RefendEntreeSejour.port_IAQ_ext, Living.portC_X_a);
  connect(CloisonEntreeSDB.port_IAQ_int, Entrance.portC_X_a);
  connect(CloisonEntreeSDB.port_IAQ_ext, Bathroom.portC_X_a);
  connect(CloisonEntreeChambre3.port_IAQ_int, Entrance.portC_X_a);
  connect(CloisonEntreeChambre3.port_IAQ_ext, Room3.portC_X_a);
  connect(CloisonChambre3SDB.port_IAQ_ext, Bathroom.portC_X_a);
  connect(CloisonChambre3SDB.port_IAQ_int, Room3.portC_X_a);

  connect(doorkitchenEntrance.T_int, Kitchen.heatPort);
  connect(doorkitchenEntrance.port_IAQ_ext, Entrance.portC_X_a);
  connect(doorkitchenEntrance.port_IAQ_int, Kitchen.portC_X_a);
  connect(doorkitchenEntrance.port_ext_upper, Entrance.ports[9]);
  connect(doorkitchenEntrance.port_ext_lower, Entrance.ports[10]);
  connect(doorkitchenEntrance.port_int_lower, Kitchen.ports[1]);
  connect(doorkitchenEntrance.port_int_upper, Kitchen.ports[2]);
  connect(portes_ouvertes_fermees.y, doorkitchenEntrance.Opening);
  connect(CloisonEntreeChambre2.port_IAQ_int, Room2.portC_X_a);
  connect(CloisonEntreeChambre2.port_IAQ_ext, Entrance.portC_X_a);
  connect(doorSejourEntrance.port_int_lower, Living.ports[1]);
  connect(doorSejourEntrance.port_int_upper, Living.ports[2]);
  connect(doorSejourEntrance.port_ext_lower, Entrance.ports[11]);
  connect(doorSejourEntrance.port_ext_upper, Entrance.ports[12]);
  connect(doorSejourEntrance.T_ext, Entrance.heatPort);
  connect(doorSejourEntrance.T_int, Living.heatPort);
  connect(doorSejourEntrance.port_IAQ_int, Living.portC_X_a);
  connect(doorSejourEntrance.port_IAQ_ext, Entrance.portC_X_a);
  connect(portes_ouvertes_fermees.y, doorSejourEntrance.Opening);
  connect(doorR1Entrance.port_IAQ_ext, Entrance.portC_X_a);
  connect(doorR1Entrance.T_ext, Entrance.heatPort);
  connect(doorR1Entrance.port_ext_upper, Entrance.ports[1]);
  connect(doorR1Entrance.port_ext_lower, Entrance.ports[2]);
  connect(doorR1Entrance.port_int_upper, Room1.ports[1]);
  connect(doorR1Entrance.port_int_lower, Room1.ports[2]);
  connect(doorR1Entrance.T_int, Room1.heatPort);
  connect(doorR1Entrance.Opening, portes_ouvertes_fermees.y);
  connect(doorR1Entrance.port_IAQ_int, Room1.portC_X_a);
  connect(doorR2Entrance.port_IAQ_int, Room2.portC_X_a);
  connect(doorR2Entrance.T_int, Room2.heatPort);
  connect(doorR2Entrance.port_int_upper, Room2.ports[1]);
  connect(doorR2Entrance.port_int_lower, Room2.ports[2]);
  connect(doorR2Entrance.port_IAQ_ext, Entrance.portC_X_a);
  connect(doorR2Entrance.T_ext, Entrance.heatPort);
  connect(doorR2Entrance.port_ext_upper, Entrance.ports[3]);
  connect(doorR2Entrance.port_ext_lower, Entrance.ports[4]);
  connect(doorR2Entrance.Opening, portes_ouvertes_fermees.y);
  connect(doorR3Entrance.port_ext_lower, Entrance.ports[5]);
  connect(doorR3Entrance.port_ext_upper, Entrance.ports[6]);
  connect(doorR3Entrance.T_ext, Entrance.heatPort);
  connect(doorR3Entrance.port_IAQ_ext, Entrance.portC_X_a);
  connect(doorR3Entrance.port_int_lower, Room3.ports[1]);
  connect(doorR3Entrance.port_int_upper, Room3.ports[2]);
  connect(doorR3Entrance.T_int, Room3.heatPort);
  connect(doorR3Entrance.port_IAQ_int, Room3.portC_X_a);
  connect(portes_ouvertes_fermees.y, doorR3Entrance.Opening);
  connect(doorSDBEntrance.port_IAQ_int, Entrance.portC_X_a);
  connect(doorSDBEntrance.T_int, Entrance.heatPort);
  connect(doorSDBEntrance.port_int_upper, Entrance.ports[7]);
  connect(doorSDBEntrance.port_int_lower, Entrance.ports[8]);
  connect(doorSDBEntrance.port_IAQ_ext, Bathroom.portC_X_a);
  connect(doorSDBEntrance.port_ext_upper, Bathroom.ports[1]);
  connect(doorSDBEntrance.port_ext_lower, Bathroom.ports[2]);
  connect(doorSDBEntrance.T_ext, Bathroom.heatPort);
  connect(doorSDBEntrance.Opening, portes_ouvertes_fermees.y);

  connect(VitrageSejourOuest.port_int_lower, Living.ports[3]);
  connect(VitrageSejourOuest.port_int_upper, Living.ports[4]);
  connect(VitrageSejourOuest.T_int, Living.heatPort);

  connect(fLUXzone.FluxIncExtWest, VitrageSejourOuest.FluxIncExt);

  connect(VitrageSejourOuest.CLOTr, multiSum.u[1]);
  connect(multiSum.y, ZoneLiving.RadiativeHeat);
  connect(VitrageSejourSudAF.CLOTr, multiSum.u[2]);
  connect(VitrageSejourSudAF.port_int_upper, Living.ports[5]);
  connect(VitrageSejourSudAF.port_int_lower, Living.ports[6]);
  connect(FenetreSejourSud, VitrageSejourSudAF.OpeningWindow);
  connect(vENTzone.VENTOuest, VitrageSejourOuest.V);
  connect(vENTzone.VENTSud, VitrageSejourSudAF.V);
  connect(VitrageSejourSudAF.T_int, Living.heatPort);
  connect(fLUXzone.FluxIncExtSouth, VitrageSejourSudAF.FluxIncExt);
  connect(VoletSejourOuest, VitrageSejourOuest.ClosingVolet);
  connect(VoletSejourSud, VitrageSejourSudAF.ClosingVolet);
  connect(multiSum1.y, ZoneKitchen.RadiativeHeat);
  connect(vENTzone.VENTNord, VitrageCuisineNord.V);
  connect(VitrageCuisineNord.port_int_lower, Kitchen.ports[3]);
  connect(VitrageCuisineNord.port_int_upper, Kitchen.ports[4]);
  connect(VitrageCuisineNord.T_int, Kitchen.heatPort);
  connect(VitrageCuisineNord.CLOTr, multiSum1.u[1]);
  connect(FenetreCuisineNord, VitrageCuisineNord.OpeningWindow);
  connect(VoletCuisineNord, VitrageCuisineNord.ClosingVolet);
  connect(fLUXzone.FluxIncExtNorth, VitrageCuisineNord.FluxIncExt);
  connect(VitrageR1Nord.port_int_upper, Room1.ports[3]);
  connect(VitrageR1Nord.port_int_lower, Room1.ports[4]);
  connect(VitrageR1Nord.T_int, Room1.heatPort);
  connect(VitrageR1Nord.CLOTr, multiSum2.u[1]);
  connect(FenetreR1Nord, VitrageR1Nord.OpeningWindow);
  connect(VoletR1Nord, VitrageR1Nord.ClosingVolet);
  connect(fLUXzone.FluxIncExtNorth, VitrageR1Nord.FluxIncExt);
  connect(vENTzone.VENTNord, VitrageR1Nord.V);
  connect(multiSum2.y, ZoneRoom1.RadiativeHeat);
  connect(VitrageR2Est.port_int_lower, Room2.ports[3]);
  connect(VitrageR2Est.port_int_upper, Room2.ports[4]);
  connect(VitrageR2Est.T_int, Room2.heatPort);
  connect(VitrageR2Est.CLOTr, multiSum3.u[1]);
  connect(FenetreR2Est, VitrageR2Est.OpeningWindow);
  connect(VoletR2Est, VitrageR2Est.ClosingVolet);
  connect(vENTzone.VENTEst, VitrageR2Est.V);
  connect(fLUXzone.FluxIncExtEast, VitrageR2Est.FluxIncExt);
  connect(multiSum3.y, ZoneRoom2.RadiativeHeat);
  connect(Room3.ports[3], VitrageR3Est.port_int_upper);
  connect(Room3.ports[4], VitrageR3Est.port_int_lower);
  connect(VitrageR3Est.T_int, Room3.heatPort);
  connect(VitrageR3Est.CLOTr, multiSum4.u[1]);
  connect(multiSum4.y, ZoneRoom3.RadiativeHeat);
  connect(FenetreR3Est, VitrageR3Est.OpeningWindow);
  connect(VoletR3Est, VitrageR3Est.ClosingVolet);
  connect(vENTzone.VENTEst, VitrageR3Est.V);
  connect(fLUXzone.FluxIncExtEast, VitrageR3Est.FluxIncExt);
  connect(VitrageR3Sud.T_int, Room3.heatPort);
  connect(VitrageR3Sud.CLOTr, multiSum4.u[2]);
  connect(FenetreR3Sud, VitrageR3Sud.OpeningWindow);
  connect(VoletR3Sud, VitrageR3Sud.ClosingVolet);
  connect(vENTzone.VENTSud, VitrageR3Sud.V);
  connect(fLUXzone.FluxIncExtSouth, VitrageR3Sud.FluxIncExt);
  connect(VitrageR3Sud.port_int_lower, Room3.ports[5]);
  connect(VitrageR3Sud.port_int_upper, Room3.ports[6]);
  connect(VoletSDBSud, VitrageSDBSud.ClosingVolet);
  connect(multiSum5.y, ZoneBathroom.RadiativeHeat);
  connect(multiSum5.u[1], VitrageSDBSud.CLOTr);
  connect(VitrageSDBSud.port_int_lower, Bathroom.ports[3]);
  connect(VitrageSDBSud.port_int_upper, Bathroom.ports[4]);
  connect(VitrageSDBSud.T_int, Bathroom.heatPort);
  connect(vENTzone.VENTSud, VitrageSDBSud.V);
  connect(fLUXzone.FluxIncExtSouth, VitrageSDBSud.FluxIncExt);

  connect(ouvert.y, VitrageSDBSud.OpeningWindow) annotation (Line(points={{32.8,
          -120},{32.8,-118},{37.1,-118},{37.1,-111.4}}, color={0,0,127}));
annotation (Placement(transformation(extent={{-12,-50},{8,-25}})),
Icon(coordinateSystem(preserveAspectRatio=false, extent={{-220,-140},{140,
            120}}),
graphics={
        Bitmap(extent={{172,116},{-172,-116}},
                                             fileName=
              "modelica://BuildSysPro/Resources/Images/Batiments/Batiments_types/Mozart/Mozart.png",
          origin={-42,-1.42109e-14},
          rotation=180),
        Text(
          extent={{-117,-113},{74,-137}},
          lineColor={0,0,0},
          textString="Mozart Multizone"),
        Ellipse(
          extent={{-219,143},{-159,87}},
          lineColor={255,255,0},
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid)}),
           Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-220,
            -140},{140,120}}),
                          graphics={
        Rectangle(
          extent={{-84,78},{-22,18}},
          lineColor={135,135,135},
          lineThickness=1),
        Rectangle(
          extent={{-170,78},{-84,-106}},
          lineColor={135,135,135},
          lineThickness=1),
        Rectangle(
          extent={{-22,78},{40,18}},
          lineColor={135,135,135},
          lineThickness=1),
        Rectangle(
          extent={{40,78},{102,18}},
          lineColor={135,135,135},
          lineThickness=1),
        Rectangle(
          extent={{40,-46},{102,-106}},
          lineColor={135,135,135},
          lineThickness=1),
        Rectangle(
          extent={{-22,-46},{40,-106}},
          lineColor={135,135,135},
          lineThickness=1),
        Rectangle(
          extent={{-170,78},{102,-106}},
          lineColor={135,135,135},
          lineThickness=1)}),
    Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Base model of the Mozart multizone house, without ventilation system. <b>It is not meant to be used alone:</b> the outdoor side of the windows is not connected, so the house has no air exchange with the outdoors. Use <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV\">MozartMultizoneMEV</a>, which extends this model and adds the ventilation and the outdoor air.</p>
<p>It contains the parts common to all the multizone Mozart houses:</p>
<ul>
<li>7 zones: <code>Living</code> (living room), <code>Kitchen</code>, <code>Room1</code>, <code>Room2</code>, <code>Room3</code> (bedrooms), <code>Bathroom</code> (bathroom and WC together) and <code>Entrance</code> (hall).</li>
<li>For each zone: its thermal envelope (exterior walls, floor, ceiling, thermal bridges; models <code>MozartZones</code>, same as the BuildSysPro multizone Mozart) and its air volume (<a href=\"modelica://BuildSysPro.Building.AirFlow.HeatAndMassTransfer.MixingVolumeCX\">MixingVolumeCX</a>).</li>
<li>The internal walls between zones (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WallIAQ\">WallIAQ</a>) and the internal doors (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.DoorIAQ\">DoorIAQ</a>). The doors are open from 6:00 to 23:00 every day and closed at night; each door has a leak of <code>LClo_doors</code> (default 20 cm&sup2;).</li>
<li>The windows (<a href=\"modelica://BuildSysPro.Building.BuildingEnvelope.HeatAndMassTransfer.WindowIAQ\">WindowIAQ</a>). The bathroom window is always closed.</li>
<li>The optional internal sources of water vapour and pollutants.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>none</p>
<p><u><b>Instructions for use</b></u></p>
<p>The parameters and inputs are described in <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV\">MozartMultizoneMEV</a>.</p>

<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>Keep <code>CLOintPlancher</code> = true (default): the solar flux transmitted by the windows is absorbed by the floor. The option false (all walls) is not supported yet and the model will not translate.</li>
<li>Not usable alone: no connection to the outdoor air.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Used in <a href=\"modelica://BuildSysPro.BuildingStock.IndividualHousing.MozartIAQ.MozartMultizoneMEV\">MozartMultizoneMEV</a>.</p>

<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan Sayegh, EDF (2024)<br>
Documentation : Hiba AJIB, EDF (2026)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<ul>
<li>2026, Hiba AJIB: <code>use_constant_deposition_rate</code>, <code>VdepPM_ref</code> and <code>u_fric</code> passed to all walls, doors and zones.</li>
<li>2026, Hiba AJIB: Documentation added following the BuildSysPro documentation standard.</li>
<li>2024, Hasan Sayegh: Initial implementation of the MozartMultizone_QAI_withoutVentilationSystem model.</li>
</ul>
</html>"));
end MozartMultizoneBase;
