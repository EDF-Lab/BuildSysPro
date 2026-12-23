within BuildSysPro.Systems.Miscellaneous;
model SkyCell
  import      Modelica.Units.SI;

  parameter SI.Area Section(min=0)=0.2 "Air passage section" annotation (Dialog(group="Geometrical parameters"));
  parameter SI.Area S(min=0)=40
    "Exchange surface with the outside (upper wall of the exchanger" annotation (Dialog(group="Geometrical parameters"));
  parameter SI.Length b=2 "Width of the wall" annotation (Dialog(group="Geometrical parameters"));
  parameter SI.Volume V(min=0)=100
    "Volume to be extracted from the room upstream of the exchanger" annotation (Dialog(group="Geometrical parameters"));

  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "Angle of inclination of the sensor with respect to the horizontal plane"
    annotation (Dialog(group="Geometrical parameters"));
  parameter SI.Emissivity EpsGLO(min=0, max=1)= 0.9
    "Hemispherical emissivity of the sensor for the long wavelength" annotation (Dialog(group="Radiative parameters"));
  parameter SI.Emissivity EpsCLO(min=0, max=1)= 0
    "Hemispherical emissivity of the sensor for the short wavelength" annotation (Dialog(group="Radiative parameters"));

  parameter SI.ThermodynamicTemperature Tmin(displayUnit="degC") = 295.15
    "Temperature from which the sensor starts to operate" annotation (Dialog(group="Regulator parameters"));
  parameter Modelica.Units.NonSI.Time_day Debut=180
    "Day when the exchanger is started"
    annotation (Dialog(group="Regulator parameters"));
  parameter Modelica.Units.NonSI.Time_day Fin=270
    "Day when the exchanger is stopped"
    annotation (Dialog(group="Regulator parameters"));
  parameter Modelica.Units.NonSI.Time_hour Periode=3
    "Minimum operating time of the exchanger (h)"
    annotation (Dialog(group="Regulator parameters"));
  parameter SI.Emissivity EpsSup=0.9
    "Emissivity of the upper wall of the exchanger" annotation (Dialog(group="Radiative parameters"));
  parameter SI.Emissivity EpsInf=0.9
    "Emissivity of the lower wall of the exchanger" annotation (Dialog(group="Radiative parameters"));
  parameter SI.Emissivity albedo=0.2 "albedo"  annotation (Dialog(group="Radiative parameters"));
  final parameter SI.Emissivity EpsSol=1 "soil emissivity"
 annotation (Dialog(group="Radiative parameters"));

  parameter Modelica.Units.NonSI.Angle_deg azimut=180
    "Azimuth of the sensor (Orientation with respect to the south) - S=0°, E=-90°, W=90°, N=180°"
    annotation (Dialog(group="Other parameters"));
  parameter SI.Velocity v(min=0)=0.0 "Wind speed" annotation (Dialog(group="Other parameters"));
  parameter SI.CoefficientOfHeatTransfer K(min=0)=0.1
    "Heat transfer coefficient between the lower face of the exchanger and the room to be ventilated"
                                                                                                        annotation (Dialog(group="Other parameters"));

  parameter SI.CoefficientOfHeatTransfer h=0.9*(1 - incl/90) + 3*(incl/90)
       + 3.5*v
    "Heat transfer coefficient between the upper face of the exchanger and the outside air"
                                                                                                    annotation (Dialog(group="Other parameters"));
  Modelica.Blocks.Interfaces.RealInput G[10]
    "Results: {DIFH, DIRN, DIRH, GLOH, t0, CosDir[1:3], Azimuth, Height}"
    annotation (Placement(transformation(extent={{-21,-21},{21,21}},
        rotation=180,
        origin={147,119}),
                     iconTransformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-90,-30})));
  BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXsurf fLUXsurf(
    azimut=azimut,
    incl=incl,
    albedo=albedo) "Incident flux" annotation (Placement(transformation(
        extent={{-11,11},{11,-11}},
        rotation=180,
        origin={103,119})));
public
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a Text_Tsol
    "Outside air temperature (equal to that of the ground)" annotation (
      Placement(transformation(extent={{-144,28},{-120,52}}),
        iconTransformation(extent={{-100,0},{-80,20}})));
  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a Tciel
    "Sky temperature" annotation (Placement(transformation(extent={{-144,
            116},{-120,140}}), iconTransformation(extent={{-100,40},{-80,60}})));
  SCSwitch Regulateur(
    Tmin=Tmin,
    Debut=Debut,
    Fin=Fin,
    Periode=Periode,
    t0=G[5])
    "ON/OFF regulation - Activates the sensor on [Debut;Fin] and if Tinput >= Tmin"
    annotation (Placement(transformation(
        extent={{-29,-29},{29,29}},
        rotation=0,
        origin={91,-53})));

  BuildSysPro.BaseClasses.HeatTransfer.Interfaces.HeatPort_a Tambiance
    "Ambient temperature (thermal losses from the sensor to the ambient)"
    annotation (Placement(transformation(
        extent={{-11,-11},{11,11}},
        rotation=180,
        origin={137,-117}), iconTransformation(extent={{-30,-140},{-10,-120}})));
  Modelica.Blocks.Math.Add add
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=180,
        origin={60,118})));
  Modelica.Blocks.Math.Gain AbsCLOCap(k=EpsCLO*S)
    "Absorption of solar radiation on the surface"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={18,118})));
  BuildSysPro.BaseClasses.HeatTransfer.Sources.PrescribedHeatFlow FluxAbs
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=-90,
        origin={-2,90})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ExtLWR EchangesGLO(
    S=S,
    incl=incl,
    GLO_env=true,
    GLO_ciel=true,
    eps=EpsGLO)
    "Infrared exchanges between the sensor surface and the sky + ground"
    annotation (Placement(transformation(
        extent={{-12,12},{12,-12}},
        rotation=0,
        origin={-70,70})));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor ConvectionAirExt(G=h*S)
    "Convective exchanges with the outside air on the sensor surface"
    annotation (Placement(transformation(extent={{-82,28},{-58,52}}, rotation=0)));
  BuildSysPro.BaseClasses.HeatTransfer.Components.ThermalConductor TransfertInf(G=K*S)
    "Thermal losses to the ambient characterized by a coefficient K"
    annotation (Placement(transformation(
        extent={{-12,-12},{12,12}},
        rotation=0,
        origin={22,-102})));
  Modelica.Blocks.Interfaces.RealInput dQv "Ventilation flow rate [Vol/h]"
    annotation (Placement(transformation(extent={{-168,-110},{-130,-72}}),
        iconTransformation(extent={{-120,-126},{-100,-106}})));
  Modelica.Thermal.HeatTransfer.Components.ThermalCollector CapteurCiel(m=3)
    "Collector of fluxes on the surface of the sky sensor"
    annotation (Placement(transformation(extent={{-26,-6},{20,40}})));
  BuildSysPro.Systems.Miscellaneous.SCExchanger Echangeur(
    Section=Section,
    V=V,
    S=S,
    b=b,
    EpsSup=EpsSup,
    EpsInf=EpsInf) "Heat exchanger on the underside of the sky sensor"
    annotation (Placement(transformation(extent={{-50,-80},{36,-10}})));
  Modelica.Blocks.Interfaces.RealOutput Puissance
    "Power recovered by the sensor - to be injected into the air node"
                                                  annotation (Placement(
        transformation(
        extent={{-17,-17},{17,17}},
        rotation=0,
        origin={155,-43}), iconTransformation(extent={{100,-50},{120,
            -30}})));

  Modelica.Blocks.Interfaces.RealInput Tmesure
    "Tmesure>=Tmin is a necessary condition for the sensor to operate[K]"
    annotation (Placement(transformation(extent={{-18,-18},{18,18}},
        rotation=90,
        origin={90,-124}),
        iconTransformation(extent={{-10,-10},{10,10}},
        rotation=90,
        origin={20,-130})));
  Modelica.Blocks.Interfaces.RealInput Tentree
    "Air temperature entering the sensor [K]"
    annotation (Placement(transformation(extent={{18,-18},{-18,18}},
        rotation=180,
        origin={-149,-33}),
        iconTransformation(extent={{-10,-10},{10,10}},
        rotation=0,
        origin={-110,-90})));
equation
  connect(Text_Tsol, ConvectionAirExt.port_a)
                                       annotation (Line(
      points={{-132,40},{-80.8,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(FluxAbs.port, CapteurCiel.port_a[3])             annotation (Line(
      points={{-3.4,79},{-3.4,38.4667},{-3,38.4667}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(ConvectionAirExt.port_b, CapteurCiel.port_a[2])
                                                   annotation (Line(
      points={{-59.2,40},{-3,40}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(Echangeur.dQv, dQv)                 annotation (Line(
      points={{-54.7778,-59},{-95.92,-59},{-95.92,-91},{-149,-91}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(add.y, AbsCLOCap.u) annotation (Line(
      points={{49,118},{30,118}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(FluxAbs.Q_flow, AbsCLOCap.y)             annotation (Line(
      points={{-3.4,99},{-3.4,118},{7,118}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(EchangesGLO.T_sky, Tciel) annotation (Line(
      points={{-80.8,76},{-80.8,128},{-132,128}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(EchangesGLO.Ts_ext, CapteurCiel.port_a[1]) annotation (Line(
      points={{-59.2,70},{-3,70},{-3,41.5333}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(EchangesGLO.T_ext, Text_Tsol)    annotation (Line(
      points={{-80.8,66.4},{-132,66.4},{-132,40}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(add.u2, fLUXsurf.FluxIncExt[1]) annotation (Line(
      points={{72,124},{82,124},{82,118.157},{90.9,118.157}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(add.u1, fLUXsurf.FluxIncExt[2]) annotation (Line(
      points={{72,112},{82,112},{82,118.89},{90.9,118.89}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(fLUXsurf.G, G)      annotation (Line(
      points={{115.1,119},{147,119}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Echangeur.Tp_inf, TransfertInf.port_a) annotation (Line(
      points={{-7,-73},{-7,-102},{11.2,-102}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(Echangeur.Puissance, Regulateur.u) annotation (Line(
      points={{40.7778,-45},{47.85,-45},{47.85,-35.6},{58.375,-35.6}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Regulateur.port_b, Tambiance)
                                    annotation (Line(
      points={{123.625,-53},{137,-53},{137,-117}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(Regulateur.y, Puissance) annotation (Line(
      points={{123.625,-36.5667},{128.55,-36.5667},{128.55,-43},{155,-43}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(CapteurCiel.port_b, Echangeur.Tp_sup) annotation (Line(
      points={{-3,-6},{-3,-28},{-7,-28},{-7,-17}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(TransfertInf.port_b, Regulateur.port_a) annotation (Line(
      points={{32.8,-102},{44,-102},{44,-53},{58.375,-53}},
      color={255,0,0},
      smooth=Smooth.None));
  connect(Regulateur.Tmesure, Tmesure) annotation (Line(
      points={{89.9125,-69.9167},{89.9125,-90.575},{90,-90.575},{90,-124}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(Tentree, Echangeur.Tentree) annotation (Line(
      points={{-149,-33},{-102.5,-33},{-102.5,-31},{-54.7778,-31}},
      color={0,0,127},
      smooth=Smooth.None));
  annotation (Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-160,
            -140},{180,140}},
        grid={1,1}),  graphics), Icon(coordinateSystem(preserveAspectRatio=false,
                  extent={{-100,-140},{100,60}},
        grid={1,1}),                  graphics={
        Text(
          extent={{-101,97},{96,51}},
          lineColor={0,0,0},
          textString="%name"),
        Line(
          points={{-100,-75},{-100,-124}},
          color={0,0,0},
          smooth=Smooth.None),
        Line(
          points={{100,-18},{100,-67}},
          color={0,0,0},
          smooth=Smooth.None),
        Polygon(
          points={{-100,-59},{100,1},{100,-18},{-100,-76},{-100,-59}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={170,213,255},
          fillPattern=FillPattern.Backward),
        Line(points={{0,-30},{57,27}},  color={0,0,255},
          pattern=LinePattern.Dot),
        Line(points={{0,-30},{-46,26}}, color={0,0,255},
          pattern=LinePattern.Dot),
        Polygon(
          points={{-49,30},{-39,30},{-49,20},{-49,30}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Line(points={{0,-29},{0,45}},   color={0,0,255},
          pattern=LinePattern.Dot),
        Polygon(
          points={{0,47},{5,39},{-6,39},{0,47}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{60,30},{50,30},{60,20},{60,30}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Line(points={{0,-29},{-25,40}}, color={0,0,255},
          pattern=LinePattern.Dot),
        Line(points={{0,-29},{30,40}},  color={0,0,255},
          pattern=LinePattern.Dot),
        Polygon(
          points={{33,41},{22,39},{36,31},{33,41}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-28,43},{-17,39},{-31,33},{-28,43}},
          lineColor={0,0,255},
          smooth=Smooth.None,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-4,-24},{6,-35}},
          lineColor={0,0,255},
          pattern=LinePattern.Dot,
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-100,-123},{100,-63},{100,-82},{-100,-140},{-100,
              -123}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={135,135,135},
          fillPattern=FillPattern.Backward)}),
    Documentation(info="<html>
<p><i><b>Sky sensor concept from the ANR VALERIE project for cooling a room by exploiting the radiative flux exchanged between the surface of an air exchanger and the celestial vault</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>The sky (or celestial vault) is the visible part of the celestial sphere. The sky is considered a cooling resource because it has a lower temperature than the outside air. This resource is almost permanent and potentially works during the day, when cooling by ventilation is inoperative. It is therefore an interesting resource to exploit in addition to nocturnal ventilation. </p>
<p>The sky sensor is designed to exploit this resource. It emits in long wavelength towards the celestial vault and is designed to heat up as little as possible in its environment. It must thus be able to reflect most of the solar flux. The sensor can normally be used as a cold source to cool the outside or inside air, the wall, the ceiling, etc. The sensor is used to cool the inside air. </p>
<p><u><b>Bibliography</b></u></p>
<p>Internship report Pengfei Gong, Sky sensor - Building cooling solutions exploiting environmental resources, 2012</p>
<p><u><b>Instructions for use</b></u></p>
<p>The Text, Tciel_Tsol and Gh ports are to be connected to the weather</p>
<p>For the 3 other temperatures:</p>
<p><ul>
<li>Tentree is the temperature of the air passing through the exchanger of the sky sensor and therefore extracted from the room to be cooled</li>
<li>Tambiance must be connected to the environment in which the air is drawn - the thermal losses not recovered by the exchanger will be injected there</li>
<li>Tmesure is the temperature conditioning the operation of the exchanger (if the measured temperature is greater than or equal to the cooling setpoint temperature, then the exchanger operates)</li>
</ul></p>
<p>A ventilation flow rate dQv must be given (in Vol/h - via a constant or a scenario file).</p>
<p>Finally, the power thus recovered by the sensor must be re-injected into the air node from which the air was extracted.</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>Pay attention to the units of the temperatures put in Input, they are all in Kelvin and must therefore be &quot;measured&quot; using an appropriate sensor</p>
<p><u><b>Validations</b></u></p>
<p>Validated model (Static calculations under Excel) - Pengfei Gong &amp; Aurélie Kaemmerlen 09/2012</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Pengfei GONG, Aurélie KAEMMERLEN, EDF (2012)<br>
--------------------------------------------------------------</b></p></html>"));
end SkyCell;
