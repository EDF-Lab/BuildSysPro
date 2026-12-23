within BuildSysPro.BuildingStock.CollectiveHousing.Gauguin;
model GauguinMultizone
  import BuildSysPro;

  // Choice of RT (French building regulation)
  replaceable parameter
    BuildSysPro.BuildingStock.Utilities.Records.BuildingData.CollectiveHousing.BuildingDataGAUGUIN.BuildingType
    paraMaisonRT
    constrainedby BuildSysPro.BuildingStock.Utilities.Records.BuildingData.CollectiveHousing.BuildingDataGAUGUIN.BuildingType
    "French building regulation to use" annotation (
      choicesAllMatching=true, Dialog(group="Choice of RT"));

  // Orientation of the apartment
  parameter Real beta=0
    "Correction of azimuth for vertical walls such as azimuth=beta+azimuth, {beta=0 : N=180,S=0,E=-90,O=90}";
  parameter Integer EmplacementAppartement=1
    "From 1 to 3, define the position of the apartment : 1 last floor - 2 intermediate floor - 3 ground floor (always west)";

  // Thermal flows
  parameter Boolean GLOEXT=false
    "Integration of LW radiation (infrared) toward the environment and the sky"
    annotation(Dialog(tab="Thermal flows"),
    choices(choice=true "Yes", choice=false "No", radioButtons=true));
  parameter Boolean CLOintPlancher=true
    "Floor : solar fluxes are absorbed only by the floor; All walls : solar fluxes are absorbed by all the walls and partition walls in proportion of surfaces"
    annotation(Dialog(tab="Thermal flows"),
    choices(choice=true "Floor", choice=false "All walls", radioButtons=true));
  parameter Boolean QVin=false
    "Input : controlled air change rate; Constant : constant air change rate"
    annotation(Dialog(tab="Thermal flows"),
    choices(choice=true "Input", choice=false "Constant", radioButtons=true));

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
    "Obstacles shading (vegetation, neighborhood): = 0.85 if yes and = 1 if not"
    annotation (Dialog(tab="Windows",enable=useReduction,group="Parameters"));
  parameter Real r1=paraMaisonRT.transmissionMenuiserieFenetres
    "Reduction factor for direct radiation if useReduction = false"
    annotation (Dialog(tab="Windows",group="Reduction factor if useReduction = false",
    enable=not useReduction));
  parameter Real r2=paraMaisonRT.transmissionMenuiserieFenetres
    "Reduction factor for diffuse radiation if useReduction = false"
    annotation (Dialog(tab="Windows",group="Reduction factor if useReduction = false",
    enable=not useReduction));

 // Protected parameters
//   parameter Boolean EmplacementEst= if EmplacementAppartement==3 or EmplacementAppartement==6 or EmplacementAppartement==9 then true else false;
//   parameter Boolean EmplacementOuest= if EmplacementAppartement==1 or EmplacementAppartement==4 or EmplacementAppartement==7 then true else false;
protected
  parameter Boolean EmplacementHaut= if EmplacementAppartement==1 then true else false;
  parameter Boolean EmplacementBas= if EmplacementAppartement==3 then true else false;

// Zones
  BuildSysPro.BuildingStock.CollectiveHousing.Gauguin.GauguinZones.ZoneLiving zoneSejour(
    paraMaisonRT(
      PlancherMitoyen(
        n=paraMaisonRT.PlancherMitoyen.n,
        m=paraMaisonRT.PlancherMitoyen.m,
        e=paraMaisonRT.PlancherMitoyen.e,
        mat=paraMaisonRT.PlancherMitoyen.mat,
        positionIsolant=paraMaisonRT.PlancherMitoyen.positionIsolant),
      PlafondMitoyen(
        n=paraMaisonRT.PlafondMitoyen.n,
        m=paraMaisonRT.PlafondMitoyen.m,
        e=paraMaisonRT.PlafondMitoyen.e,
        mat=paraMaisonRT.PlafondMitoyen.mat,
        positionIsolant=paraMaisonRT.PlafondMitoyen.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        e=paraMaisonRT.Porte.e,
        mat=paraMaisonRT.Porte.mat,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        e=paraMaisonRT.PorteInt.e,
        mat=paraMaisonRT.PorteInt.mat,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      MurExt(
        n=paraMaisonRT.MurExt.n,
        m=paraMaisonRT.MurExt.m,
        e=paraMaisonRT.MurExt.e,
        mat=paraMaisonRT.MurExt.mat,
        positionIsolant=paraMaisonRT.MurExt.positionIsolant),
      MurMitoyen(
        n=paraMaisonRT.MurMitoyen.n,
        m=paraMaisonRT.MurMitoyen.m,
        e=paraMaisonRT.MurMitoyen.e,
        mat=paraMaisonRT.MurMitoyen.mat,
        positionIsolant=paraMaisonRT.MurMitoyen.positionIsolant),
      MurPalier(
        n=paraMaisonRT.MurPalier.n,
        m=paraMaisonRT.MurPalier.m,
        e=paraMaisonRT.MurPalier.e,
        mat=paraMaisonRT.MurPalier.mat,
        positionIsolant=paraMaisonRT.MurPalier.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        e=paraMaisonRT.Cloisons.e,
        mat=paraMaisonRT.Cloisons.mat,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      PlafondImmeuble(
        n=paraMaisonRT.PlafondImmeuble.n,
        m=paraMaisonRT.PlafondImmeuble.m,
        e=paraMaisonRT.PlafondImmeuble.e,
        mat=paraMaisonRT.PlafondImmeuble.mat,
        positionIsolant=paraMaisonRT.PlafondImmeuble.positionIsolant),
      PlancherImmeuble(
        n=paraMaisonRT.PlancherImmeuble.n,
        m=paraMaisonRT.PlancherImmeuble.m,
        e=paraMaisonRT.PlancherImmeuble.e,
        mat=paraMaisonRT.PlancherImmeuble.mat,
        positionIsolant=paraMaisonRT.PlancherImmeuble.positionIsolant),
      MurCage(
        n=paraMaisonRT.MurCage.n,
        m=paraMaisonRT.MurCage.m,
        e=paraMaisonRT.MurCage.e,
        mat=paraMaisonRT.MurCage.mat,
        positionIsolant=paraMaisonRT.MurCage.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        e=paraMaisonRT.Refends.e,
        mat=paraMaisonRT.Refends.mat,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsExtHor=paraMaisonRT.hsExtHor,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      ValeursKPlafond=paraMaisonRT.ValeursKPlafond,
      TauPontsPlafond=paraMaisonRT.TauPontsPlafond,
      ValeursKPlancher=paraMaisonRT.ValeursKPlancher,
      TauPontsPlancher=paraMaisonRT.TauPontsPlancher,
      PontsTh_Generique=paraMaisonRT.PontsTh_Generique,
      PontsTh_Bas=paraMaisonRT.PontsTh_Bas,
      PontsTh_Haut=paraMaisonRT.PontsTh_Haut,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bPlafond=paraMaisonRT.bPlafond),
    EmplacementAppartement=EmplacementAppartement,
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    QVin=QVin,
    Tp=Tp,
    InitType=InitType,
    useVolet=useVolet,
    useOuverture=useOuverture,
    useReduction=useReduction,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    r1=r1,
    r2=r2,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.LongueursPontsSejour,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{-72,-110},{-16,-56}})));

  BuildSysPro.BuildingStock.CollectiveHousing.Gauguin.GauguinZones.ZoneKitchen zoneCuisine(
    paraMaisonRT(
      PlancherMitoyen(
        n=paraMaisonRT.PlancherMitoyen.n,
        m=paraMaisonRT.PlancherMitoyen.m,
        e=paraMaisonRT.PlancherMitoyen.e,
        mat=paraMaisonRT.PlancherMitoyen.mat,
        positionIsolant=paraMaisonRT.PlancherMitoyen.positionIsolant),
      PlafondMitoyen(
        n=paraMaisonRT.PlafondMitoyen.n,
        m=paraMaisonRT.PlafondMitoyen.m,
        e=paraMaisonRT.PlafondMitoyen.e,
        mat=paraMaisonRT.PlafondMitoyen.mat,
        positionIsolant=paraMaisonRT.PlafondMitoyen.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        e=paraMaisonRT.Porte.e,
        mat=paraMaisonRT.Porte.mat,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        e=paraMaisonRT.PorteInt.e,
        mat=paraMaisonRT.PorteInt.mat,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      MurExt(
        n=paraMaisonRT.MurExt.n,
        m=paraMaisonRT.MurExt.m,
        e=paraMaisonRT.MurExt.e,
        mat=paraMaisonRT.MurExt.mat,
        positionIsolant=paraMaisonRT.MurExt.positionIsolant),
      MurMitoyen(
        n=paraMaisonRT.MurMitoyen.n,
        m=paraMaisonRT.MurMitoyen.m,
        e=paraMaisonRT.MurMitoyen.e,
        mat=paraMaisonRT.MurMitoyen.mat,
        positionIsolant=paraMaisonRT.MurMitoyen.positionIsolant),
      MurPalier(
        n=paraMaisonRT.MurPalier.n,
        m=paraMaisonRT.MurPalier.m,
        e=paraMaisonRT.MurPalier.e,
        mat=paraMaisonRT.MurPalier.mat,
        positionIsolant=paraMaisonRT.MurPalier.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        e=paraMaisonRT.Cloisons.e,
        mat=paraMaisonRT.Cloisons.mat,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      PlafondImmeuble(
        n=paraMaisonRT.PlafondImmeuble.n,
        m=paraMaisonRT.PlafondImmeuble.m,
        e=paraMaisonRT.PlafondImmeuble.e,
        mat=paraMaisonRT.PlafondImmeuble.mat,
        positionIsolant=paraMaisonRT.PlafondImmeuble.positionIsolant),
      PlancherImmeuble(
        n=paraMaisonRT.PlancherImmeuble.n,
        m=paraMaisonRT.PlancherImmeuble.m,
        e=paraMaisonRT.PlancherImmeuble.e,
        mat=paraMaisonRT.PlancherImmeuble.mat,
        positionIsolant=paraMaisonRT.PlancherImmeuble.positionIsolant),
      MurCage(
        n=paraMaisonRT.MurCage.n,
        m=paraMaisonRT.MurCage.m,
        e=paraMaisonRT.MurCage.e,
        mat=paraMaisonRT.MurCage.mat,
        positionIsolant=paraMaisonRT.MurCage.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        e=paraMaisonRT.Refends.e,
        mat=paraMaisonRT.Refends.mat,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsExtHor=paraMaisonRT.hsExtHor,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      ValeursKPlafond=paraMaisonRT.ValeursKPlafond,
      TauPontsPlafond=paraMaisonRT.TauPontsPlafond,
      ValeursKPlancher=paraMaisonRT.ValeursKPlancher,
      TauPontsPlancher=paraMaisonRT.TauPontsPlancher,
      PontsTh_Generique=paraMaisonRT.PontsTh_Generique,
      PontsTh_Bas=paraMaisonRT.PontsTh_Bas,
      PontsTh_Haut=paraMaisonRT.PontsTh_Haut,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bPlafond=paraMaisonRT.bPlafond),
    EmplacementAppartement=EmplacementAppartement,
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    QVin=QVin,
    Tp=Tp,
    InitType=InitType,
    useVolet=useVolet,
    useOuverture=useOuverture,
    useReduction=useReduction,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    r1=r1,
    r2=r2,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.LongueursPontsCuisine,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{38,-110},{68,-72}})));

  BuildSysPro.BuildingStock.CollectiveHousing.Gauguin.GauguinZones.ZoneR1 zoneC1(
    paraMaisonRT(
      PlancherMitoyen(
        n=paraMaisonRT.PlancherMitoyen.n,
        m=paraMaisonRT.PlancherMitoyen.m,
        e=paraMaisonRT.PlancherMitoyen.e,
        mat=paraMaisonRT.PlancherMitoyen.mat,
        positionIsolant=paraMaisonRT.PlancherMitoyen.positionIsolant),
      PlafondMitoyen(
        n=paraMaisonRT.PlafondMitoyen.n,
        m=paraMaisonRT.PlafondMitoyen.m,
        e=paraMaisonRT.PlafondMitoyen.e,
        mat=paraMaisonRT.PlafondMitoyen.mat,
        positionIsolant=paraMaisonRT.PlafondMitoyen.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        e=paraMaisonRT.Porte.e,
        mat=paraMaisonRT.Porte.mat,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        e=paraMaisonRT.PorteInt.e,
        mat=paraMaisonRT.PorteInt.mat,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      MurExt(
        n=paraMaisonRT.MurExt.n,
        m=paraMaisonRT.MurExt.m,
        e=paraMaisonRT.MurExt.e,
        mat=paraMaisonRT.MurExt.mat,
        positionIsolant=paraMaisonRT.MurExt.positionIsolant),
      MurMitoyen(
        n=paraMaisonRT.MurMitoyen.n,
        m=paraMaisonRT.MurMitoyen.m,
        e=paraMaisonRT.MurMitoyen.e,
        mat=paraMaisonRT.MurMitoyen.mat,
        positionIsolant=paraMaisonRT.MurMitoyen.positionIsolant),
      MurPalier(
        n=paraMaisonRT.MurPalier.n,
        m=paraMaisonRT.MurPalier.m,
        e=paraMaisonRT.MurPalier.e,
        mat=paraMaisonRT.MurPalier.mat,
        positionIsolant=paraMaisonRT.MurPalier.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        e=paraMaisonRT.Cloisons.e,
        mat=paraMaisonRT.Cloisons.mat,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      PlafondImmeuble(
        n=paraMaisonRT.PlafondImmeuble.n,
        m=paraMaisonRT.PlafondImmeuble.m,
        e=paraMaisonRT.PlafondImmeuble.e,
        mat=paraMaisonRT.PlafondImmeuble.mat,
        positionIsolant=paraMaisonRT.PlafondImmeuble.positionIsolant),
      PlancherImmeuble(
        n=paraMaisonRT.PlancherImmeuble.n,
        m=paraMaisonRT.PlancherImmeuble.m,
        e=paraMaisonRT.PlancherImmeuble.e,
        mat=paraMaisonRT.PlancherImmeuble.mat,
        positionIsolant=paraMaisonRT.PlancherImmeuble.positionIsolant),
      MurCage(
        n=paraMaisonRT.MurCage.n,
        m=paraMaisonRT.MurCage.m,
        e=paraMaisonRT.MurCage.e,
        mat=paraMaisonRT.MurCage.mat,
        positionIsolant=paraMaisonRT.MurCage.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        e=paraMaisonRT.Refends.e,
        mat=paraMaisonRT.Refends.mat,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsExtHor=paraMaisonRT.hsExtHor,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      ValeursKPlafond=paraMaisonRT.ValeursKPlafond,
      TauPontsPlafond=paraMaisonRT.TauPontsPlafond,
      ValeursKPlancher=paraMaisonRT.ValeursKPlancher,
      TauPontsPlancher=paraMaisonRT.TauPontsPlancher,
      PontsTh_Generique=paraMaisonRT.PontsTh_Generique,
      PontsTh_Bas=paraMaisonRT.PontsTh_Bas,
      PontsTh_Haut=paraMaisonRT.PontsTh_Haut,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bPlafond=paraMaisonRT.bPlafond),
    EmplacementAppartement=EmplacementAppartement,
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    QVin=QVin,
    Tp=Tp,
    InitType=InitType,
    useVolet=useVolet,
    useOuverture=useOuverture,
    useReduction=useReduction,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    r1=r1,
    r2=r2,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.LongueursPontsC1,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{-72,-44},{-32,-4}})));

  BuildSysPro.BuildingStock.CollectiveHousing.Gauguin.GauguinZones.ZoneR2 zoneC2(
    paraMaisonRT(
      PlancherMitoyen(
        n=paraMaisonRT.PlancherMitoyen.n,
        m=paraMaisonRT.PlancherMitoyen.m,
        e=paraMaisonRT.PlancherMitoyen.e,
        mat=paraMaisonRT.PlancherMitoyen.mat,
        positionIsolant=paraMaisonRT.PlancherMitoyen.positionIsolant),
      PlafondMitoyen(
        n=paraMaisonRT.PlafondMitoyen.n,
        m=paraMaisonRT.PlafondMitoyen.m,
        e=paraMaisonRT.PlafondMitoyen.e,
        mat=paraMaisonRT.PlafondMitoyen.mat,
        positionIsolant=paraMaisonRT.PlafondMitoyen.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        e=paraMaisonRT.Porte.e,
        mat=paraMaisonRT.Porte.mat,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        e=paraMaisonRT.PorteInt.e,
        mat=paraMaisonRT.PorteInt.mat,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      MurExt(
        n=paraMaisonRT.MurExt.n,
        m=paraMaisonRT.MurExt.m,
        e=paraMaisonRT.MurExt.e,
        mat=paraMaisonRT.MurExt.mat,
        positionIsolant=paraMaisonRT.MurExt.positionIsolant),
      MurMitoyen(
        n=paraMaisonRT.MurMitoyen.n,
        m=paraMaisonRT.MurMitoyen.m,
        e=paraMaisonRT.MurMitoyen.e,
        mat=paraMaisonRT.MurMitoyen.mat,
        positionIsolant=paraMaisonRT.MurMitoyen.positionIsolant),
      MurPalier(
        n=paraMaisonRT.MurPalier.n,
        m=paraMaisonRT.MurPalier.m,
        e=paraMaisonRT.MurPalier.e,
        mat=paraMaisonRT.MurPalier.mat,
        positionIsolant=paraMaisonRT.MurPalier.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        e=paraMaisonRT.Cloisons.e,
        mat=paraMaisonRT.Cloisons.mat,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      PlafondImmeuble(
        n=paraMaisonRT.PlafondImmeuble.n,
        m=paraMaisonRT.PlafondImmeuble.m,
        e=paraMaisonRT.PlafondImmeuble.e,
        mat=paraMaisonRT.PlafondImmeuble.mat,
        positionIsolant=paraMaisonRT.PlafondImmeuble.positionIsolant),
      PlancherImmeuble(
        n=paraMaisonRT.PlancherImmeuble.n,
        m=paraMaisonRT.PlancherImmeuble.m,
        e=paraMaisonRT.PlancherImmeuble.e,
        mat=paraMaisonRT.PlancherImmeuble.mat,
        positionIsolant=paraMaisonRT.PlancherImmeuble.positionIsolant),
      MurCage(
        n=paraMaisonRT.MurCage.n,
        m=paraMaisonRT.MurCage.m,
        e=paraMaisonRT.MurCage.e,
        mat=paraMaisonRT.MurCage.mat,
        positionIsolant=paraMaisonRT.MurCage.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        e=paraMaisonRT.Refends.e,
        mat=paraMaisonRT.Refends.mat,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsExtHor=paraMaisonRT.hsExtHor,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      ValeursKPlafond=paraMaisonRT.ValeursKPlafond,
      TauPontsPlafond=paraMaisonRT.TauPontsPlafond,
      ValeursKPlancher=paraMaisonRT.ValeursKPlancher,
      TauPontsPlancher=paraMaisonRT.TauPontsPlancher,
      PontsTh_Generique=paraMaisonRT.PontsTh_Generique,
      PontsTh_Bas=paraMaisonRT.PontsTh_Bas,
      PontsTh_Haut=paraMaisonRT.PontsTh_Haut,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bPlafond=paraMaisonRT.bPlafond),
    EmplacementAppartement=EmplacementAppartement,
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    QVin=QVin,
    Tp=Tp,
    InitType=InitType,
    useVolet=useVolet,
    useOuverture=useOuverture,
    useReduction=useReduction,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    r1=r1,
    r2=r2,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.LongueursPontsC2,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{-12,14},{24,48}})));

    BuildSysPro.BuildingStock.CollectiveHousing.Gauguin.GauguinZones.ZoneR3 zoneC3(
    paraMaisonRT(
      PlancherMitoyen(
        n=paraMaisonRT.PlancherMitoyen.n,
        m=paraMaisonRT.PlancherMitoyen.m,
        e=paraMaisonRT.PlancherMitoyen.e,
        mat=paraMaisonRT.PlancherMitoyen.mat,
        positionIsolant=paraMaisonRT.PlancherMitoyen.positionIsolant),
      PlafondMitoyen(
        n=paraMaisonRT.PlafondMitoyen.n,
        m=paraMaisonRT.PlafondMitoyen.m,
        e=paraMaisonRT.PlafondMitoyen.e,
        mat=paraMaisonRT.PlafondMitoyen.mat,
        positionIsolant=paraMaisonRT.PlafondMitoyen.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        e=paraMaisonRT.Porte.e,
        mat=paraMaisonRT.Porte.mat,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        e=paraMaisonRT.PorteInt.e,
        mat=paraMaisonRT.PorteInt.mat,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      MurExt(
        n=paraMaisonRT.MurExt.n,
        m=paraMaisonRT.MurExt.m,
        e=paraMaisonRT.MurExt.e,
        mat=paraMaisonRT.MurExt.mat,
        positionIsolant=paraMaisonRT.MurExt.positionIsolant),
      MurMitoyen(
        n=paraMaisonRT.MurMitoyen.n,
        m=paraMaisonRT.MurMitoyen.m,
        e=paraMaisonRT.MurMitoyen.e,
        mat=paraMaisonRT.MurMitoyen.mat,
        positionIsolant=paraMaisonRT.MurMitoyen.positionIsolant),
      MurPalier(
        n=paraMaisonRT.MurPalier.n,
        m=paraMaisonRT.MurPalier.m,
        e=paraMaisonRT.MurPalier.e,
        mat=paraMaisonRT.MurPalier.mat,
        positionIsolant=paraMaisonRT.MurPalier.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        e=paraMaisonRT.Cloisons.e,
        mat=paraMaisonRT.Cloisons.mat,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      PlafondImmeuble(
        n=paraMaisonRT.PlafondImmeuble.n,
        m=paraMaisonRT.PlafondImmeuble.m,
        e=paraMaisonRT.PlafondImmeuble.e,
        mat=paraMaisonRT.PlafondImmeuble.mat,
        positionIsolant=paraMaisonRT.PlafondImmeuble.positionIsolant),
      PlancherImmeuble(
        n=paraMaisonRT.PlancherImmeuble.n,
        m=paraMaisonRT.PlancherImmeuble.m,
        e=paraMaisonRT.PlancherImmeuble.e,
        mat=paraMaisonRT.PlancherImmeuble.mat,
        positionIsolant=paraMaisonRT.PlancherImmeuble.positionIsolant),
      MurCage(
        n=paraMaisonRT.MurCage.n,
        m=paraMaisonRT.MurCage.m,
        e=paraMaisonRT.MurCage.e,
        mat=paraMaisonRT.MurCage.mat,
        positionIsolant=paraMaisonRT.MurCage.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        e=paraMaisonRT.Refends.e,
        mat=paraMaisonRT.Refends.mat,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsExtHor=paraMaisonRT.hsExtHor,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      ValeursKPlafond=paraMaisonRT.ValeursKPlafond,
      TauPontsPlafond=paraMaisonRT.TauPontsPlafond,
      ValeursKPlancher=paraMaisonRT.ValeursKPlancher,
      TauPontsPlancher=paraMaisonRT.TauPontsPlancher,
      PontsTh_Generique=paraMaisonRT.PontsTh_Generique,
      PontsTh_Bas=paraMaisonRT.PontsTh_Bas,
      PontsTh_Haut=paraMaisonRT.PontsTh_Haut,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bPlafond=paraMaisonRT.bPlafond),
    EmplacementAppartement=EmplacementAppartement,
    GLOEXT=GLOEXT,
    CLOintPlancher=CLOintPlancher,
    QVin=QVin,
    Tp=Tp,
    InitType=InitType,
    useVolet=useVolet,
    useOuverture=useOuverture,
    useReduction=useReduction,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    r1=r1,
    r2=r2,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.LongueursPontsC3,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{34,6},{74,52}})));

  BuildSysPro.BuildingStock.CollectiveHousing.Gauguin.GauguinZones.ZoneBathroom zoneSDB(
    paraMaisonRT(
      PlancherMitoyen(
        n=paraMaisonRT.PlancherMitoyen.n,
        m=paraMaisonRT.PlancherMitoyen.m,
        e=paraMaisonRT.PlancherMitoyen.e,
        mat=paraMaisonRT.PlancherMitoyen.mat,
        positionIsolant=paraMaisonRT.PlancherMitoyen.positionIsolant),
      PlafondMitoyen(
        n=paraMaisonRT.PlafondMitoyen.n,
        m=paraMaisonRT.PlafondMitoyen.m,
        e=paraMaisonRT.PlafondMitoyen.e,
        mat=paraMaisonRT.PlafondMitoyen.mat,
        positionIsolant=paraMaisonRT.PlafondMitoyen.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        e=paraMaisonRT.Porte.e,
        mat=paraMaisonRT.Porte.mat,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        e=paraMaisonRT.PorteInt.e,
        mat=paraMaisonRT.PorteInt.mat,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      MurExt(
        n=paraMaisonRT.MurExt.n,
        m=paraMaisonRT.MurExt.m,
        e=paraMaisonRT.MurExt.e,
        mat=paraMaisonRT.MurExt.mat,
        positionIsolant=paraMaisonRT.MurExt.positionIsolant),
      MurMitoyen(
        n=paraMaisonRT.MurMitoyen.n,
        m=paraMaisonRT.MurMitoyen.m,
        e=paraMaisonRT.MurMitoyen.e,
        mat=paraMaisonRT.MurMitoyen.mat,
        positionIsolant=paraMaisonRT.MurMitoyen.positionIsolant),
      MurPalier(
        n=paraMaisonRT.MurPalier.n,
        m=paraMaisonRT.MurPalier.m,
        e=paraMaisonRT.MurPalier.e,
        mat=paraMaisonRT.MurPalier.mat,
        positionIsolant=paraMaisonRT.MurPalier.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        e=paraMaisonRT.Cloisons.e,
        mat=paraMaisonRT.Cloisons.mat,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      PlafondImmeuble(
        n=paraMaisonRT.PlafondImmeuble.n,
        m=paraMaisonRT.PlafondImmeuble.m,
        e=paraMaisonRT.PlafondImmeuble.e,
        mat=paraMaisonRT.PlafondImmeuble.mat,
        positionIsolant=paraMaisonRT.PlafondImmeuble.positionIsolant),
      PlancherImmeuble(
        n=paraMaisonRT.PlancherImmeuble.n,
        m=paraMaisonRT.PlancherImmeuble.m,
        e=paraMaisonRT.PlancherImmeuble.e,
        mat=paraMaisonRT.PlancherImmeuble.mat,
        positionIsolant=paraMaisonRT.PlancherImmeuble.positionIsolant),
      MurCage(
        n=paraMaisonRT.MurCage.n,
        m=paraMaisonRT.MurCage.m,
        e=paraMaisonRT.MurCage.e,
        mat=paraMaisonRT.MurCage.mat,
        positionIsolant=paraMaisonRT.MurCage.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        e=paraMaisonRT.Refends.e,
        mat=paraMaisonRT.Refends.mat,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsExtHor=paraMaisonRT.hsExtHor,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      ValeursKPlafond=paraMaisonRT.ValeursKPlafond,
      TauPontsPlafond=paraMaisonRT.TauPontsPlafond,
      ValeursKPlancher=paraMaisonRT.ValeursKPlancher,
      TauPontsPlancher=paraMaisonRT.TauPontsPlancher,
      PontsTh_Generique=paraMaisonRT.PontsTh_Generique,
      PontsTh_Bas=paraMaisonRT.PontsTh_Bas,
      PontsTh_Haut=paraMaisonRT.PontsTh_Haut,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bPlafond=paraMaisonRT.bPlafond),
    EmplacementAppartement=EmplacementAppartement,
    GLOEXT=GLOEXT,
    QVin=QVin,
    Tp=Tp,
    InitType=InitType,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.LongueursPontsSDB,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{-6,-36},{28,4}})));

    BuildSysPro.BuildingStock.CollectiveHousing.Gauguin.GauguinZones.ZoneWashroom zoneSDE(
    paraMaisonRT(
      PlancherMitoyen(
        n=paraMaisonRT.PlancherMitoyen.n,
        m=paraMaisonRT.PlancherMitoyen.m,
        e=paraMaisonRT.PlancherMitoyen.e,
        mat=paraMaisonRT.PlancherMitoyen.mat,
        positionIsolant=paraMaisonRT.PlancherMitoyen.positionIsolant),
      PlafondMitoyen(
        n=paraMaisonRT.PlafondMitoyen.n,
        m=paraMaisonRT.PlafondMitoyen.m,
        e=paraMaisonRT.PlafondMitoyen.e,
        mat=paraMaisonRT.PlafondMitoyen.mat,
        positionIsolant=paraMaisonRT.PlafondMitoyen.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        e=paraMaisonRT.Porte.e,
        mat=paraMaisonRT.Porte.mat,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        e=paraMaisonRT.PorteInt.e,
        mat=paraMaisonRT.PorteInt.mat,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      MurExt(
        n=paraMaisonRT.MurExt.n,
        m=paraMaisonRT.MurExt.m,
        e=paraMaisonRT.MurExt.e,
        mat=paraMaisonRT.MurExt.mat,
        positionIsolant=paraMaisonRT.MurExt.positionIsolant),
      MurMitoyen(
        n=paraMaisonRT.MurMitoyen.n,
        m=paraMaisonRT.MurMitoyen.m,
        e=paraMaisonRT.MurMitoyen.e,
        mat=paraMaisonRT.MurMitoyen.mat,
        positionIsolant=paraMaisonRT.MurMitoyen.positionIsolant),
      MurPalier(
        n=paraMaisonRT.MurPalier.n,
        m=paraMaisonRT.MurPalier.m,
        e=paraMaisonRT.MurPalier.e,
        mat=paraMaisonRT.MurPalier.mat,
        positionIsolant=paraMaisonRT.MurPalier.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        e=paraMaisonRT.Cloisons.e,
        mat=paraMaisonRT.Cloisons.mat,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      PlafondImmeuble(
        n=paraMaisonRT.PlafondImmeuble.n,
        m=paraMaisonRT.PlafondImmeuble.m,
        e=paraMaisonRT.PlafondImmeuble.e,
        mat=paraMaisonRT.PlafondImmeuble.mat,
        positionIsolant=paraMaisonRT.PlafondImmeuble.positionIsolant),
      PlancherImmeuble(
        n=paraMaisonRT.PlancherImmeuble.n,
        m=paraMaisonRT.PlancherImmeuble.m,
        e=paraMaisonRT.PlancherImmeuble.e,
        mat=paraMaisonRT.PlancherImmeuble.mat,
        positionIsolant=paraMaisonRT.PlancherImmeuble.positionIsolant),
      MurCage(
        n=paraMaisonRT.MurCage.n,
        m=paraMaisonRT.MurCage.m,
        e=paraMaisonRT.MurCage.e,
        mat=paraMaisonRT.MurCage.mat,
        positionIsolant=paraMaisonRT.MurCage.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        e=paraMaisonRT.Refends.e,
        mat=paraMaisonRT.Refends.mat,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsExtHor=paraMaisonRT.hsExtHor,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      ValeursKPlafond=paraMaisonRT.ValeursKPlafond,
      TauPontsPlafond=paraMaisonRT.TauPontsPlafond,
      ValeursKPlancher=paraMaisonRT.ValeursKPlancher,
      TauPontsPlancher=paraMaisonRT.TauPontsPlancher,
      PontsTh_Generique=paraMaisonRT.PontsTh_Generique,
      PontsTh_Bas=paraMaisonRT.PontsTh_Bas,
      PontsTh_Haut=paraMaisonRT.PontsTh_Haut,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bPlafond=paraMaisonRT.bPlafond),
    EmplacementAppartement=EmplacementAppartement,
    GLOEXT=GLOEXT,
    QVin=QVin,
    Tp=Tp,
    InitType=InitType,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.LongueursPontsSDE,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{42,-36},{76,4}})));

  BuildSysPro.BuildingStock.CollectiveHousing.Gauguin.GauguinZones.ZoneEntrance zoneEntree(
    paraMaisonRT(
      PlancherMitoyen(
        n=paraMaisonRT.PlancherMitoyen.n,
        m=paraMaisonRT.PlancherMitoyen.m,
        e=paraMaisonRT.PlancherMitoyen.e,
        mat=paraMaisonRT.PlancherMitoyen.mat,
        positionIsolant=paraMaisonRT.PlancherMitoyen.positionIsolant),
      PlafondMitoyen(
        n=paraMaisonRT.PlafondMitoyen.n,
        m=paraMaisonRT.PlafondMitoyen.m,
        e=paraMaisonRT.PlafondMitoyen.e,
        mat=paraMaisonRT.PlafondMitoyen.mat,
        positionIsolant=paraMaisonRT.PlafondMitoyen.positionIsolant),
      Porte(
        n=paraMaisonRT.Porte.n,
        m=paraMaisonRT.Porte.m,
        e=paraMaisonRT.Porte.e,
        mat=paraMaisonRT.Porte.mat,
        positionIsolant=paraMaisonRT.Porte.positionIsolant),
      PorteInt(
        n=paraMaisonRT.PorteInt.n,
        m=paraMaisonRT.PorteInt.m,
        e=paraMaisonRT.PorteInt.e,
        mat=paraMaisonRT.PorteInt.mat,
        positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
      MurExt(
        n=paraMaisonRT.MurExt.n,
        m=paraMaisonRT.MurExt.m,
        e=paraMaisonRT.MurExt.e,
        mat=paraMaisonRT.MurExt.mat,
        positionIsolant=paraMaisonRT.MurExt.positionIsolant),
      MurMitoyen(
        n=paraMaisonRT.MurMitoyen.n,
        m=paraMaisonRT.MurMitoyen.m,
        e=paraMaisonRT.MurMitoyen.e,
        mat=paraMaisonRT.MurMitoyen.mat,
        positionIsolant=paraMaisonRT.MurMitoyen.positionIsolant),
      MurPalier(
        n=paraMaisonRT.MurPalier.n,
        m=paraMaisonRT.MurPalier.m,
        e=paraMaisonRT.MurPalier.e,
        mat=paraMaisonRT.MurPalier.mat,
        positionIsolant=paraMaisonRT.MurPalier.positionIsolant),
      Cloisons(
        n=paraMaisonRT.Cloisons.n,
        m=paraMaisonRT.Cloisons.m,
        e=paraMaisonRT.Cloisons.e,
        mat=paraMaisonRT.Cloisons.mat,
        positionIsolant=paraMaisonRT.Cloisons.positionIsolant),
      PlafondImmeuble(
        n=paraMaisonRT.PlafondImmeuble.n,
        m=paraMaisonRT.PlafondImmeuble.m,
        e=paraMaisonRT.PlafondImmeuble.e,
        mat=paraMaisonRT.PlafondImmeuble.mat,
        positionIsolant=paraMaisonRT.PlafondImmeuble.positionIsolant),
      PlancherImmeuble(
        n=paraMaisonRT.PlancherImmeuble.n,
        m=paraMaisonRT.PlancherImmeuble.m,
        e=paraMaisonRT.PlancherImmeuble.e,
        mat=paraMaisonRT.PlancherImmeuble.mat,
        positionIsolant=paraMaisonRT.PlancherImmeuble.positionIsolant),
      MurCage(
        n=paraMaisonRT.MurCage.n,
        m=paraMaisonRT.MurCage.m,
        e=paraMaisonRT.MurCage.e,
        mat=paraMaisonRT.MurCage.mat,
        positionIsolant=paraMaisonRT.MurCage.positionIsolant),
      Refends(
        n=paraMaisonRT.Refends.n,
        m=paraMaisonRT.Refends.m,
        e=paraMaisonRT.Refends.e,
        mat=paraMaisonRT.Refends.mat,
        positionIsolant=paraMaisonRT.Refends.positionIsolant),
      alphaExt=paraMaisonRT.alphaExt,
      eps=paraMaisonRT.eps,
      hsExtVert=paraMaisonRT.hsExtVert,
      hsIntVert=paraMaisonRT.hsIntVert,
      hsExtHor=paraMaisonRT.hsExtHor,
      hsIntHorHaut=paraMaisonRT.hsIntHorHaut,
      hsIntHorBas=paraMaisonRT.hsIntHorBas,
      UvitrageAF=paraMaisonRT.UvitrageAF,
      UvitrageSF=paraMaisonRT.UvitrageSF,
      transmissionMenuiserieFenetres=paraMaisonRT.transmissionMenuiserieFenetres,
      eps_vitrage=paraMaisonRT.eps_vitrage,
      renouvAir=paraMaisonRT.renouvAir,
      ValeursK=paraMaisonRT.ValeursK,
      TauPonts=paraMaisonRT.TauPonts,
      ValeursKPlafond=paraMaisonRT.ValeursKPlafond,
      TauPontsPlafond=paraMaisonRT.TauPontsPlafond,
      ValeursKPlancher=paraMaisonRT.ValeursKPlancher,
      TauPontsPlancher=paraMaisonRT.TauPontsPlancher,
      PontsTh_Generique=paraMaisonRT.PontsTh_Generique,
      PontsTh_Bas=paraMaisonRT.PontsTh_Bas,
      PontsTh_Haut=paraMaisonRT.PontsTh_Haut,
      bLNC=paraMaisonRT.bLNC,
      bPlancher=paraMaisonRT.bPlancher,
      bPlafond=paraMaisonRT.bPlafond),
    EmplacementAppartement=EmplacementAppartement,
    GLOEXT=GLOEXT,
    QVin=QVin,
    Tp=Tp,
    InitType=InitType,
    G_ponts=BuildSysPro.BuildingStock.Utilities.Functions.CalculGThermalBridges(
        ValeursK=paraMaisonRT.ValeursK,
        LongueursPonts=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.LongueursPontsEntree,
        TauPonts=paraMaisonRT.TauPonts))
    annotation (Placement(transformation(extent={{-12,-76},{42,-22}})));

// Internal vertical walls
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonSejourCuisine(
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
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegSejourCuisine)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=0,
        origin={6.75,-95.25})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonSejourEntree(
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
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegEntreeSejour)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=0,
        origin={-7.25,-71.25})));
   BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall RefendChambre1Sejour(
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
     S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_MurRefendC1Sejour)
     annotation (Placement(transformation(
         extent={{-2.75,-2.75},{2.75,2.75}},
         rotation=90,
         origin={-61.25,-59.25})));
    BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonChambre1Entree(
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
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegEntreeC1)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=0,
        origin={-21.25,-33.25})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall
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
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegC1C2)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=0,
        origin={-21.25,12.75})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonChambre2SDB(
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
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegC2SDB)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=-90,
        origin={12.75,-5.25})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonChambre2Entree(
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
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegEntreeC2)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=-90,
        origin={-3.25,-17.25})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonEntreeSDB(
    ParoiInterne=true,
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
    RadInterne=false,
    RadExterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegEntreeSDB)
    annotation (Placement(transformation(
        extent={{2.75,-2.75},{-2.75,2.75}},
        rotation=0,
        origin={2.75,-43.25})));
   BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall RefendEntreeSDB(
    ParoiInterne=true,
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
    RadInterne=false,
    RadExterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_MurRefendSDBEntree)
    annotation (Placement(transformation(
        extent={{2.75,-2.75},{-2.75,2.75}},
        rotation=90,
        origin={12.75,-43.25})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonCuisineEntree(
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
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegEntreeCuisine)
    annotation (Placement(transformation(
        extent={{2.75,-2.75},{-2.75,2.75}},
        rotation=-90,
        origin={42.75,-65.25})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonChambre2Chambre3(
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
    RadInterne=not CLOintPlancher,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegC2C3)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=0,
        origin={32.75,6.75})));
    BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonChambre3SDB(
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
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegC3SDB)
    annotation (Placement(transformation(
        extent={{2.75,-2.75},{-2.75,2.75}},
        rotation=0,
        origin={32.75,-9.25})));
    BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonChambre3SDE(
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
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegC3SDE)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=-90,
        origin={60.75,-5.25})));
    BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall CloisonChambre3Entree(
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
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_CloisonLegEntreeC3)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=-90,
        origin={34.75,-23.25})));
    BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall RefendSDEEntree(
    ParoiInterne=true,
    RadExterne=false,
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
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_MurRefendSDEEntree)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=-90,
        origin={32.75,-43.25})));
// Components for LW/SW radiations
public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_sky if                     GLOEXT==true
    annotation (Placement(transformation(extent={{88,88},{108,108}}),
        iconTransformation(extent={{90,50},{110,70}})));

// Base components
Modelica.Blocks.Interfaces.RealInput G[10]
    "DIFH, DIRN, DIRH, GLOH, t0, CosDir[1:3], solar azimuth angle, solar elevation angle"
      annotation (Placement(transformation(extent={{-138,94},{-98,134}}),
        iconTransformation(extent={{-138,94},{-98,134}})));
protected
  BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXzone fLUXzone(beta=beta)
    annotation (Placement(transformation(extent={{-76,104},{-56,124}})));

  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PorteSejourEntree(
    ParoiInterne=true,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=BuildSysPro.Utilities.Types.InitCond.SteadyState,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_PorteIntEntreeSejour)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=0,
        origin={-7.25,-63.25})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PorteCuisineEntree(
    ParoiInterne=true,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_PorteIntEntreeCuisine)
    annotation (Placement(transformation(
        extent={{2.75,-2.75},{-2.75,2.75}},
        rotation=-90,
        origin={50.75,-65.25})));
   BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PorteCuisineSejour(
    ParoiInterne=true,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    RadInterne=not CLOintPlancher,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_PorteIntSejourCuisine)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=0,
        origin={6.75,-85.25})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PorteChambre1Entree(
    ParoiInterne=true,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_PorteIntEntreeC1)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=0,
        origin={-21.25,-43.25})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PorteChambre2Entree(
    ParoiInterne=true,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_PorteIntEntreeC2)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=-90,
        origin={-11.25,-17.25})));
      BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PorteChambre3Entree(
    ParoiInterne=true,
    RadExterne=not CLOintPlancher,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    RadInterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_PorteIntEntreeC3)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=-90,
        origin={42.75,-23.25})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PorteEntreeSDB(
    ParoiInterne=true,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    RadInterne=false,
    RadExterne=false,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_PorteIntEntreeSDB)
    annotation (Placement(transformation(
        extent={{2.75,-2.75},{-2.75,2.75}},
        rotation=0,
        origin={2.75,-33.25})));
    BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PorteChambre3SDE(
    ParoiInterne=true,
    Tp=Tp,
    InitType=InitType,
    hs_ext=paraMaisonRT.hsIntVert,
    hs_int=paraMaisonRT.hsIntVert,
    caracParoi(
      n=paraMaisonRT.PorteInt.n,
      m=paraMaisonRT.PorteInt.m,
      e=paraMaisonRT.PorteInt.e,
      mat=paraMaisonRT.PorteInt.mat,
      positionIsolant=paraMaisonRT.PorteInt.positionIsolant),
    RadInterne=false,
    RadExterne=not CLOintPlancher,
    S=BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing.SettingsGauguin.Surf_PorteIntSDEC3)
    annotation (Placement(transformation(
        extent={{-2.75,-2.75},{2.75,2.75}},
        rotation=0,
        origin={46.75,-13.25})));
public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext annotation (
      Placement(transformation(extent={{88,108},{108,128}}), iconTransformation(
          extent={{90,78},{110,98}})));
Modelica.Blocks.Interfaces.RealInput RenouvAir if         QVin==true "[m3/h]"
    annotation (Placement(transformation(extent={{-140,-100},{-100,-60}}),
        iconTransformation(extent={{-140,-100},{-100,-60}})));

  Modelica.Blocks.Interfaces.RealInput V[2] if useOuverture
    "Wind speed (m/s) and  direction (from 0° - North, 90° - East, 180° - South, 270 ° - West)"
    annotation (Placement(transformation(extent={{-138,54},{-98,94}}),
        iconTransformation(extent={{-138,54},{-98,94}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b T_int_common
    "Temperature of adjacent housings" annotation (Placement(transformation(
          extent={{96,78},{104,86}}),  iconTransformation(extent={{94,34},{102,42}})));

  Modelica.Blocks.Interfaces.BooleanInput ouvertureSejour[1] if   useOuverture
    "Opening of south windows"           annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-44,138}), iconTransformation(extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={-39,113})));
  Modelica.Blocks.Interfaces.BooleanInput ouvertureCuisine[1] if  useOuverture
    "Opening of south windows"     annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-24,138}), iconTransformation(
        extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={-15,113})));
  Modelica.Blocks.Interfaces.BooleanInput ouvertureChambre1[1] if useOuverture
    "Opening of north windows"
    annotation (Placement(transformation(extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-4,138}),
        iconTransformation(extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={9,113})));
  Modelica.Blocks.Interfaces.BooleanInput ouvertureChambre2[1] if useOuverture
    "Opening of north windows"    annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={16,138}),iconTransformation(extent={{5,-5},{-5,5}},
        rotation=90,
        origin={63,113})));
  Modelica.Blocks.Interfaces.BooleanInput ouvertureChambre3[1] if useOuverture
    "Opening of north windows"    annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={34,138}),iconTransformation(extent={{5,-5},{-5,5}},
        rotation=90,
        origin={37,113})));
  Modelica.Blocks.Interfaces.RealInput fermetureSejour[1] if useVolet
    "Closing of south shutters"
    annotation (Placement(transformation(extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-34,138}),
        iconTransformation(extent={{-5,-5},{5,5}},
        rotation=-90,
        origin={-29,113})));
  Modelica.Blocks.Interfaces.RealInput fermetureCuisine[1] if
                                                             useVolet
    "Closing of south shutters"  annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={-14,138}), iconTransformation(
        extent={{5,-5},{-5,5}},
        rotation=90,
        origin={-5,113})));
  Modelica.Blocks.Interfaces.RealInput fermetureChambre1[1] if
                                                             useVolet
    "Closing of north shutters"  annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={6,138}),   iconTransformation(
        extent={{5,-5},{-5,5}},
        rotation=90,
        origin={19,113})));
  Modelica.Blocks.Interfaces.RealInput fermetureChambre2[1] if
                                                             useVolet
    "Closing of north shutters" annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={26,138}), iconTransformation(extent={{5,-5},{-5,5}},
        rotation=90,
        origin={73,113})));
  Modelica.Blocks.Interfaces.RealInput fermetureChambre3[1] if
                                                             useVolet
    "Closing of north shutters" annotation (Placement(transformation(
        extent={{-6,-6},{6,6}},
        rotation=-90,
        origin={42,138}), iconTransformation(extent={{5,-5},{-5,5}},
        rotation=90,
        origin={47,113})));

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_living
    annotation (Placement(transformation(extent={{-66,-142},{-56,-132}}),
        iconTransformation(extent={{-24,-42},{-16,-34}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_kitchen
    annotation (Placement(transformation(extent={{-46,-142},{-36,-132}}),
        iconTransformation(extent={{56,-32},{64,-24}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_room1
    annotation (Placement(transformation(extent={{-26,-142},{-16,-132}}),
        iconTransformation(extent={{-50,68},{-42,76}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_room2
    annotation (Placement(transformation(extent={{-6,-142},{4,-132}}),
        iconTransformation(extent={{6,70},{14,78}})));
   BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_room3
    annotation (Placement(transformation(extent={{10,-142},{20,-132}}),
        iconTransformation(extent={{56,72},{64,80}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_bathroom
    annotation (Placement(transformation(extent={{26,-142},{36,-132}}),
        iconTransformation(extent={{6,42},{14,50}})));
   BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_washroom
    annotation (Placement(transformation(extent={{44,-142},{54,-132}}),
        iconTransformation(extent={{56,36},{64,44}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_entrance
    annotation (Placement(transformation(extent={{58,-142},{68,-132}}),
        iconTransformation(extent={{56,2},{64,10}})));
  BuildSysPro.BoundaryConditions.Weather.ZoneWind vENTzone(beta=beta) if
                                                                  useOuverture
    annotation (Placement(transformation(extent={{-78,76},{-58,96}})));
equation

if CLOintPlancher == false then
  connect(zoneSejour.FLUXcloisonCuisine, CloisonSejourCuisine.FluxAbsExt)
    annotation (Line(points={{-18.24,-80.5455},{-2,-80.5455},{-2,-93.875},{5.925,-93.875}},  color={0,0,127},visible=false));
  connect(zoneCuisine.FLUXcloisonSejour, CloisonSejourCuisine.FluxAbsInt)
    annotation (Line(points={{42.2,-92.3818},{12,-92.3818},{12,-93.875},{7.575,-93.875}},
                                                                                        color={0,0,127},visible=false));
  connect(zoneSejour.FLUXporteCuisine, PorteCuisineSejour.FluxAbsExt)
    annotation (Line(points={{-18.24,-87.4182},{-2,-87.4182},{-2,-84},{5.925,-84},{5.925,-83.875}},   color={0,0,127},visible=false));
  connect(zoneCuisine.FLUXporteSejour, PorteCuisineSejour.FluxAbsInt)
    annotation (Line(points={{42.5,-98.6},{14,-98.6},{14,-83.875},{7.575,-83.875}},
                                                                                  color={0,0,127},visible=false));
  connect(zoneSejour.FLUXRefend, RefendChambre1Sejour.FluxAbsExt)
    annotation (Line(points={{-61.92,-66.8},{-62.625,-66.8},{-62.625,-60.075}},color={0,0,127},visible=false));
  connect(zoneC1.FLUXRefend, RefendChambre1Sejour.FluxAbsInt)
    annotation (Line(points={{-50.4,-44.7273},{-50.4,-50},{-62.625,-50},{-62.625,-58.425}},
                                                                                     color={0,0,127},visible=false));
  connect(zoneSejour.FLUXcloisonEntree, CloisonSejourEntree.FluxAbsExt)
    annotation (Line(points={{-18.24,-99.6909},{-14,-99.6909},{-14,-69.875},{-8.075,-69.875}},  color={0,0,127},visible=false));
  connect(zoneSejour.FLUXporteEntree, PorteSejourEntree.FluxAbsExt)
    annotation (Line(points={{-18.24,-93.8},{-16,-93.8},{-16,-61.875},{-8.075,-61.875}},  color={0,0,127},visible=false));
  connect(zoneCuisine.FLUXporteEntree, PorteCuisineEntree.FluxAbsExt)
    annotation (Line(points={{46.7,-80.2909},{46.7,-58},{52.125,-58},{52.125,-66.075}},         color={0,0,127},visible=false));
  connect(zoneCuisine.FLUXcloisonEntree, CloisonCuisineEntree.FluxAbsExt)
    annotation (Line(points={{63.2,-80.2909},{63.2,-78},{44,-78},{44,-66.075},{44.125,-66.075}},
                                                                                  color={0,0,127},visible=false));
  connect(zoneC1.FLUXcloisonC2, CloisonChambre1Chambre2.FluxAbsExt)
    annotation (Line(points={{-38,-28},{-28,-28},{-28,12},{-22.075,12},{-22.075,14.125}},
                                                                                  color={0,0,127},visible=false));
  connect(zoneC1.FLUXporteEntree, CloisonChambre1Entree.FluxAbsExt)
    annotation (Line(points={{-38,-33.0909},{-30.0551,-33.0909},{-30.0551,-31.875},{-22.075,-31.875}}, color={0,0,127},visible=false));
  connect(zoneC1.FLUXcloisonEntree, PorteChambre1Entree.FluxAbsExt)
    annotation (Line(points={{-38,-38.5455},{-26,-38.5455},{-26,-41.875},{-22.075,-41.875}}, color={0,0,127},visible=false));
  connect(zoneC2.FLUXcloisonChambre1, CloisonChambre1Chambre2.FluxAbsInt)
    annotation (Line(points={{-6.6,31},{-20.425,31},{-20.425,14.125}},  color={0,0,127},visible=false));
  connect(zoneC2.FLUXcloisonEntree, CloisonChambre2Entree.FluxAbsExt)
    annotation (Line(points={{0.24,18.6364},{2,18.6364},{2,16},{-2,16},{-2,-16.425},{-1.875,-16.425}},
                                                                                      color={0,0,127},visible=false));
  connect(zoneC2.FLUXporteEntree, PorteChambre2Entree.FluxAbsExt)
    annotation (Line(points={{4.92,18.6364},{8,18.6364},{8,14},{-10,14},{-10,-16.425},{-9.875,-16.425}},
                                                                                        color={0,0,127},visible=false));
  connect(zoneC2.FLUXcloisonSDB, CloisonChambre2SDB.FluxAbsExt)
    annotation (Line(points={{13.2,18.6364},{14.125,18.6364},{14.125,-4.425}},
                                                                            color={0,0,127},visible=false));
  connect(zoneC2.FLUXcloisonChambre3, CloisonChambre2Chambre3.FluxAbsExt)
    annotation (Line(points={{20.04,31},{30,31},{30,8},{31.925,8},{31.925,8.125}},    color={0,0,127},visible=false));
  connect(zoneC3.FLUXcloisonChambre2, CloisonChambre2Chambre3.FluxAbsInt)
    annotation (Line(points={{42,26.4909},{42,26},{36,26},{36,8.125},{33.575,8.125}},
                                                                            color={0,0,127},visible=false));
  connect(zoneC3.FLUXcloisonSDE, CloisonChambre3SDE.FluxAbsExt)
    annotation (Line(points={{64,6},{64,-2},{62.125,-2},{62.125,-4.425}},  color={0,0,127},visible=false));
  connect(zoneC3.FLUXporteSDE, PorteChambre3SDE.FluxAbsExt)
    annotation (Line(points={{60,6},{54,6},{54,-11.875},{45.925,-11.875}},
                                                                         color={0,0,127},visible=false));
  connect(zoneC3.FLUXcloisonEntree, CloisonChambre3Entree.FluxAbsExt)
    annotation (Line(points={{50.4,5.58182},{50.4,-8.2091},{36.125,-8.2091},{36.125,-22.425}},
                                                                                            color={0,0,127},visible=false));
  connect(zoneC3.FLUXporteEntree, PorteChambre3Entree.FluxAbsExt)
    annotation (Line(points={{46.4,5.58182},{44,5.58182},{44,-22.425},{44.125,-22.425}},
                                                                                       color={0,0,127},visible=false));
  connect(zoneC3.FLUXcloisonSDB, CloisonChambre3SDB.FluxAbsExt)
    annotation (Line(points={{41.6,12.2727},{38,12.2727},{38,-7.875},{33.575,-7.875}},
                                                                                   color={0,0,127},visible=false));
end if;
if GLOEXT==true then
  connect(zoneC2.T_sky, T_sky) annotation (Line(points={{18.6,42.1273},{18.6,56},{78,56},{78,98},{98,98}},
                                                                                           color={191,0,0}));
  connect(zoneC3.T_sky, T_sky) annotation (Line(points={{68,44.8909},{68,58},{78,58},{78,98},{98,98}},
                                                                                       color={191,0,0}));
//   if EmplacementHaut or EmplacementEst then
//   connect(zoneSDE.T_sky, T_sky) annotation (Line(points={{74.3,-19.6364},{80,-19.6364},{80,98},{98,98}}, color={191,0,0}));
//   connect(zoneEntree.T_sky, T_sky) annotation (Line(points={{28.5,-70.6},{28.5,-118},{78,-118},{78,98},{98,98}},
//                                                                                                              color={191,0,0}));
//   end if;
  if EmplacementHaut then
  connect(zoneSDB.T_sky, T_sky) annotation (Line(points={{26.3,-19.6364},{26.3,-20},{78,-20},{78,98},{98,98}},
                                                                                             color={191,0,0}));
  end if;
  connect(zoneC1.T_sky, T_sky) annotation (Line(points={{-38.8,-18.9091},{-38.8,64},{82,64},{82,98},{98,98}},
                                                                                          color={191,0,0}));
  connect(zoneCuisine.T_sky, T_sky) annotation (Line(points={{63.5,-73.7273},{80,-73.7273},{80,98},{98,98}}, color={191,0,0}));
  connect(zoneSejour.T_sky, T_sky)
    annotation (Line(points={{-24.4,-73.1818},{-24.4,-64},{-24,-64},{-24,-54},{-94,-54},{-94,64},{78,64},{78,98},{98,98}},
                                                                                       color={191,0,0}));
end if;

  connect(G, fLUXzone.G) annotation (Line(points={{-118,114},{-76.3,114.5}}, color={0,0,127}));

if QVin==true then
  connect(RenouvAir, zoneC2.RenouvAir)
    annotation (Line(points={{-120,-80},{-84,-80},{-84,54},{14.1,54},{14.1,38.5727}},
                                                                                    color={0,0,127}));
  connect(RenouvAir, zoneC3.RenouvAir)
    annotation (Line(points={{-120,-80},{-84,-80},{-84,54},{49.4,54},{49.4,40.9182}},
                                                                                    color={0,0,127}));
  connect(RenouvAir, zoneC1.RenouvAir) annotation (Line(points={{-120,-80},{-84,-80},{-84,-30},{-65,-30}},
                                                                                                         color={0,0,127}));
  connect(RenouvAir, zoneSDB.RenouvAir)
    annotation (Line(points={{-120,-80},{-84,-80},{-84,52},{78,52},{78,-25.2727},{4.71,-25.2727}}, color={0,0,127}));
  connect(RenouvAir, zoneSDE.RenouvAir)
    annotation (Line(points={{-120,-80},{-84,-80},{-84,54},{82,54},{82,-40},{52.71,-40},{52.71,-25.2727}},
                                                                                                         color={0,0,127}));
  connect(RenouvAir, zoneEntree.RenouvAir)
    annotation (Line(points={{-120,-80},{-84,-80},{-84,54},{82,54},{82,-40},{30,-40},{30,-43},{27.96,-43}},
                                                                                                          color={0,0,127}));
  connect(RenouvAir, zoneSejour.RenouvAir)
    annotation (Line(points={{-120,-80},{-84,-80},{-84,-89.1364},{-67.24,-89.1364}},
                                                                                   color={0,0,127}));
  connect(RenouvAir, zoneCuisine.RenouvAir)
    annotation (Line(points={{-120,-80},{-84,-80},{-84,-115.154},{82,-115.154},{82,-78},{50,-78},{50,-81.1545},{49.55,-81.1545}},
                                                                                  color={0,0,127}));
end if;
if useOuverture then
  connect(ouvertureCuisine[1], zoneCuisine.ouvertureFenetres[1])
    annotation (Line(points={{-24,138},{-24,58},{84,58},{84,-112},{45.65,-112},{45.65,-108.791}},
                                                                                                color={255,0,255}));
  connect(ouvertureSejour[1], zoneSejour.ouvertureFenetres[1])
    annotation (Line(points={{-44,138},{-44,58},{-88,58},{-88,-110},{-44,-110},{-44,-108.282},{-43.72,-108.282}},
                                                                                            color={255,0,255}));
  connect(ouvertureChambre1[1], zoneC1.ouvertureFenetres[1])
    annotation (Line(points={{-4,138},{-4,58},{-51.4,58},{-51.4,-13.6364}}, color={255,0,255}));
  connect(ouvertureChambre2[1], zoneC2.ouvertureFenetres[1])
    annotation (Line(points={{16,138},{16,58},{5.82,58},{5.82,38.5727}}, color={255,0,255}));
  connect(ouvertureChambre3[1], zoneC3.ouvertureFenetres[1])
    annotation (Line(points={{34,138},{34,58},{59,58},{59,40.9182}}, color={255,0,255}));
end if;
if useVolet then
  connect(fermetureSejour[1], zoneSejour.fermetureVolets[1])
    annotation (Line(points={{-34,138},{-34,60},{-90,60},{-90,-112},{-34.76,-112},{-34.76,-108.282}},
                                                                                                    color={0,0,127}));
  connect(fermetureCuisine[1], zoneCuisine.fermetureVolets[1])
    annotation (Line(points={{-14,138},{-14,60},{86,60},{86,-114},{47.75,-114},{47.75,-108.791}},
                                                                                                color={0,0,127}));
  connect(fermetureChambre1[1], zoneC1.fermetureVolets[1])
    annotation (Line(points={{6,138},{6,60},{-48.2,60},{-48.2,-13.6364}}, color={0,0,127}));
  connect(fermetureChambre2[1], zoneC2.fermetureVolets[1])
    annotation (Line(points={{26,138},{26,60},{8.34,60},{8.34,38.5727}}, color={0,0,127}));
  connect(fermetureChambre3[1], zoneC3.fermetureVolets[1])
    annotation (Line(points={{42,138},{42,60},{62,60},{62,48},{61.8,48},{61.8,40.9182}}, color={0,0,127}));
end if;

  connect(fLUXzone.FluxIncExtRoof, zoneC2.FluxIncExtRoof)
    annotation (Line(points={{-55,122.4},{-2,122.4},{-2,62},{-7.32,62},{-7.32,39.1909}},
                                                                    color={255,192,1}));
  connect(fLUXzone.FluxIncExtNorth, zoneC2.FluxIncExtNorth)
    annotation (Line(points={{-55,118.2},{-2,118.2},{-2,62},{-3.36,62},{-3.36,39.1909}},
                                                                      color={255,192,1}));
  connect(fLUXzone.FluxIncExtRoof, zoneC3.FluxIncExtRoof)
    annotation (Line(points={{-55,122.4},{-2,122.4},{-2,62},{40.8,62},{40.8,43.0091}},
                                                                color={255,192,1}));
  connect(fLUXzone.FluxIncExtNorth, zoneC3.FluxIncExtNorth)
    annotation (Line(points={{-55,118.2},{-2,118.2},{-2,62},{45.2,62},{45.2,43.0091}},
                                                                    color={255,192,1}));
  connect(fLUXzone.FluxIncExtEast, zoneC3.FluxIncExtEast)
    annotation (Line(points={{-55,110.4},{-2,110.4},{-2,62},{88,62},{88,37.1545},{67.6,37.1545}},
                                                                                  color={255,192,1}));
  connect(fLUXzone.FluxIncExtRoof, zoneSDB.FluxIncExtRoof)
    annotation (Line(points={{-55,122.4},{-2,122.4},{-2,62},{90,62},{90,-4.90909},{25.96,-4.90909}},
                                                                                     color={255,192,1}));
  connect(fLUXzone.FluxIncExtRoof, zoneSDE.FluxIncExtRoof)
    annotation (Line(points={{-55,122.4},{-2,122.4},{-2,62},{88,62},{88,-3.45455},{73.96,-3.45455}},
                                                                                     color={255,192,1}));
  connect(fLUXzone.FluxIncExtEast, zoneSDE.FluxIncExtEast)
    annotation (Line(points={{-55,110.4},{-2,110.4},{-2,62},{88,62},{88,-7.09091},{73.96,-7.09091}},
                                                                                     color={255,192,1}));
  connect(fLUXzone.FluxIncExtRoof, zoneEntree.FluxIncExtRoof)
    annotation (Line(points={{-55,122.4},{-2,122.4},{-2,62},{88,62},{88,-57.1},{37.68,-57.1}},
                                                                               color={255,192,1}));
  connect(fLUXzone.FluxIncExtEast, zoneEntree.FluxIncExtEast)
    annotation (Line(points={{-55,110.4},{-2,110.4},{-2,62},{88,62},{88,-49.3},{37.68,-49.3}}, color={255,192,1}));
  connect(fLUXzone.FluxIncExtRoof, zoneC1.FluxIncExtRoof)
    annotation (Line(points={{-55,122.4},{-2,122.4},{-2,62},{-65.6,62},{-65.6,-12.5455}},
                                                                                color={255,192,1}));
  connect(fLUXzone.FluxIncExtNorth, zoneC1.FluxIncExtNorth)
    annotation (Line(points={{-55,118.2},{-2,118.2},{-2,62},{-60.8,62},{-60.8,-12.5455}},
                                                                                    color={255,192,1}));
  connect(fLUXzone.FluxIncExtWest, zoneC1.FluxIncExtWest) annotation (Line(points={{-55,106.4},{-2,106.4},{-2,62},{-92,62},{-92,
          -16.9091},{-69.6,-16.9091}},                   color={255,192,1}));
  connect(fLUXzone.FluxIncExtWest, zoneSejour.FluxIncExtWest) annotation (Line(points={{-55,106.4},{-2,106.4},{-2,62},{-92,62},{-92,
          -96.9909},{-68.64,-96.9909}},                       color={255,192,1}));
  connect(fLUXzone.FluxIncExtRoof, zoneSejour.FluxIncExtRoof) annotation (Line(points={{-55,122.4},{-2,122.4},{-2,62},{-92,62},{-92,
          -118},{-60,-118},{-60,-110},{-59.12,-110},{-59.12,-107.3}}, color={255,192,1}));
  connect(fLUXzone.FluxIncExtSouth, zoneSejour.FluxIncExtSouth) annotation (Line(points={{-55,114.4},{-2,114.4},{-2,62},{-92,62},{
          -92,-118},{-52,-118},{-52,-108},{-52.4,-108},{-52.4,-107.3}}, color={255,192,1}));
  connect(fLUXzone.FluxIncExtRoof, zoneCuisine.FluxIncExtRoof) annotation (Line(points={{-55,122.4},{-2,122.4},{-2,62},{88,62},{88,-118},{60,-118},{60,-110},{60.5,-110},{60.5,-109.136}},
                                                                  color={255,192,1}));
  connect(fLUXzone.FluxIncExtSouth, zoneCuisine.FluxIncExtSouth) annotation (Line(points={{-55,114.4},{-2,114.4},{-2,62},{88,62},{88,-120},{64,-120},{64,-112},{63.8,-112},{63.8,-109.136}},
                                                                     color={255,192,1}));

  connect(T_ext, zoneC2.T_ext) annotation (Line(points={{98,118},{78,118},{78,64},{11.4,64},{11.4,42.1273}},
                                                                                           color={191,0,0}));
  connect(T_ext, zoneC3.T_ext) annotation (Line(points={{98,118},{82,118},{82,64},{60,64},{60,44.8909}},
                                                                                       color={191,0,0}));
  connect(T_ext, zoneC1.T_ext) annotation (Line(points={{98,118},{78,118},{78,64},{-44,64},{-44,-18.9091}},
                                                                                          color={191,0,0}));
  connect(T_ext, zoneSDE.T_ext) annotation (Line(points={{98,118},{78,118},{78,-12.3636},{74.3,-12.3636}},
                                                                                                         color={191,0,0}));
  connect(T_ext, zoneSDB.T_ext) annotation (Line(points={{98,118},{78,118},{78,-12.3636},{26.3,-12.3636}},
                                                                                                         color={191,0,0}));
  connect(T_ext, zoneEntree.T_ext) annotation (Line(points={{98,118},{82,118},{82,-118},{17.7,-118},{17.7,-70.6}},
                                                                                                               color={191,0,0}));
  connect(T_ext, zoneCuisine.T_ext) annotation (Line(points={{98,118},{80,118},{80,-73.7273},{57.5,-73.7273}},
                                                                                                             color={191,0,0}));
  connect(T_ext, zoneSejour.T_ext)
    annotation (Line(points={{98,118},{78,118},{78,64},{-82,64},{-82,-54},{-36,-54},{-36,-73.1818},{-35.6,-73.1818}},
                                                                                              color={191,0,0}));

  connect(T_int_common, zoneC2.T_int_common)
    annotation (Line(points={{100,82},{78,82},{78,64},{26,64},{26,42.1273},{23.28,42.1273}}, color={191,0,0}));
  connect(T_int_common, zoneC3.T_int_common)
    annotation (Line(points={{100,82},{78,82},{78,64},{73.2,64},{73.2,44.4727}}, color={191,0,0}));
  connect(T_int_common, zoneSDE.T_int_common)
    annotation (Line(points={{100,82},{92,82},{92,-24},{84,-24},{84,-24.3636},{74.3,-24.3636}},
                                                                              color={191,0,0}));
  connect(T_int_common, zoneSDB.T_int_common)
    annotation (Line(points={{100,82},{92,82},{92,-24},{60,-24},{60,-24.3636},{26.3,-24.3636}},
                                                                              color={191,0,0}));
  connect(T_int_common, zoneC1.T_int_common)
    annotation (Line(points={{100,82},{82,82},{82,64},{-34,64},{-35.2,22},{-35.2,-18.9091}},
                                                                                    color={191,0,0}));
  connect(zoneEntree.T_int_common, T_int_common)
    annotation (Line(points={{35.52,-70.6},{35.52,-74},{92,-74},{92,82},{100,82}},
                                                                                 color={191,0,0}));
  connect(T_int_common, zoneCuisine.T_int_common)
    annotation (Line(points={{100,82},{92,82},{92,-74},{80,-74},{80,-74.0727},{67.4,-74.0727}},
                                                                              color={191,0,0}));
  connect(T_int_common, zoneSejour.T_int_common)
    annotation (Line(points={{100,82},{92,82},{92,-118},{-82,-118},{-82,-54},{-18,-54},{-18,-73.1818},{-17.12,-73.1818}},
                                                                                                      color={191,0,0}));

  connect(zoneSejour.T_int_living, CloisonSejourCuisine.T_ext)
    annotation (Line(points={{-38.12,-96.7455},{-38.12,-96},{-2,-96},{-2,-96.075},{4.275,-96.075}}, color={191,0,0},visible=false));
  connect(CloisonSejourCuisine.T_int, zoneCuisine.T_int_kitchen)
    annotation (Line(points={{9.225,-96.075},{22,-96.075},{22,-100.327},{53.75,-100.327}}, color={191,0,0},visible=false));
  connect(zoneSejour.T_int_living, CloisonSejourEntree.T_ext)
    annotation (Line(points={{-38.12,-96.7455},{-12,-96.7455},{-12,-76},{-9.725,-76},{-9.725,-72.075}},   color={191,0,0},visible=false));
  connect(CloisonSejourEntree.T_int, zoneEntree.T_int_entrance)
    annotation (Line(points={{-4.775,-72.075},{-4.775,-72},{4,-72},{4,-64},{20.67,-64},{20.67,-54.4}}, color={191,0,0},visible=false));
  connect(zoneSejour.T_int_living, RefendChambre1Sejour.T_ext)
    annotation (Line(points={{-38.12,-96.7455},{-24,-96.7455},{-24,-66},{-60.425,-66},{-60.425,-61.725}}, color={191,0,0},visible=false));
  connect(RefendChambre1Sejour.T_int, zoneC1.T_int_room1)
    annotation (Line(points={{-60.425,-56.775},{-60.425,-48},{-52.2,-48},{-52.2,-35.6364}}, color={191,0,0},visible=false));
  connect(zoneCuisine.T_int_kitchen, CloisonCuisineEntree.T_ext)
    annotation (Line(points={{53.75,-100.327},{40,-100.327},{40,-67.725},{41.925,-67.725}}, color={191,0,0},visible=false));
  connect(zoneC1.T_int_room1, CloisonChambre1Chambre2.T_ext)
    annotation (Line(points={{-52.2,-35.6364},{-52.2,-48},{-32,-48},{-32,11.925},{-23.725,11.925}}, color={191,0,0},visible=false));
  connect(zoneC1.T_int_room1, CloisonChambre1Entree.T_ext)
    annotation (Line(points={{-52.2,-35.6364},{-52.2,-48},{-32,-48},{-32,-34.075},{-23.725,-34.075}}, color={191,0,0},visible=false));
  connect(zoneC2.T_int_room2, CloisonChambre2Chambre3.T_ext)
    annotation (Line(points={{7.62,26.0545},{6,26.0545},{6,5.925},{30.275,5.925}}, color={191,0,0},visible=false));
  connect(zoneC2.T_int_room2, CloisonChambre2SDB.T_ext)
    annotation (Line(points={{7.62,26.0545},{6,26.0545},{6,6},{11.925,6},{11.925,-2.775}},
                                                                                         color={191,0,0},visible=false));
  connect(zoneC2.T_int_room2, CloisonChambre2Entree.T_ext)
    annotation (Line(points={{7.62,26.0545},{6,26.0545},{6,6},{-6,6},{-6,-14.775},{-4.075,-14.775}}, color={191,0,0},visible=false));
  connect(zoneC3.T_int_room3, CloisonChambre2Chambre3.T_int)
    annotation (Line(points={{55,25.6545},{55,7.8272},{35.225,7.8272},{35.225,5.925}}, color={191,0,0},visible=false));
  connect(zoneC3.T_int_room3, CloisonChambre3SDB.T_ext)
    annotation (Line(points={{55,25.6545},{55,6.82725},{35.225,6.82725},{35.225,-10.075}}, color={191,0,0},visible=false));
  connect(zoneC3.T_int_room3, CloisonChambre3Entree.T_ext)
    annotation (Line(points={{55,25.6545},{55,6.82725},{33.925,6.82725},{33.925,-20.775}}, color={191,0,0},visible=false));
  connect(zoneSDE.T_int_washroom, CloisonChambre3SDE.T_int)
    annotation (Line(points={{57.81,-19.2727},{57.81,-14.6364},{59.925,-14.6364},{59.925,-7.725}}, color={191,0,0},visible=false));
  connect(zoneSDE.T_int_washroom, RefendSDEEntree.T_ext)
    annotation (Line(points={{57.81,-19.2727},{54.905,-19.2727},{54.905,-40.775},{31.925,-40.775}}, color={191,0,0},visible=false));
  connect(zoneSDB.T_int_bathroom, CloisonChambre3SDB.T_int)
    annotation (Line(points={{11.51,-17.0909},{18.755,-17.0909},{18.755,-10.075},{30.275,-10.075}},color={191,0,0},visible=false));
  connect(zoneSDB.T_int_bathroom, CloisonChambre2SDB.T_int)
    annotation (Line(points={{11.51,-17.0909},{8,-17.0909},{8,-12},{11.925,-12},{11.925,-7.725}},
                                                                                               color={191,0,0},visible=false));
  connect(zoneSDB.T_int_bathroom, RefendEntreeSDB.T_ext)
    annotation (Line(points={{11.51,-17.0909},{11.51,-38},{13.575,-38},{13.575,-40.775}},
                                                                                        color={191,0,0},visible=false));
  connect(zoneSDB.T_int_bathroom, CloisonEntreeSDB.T_ext)
    annotation (Line(points={{11.51,-17.0909},{11.51,-38.5455},{5.225,-38.5455},{5.225,-44.075}},
                                                                                                color={191,0,0},visible=false));
  connect(zoneEntree.T_int_entrance, RefendSDEEntree.T_int)
    annotation (Line(points={{20.67,-54.4},{30,-54.4},{30,-46},{31.925,-46},{31.925,-45.725}}, color={191,0,0},visible=false));
  connect(zoneEntree.T_int_entrance, RefendEntreeSDB.T_int)
    annotation (Line(points={{20.67,-54.4},{12,-54.4},{12,-45.725},{13.575,-45.725}}, color={191,0,0},visible=false));
  connect(zoneEntree.T_int_entrance, CloisonEntreeSDB.T_int)
    annotation (Line(points={{20.67,-54.4},{-6,-54.4},{-6,-44.075},{0.275,-44.075}},  color={191,0,0},visible=false));
  connect(zoneEntree.T_int_entrance, CloisonChambre1Entree.T_int)
    annotation (Line(points={{20.67,-54.4},{-12.665,-54.4},{-12.665,-34.075},{-18.775,-34.075}}, color={191,0,0},visible=false));
  connect(zoneEntree.T_int_entrance, CloisonCuisineEntree.T_int)
    annotation (Line(points={{20.67,-54.4},{29.335,-54.4},{29.335,-62.775},{41.925,-62.775}}, color={191,0,0},visible=false));
  connect(zoneEntree.T_int_entrance, CloisonChambre3Entree.T_int)
    annotation (Line(points={{20.67,-54.4},{20,-54.4},{20,-30},{33.925,-30},{33.925,-25.725}}, color={191,0,0},visible=false));
  connect(zoneEntree.T_int_entrance, CloisonChambre2Entree.T_int)
    annotation (Line(points={{20.67,-54.4},{18,-54.4},{18,-54},{20,-54},{20,-30},{-4.075,-30},{-4.075,-19.725}}, color={191,0,0},visible=false));
  connect(zoneC2.T_int_room2, CloisonChambre1Chambre2.T_int)
    annotation (Line(points={{7.62,26.0545},{6,26.0545},{6,12},{-4,12},{-4,11.925},{-18.775,11.925}}, color={191,0,0},visible=false));
  connect(CloisonChambre3SDE.T_ext, zoneC3.T_int_room3)
    annotation (Line(points={{59.925,-2.775},{59.925,8.6125},{55,8.6125},{55,25.6545}}, color={191,0,0},visible=false));

  connect(zoneC1.T_int_room1, PorteChambre1Entree.T_ext)
    annotation (Line(points={{-52.2,-35.6364},{-52.2,-44},{-23.725,-44},{-23.725,-44.075}}, color={191,0,0},visible=false));
  connect(PorteChambre1Entree.T_int, zoneEntree.T_int_entrance)
    annotation (Line(points={{-18.775,-44.075},{-12.3875,-44.075},{-12.3875,-54.4},{20.67,-54.4}}, color={191,0,0},visible=false));
  connect(zoneC2.T_int_room2, PorteChambre2Entree.T_ext)
    annotation (Line(points={{7.62,26.0545},{8,26.0545},{8,12},{-12.075,12},{-12.075,-14.775}}, color={191,0,0},visible=false));
  connect(PorteChambre2Entree.T_int, zoneEntree.T_int_entrance) annotation (Line(points={{-12.075,-19.725},{-12.075,-20},{-14,-20},{
          -14,-44},{-12,-44},{-12,-54.4},{20.67,-54.4}}, color={191,0,0},visible=false));
  connect(zoneSDB.T_int_bathroom, PorteEntreeSDB.T_ext)
    annotation (Line(points={{11.51,-17.0909},{11.51,-34.075},{5.225,-34.075}},
                                                                              color={191,0,0},visible=false));
  connect(PorteEntreeSDB.T_int, zoneEntree.T_int_entrance)
    annotation (Line(points={{0.275,-34.075},{0,-34.075},{0,-34},{-8,-34},{-8,-54},{20.67,-54},{20.67,-54.4}},  color={191,0,0},visible=false));
  connect(zoneC3.T_int_room3, PorteChambre3SDE.T_ext)
    annotation (Line(points={{55,25.6545},{55,5.82725},{44.275,5.82725},{44.275,-14.075}}, color={191,0,0},visible=false));
  connect(PorteChambre3SDE.T_int,zoneSDE.T_int_washroom)
    annotation (Line(points={{49.225,-14.075},{49.225,-14},{57.81,-14},{57.81,-19.2727}}, color={191,0,0},visible=false));
  connect(zoneC3.T_int_room3, PorteChambre3Entree.T_ext)
    annotation (Line(points={{55,25.6545},{55,5.82725},{41.925,5.82725},{41.925,-20.775}}, color={191,0,0},visible=false));
  connect(PorteChambre3Entree.T_int, zoneEntree.T_int_entrance)
    annotation (Line(points={{41.925,-25.725},{41.925,-39.8625},{20.67,-39.8625},{20.67,-54.4}}, color={191,0,0},visible=false));
  connect(zoneCuisine.T_int_kitchen, PorteCuisineEntree.T_ext)
    annotation (Line(points={{53.75,-100.327},{50,-100.327},{50,-72},{49.925,-72},{49.925,-67.725}}, color={191,0,0},visible=false));
  connect(zoneEntree.T_int_entrance, PorteCuisineEntree.T_int) annotation (Line(points={{20.67,-54.4},{12,-54.4},{12,-54},{6,-54},{6,
          -60},{48,-60},{48,-62.775},{49.925,-62.775}}, color={191,0,0},visible=false));
  connect(PorteSejourEntree.T_int, zoneEntree.T_int_entrance)
    annotation (Line(points={{-4.775,-64.075},{20.67,-64.075},{20.67,-54.4}}, color={191,0,0},visible=false));
  connect(PorteSejourEntree.T_ext, zoneSejour.T_int_living) annotation (Line(points={{-9.725,-64.075},{-10,-64.075},{-10,-64},{-14,-64},{-14,-96.7455},{-38.12,-96.7455}},
                                                  color={191,0,0},visible=false));
  connect(PorteCuisineSejour.T_int, zoneCuisine.T_int_kitchen)
    annotation (Line(points={{9.225,-86.075},{9.225,-100},{22,-100},{22,-100.327},{53.75,-100.327}}, color={191,0,0},visible=false));
  connect(PorteCuisineSejour.T_ext, zoneSejour.T_int_living)
    annotation (Line(points={{4.275,-86.075},{-12,-86.075},{-12,-96.7455},{-38.12,-96.7455}}, color={191,0,0},visible=false));

  connect(T_int_living, zoneSejour.T_int_living)
    annotation (Line(points={{-61,-137},{-61,-120},{-38,-120},{-38,-96},{-38.12,-96},{-38.12,-96.7455}},
                                                                                                 color={191,0,0}));
  connect(T_int_kitchen, zoneCuisine.T_int_kitchen)
    annotation (Line(points={{-41,-137},{-41,-120},{54,-120},{54,-100},{53.75,-100},{53.75,-100.327}}, color={191,0,0}));
  connect(T_int_room1, zoneC1.T_int_room1)
    annotation (Line(points={{-21,-137},{-21,-120},{-86,-120},{-86,-54},{-52,-54},{-52,-44},{-52.2,-44},{-52.2,-35.6364}},
                                                                                                       color={191,0,0}));
  connect(T_int_room2, zoneC2.T_int_room2)
    annotation (Line(points={{-1,-137},{-1,-120},{-86,-120},{-86,54},{10,54},{10,28},{7.62,28},{7.62,26.0545}},
                                                                                                              color={191,0,0}));
  connect(T_int_room3, zoneC3.T_int_room3)
    annotation (Line(points={{15,-137},{15,-120},{88,-120},{88,26},{56,26},{56,25.6545},{55,25.6545}}, color={191,0,0}));
  connect(T_int_bathroom, zoneSDB.T_int_bathroom)
    annotation (Line(points={{31,-137},{31,-120},{78,-120},{78,-18},{11.51,-18},{11.51,-17.0909}},
                                                                                                 color={191,0,0}));
  connect(T_int_washroom,zoneSDE.T_int_washroom)  annotation (Line(points={{49,-137},{48,-137},{48,-120},{80,-120},{80,-18},{56,-18},{56,-20},{57.81,-20},{57.81,-19.2727}},
                                                  color={191,0,0}));
  connect(T_int_entrance, zoneEntree.T_int_entrance) annotation (Line(points={{63,-137},{62,-137},{62,-120},{-82,-120},{-82,-54},{0,
          -54},{0,-54.4},{20.67,-54.4}}, color={191,0,0}));

  connect(V, vENTzone.V) annotation (Line(points={{-118,74},{-88,74},{-88,85.9},{-78.9,85.9}},
                                                                                       color={0,0,127}));
  connect(vENTzone.VENTNord, zoneC2.VENTNord)
    annotation (Line(points={{-57,90.2},{-52,90.2},{-52,90},{-50,90},{-50,56},{6,56},{6,39.3455},{1.68,39.3455}},
                                                                             color={0,0,127}));
  connect(vENTzone.VENTNord, zoneC3.VENTNord)
    annotation (Line(points={{-57,90.2},{-54,90.2},{-54,90},{-50,90},{-50,60},{54,60},{54,41.1273}},
                                                                               color={0,0,127}));
  connect(vENTzone.VENTNord, zoneC1.VENTNord)
    annotation (Line(points={{-57,90.2},{-54,90.2},{-54,90},{-50,90},{-50,56},{-56.4,56},{-56.4,-13.4545}},
                                                                                      color={0,0,127}));
  connect(vENTzone.VENTSud, zoneSejour.VENTSud) annotation (Line(points={{-57,86.4},{-54,86.4},{-54,56},{-86,56},{-86,-118},{-24.96,-118},{-24.96,-107.545}},
                                    color={0,0,127}));
  connect(vENTzone.VENTSud, zoneCuisine.VENTSud) annotation (Line(points={{-57,86.4},{-54,86.4},{-54,54},{90,54},{90,-118},{54,-118},{54,-109.309},{53.9,-109.309}},
                                          color={0,0,127}));
annotation (Placement(transformation(extent={{-12,-50},{8,-25}})),
Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-140},{100,140}}),
graphics={
        Bitmap(extent={{121,89},{-121,-89}},  fileName="modelica://BuildSysPro/Resources/Images/Batiments/Batiments_types/Gauguin/Gauguin.png",
          origin={5,19},
          rotation=180),
        Ellipse(
          extent={{-97,127},{-66,94}},
          lineColor={255,255,0},
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid),
        Ellipse(extent={{-98,-66},{-70,-94}},
                                            lineColor={0,0,0}),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={-84,-50},
          rotation=360),
        Ellipse(
          extent={{-86,-78},{-82,-82}},
          lineColor={0,0,0},
          fillColor={0,0,0},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-52,-48},{-40,-38},{-22,-46}},
          color={0,0,255},
          smooth=Smooth.Bezier,
          origin={-122,-136},
          rotation=180),
        Line(
          points={{-100,-70},{-84,-62},{-70,-70}},
          color={0,0,255},
          smooth=Smooth.Bezier),
        Polygon(
          points={{-70,-68},{-68,-72},{-72,-70},{-70,-68}},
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
          origin={-114,-80},
          rotation=90),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={-84,-110},
          rotation=180),
        Polygon(
          points={{-4,-18},{4,-18},{0,-30},{-4,-18}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={175,175,175},
          fillPattern=FillPattern.Solid,
          origin={-54,-80},
          rotation=270),
        Polygon(
          points={{0,-2},{2,2},{-2,0},{0,-2}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          origin={-99,-90},
          rotation=90),
        Text(
          extent={{-83,-95},{108,-119}},
          lineColor={0,0,0},
          textString="Gauguin Multizone")}),
           Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-140},{100,140}})),
    Documentation(info="<html>
<p><i><b>Gauguin Multizone collective housing</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/6125-2406-2026-01743-EN_Gauguin_Multizone.pdf\">Sayegh, H. (2026). <i>Development of the typical house Gauguin Multizone (Type F5) in BuildSysPro</i>, 6125-2406-2026-01743-EN, EDF R&D.</a></p>
<p><u><b>Instructions for use</b></u></p>
<p>Parameter <code>EmplacementAppartement</code> allows the user to define the position of the appartment in the building (along with the <code>beta</code> parameter indicating the azimuth of the building). 1 is last floor, 2 is intermediate floor, 3 is ground floor. the appartement is always located on the west side of the building. (for more details, see diagram in the case <code>beta</code>=0) </p>
<p align=\"center\"><img src=\"modelica://BuildSysPro/Resources/Images/Batiments/Batiments_types/Gauguin/EmplacementAppart.png\"/> </p>
<p>Parameter <code>paraMaisonRT</code> allows the user to chose a specific French building regulation for the building, so that building envelope parameters (walls, windows, ventilation...) will be automatically filled with data from the choosen record.</p>
<p>Detail of thermal bridge vectors :</p>
<ul>
<li>TauPonts[1] and ValeursK[1] : exterior wall / exterior wall</li>
<li>TauPonts[2] and ValeursK[2] : exterior wall / shear wall</li>
<li>TauPonts[3] and ValeursK[3] : exterior wall / common wall</li>
<li>TauPonts[4] and ValeursK[4] : unheated room wall / common angle</li>
<li>TauPonts[5] and ValeursK[5] : exterior wall / intermediate floor</li>
<li>TauPonts[6] and ValeursK[6] : unheated room wall / intermediate ceiling</li>
<li>TauPonts[5] and ValeursK[7] : unheated room wall / intermediate floor</li>
<li>TauPonts[6] and ValeursK[8] : unheated room wall / intermediate floor</li>
<li>TauPonts[5] and ValeursK[9] : unheated room wall / intermediate ceiling</li>
<li>TauPonts[6] and ValeursK[10] : unheated room wall / intermediate ceiling</li>
<li>TauPonts[7] and ValeursK[11] : door</li>
<li>TauPonts[8] and ValeursK[12] : windows</li>
</ul>
<ul>
<li>TauPontsPlancher[1] and ValeursKPlancher[1] : intermediate floor / exterior wall of basement</li>
<li>TauPontsPlancher[2] and ValeursKPlancher[2] : intermediate floor / unheated room wall of basement</li>
<li>TauPontsPlancher[3] and ValeursKPlancher[3] : intermediate floor / common wall of basement</li>
<li>TauPontsPlancher[3] and ValeursKPlancher[4] : intermediate floor / shear wall</li>
</ul>
</ul>
<ul>
<li>TauPontsPlafond[1] and ValeursKPlafond[1] : intermediate ceiling / exterior wall of ceiling</li>
<li>TauPontsPlafond[2] and ValeursKPlafond[2] : intermediate ceiling / unheated room wall of ceiling</li>
<li>TauPontsPlafond[3] and ValeursKPlafond[3] : intermediate ceiling / common wall of ceiling</li>
<li>TauPontsPlafond[3] and ValeursKPlafond[4] : intermediate ceiling / shear wall</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model by comparison of GV with values from <a href=\"modelica://BuildSysPro/Resources/Documentation/H-E10-1996-02908-FR_Catalogue-batiments-types.pdf\">H-E10-1996-02908-FR</a> - Hasan Sayegh 06/2022</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Hasan SAYEGH, EDF (2022)<br>
--------------------------------------------------------------</b></p></html>",
        revisions="<html>
</html>"));
end GauguinMultizone;
