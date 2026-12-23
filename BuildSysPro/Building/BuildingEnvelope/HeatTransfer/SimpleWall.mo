within BuildSysPro.Building.BuildingEnvelope.HeatTransfer;
model SimpleWall "Wall simple model"

  import      Modelica.Units.SI;

  // Optional parameters
  parameter Boolean RadInterne=false
    "Inclusion of irradiation which is absorbed on the inner face"
    annotation (Dialog(group="Options"),choices(choice=true "yes", choice=false "no", radioButtons=true));
  parameter Boolean RadExterne=false
    "Inclusion of irradiation which is absorbed on the outer face"
    annotation (Dialog(group="Options"),choices(choice=true "yes", choice=false "no", radioButtons=true));
  parameter Boolean GLOext=false
    "Inclusion of LW radiation (infrared) between the wall, the environment and the sky"
    annotation (Dialog(group="Options"),choices(choice=true "yes", choice=false "no", radioButtons=true));

  // General properties
  parameter SI.Area S=1 "Wall surface without windows"
    annotation (Dialog(group="General properties of the wall"));
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall caracParoi
    "Wall composition"
    constrainedby BuildSysPro.Utilities.Records.GenericWall
    annotation (choicesAllMatching=true, Dialog(group="General properties of the wall"));
  parameter SI.CoefficientOfHeatTransfer hs_ext=25
    "Global or convective surface exchange coefficient on the outer face depending on the selected mode (GLOext)"
    annotation (Dialog(group="General properties of the wall"));
  parameter SI.CoefficientOfHeatTransfer hs_int=7.69
    "Surface exchange coefficient on the inner face"
    annotation (Dialog(group="General properties of the wall"));
  parameter Real skyViewFactor=0
    "Average sky view factor between walls and the sky (example: skyViewFactor(flat roof)=1, skyViewfactor(vertical wall in clear environment)=0.5)"
    annotation (Dialog(enable=GLOext,group="General properties of the wall"));
  parameter Real alpha_ext=0.6
    "Absorption coefficient of the outer wall in the visible (around 0.3 for clear walls and 0.9 for dark shades)"
    annotation (Dialog(enable=RadExterne, group="General properties of the wall"));
  parameter Real eps=0.9 "Emissivity of the outer surface of the wall in LWR (concrete 0.9)"
    annotation (Dialog(enable=GLOext, group="General properties of the wall"));

  // Initialization
  parameter SI.Temperature Tp=293.15
    "Initial temperature of the wall"
    annotation (Dialog(group="Initialization"));
  parameter BuildSysPro.Utilities.Types.InitCond InitType=BuildSysPro.Utilities.Types.InitCond.SteadyState
    annotation (Dialog(group="Initialization"));

  // Wall U-value
  final parameter SI.SurfaceCoefficientOfHeatTransfer U_value = BuildSysPro.Building.BuildingEnvelope.Functions.U_Wall(
    wall_record=caracParoi,
    hs_int=hs_int,
    hs_ext=hs_ext)
    "Wall U-value";

  // Heat ports
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_ext
    "Outdoor air temperature"
    annotation (Placement(transformation(extent={{-100,-40},{-80,-20}}),
      iconTransformation(extent={{-100,-40},{-80,-20}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a Ts_ext
    "Outdoor temperature on the wall surface"
    annotation (Placement(transformation(extent={{-40,-40},{-20,-20}}),
      iconTransformation(extent={{-40,-40},{-20,-20}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b Ts_int
    "Indoor temperature on the wall surface"
    annotation (Placement(transformation(extent={{30,-40},{50,-20}}),
      iconTransformation(extent={{20,-40},{40,-20}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_b T_int
    "Indoor air temperature"
    annotation (Placement(transformation(extent={{80,-40},{100,-20}}),
      iconTransformation(extent={{80,-40},{100,-20}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a T_sky if GLOext
    "Sky temperature"
    annotation (Placement(transformation(extent={{-100,-100},{-80,-80}}),
      iconTransformation(extent={{-100,-100},{-80,-80}})));
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput FluxIncExt
 if RadExterne
    "SWR incident surface flux on the outer face"
    annotation (Placement(transformation(extent={{-120,10},{-80,50}}),
      iconTransformation(extent={{-40,40},{-20,60}})));
  Modelica.Blocks.Interfaces.RealInput FluxAbsInt if RadInterne
    "LWR and/or SWR flows which are absorbed by this wall on its inner face"
    annotation (Placement(transformation(extent={{140,50},{100,90}}),
      iconTransformation(extent={{40,40},{20,60}})));

  // Internal components

  // Solar irradiation
protected
  Modelica.Blocks.Math.Gain AbsMurExt(k=alpha_ext*S) if RadExterne
    annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-60,30})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow prescribedCLOAbsExt
 if RadExterne annotation (Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=90,
        origin={-30,10})));

  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow prescribedCLOAbsInt
 if RadInterne annotation (Placement(transformation(
        extent={{10,10},{-10,-10}},
        rotation=90,
        origin={40,50})));

  // Surface heat transfer on both wall faces
  BuildSysPro.BaseClasses.HeatTransfer.Components.LinearExtLWR EchangesGLOext(
    S=S,
    eps=eps,
    skyViewFactor=skyViewFactor) if GLOext
    annotation (Placement(transformation(extent={{-70,-70},{-50,-50}})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor convection_ext(G=hs_ext*
        S) annotation (Placement(transformation(extent={{-70,-40},{-50,-20}},
          rotation=0)));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor convection_int(G=hs_int*
        S) annotation (Placement(transformation(extent={{56,-40},{76,-20}},
          rotation=0)));

  // Conduction heat transfer through the wall
  BuildSysPro.BaseClasses.HeatTransfer.Components.HomogeneousNLayersWall ParoiNCouchesHomogenes(
    S=S,
    Tinit=Tp,
    InitType=InitType,
    n=caracParoi.n,
    m=caracParoi.m,
    e=caracParoi.e,
    mat=caracParoi.mat)
    annotation (Placement(transformation(extent={{-10,0},{10,20}})));

equation
  //slices connection in the case of a conventional wall
  connect(ParoiNCouchesHomogenes.port_a, Ts_ext);
  connect(ParoiNCouchesHomogenes.port_b, Ts_int);

  // Solar irradiation
  connect(FluxIncExt, AbsMurExt.u) annotation (Line(
      points={{-100,30},{-72,30}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(AbsMurExt.y, prescribedCLOAbsExt.Q_flow) annotation (Line(
      points={{-49,30},{-49,30.5},{-30,30.5},{-30,20}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(prescribedCLOAbsExt.port, Ts_ext) annotation (Line(
      points={{-30,0},{-30,-30}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(prescribedCLOAbsInt.Q_flow, FluxAbsInt) annotation (Line(
      points={{40,60},{40,70},{120,70}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(prescribedCLOAbsInt.port, Ts_int) annotation (Line(
      points={{40,40},{40,-30}},
      color={191,0,0},
      smooth=Smooth.None));

  // Surface heat transfer on both wall faces
  connect(T_sky, EchangesGLOext.T_sky) annotation (Line(
      points={{-90,-90},{-80,-90},{-80,-64},{-69,-64}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(T_ext, EchangesGLOext.T_ext) annotation (Line(
      points={{-90,-30},{-80,-30},{-80,-56},{-69,-56}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(EchangesGLOext.Ts_ext, Ts_ext) annotation (Line(
      points={{-51,-60},{-30,-60},{-30,-30}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(convection_ext.port_b, Ts_ext) annotation (Line(
      points={{-51,-30},{-30,-30}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(T_ext, convection_ext.port_a) annotation (Line(
      points={{-90,-30},{-69,-30}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(convection_int.port_b, T_int) annotation (Line(
      points={{75,-30},{90,-30}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(convection_int.port_a, Ts_int) annotation (Line(
      points={{57,-30},{40,-30}},
      color={191,0,0},
      smooth=Smooth.None));
    annotation (Placement(transformation(
        extent={{12,-12},{-12,12}},
        rotation=0,
        origin={50,52})),
                Placement(transformation(extent={{-64,-44},{-44,-24}})),
      Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-100,-100},{100,
            100}})),
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,100}}),
                    graphics={
        Text(
          extent={{-98,132},{94,98}},
          lineColor={0,0,0},
          fillColor={225,206,155},
          fillPattern=FillPattern.Solid,
          textString="%name"),
        Line(
          points={{-90,-30},{86,-30}},
          color={0,0,0},
          smooth=Smooth.None),
        Rectangle(
          extent={{-20,100},{20,-100}},
          lineColor={0,0,255},
          fillPattern=FillPattern.Solid,
          fillColor={175,175,175})}),
    Documentation(info="<html>
<p><b>Wall simple linear model</b></p>
<p><u><b>Hypothesis and equation</b></u></p>
<p>This is a model of a simple wall. A conductive heat transfer occurs in the material which is defined by n homogeneous layers (each layer is discretized into equal sized meshes). Convective heat transfers occur on the two faces, internal and external.</p>
<p>Input solar fluxes with short wavelength (SWR) are absorbed at the surface considering the parameters <code>AbsWall</code>. This is the overall surface flux.</p>
<p>In case of long wavelength (LWR), exchanges are linearized with the model <a href=\"modelica://BuildSysPro.BaseClasses.HeatTransfer.Components.LinearExtLWR\"><code>LinearExtLWR</code></a>. The parameter <code>skyViewFactor</code> determines the share of SW radiation of the wall with the sky, considered at <code>T_sky</code>, and the external environment, considered at <code>T_ext</code>.</p>
<p>This model leads to a linear time-invariant model that can be reduced.</p>
<p><u><b>Bibliography</b></u></p>
<p>TF1 CLIM2000 modified in order to obtain a linear time-invariant model for the purposes of cities study.</p>
<p><u><b>Instructions for use</b></u></p>
<p>This wall can be an outer or inner wall.</p>
<p>The thermal ports <code>T_ext</code> and <code>T_int</code> must be connected to temperature nodes (connect <code>T_ext</code> to <code>T_dry</code> of <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.Meteofile\"><code>Meteofile</code></a>). The external incident flows <code>FluxAbs</code> can come from the solar boundary conditions model <a href=\"modelica://BuildSysPro.BoundaryConditions.Solar.Irradiation.SolarBC\"><code>SolarBC</code></a>.</p>
<p>The internal incident flows <code>FluxAbsInt</code> can come from occupants, heating systems but also from the redistribution of solar flux within a room (models from <a href=\"modelica://BuildSysPro.BoundaryConditions.Radiation\"><code>BoundaryConditions.Radiation</code></a> package).</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>Warning, default values ​​of convective coefficients are indicative only, and should not be taken as real values ​​in all cases.</p>
<p>The given exchange coefficients can be either global coefficients (sum of convective and radiative), or purely convective exchanges if radiative exchanges are treated elsewhere.</p>
<ul>
<li>Yew <code>GLOext = True</code>, then <code>hs_ext</code> is a purely convective coefficient</li>
<li>5.15 W/m&sup2;.K outside and 5.71 W:m&sup2;.K inside can be removed from the value of the recommended global exchange coefficient.</li>
</ul>
<p>Some indications:</p>
<ul>
<li>Vertical surfaces: <code>hs_int</code> = 7.69, <code>hs_ext</code> = 25</li>
<li>Horizontal surfaces: <code>hs_int</code> = 10, <code>hs_ext</code> = 25</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>Validated model - Gilles Plessis 03/2012</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Gilles PLESSIS, EDF (2012)<br>
--------------------------------------------------------------</b></p>
</html>",
      revisions="<html>
<p>Amy Lindsay 03/2014: change from FluxSolInput to RealInput for internal absorbed fluxes to avoid confusion (these fluxes absorbed in GLO or CLO can not only come from the sun, but also from other radiative sources)</p>
<p>Mathias Bouquerel 07/2019: the calculation of the wall U-value is added (takes into account the wall composition and heat transfer coefficients).</p>
</html>"),      Placement(transformation(extent={{46,-50},{66,-30}})),
Documentation(info="<HTML>
<p>
Illuminated wall model assembled from the ParoiComplete model and IlluminationTouteSurface. 
It uses TF1 from CLIM2000 with the difference that the exchange coefficient integrated into the model makes it possible to model: 
<p>
- either a global exchange between the surface temperature and an atmosphere, 
<p>
- either only a convective exchange towards the outside air; the surface node remains available to connect a radiative exchange model (for example with the surrounding sky and ground);
 
<p>
Rm. The input relating to the solar flux is intended to be connected to the generic weather block; it contains the following information (in order and for the record): 
<p>
- horizontal diffuse solar flux, 
<p>
- normal direct solar flux, 
<p>
- latitude, 
<p>
- longitude, 
<p>
- TU at t0 (simulation start date),
<p>
- date day at t0
 </p>
EAB April 2010
 </HTML>
"),
Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,100}}),
        graphics={
        Rectangle(
          extent={{-20,-20},{20,-100}},
          lineColor={0,0,0},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-80,0},{-40,0}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{40,0},{80,0}},
          color={0,0,0},
          smooth=Smooth.None),
        Ellipse(
          extent={{-80,90},{-40,50}},
          lineColor={0,0,0},
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-92,124},{90,102}},
          lineColor={0,0,255},
          textString="%name")}), Diagram(coordinateSystem(
          preserveAspectRatio=true, extent={{-100,-100},{100,100}}), graphics),
                Placement(transformation(extent={{-74,16},{-54,36}})));
end SimpleWall;
