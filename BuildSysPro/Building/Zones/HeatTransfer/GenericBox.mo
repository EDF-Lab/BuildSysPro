within BuildSysPro.Building.Zones.HeatTransfer;
model GenericBox

  // Global parameters

public
replaceable parameter BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel.BuildingType paraZone "building data"
    annotation (choicesAllMatching=true, Dialog(group=
          "Building or thermal zone"));

parameter Real beta=0
    "Building orientation (e.g. beta=90 the North wall is actually to the East, the East wall to the South etc.)"
                                                                                                        annotation (choicesAllMatching=true,Dialog(tab="Global parameters"));

parameter Boolean PlancherHautMitoyen=false
    "Ceiling adjoining another thermal zone (the adjoining floor is in the other thermal zone)"
                                                                                                        annotation(Dialog(tab="Global parameters"),choices(choice=true "yes", choice=false "no", radioButtons=true));
parameter Boolean plancherHautExterne=true "Ceiling directly overlooking the outside (true for a roof terrace, false for a roof under lost attics), in
this case the wall receives an incident solar flux and is subject to radiative exchanges" annotation(Dialog(tab="Global parameters"),choices(choice=true "yes", choice=false "no", radioButtons=true));
parameter Boolean MurIntMitoyen=false
    "Adjoining wall with another thermal zone"                                                      annotation(Dialog(tab="Global parameters"),choices(choice=true "yes", choice=false "no", radioButtons=true));

 parameter Boolean PlancherBasMitoyen=false
    "Floor adjoining another thermal zone (the adjoining floor is in this thermal zone)"
                                                                                                        annotation(Dialog(tab="Global parameters"),choices(choice=true "yes", choice=false "no", radioButtons=true));

protected
  parameter Integer NbNiveaux=paraZone.NbNiveaux
    "Number of levels, minimum = 1"                                                  annotation(Dialog(tab="Global parameters"));
  parameter Modelica.Units.SI.Height hSP=paraZone.hSP
    "Ceiling height [m]" annotation (Dialog(tab="Global parameters"));
  parameter Modelica.Units.SI.Area Su=paraZone.Su "Usable area"
    annotation (Dialog(tab="Global parameters"));
  parameter Modelica.Units.SI.Volume Vair=Su*hSP "Air volume"
    annotation (Dialog(tab="Global parameters"));
   // parameter Boolean Etages=if NbNiveaux>1 then true else false annotation(evaluate=On);

parameter Real renouvAir(unit="1/h")=paraZone.renouvAir
    "Air renewal by ventilation and infiltration [vol/h]"                                  annotation(Dialog(tab="Global parameters"));
  parameter Modelica.Units.SI.ThermalConductance pontsThermiques=paraZone.pontsThermiques
    "Heat loss through thermal bridges"
    annotation (Dialog(tab="Global parameters"));

// External walls
protected
 parameter Boolean MurExtNord=paraZone.MurExtNord
    "External walls facing North";

 parameter Boolean MurExtEst=paraZone.MurExtEst
    "External walls facing East";

 parameter Boolean MurExtSud=paraZone.MurExtSud
    "External walls facing South";

 parameter Boolean MurExtOuest=paraZone.MurExtOuest
    "External walls facing West";

 parameter Boolean PorteEntree=paraZone.PorteEntree
    "Entrance door facing the outside";

 parameter Boolean MurRefend=paraZone.MurRefend "Internal partition wall";
  // parameter Boolean MurIntMitoyen=paraZone.MurIntMitoyen
 parameter Boolean MurSurLocal=paraZone.MurSurLocal "Wall facing unheated space";

protected
  parameter Modelica.Units.SI.Area SurfacePorteEntree=paraZone.SurfacePorteEntree
    "Entrance door surface area"
    annotation (Dialog(enable=PorteEntree, tab="Walls"));

  parameter Modelica.Units.SI.Area SurfaceMursNord=paraZone.SurfaceMursNord
    "North walls surface area" annotation (Dialog(enable=MurExtNord, tab="Walls"));

  parameter Modelica.Units.SI.Area SurfaceMursEst=paraZone.SurfaceMursEst
    "East walls surface area" annotation (Dialog(enable=MurExtEst, tab="Walls"));

  parameter Modelica.Units.SI.Area SurfaceMursSud=paraZone.SurfaceMursSud
    "South walls surface area" annotation (Dialog(enable=MurExtSud, tab="Walls"));

  parameter Modelica.Units.SI.Area SurfaceMursOuest=paraZone.SurfaceMursOuest
    "West walls surface area" annotation (Dialog(enable=MurExtOuest, tab="Walls"));

  parameter Modelica.Units.SI.Area SurfaceMursMitoyen=paraZone.SurfaceMursMitoyen
    "Adjoining wall surface area" annotation (Dialog(enable=MurIntMitoyen, tab="Walls"));
  parameter Modelica.Units.SI.Area SurfaceMursRefend=paraZone.SurfaceMursRefend
    "Internal partition wall surface area" annotation (Dialog(enable=MurRefend, tab="Walls"));
  parameter Modelica.Units.SI.Area SurfaceMurslocal=paraZone.SurfaceMurslocal
    "Wall facing unheated space surface area" annotation (Dialog(enable=MurSurLocal, tab="Walls"));

public
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall paraPorteEntree if PorteEntree
    "Entrance door composition"                                                                                    annotation (choicesAllMatching=true, Dialog(enable=PorteEntree, tab="Entrance door"));

replaceable parameter BuildSysPro.Utilities.Records.GenericWall paraParoiExt
    "External walls composition"
    annotation (choicesAllMatching=true, Dialog(tab="Walls"));
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall paraMurRefend if MurRefend
    "Internal partition walls composition"
    annotation (choicesAllMatching=true, Dialog(enable=MurRefend,tab="Walls"));

 replaceable parameter BuildSysPro.Utilities.Records.GenericWall paraMurSurLocal if MurSurLocal
    "Walls facing unheated spaces composition"
    annotation (choicesAllMatching=true, Dialog(enable=MurSurLocal,tab="Walls"));

 replaceable parameter BuildSysPro.Utilities.Records.GenericWall paraParoiMitoyen if MurIntMitoyen
    "Adjoining walls composition"
    annotation (choicesAllMatching=true, Dialog(enable=MurIntMitoyen,tab="Walls"));
protected
     parameter Real bMurSurLocal=paraZone.bMurSurLocal
    "b-coefficient of the wall facing unheated space"                                                               annotation(Dialog(enable=MurSurLocal,tab="Walls"));
public                           parameter Real epsMurs=0.7
    "LWR emissivity of external walls"                        annotation(Dialog(tab="Walls"));
parameter Real absMurs=0.3 "Walls absorption coefficient"
                                 annotation(Dialog(tab="Walls"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hse_murs=16.67
    "Convective heat transfer coefficient on the outer face of vertical walls"
    annotation (Dialog(tab="Walls"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hsi_murs=9.09
    "Convective heat transfer coefficient on the inner face of vertical walls"
    annotation (Dialog(tab="Walls"));

// Ceiling
  // parameter Boolean PlancherHautMitoyen=paraZone.PlancherHautMitoyen

public
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall paraPlancherHaut if not PlancherHautMitoyen
    "Ceiling composition overlooking outside"
    annotation (choicesAllMatching=true, Dialog(enable = not PlancherHautMitoyen, tab="Ceiling"));

    // parameter Modelica.SIunits.Area SurfacePlancherHaut=Su/NbNiveaux
protected
  parameter Modelica.Units.SI.Area SurfacePlancherHaut=paraZone.SurfacePlancherHaut
    "Ceiling surface area" annotation (Dialog(tab="Ceiling"));

    parameter Real bPlancherHaut=paraZone.bPlancherHaut
    "b-coefficient of the ceiling"                                                     annotation(Dialog(tab="Ceiling"));
public
    parameter Real epsPlancherHaut=0.7
    "LWR emissivity of the ceiling"                                annotation (Dialog(enable=plancherHautExterne, tab="Ceiling"));
    parameter Real absPlancherHaut=0.6
    "Ceiling absorption coefficient"
                                 annotation(Dialog(enable=plancherHautExterne,tab="Ceiling"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hse_plancherHaut=if
      PlancherHautMitoyen then 5.88 else 10.0
    "Convective heat transfer coefficient on the upper face of the ceiling"
    annotation (Dialog(tab="Ceiling"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hsi_plancherHaut=10.0
    "Convective heat transfer coefficient on the inner face of the ceiling"
    annotation (Dialog(tab="Ceiling"));

 // Floor
 // parameter Boolean PlancherBasMitoyen=paraZone.PlancherBasMitoyen

public
replaceable parameter BuildSysPro.Utilities.Records.GenericWall paraPlancher
    "Floor composition"
    annotation (choicesAllMatching=true, Dialog(tab="Floor"));
  // parameter Modelica.SIunits.Area SurfacePlancherBas=Su/NbNiveaux
protected
  parameter Modelica.Units.SI.Area SurfacePlancherBas=paraZone.SurfacePlancherBas
    "Floor surface area" annotation (Dialog(tab="Floor"));

  parameter Real bPlancherBas=paraZone.bPlancherBas
    "b-coefficient of the floor"                                                  annotation(Dialog(tab="Floor"));
public
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hse_plancherBas=5.88
    "Convective heat transfer coefficient on the lower face of the floor"
    annotation (Dialog(tab="Floor"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hsi_plancherBas=5.88
    "Convective heat transfer coefficient on the upper face of the floor"
    annotation (Dialog(tab="Floor"));

 // Intermediate floor

 replaceable parameter BuildSysPro.Utilities.Records.GenericWall paraPlancherInt if NbNiveaux > 1
    "Intermediate floors composition"                                                                             annotation (choicesAllMatching=true, Dialog(enable=if NbNiveaux > 1 then true else false,tab="Intermediate floor"));
    // parameter Modelica.SIunits.Area SurfacePlancherInt=Su/NbNiveaux*(NbNiveaux-1)
protected
  parameter Modelica.Units.SI.Area SurfacePlancherInt=paraZone.SurfacePlancherInt
    "Floor surface area" annotation (Dialog(enable=if NbNiveaux > 1 then true
           else false, tab="Intermediate floor"));

// Glazing
protected
  parameter Boolean VitrToit=paraZone.VitrToit "Glazing on roof";
 parameter Boolean VitrNord=paraZone.VitrNord "North glazing"
    annotation(Dialog(tab="Glazing"),choices(choice=true "yes", choice=false "no", radioButtons=true));
 parameter Boolean VitrEst=paraZone.VitrEst "East glazing"
    annotation(Dialog(tab="Glazing"),choices(choice=true "yes", choice=false "no", radioButtons=true));
  parameter Boolean VitrSud=paraZone.VitrSud "South glazing"
    annotation(Dialog(tab="Glazing"),choices(choice=true "yes", choice=false "no", radioButtons=true));
  parameter Boolean VitrOuest=paraZone.VitrOuest "West glazing"
    annotation(Dialog(tab="Glazing"),choices(choice=true "yes", choice=false "no", radioButtons=true));
  parameter Modelica.Units.SI.Area SurfaceVitreeToit=paraZone.SurfaceVitreeToit
    "Glazed surface area on roof"
    annotation (Dialog(enable=VitrNord, tab="Glazing"));
  parameter Modelica.Units.SI.Area SurfaceVitreeNord=paraZone.SurfaceVitreeNord
    "North glazed surface area" annotation (Dialog(enable=VitrNord, tab="Glazing"));
  parameter Modelica.Units.SI.Area SurfaceVitreeEst=paraZone.SurfaceVitreeEst
    "East glazed surface area" annotation (Dialog(enable=VitrEst, tab="Glazing"));
  parameter Modelica.Units.SI.Area SurfaceVitreeSud=paraZone.SurfaceVitreeSud
    "South glazed surface area" annotation (Dialog(enable=VitrSud, tab="Glazing"));
  parameter Modelica.Units.SI.Area SurfaceVitreeOuest=paraZone.SurfaceVitreeOuest
    "West glazed surface area"
    annotation (Dialog(enable=VitrOuest, tab="Glazing"));
public
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer Uw=5.8
    "Glazing heat loss coefficient"
    annotation (Dialog(tab="Glazing"));

parameter Real TrDir=0.747
    "Window direct transmission coefficient" annotation(Dialog(tab="Glazing"));
parameter Real TrDif=0.665
    "Window diffuse transmission coefficient" annotation(Dialog(tab="Glazing"));
parameter Real AbsDir=0.100 "Window direct absorption coefficient" annotation(Dialog(tab="Glazing"));
parameter Real AbsDif=0.108 "Window diffuse absorption coefficient" annotation(Dialog(tab="Glazing"));

parameter Real epsVitrages=0.9 "LWR emissivity" annotation(Dialog(tab="Glazing"));

    // Initialisation
public
  parameter Modelica.Units.SI.Temperature Tinit=292.15
    "Initial walls temperature" annotation (Dialog(tab="Initialisation"));
  parameter Modelica.Units.SI.Temperature Tair=292.15
    "Initial air node temperature"
    annotation (Dialog(tab="Initialisation"));

public
parameter Boolean useVolet=false annotation(Dialog(tab="Glazing"));

protected
  parameter Integer NbVToit= if VitrToit then 1 else 0;
  parameter Integer NbVNord = if VitrNord then 1 else 0;
parameter Integer NbVEst = if VitrEst then 1 else 0;
parameter Integer NbVSud = if VitrSud then 1 else 0;
parameter Integer NbVOuest = if VitrOuest then 1 else 0;
parameter Integer NbV=NbVNord+NbVEst+NbVSud+NbVOuest+NbVToit;

public
  parameter Boolean useReduction=false  annotation(Dialog(tab="Glazing"));
public
  parameter Integer TypeFenetrePF=1
    "Choice of type of window or French window"                                 annotation (Dialog(tab="Glazing"),choices(choice= 1
        "I do not know - no frame",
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
                                                             annotation(Dialog(enable=useReduction,tab="Vitrages"));
parameter Real position=0.90
    "Glazing position: = 0.9 if inner and = 1 if outer"
                                                       annotation(Dialog(enable= useReduction,tab="Vitrages"));
parameter Real rideaux=0.85
    "Presence of curtains: = 0.85 if yes and = 1 if not"
                                                        annotation(Dialog(enable=useReduction,tab="Vitrages"));
parameter Real ombrages=0.85
    "Obstacles shading (vegetation, neighborhood): = 0.85 if yes et = 1 if not"
                                                                               annotation(Dialog(enable=useReduction,tab="Vitrages"));

public
  BuildSysPro.Building.AirFlow.HeatTransfer.AirNode airNode(Tair=Tair, V=Vair)
    annotation (Placement(transformation(extent={{58,0},{78,20}})));

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_sky annotation (
      Placement(transformation(extent={{-100,74},{-80,94}}), iconTransformation(
          extent={{-100,74},{-80,94}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext annotation (
      Placement(transformation(extent={{-100,-32},{-80,-12}}),
        iconTransformation(extent={{-100,-32},{-80,-12}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int annotation (
      Placement(transformation(extent={{78,-30},{98,-10}}), iconTransformation(
          extent={{78,-30},{98,-10}})));
  Modelica.Blocks.Interfaces.RealInput G[10] annotation (Placement(
        transformation(extent={{-110,29},{-78,61}}), iconTransformation(extent={{-100,23},
            {-78,46}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_common
                                                                  if MurIntMitoyen
    annotation (Placement(transformation(extent={{80,80},{100,100}}),
        iconTransformation(extent={{74,20},{86,32}})));
  Modelica.Blocks.Interfaces.RealInput fermetureVolet if useVolet
    annotation (Placement(transformation(extent={{-90,-16},{-54,20}}),
        iconTransformation(extent={{-82,48},{-66,64}})));

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_int_inf
                                                                  if PlancherBasMitoyen
    annotation (Placement(transformation(extent={{78,-100},{98,-80}}),
        iconTransformation(extent={{20,-100},{32,-88}})));

protected
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PlancherHaut(
    caracParoi=paraPlancherHaut,
    S=SurfacePlancherHaut,
    alpha_ext=absPlancherHaut,
    eps=epsPlancherHaut,
    hs_ext=hse_plancherHaut,
    hs_int=hsi_plancherHaut,
    GLOext=plancherHautExterne,
    ParoiInterne=not plancherHautExterne,
    incl=0,
    RadExterne=false) if not PlancherHautMitoyen
                 annotation (Placement(transformation(extent={{-5,86},{8,98}})));

  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.B_Coefficient
    b_PlancherBas(b=bPlancherBas) if not PlancherBasMitoyen
    "Temperature reduction coefficient of the floor (if not adjoining)"
    annotation (Placement(transformation(extent={{-70,-70},{-54,-54}})));

  BuildSysPro.Building.AirFlow.HeatTransfer.AirRenewal RenouvellementAir(Qv=
        renouvAir*Vair, use_Qv_in=use_Qv_in)
    "Air renewal rate of the building or thermal zone (m3/h)"
    annotation (Placement(transformation(extent={{-70,-86},{-54,-70}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.B_Coefficient
    b_PlancherHaut(b=bPlancherHaut) if not plancherHautExterne
    "Temperature reduction coefficient of the ceiling (if the ceiling is not external)"
    annotation (Placement(transformation(extent={{-64,82},{-44,102}})));

   BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PorteEntreeExt(GLOext=false,
    caracParoi=paraPorteEntree,
    S=SurfacePorteEntree,
    hs_ext=hse_murs,
    hs_int=hsi_murs,
    alpha_ext=absMurs,
    eps=epsMurs,
    ParoiInterne=true) if PorteEntree
    annotation (Placement(transformation(extent={{-4,7},{7,19}})));

  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall MurNord(GLOext=true,
    caracParoi=paraParoiExt,
    S=SurfaceMursNord,
    hs_ext=hse_murs,
    hs_int=hsi_murs,
    alpha_ext=absMurs,
    eps=epsMurs) if MurExtNord
    annotation (Placement(transformation(extent={{-5,70},{8,82}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall MurEst(GLOext=true,
    caracParoi=paraParoiExt,
    S=SurfaceMursEst,
    hs_ext=hse_murs,
    hs_int=hse_murs,
    alpha_ext=absMurs,
    eps=epsMurs) if MurExtEst
    annotation (Placement(transformation(extent={{-4,54},{7,65}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall MurSud(GLOext=true,
    caracParoi=paraParoiExt,
    S=SurfaceMursSud,
    hs_ext=hse_murs,
    hs_int=hsi_murs,
    alpha_ext=absMurs,
    eps=epsMurs)  if MurExtSud
    annotation (Placement(transformation(extent={{-5,37},{8,49}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall MurOuest(GLOext=true,
    caracParoi=paraParoiExt,
    S=SurfaceMursOuest,
    alpha_ext=absMurs,
    eps=epsMurs,
    hs_ext=hse_murs,
    hs_int=hsi_murs)  if MurExtOuest
    annotation (Placement(transformation(extent={{-5,21},{8,33}})));

    BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Window VitragesToiture(
    k=1/(1/Uw - 1/hse_murs - 1/hsi_murs),
    TrDir=TrDir,
    TrDif=TrDif,
    AbsDir=AbsDir,
    AbsDif=AbsDif,
    eps=epsVitrages,
    useReduction=useReduction,
    useVolet=useVolet,
    r1=0.63,
    r2=0.603,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    incl=0,
    S=SurfaceVitreeToit,
    hs_ext=hse_plancherHaut,
    hs_int=hsi_plancherHaut)   if VitrToit
    "Horizontal glazing located on the roof"
    annotation (Placement(transformation(extent={{-4,-22},{6,-12}})));

    BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Window VitragesNord(
    S=SurfaceVitreeNord,
    k=1/(1/Uw-1/hse_murs-1/hsi_murs),
    TrDir=TrDir,
    TrDif=TrDif,
    AbsDir=AbsDir,
    AbsDif=AbsDif,
    eps=epsVitrages,
    hs_ext=hse_murs,
    hs_int=hsi_murs,
    useReduction=useReduction,
    useVolet=useVolet,
    r1=0.63,
    r2=0.603,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages,
    TypeFenetrePF=TypeFenetrePF)           if VitrNord
    annotation (Placement(transformation(extent={{-6,-40},{4,-28}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Window VitragesEst(S=
        SurfaceVitreeEst,
    k=1/(1/Uw-1/hse_murs-1/hsi_murs),
    TrDir=TrDir,
    TrDif=TrDif,
    AbsDir=AbsDir,
    AbsDif=AbsDif,
    eps=epsVitrages,
    hs_ext=hse_murs,
    hs_int=hsi_murs,
    useReduction=useReduction,
    useVolet=useVolet,
    r1=0.63,
    r2=0.603,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages)         if VitrEst
    annotation (Placement(transformation(extent={{-6,-54},{4,-44}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Window VitragesSud(S=
        SurfaceVitreeSud,
    k=1/(1/Uw-1/hse_murs-1/hsi_murs),
    TrDir=TrDir,
    TrDif=TrDif,
    AbsDir=AbsDir,
    AbsDif=AbsDif,
    eps=epsVitrages,
    hs_ext=hse_murs,
    hs_int=hsi_murs,
    useReduction=useReduction,
    useVolet=useVolet,
    r1=0.63,
    r2=0.603,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages)         if VitrSud
    annotation (Placement(transformation(extent={{-6,-68},{4,-58}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Window VitragesOuest(S=
        SurfaceVitreeOuest,
    k=1/(1/Uw-1/hse_murs-1/hsi_murs),
    TrDir=TrDir,
    TrDif=TrDif,
    AbsDir=AbsDif,
    AbsDif=AbsDif,
    eps=epsVitrages,
    hs_ext=hse_murs,
    hs_int=hsi_murs,
    useReduction=useReduction,
    useVolet=useVolet,
    r1=0.63,
    r2=0.603,
    TypeFenetrePF=TypeFenetrePF,
    voilage=voilage,
    position=position,
    rideaux=rideaux,
    ombrages=ombrages)         if VitrOuest
    annotation (Placement(transformation(extent={{-6,-82},{4,-72}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PlancherBas(
      ParoiInterne=true, RadInterne=true,
    caracParoi=paraPlancher,
    S=SurfacePlancherBas,
    InitType=BuildSysPro.Utilities.Types.InitCond.SteadyState,
    hs_ext=hse_plancherBas,
    hs_int=hsi_plancherBas)
    annotation (Placement(transformation(extent={{-7,-98},{6,-86}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall PlancherIntermediaire(
      ParoiInterne=true,
    caracParoi=paraPlancherInt,
    hs_ext=hse_plancherBas,
    hs_int=hsi_plancherBas,
    S=SurfacePlancherInt,
    RadInterne=true) if NbNiveaux > 1
    annotation (Placement(transformation(extent={{47,-30},{61,-16}})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor
    PontsThermiques(G=pontsThermiques)
    "Thermal bridges of the building or thermal zone (W/K)"
    annotation (Placement(transformation(extent={{-70,-98},{-56,-84}})));

public
  BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXzone
                                                fLUXzone(beta=beta)
    annotation (Placement(transformation(extent={{-66,38},{-46,58}})));

  Modelica.Blocks.Math.MultiSum multiSum(k=fill(1/NbNiveaux, NbV), nu=NbV)
                                                 annotation (Placement(
        transformation(
        extent={{-6,-6},{6,6}},
       rotation=0,
        origin={68,-50})));

protected
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall MurMitoyen(
    caracParoi=paraParoiMitoyen,
    hs_int=hsi_murs,
    ParoiInterne=true,
    GLOext=false,
    S=SurfaceMursMitoyen,
    hs_ext=hsi_murs) if MurIntMitoyen
    annotation (Placement(transformation(extent={{81,60},{95,74}})));

  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall Refend(
    ParoiInterne=true,
    hs_ext=hsi_murs,
    hs_int=hsi_murs,
    RadInterne=false,
    S=SurfaceMursRefend,
    caracParoi=paraMurRefend)
     if MurRefend
    annotation (Placement(transformation(extent={{45,30},{59,44}})));
  Modelica.Blocks.Math.Gain gain(k=(NbNiveaux - 1)) if NbNiveaux >1 annotation (Placement(
        transformation(
        extent={{-6,-6},{6,6}},
        rotation=90,
        origin={92,-40})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.Wall MurSurAutreLocal(
    ParoiInterne=true,
    hs_ext=hsi_murs,
    hs_int=hsi_murs,
    RadInterne=false,
    caracParoi=paraMurSurLocal,
    S=SurfaceMurslocal) if MurSurLocal
    annotation (Placement(transformation(extent={{-4,-8},{7,4}})));
  BuildSysPro.Building.BuildingEnvelope.HeatTransfer.B_Coefficient b_local(b=bMurSurLocal) if MurSurLocal
    "Temperature reduction coefficient of walls overlooking an adjacent space"
    annotation (Placement(transformation(extent={{-64,20},{-48,36}})));

public
  parameter Boolean use_Qv_in=false "Prescribed volume flow rate"
    annotation (Dialog(tab="Global parameters"));

  Modelica.Blocks.Interfaces.RealInput Qv  if use_Qv_in
    "Air renewal rate in m3/h"                                                     annotation (Placement(
        transformation(
        extent={{-16,-16},{16,16}},
        rotation=0,
        origin={-94,-2}), iconTransformation(extent={{-11,-11},{11,11}}, origin=
           {-89,3})));

equation
  if MurExtNord then
    connect(T_sky, MurNord.T_sky) annotation (Line(points={{-90,84},{-22,84},{-22,
            70.6},{-4.35,70.6}}, color={85,85,255}));
  connect(airNode.port_a, MurNord.T_int) annotation (Line(points={{68,6},{34,6},
            {34,74.2},{7.35,74.2}},
                                 color={191,0,0}));
    connect(T_ext, MurNord.T_ext) annotation (Line(points={{-90,-22},{-54,-22},
            {-14,-22},{-14,74.2},{-4.35,74.2}}, color={191,0,0}));
    connect(fLUXzone.FluxIncExtNorth, MurNord.FluxIncExt) annotation (Line(
          points={{-45,52.2},{-37.5,52.2},{-37.5,81.4},{-0.45,81.4}}, color={
            255,192,1}));
  end if;

  if MurExtEst then
    connect(T_sky, MurEst.T_sky) annotation (Line(points={{-90,84},{-22,84},{-22,
            54.55},{-3.45,54.55}}, color={85,85,255}));
    connect(T_ext, MurEst.T_ext) annotation (Line(points={{-90,-22},{-54,-22},{
            -14,-22},{-14,57.85},{-3.45,57.85}}, color={191,0,0}));
    connect(airNode.port_a, MurEst.T_int) annotation (Line(points={{68,6},{50,6},
            {34,6},{34,57.85},{6.45,57.85}},
                                       color={191,0,0}));
    connect(fLUXzone.FluxIncExtEast, MurEst.FluxIncExt) annotation (Line(points=
           {{-45,44.4},{-22.5,44.4},{-22.5,64.45},{-0.15,64.45}}, color={255,
            192,1}));
  end if;
  if MurExtSud then
    connect(T_sky, MurSud.T_sky) annotation (Line(points={{-90,84},{-22,84},{-22,
            37.6},{-4.35,37.6}}, color={85,85,255}));
    connect(T_ext, MurSud.T_ext) annotation (Line(points={{-90,-22},{-14,-22},{
            -14,41.2},{-4.35,41.2}}, color={191,0,0}));
    connect(airNode.port_a, MurSud.T_int) annotation (Line(points={{68,6},{34,6},
            {34,41.2},{7.35,41.2}},
                                color={191,0,0}));
    connect(fLUXzone.FluxIncExtSouth, MurSud.FluxIncExt)
      annotation (Line(points={{-45,48.4},{-0.45,48.4}}, color={255,192,1}));
  end if;
  if MurExtOuest then
    connect(T_sky, MurOuest.T_sky) annotation (Line(points={{-90,84},{-90,84},{
            -22,84},{-22,21.6},{-4.35,21.6}}, color={85,85,255}));
    connect(T_ext, MurOuest.T_ext) annotation (Line(points={{-90,-22},{-14,-22},
            {-14,25.2},{-4.35,25.2}}, color={191,0,0}));
    connect(airNode.port_a, MurOuest.T_int) annotation (Line(points={{68,6},{52,
            6},{34,6},{34,25.2},{7.35,25.2}},
                                        color={191,0,0}));
    connect(fLUXzone.FluxIncExtWest, MurOuest.FluxIncExt) annotation (Line(
          points={{-45,40.4},{-23.5,40.4},{-23.5,32.4},{-0.45,32.4}}, color={
            255,192,1}));
  end if;

  if not PlancherHautMitoyen then

    if plancherHautExterne then
      connect(T_sky, PlancherHaut.T_sky) annotation (Line(points={{-90,84},{-4.35,
              84},{-4.35,86.6}}, color={85,85,255}));
      connect(fLUXzone.FluxIncExtRoof, PlancherHaut.FluxIncExt) annotation (
          Line(points={{-45,56.4},{-45,97.4},{-0.45,97.4}}, color={255,192,1}));
      connect(T_ext, PlancherHaut.T_ext) annotation (Line(points={{-90,-22},{-78,
              -22},{-78,90.2},{-4.35,90.2}}, color={191,0,0}));
    else
      connect(T_ext, b_PlancherHaut.port_ext) annotation (Line(points={{-90,-22},{-78,-22},{-78,96},{-62,96}},
                                            color={191,0,0}));
    connect(b_PlancherHaut.port_int, airNode.port_a) annotation (Line(points={{-62,88},{-74,88},{-74,78},{68,78},{68,6}},
                                                 color={191,0,0}));
     connect(PlancherHaut.T_ext, b_PlancherHaut.Tponder) annotation (Line(points={{-4.35,90.2},{-27.15,90.2},{-27.15,92},{-50,92}},
                                                              color={191,0,0}));
    end if;
  end if;

  if not PlancherBasMitoyen then
    connect(T_ext, b_PlancherBas.port_ext) annotation (Line(points={{-90,-22},{-80,-22},{-80,-58.8},{-68.4,-58.8}},
                                                 color={191,0,0}));
    connect(b_PlancherBas.port_int, airNode.port_a) annotation (Line(points={{-68.4,-65.2},{-80,-65.2},{-80,-98},{68,-98},{68,6}},
                                                     color={191,0,0}));
    connect(b_PlancherBas.Tponder, PlancherBas.T_ext) annotation (Line(points={{-58.8,-62},{-31.5,-62},{-31.5,-93.8},{-6.35,-93.8}},
                                                            color={191,0,0}));
  else
    connect(PlancherBas.T_ext, T_int_inf) annotation (Line(points={{-6.35,-93.8},
            {-12,-93.8},{-12,-100},{88,-100},{88,-90}}, color={191,0,0}));
  end if;

  connect(airNode.port_a, T_int)
    annotation (Line(points={{68,6},{88,6},{88,-20}}, color={191,0,0}));

  connect(G, fLUXzone.G) annotation (Line(points={{-94,45},{-84,45},{-84,48.5},
          {-66.3,48.5}},color={0,0,127}));

  connect(T_ext, PontsThermiques.port_a) annotation (Line(points={{-90,-22},{-90,
          -91},{-69.3,-91}}, color={191,0,0}));

  connect(PlancherHaut.T_int, airNode.port_a) annotation (Line(points={{7.35,90.2},
          {34,90.2},{34,6},{68,6}},
                                color={191,0,0}));

  connect(airNode.port_a, PlancherBas.T_int) annotation (Line(points={{68,6},{32,
          6},{32,-93.8},{5.35,-93.8}},color={191,0,0}));

if NbNiveaux > 1 then
    connect(multiSum.y, gain.u) annotation (Line(points={{75.02,-50},{84,-50},{84,
          -47.2},{92,-47.2}}, color={0,0,127}));
  connect(PlancherIntermediaire.FluxAbsInt, gain.y) annotation (Line(points={{56.1,
          -19.5},{56.1,-33.4},{92,-33.4}}, color={0,0,127}));
  connect(airNode.port_a, PlancherIntermediaire.T_ext) annotation (Line(points={
          {68,6},{56,6},{40,6},{40,-25.1},{47.7,-25.1}}, color={191,0,0}));
  connect(airNode.port_a, PlancherIntermediaire.T_int) annotation (Line(points={
          {68,6},{86,6},{86,-25.1},{60.3,-25.1}}, color={191,0,0}));
end if;

 if VitrToit then
  connect(VitragesToiture.CLOTr, multiSum.u[NbVNord+NbVEst+NbVSud+NbVOuest+NbVToit]) annotation (Line(points={{5.5,
            -14.5},{33.75,-14.5},{33.75,-50},{62,-50}},
                                                     color={255,192,1}));
    connect(VitragesToiture.FluxIncExt, fLUXzone.FluxIncExtRoof) annotation (
        Line(points={{-0.5,-14.5},{-0.5,-15.25},{-45,-15.25},{-45,56.4}}, color=
           {255,192,1}));
    connect(T_ext, VitragesToiture.T_ext) annotation (Line(points={{-90,-22},{-48,
            -22},{-48,-18.5},{-3.5,-18.5}}, color={191,0,0}));
    connect(VitragesToiture.T_int, T_int) annotation (Line(points={{5.5,-18.5},
            {44.75,-18.5},{44.75,-20},{88,-20}}, color={191,0,0}));
  if useVolet then
      connect(fermetureVolet, VitragesToiture.fermeture_volet) annotation (Line(
        points={{-72,2},{-40,2},{-40,-13.5},{-3.5,-13.5}}, color={0,0,127}));
  end if;
  end if;

if VitrNord then
  connect(VitragesNord.CLOTr, multiSum.u[NbVNord]) annotation (Line(points={{3.5,-31},
            {32.75,-31},{32.75,-50},{62,-50}},     color={255,192,1}));
    connect(fLUXzone.FluxIncExtNorth, VitragesNord.FluxIncExt) annotation (Line(
          points={{-45,52.2},{-38,52.2},{-38,-31},{-2.5,-31}}, color={255,192,1}));
    connect(T_ext, VitragesNord.T_ext) annotation (Line(points={{-90,-22},{-90,
            -22},{-16,-22},{-16,-35.8},{-5.5,-35.8}}, color={191,0,0}));
    connect(airNode.port_a, VitragesNord.T_int) annotation (Line(points={{68,6},{
            32,6},{32,-35.8},{3.5,-35.8}},
                                      color={191,0,0}));
  if useVolet then
  connect(fermetureVolet, VitragesNord.fermeture_volet) annotation (Line(points={{-72,2},
              {-52,2},{-52,-29.8},{-5.5,-29.8}},     color={0,0,127}));
  end if;
end if;

if VitrEst then
    connect(VitragesEst.CLOTr, multiSum.u[NbVNord+NbVEst]) annotation (Line(points={{3.5,
            -46.5},{32.75,-46.5},{32.75,-50},{62,-50}},
                                                     color={255,192,1}));
    connect(fLUXzone.FluxIncExtEast, VitragesEst.FluxIncExt) annotation (Line(
          points={{-45,44.4},{-38,44.4},{-38,-46.5},{-2.5,-46.5}}, color={255,
            192,1}));

    connect(T_ext, VitragesEst.T_ext) annotation (Line(points={{-90,-22},{-16,-22},
            {-16,-50.5},{-5.5,-50.5}}, color={191,0,0}));
     connect(airNode.port_a, VitragesEst.T_int) annotation (Line(points={{68,6},{
            68,6},{32,6},{32,-50.5},{3.5,-50.5}},
                                             color={191,0,0}));
  if useVolet then
  connect(fermetureVolet, VitragesEst.fermeture_volet) annotation (Line(points={{-72,2},
              {-52,2},{-52,-45.5},{-5.5,-45.5}},      color={0,0,127}));
  end if;
end if;

if VitrSud then
    connect(VitragesSud.CLOTr, multiSum.u[NbVNord+NbVEst+NbVSud]) annotation (Line(points={{3.5,-60.5},
          {31.75,-60.5},{31.75,-50},{62,-50}}, color={255,192,1}));
    connect(fLUXzone.FluxIncExtSouth, VitragesSud.FluxIncExt) annotation (Line(
          points={{-45,48.4},{-38,48.4},{-38,-60.5},{-2.5,-60.5}}, color={255,
            192,1}));
    connect(T_ext, VitragesSud.T_ext) annotation (Line(points={{-90,-22},{-16,-22},
            {-16,-64.5},{-5.5,-64.5}}, color={191,0,0}));
       connect(airNode.port_a, VitragesSud.T_int) annotation (Line(points={{68,6},{
            32,6},{32,-64.5},{3.5,-64.5}},
                                      color={191,0,0}));
  if useVolet then
  connect(fermetureVolet, VitragesSud.fermeture_volet) annotation (Line(points={{-72,2},
              {-52,2},{-52,-59.5},{-5.5,-59.5}},      color={0,0,127}));
  end if;
end if;

if VitrOuest then
    connect(VitragesOuest.CLOTr, multiSum.u[NbVNord+NbVEst+NbVSud+NbVOuest]) annotation (Line(points={{3.5,
            -74.5},{32.75,-74.5},{32.75,-50},{62,-50}},
                                                     color={255,192,1}));
    connect(fLUXzone.FluxIncExtWest, VitragesOuest.FluxIncExt) annotation (Line(
          points={{-45,40.4},{-45,-74.5},{-2.5,-74.5}}, color={255,192,1}));
    connect(T_ext, VitragesOuest.T_ext) annotation (Line(points={{-90,-22},{-16,
            -22},{-16,-78.5},{-5.5,-78.5}}, color={191,0,0}));
         connect(airNode.port_a, VitragesOuest.T_int) annotation (Line(points={{68,6},{
            68,6},{32,6},{32,-78.5},{3.5,-78.5}},
                                                color={191,0,0}));

    if useVolet then
  connect(fermetureVolet, VitragesOuest.fermeture_volet) annotation (Line(points={{-72,2},
              {-52,2},{-52,-68},{-5.5,-68},{-5.5,-73.5}},       color={0,0,127}));
  end if;
end if;

  connect(T_ext, RenouvellementAir.port_a) annotation (Line(points={{-90,-22},{
          -90,-22},{-90,-78},{-94,-78},{-69.2,-78}}, color={191,0,0}));
  connect(airNode.port_a, RenouvellementAir.port_b) annotation (Line(points={{68,
          6},{68,6},{68,-96},{68,-98},{-44,-98},{-44,-78},{-54.8,-78}}, color={191,
          0,0}));

if MurIntMitoyen then
    connect(MurMitoyen.T_int, T_int) annotation (Line(points={{94.3,64.9},{94.3,
            48.45},{88,48.45},{88,-20}}, color={191,0,0}));
    connect(MurMitoyen.T_ext, T_int_common) annotation (Line(points={{81.7,64.9},
            {81.7,90},{90,90}}, color={191,0,0}));
  end if;

  if MurRefend then
  connect(airNode.port_a, Refend.T_ext) annotation (Line(points={{68,6},{40,6},{40,
          34.9},{45.7,34.9}}, color={191,0,0}));
  connect(Refend.T_int, airNode.port_a)
    annotation (Line(points={{58.3,34.9},{68,34.9},{68,6}}, color={191,0,0}));
  end if
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-94,82},{86,-100}},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          lineThickness=0.5,
          lineColor={95,95,95}),
        Rectangle(
          extent={{-66,-26},{-36,-100}},
          pattern=LinePattern.None,
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-18,-24},{48,-60}},
          pattern=LinePattern.None,
          fillColor={170,213,255},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-66,58},{-38,20}},
          pattern=LinePattern.None,
          fillColor={170,213,255},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-18,58},{48,20}},
          pattern=LinePattern.None,
          fillColor={170,213,255},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Rectangle(
          extent={{20,100},{48,82}},
          lineColor={95,95,95},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{42,98},{26,84}},
          lineColor={95,95,95},
          lineThickness=1,
          fillColor={255,255,255},
          fillPattern=FillPattern.CrossDiag)}),
                                Diagram(coordinateSystem(preserveAspectRatio=false)));

  connect(multiSum.y, PlancherBas.FluxAbsInt) annotation (Line(points={{75.02,-50},
          {78,-50},{78,-89},{1.45,-89}},    color={0,0,127}));

  connect(PontsThermiques.port_b, airNode.port_a) annotation (Line(points={{-56.7,
          -91},{-36,-91},{-36,-102},{66,-102},{66,6},{68,6}}, color={191,0,0}));

  if MurSurLocal then
   connect(b_local.Tponder, MurSurAutreLocal.T_ext) annotation (Line(points={{-52.8,28},{-52.8,-3.8},{-3.45,-3.8}},
                                  color={191,0,0}));
  connect(MurSurAutreLocal.T_int, airNode.port_a) annotation (Line(points={{6.45,-3.8},
            {47.15,-3.8},{47.15,6},{68,6}},
                                          color={191,0,0}));
    connect(T_ext, b_local.port_ext) annotation (Line(points={{-90,-22},{-90,-22},{-90,31.2},{-62.4,31.2}},
                                      color={191,0,0}));
    connect(T_int, b_local.port_int) annotation (Line(points={{88,-20},{-76,-20},{-76,24.8},{-62.4,24.8}},
                                      color={191,0,0}));
  end if;

  if PorteEntree then
    connect(T_ext, PorteEntreeExt.T_ext) annotation (Line(points={{-90,-22},{-92,
            -22},{-92,10},{-3.45,10},{-3.45,11.2}}, color={191,0,0}));
  connect(airNode.port_a, PorteEntreeExt.T_int)
    annotation (Line(points={{68,6},{68,11.2},{6.45,11.2}}, color={191,0,0}));
  end if;

if use_Qv_in then
  connect(Qv, RenouvellementAir.Qv_in) annotation (Line(points={{-94,-2},{-62,-2},
          {-62,-70.96}}, color={0,0,127}));
end if;
                                                                                                      annotation(Dialog(tab="Global parameters"),
              Documentation(info="<html>
<p><u><b>Hypotheses and equations</b></u></p>
<p>This thermal zone model is intended to be transverse to the different branches of the tertiary sector and residential configurations and allows the treatment of the following configurations (non-exhaustive list):</p>
<ul>
<li>single-zone tertiary branches: office, business, hotel, education,</li>
<li>single-zone and multi-zone residential (dwellings being generally air-conditioned in the night zone in French DOM).</li>
</ul>
<p>Data concerning the geometry of the zone, the boundary conditions (b lower floor and b upper floor) are filled in <a href=\"BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel\">records</a>.</p>
<p>The model parameters are essentially:</p>
<ul>
<li>the surfaces of walls and glazing by orientation, thermal bridges, and air renewal with a drop-down menu on the available records,</li>
<li>the composition of walls with a drop-down menu per wall on records of type Ceiling, ExtWall, Floor of the BuildSysPro library,</li>
<li>adjoinment to another thermal zone with 3 options: wall, lower floor, upper floor,</li>
<li>the thermal and optical properties of glazing, the presence of shutters, the use of reduction coefficients to account for close and distant masks,</li>
<li>the emissivity and absorptivity of the walls,</li>
<li>the convective transfer coefficients of the walls.</li>
</ul>
<p><u><b>Bibliography</b></u></p>
<p>Project P11BP MDE in the islands.</p>
<p>One of the 2016 LPs of the MDE in the islands project consists of a complete review of hypotheses and building models used for French CEE DOM sheets calculations.</p>
<p>Ultimately, the objective is to build a knowledge base on buildings located in DOMs through a library of models under Dymola, usable for CEE calculations but also to build simulators, calculate the CSPE value of renovation actions, or perform various STD studies.</p>
<p><u><b>Instructions for use</b></u></p>
<p><u><i>Single-zone application</i></u></p>
<p>The interfaces are the same as those of other BuildSysPro standard buildings (Tint, Text, Tciel, G[10]).</p>
<p>A record of type BuildingType for inputting data into the zone (walls surface areas by orientation, thermal bridges, air renewal rate).</p>
<p>In single-zone, the adjacency with one or more thermal zones can be treated with temperature reduction coefficients b (between 0 and 1) of the roof, the lower floor, and walls on adjacent spaces.</p>
<p>When it is not adjoining, the upper floor (ceiling) can be:</p>
<ol>
<li>either external (plancherHautExterne = true) and in this case, it is exposed to horizontal solar flux and connected to the outdoor environment without temperature reduction coefficient b,</li>
<li>or internal (plancherHautExterne = false) and in this case it is connected to the outdoor environment by a temperature reduction coefficient b.</li>
</ol>
<p><u><i>Multi-zone application</i></u></p>
<p>The generic box allows the creation of multi-zone models.</p>
<p>In this case, each thermal zone is parameterized separately and then the thermal zones are connected together.</p>
<ol>
<li><u><i>Horizontal connection by walls</i></u></li>
<p>The adjoining wall is assigned to one of the 2 zones and parameterized in the zone to which it is assigned: SurfaceMursMitoyen in the record BuildingType, MurIntMitoyen = true in the zone parameters.</p>
<p>The thermal port TzoneMit of the zone containing the adjoining wall must then be connected to the thermal port Tint of the other zone.</p>
<li><u><i>Vertical connection by the floor</i></u></li>
<p>The adjoining floor is assigned to the zone above because it receives the solar flux transmitted from this zone. It is therefore parameterized in the zone above: wall composition, plancherBasMitoyen = true.</p>
<p>The thermal zone located below is parameterized plancherHautMitoyen and in this case it does not have an upper floor.</p>
<p>The thermal port TzoneInf of the upper thermal zone must then be connected to the thermal port Tint of the lower thermal zone.</p>
</ol>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>This model is designed for simple configurations and does not allow the treatment of a lower or upper floor that is both adjoining and overlooking the outside.</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated on the single-zone Mozart house in free and regulated evolution - Vincent Magnaudeix, 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Vincent MAGNAUDEIX, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>"));
end GenericBox;
