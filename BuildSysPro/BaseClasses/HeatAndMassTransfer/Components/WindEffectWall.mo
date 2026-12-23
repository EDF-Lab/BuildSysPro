within BuildSysPro.BaseClasses.HeatAndMassTransfer.Components;
model WindEffectWall "Calculating the pressure portion by wind effect"

  parameter Boolean VITVFixe=false "Wind speed"
    annotation (Dialog(group="Choice of input"),choices(choice=false "weather file", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Boolean DIRVFixe=false "Orientation du vent"
    annotation (Dialog(group="Choice of input"),choices(choice=false "weather file", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Real VITVext=0 "Wind speed (m/s)"
    annotation(Dialog(enable= VITVFixe==true, group="User parameters"));
  parameter Real DIRVext=0 "Direction du vent par rapport au nord (°)"
    annotation(Dialog(enable= DIRVFixe==true, group="User parameters"));
  parameter Real PORS=0
    "Face orientation with respect to the south (°) (S=0°, E=-90°, W=90°, N=180°)";
  parameter Modelica.Units.SI.Length ZFAIT=2.5
    "Building hight";
  parameter Modelica.Units.SI.Length ZMET=10
    "Weather pylon hight";
  parameter Real NCL=0.2
    "Exponent of the boundary layer effect";
  parameter Real KV=1
    "Coefficient of obstruction";

  parameter Integer CPMETH=1
    "Method for Cp calculation (0 : Swami&Chandra, 1 : RT2000, 2 : Liddament Table)";

  parameter Real PLNB=1
    "Length orientation of the building (°) (0: north, clockwise)"
    annotation(Dialog(enable= CPMETH==0, group="Cp calculation by Swami and Chandra"));
  parameter Modelica.Units.SI.Length PLONG=1 "Length of building (m)"
    annotation (Dialog(enable=CPMETH == 0, group=
          "Cp calculation by Swami and Chandra"));
  parameter Modelica.Units.SI.Length PLARG=1 "Width of building (m)" annotation (
     Dialog(enable=CPMETH == 0, group=
          "Cp calculation by Swami and Chandra"));

  parameter Boolean PEXP=true "Building exposure"
    annotation (Dialog(group="Cp calculation by RT2000"),choices(choice=false "multiple", choice=true
        "simple",                                                                                                  radioButtons=true));
  parameter Real PCPA=0.7 "Coefficient of pressure alpha =0°"
    annotation(Dialog(enable= CPMETH==2, group="Cp calculation by Liddament table"));
  parameter Real PCPB=0.7 "Coefficient of pressure alpha =45°"
    annotation(Dialog(enable= CPMETH==2, group="Cp calculation by Liddament table"));
  parameter Real PCPC=-0.6 "Coefficient of pressure alpha =90°"
    annotation(Dialog(enable= CPMETH==2, group="Cp calculation by Liddament table"));
  parameter Real PCPD=-0.4 "Coefficient of pressure alpha =135°"
    annotation(Dialog(enable= CPMETH==2, group="Cp calculation by Liddament table"));
  parameter Real PCPE=-0.2 "Coefficient of pressure alpha =180°"
    annotation(Dialog(enable= CPMETH==2, group="Cp calculation by Liddament table"));

  Modelica.Units.SI.Velocity VitV(start=0) "Wind speed";
  Real DirV(start=0) "Wind direction (°)";
  Real PAPV(start=0) "Face orientation/north(°)";
  Modelica.Units.SI.Velocity VitF(start=0) "Ridge speed";

  Modelica.Blocks.Interfaces.RealInput v[2]
    "1: VitV (m/s) ; 2: DirV (provenance 0° - North, 90° - East, 180° - South, 270° - West)"
    annotation (Placement(transformation(extent={{-120,-20},{-80,20}}),
        iconTransformation(extent={{-100,-14},{-72,14}})));

 Real CP(start=1) "Coefficient of pressure";

  Modelica.Blocks.Interfaces.RealOutput PWindEffect
    annotation (Placement(transformation(extent={{94,-14},{122,14}}),
        iconTransformation(extent={{92,-10},{112,10}})));
protected
  Real PAPVA;
  Real PAPVB;
  Real TRAD;
  Real PAPVL;
  Real PG;

algorithm
  //--Calculation of ridge speed
  VitF:=VitV*KV*((ZFAIT/ZMET)^NCL);

 //--Calculation of pressure coefficient
  PAPVA :=abs(DirV - PORS - 180);
  // -- reduction to the interval (0,180)
  if PAPVA>360 then
    PAPVB :=PAPVA - 360;
  else
    PAPVB :=PAPVA;
  end if;

  if PAPVB>180 then
    PAPV :=360 - PAPVB;
  else
    PAPV:=PAPVB;
  end if;

  TRAD:=PAPV*Modelica.Constants.pi/180.0;
  PAPVL :=abs(PORS - PLNB);
  // if ((PAPVL/180.0)<90.0) then //MOD(PAPVL/180.0)
   if (mod(PAPVL,180.0)<90.0) then
      PG :=log(PLONG/PLARG);
   else
      PG :=log(PLARG/PLONG);
   end if;

 if CPMETH==0 then
   /*Cp calculation by Swami and Chandra*/
   //-- Transformation to radian
    CP :=0.6*(log(abs(1.248 - 0.703*sin(TRAD/2) - 1.175*sin(TRAD)*sin(TRAD) + 0.131*
      sin(2*TRAD*PG)*sin(2*TRAD*PG)*sin(2*TRAD*PG) + 0.769*cos(TRAD/2) + 0.07*
      PG*PG*sin(TRAD/2)*sin(TRAD/2) + 0.717*cos(TRAD/2)*cos(TRAD/2))));
 elseif CPMETH==1 then
   /*Cp calculation by RT2000*/
   if PEXP==false then // multiple exposition (suppose Hbat < 15m)
     if PAPV<45.0 then // wind facade
        CP :=0.25;
     else              // lateral facade or under wind
        CP :=-0.50;
     end if;
   else            // simple exposition
     if PAPV<45.0 then // wind facade
        CP :=0.05;
     else
        CP :=-0.05;    // facade under wind
     end if;
   end if;
 elseif CPMETH==2 then
   /*Cp calculation by Liddament*/
   //-- Intervalle (0,45):
   if PAPV<45.0 then
      CP :=PAPV/45.0*PCPB + (1.0 - (PAPV/45.0))*PCPA;
   else
      //-- Intervalle (45,90):
     if PAPV<90.0 then
        CP :=(PAPV - 45.0)/45.0*PCPC + (1.0 - (PAPV - 45.0)/45.0)*PCPB;
     else
       //-- Intervalle (90,135):
       if PAPV<135.0 then
         CP :=(PAPV - 90.0)/45.0*PCPD + (1.0 - (PAPV - 90.0)/45.0)*PCPC;
       else
       //-- Intervalle (135,180):
          CP :=(PAPV - 135.0)/45.0*PCPE + (1.0 - (PAPV - 135.0)/45.0)*PCPD;
       end if;
     end if;
   end if;
 else
   CP:=0;// addind Cp in else otherwise the system of equation is not balanced!
 end if;

equation
  if VITVFixe==false then
    VitV=v[1];
  else
    VitV=VITVext;
  end if;

 if DIRVFixe==false then
    DirV=v[2];
  else
    DirV=DIRVext;
  end if;

PWindEffect=0.5*CP*1.2*VitF*VitF;

  annotation (Documentation(info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>WindEffectWall accounts for the effect of the wind on one vertical facade. It evaluates the pressure coefficient C<sub>p</sub> and the wind pressure P<sub>wind</sub> [Pa] on an exterior vertical facade, accounting for the orientation of the facade, the wind direction and the terrain roughness. It is usually used through <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.WindEffectFacade\">WindEffectFacade</a>, which gathers the 4 facades and the roof of a building.</p>
<p><b>How it is computed:</b></p>
<ol>
<li>Wind speed at the height of the building: V<sub>F</sub> = V &middot; <code>KV</code> &middot; (<code>ZFAIT</code> / <code>ZMET</code>)<sup><code>NCL</code></sup>, where V is the speed measured at the weather station.</li>
<li>Angle &theta; between the wind and the facade: 0&deg; when the wind blows straight onto the facade, 180&deg; when it blows onto the opposite facade. It is computed from the wind direction and the orientation of the facade <code>PORS</code>.</li>
<li>Pressure coefficient C<sub>p</sub>, with the method chosen by <code>CPMETH</code> (see below).</li>
<li>Wind pressure: P<sub>wind</sub> = &frac12; &middot; C<sub>p</sub> &middot; &rho; &middot; V<sub>F</sub>&sup2;, with &rho; = 1.2 kg/m&sup3;.</li>
</ol>
<p>Three methods are available for C<sub>p</sub>, selected by <code>CPMETH</code>:</p>
<ul>
<li><code>CPMETH = 0</code> (Swami and Chandra): continuous empirical formula depending on the angle &theta; and on the aspect ratio of the building (length / width). C<sub>p</sub> = 0.6 when the wind blows straight onto the facade.</li>
<li><code>CPMETH = 1</code> (French regulation RT2000): piecewise constant C<sub>p</sub>, one value for the facade facing the wind (&theta; &lt; 45&deg;) and one for the lateral and leeward facades: +0.05 / -0.05 or +0.25 / -0.50 depending on the exposure <code>PEXP</code>.</li>
<li><code>CPMETH = 2</code> (table of Liddament): piecewise linear interpolation between C<sub>p</sub> values given every 45&deg;.</li>
</ul>
<p>The output <code>PWindEffect</code> is P<sub>wind</sub> only: add the atmospheric pressure to get the outdoor pressure on the facade.</p>
<p><u><b>Bibliography</b></u></p>
<ul>
<li>M. S. Swami, S. Chandra. Correlations for pressure distribution on buildings and calculation of natural-ventilation airflow. ASHRAE Transactions, 94(1), 1988 (<code>CPMETH = 0</code>).</li>
<li>M. W. Liddament. Air infiltration calculation techniques &ndash; an applications guide. AIVC, 1986 (<code>CPMETH = 2</code>).</li>
</ul>
<p><u><b>Instructions for use</b></u></p>
<ul>
<li><code>v</code>: wind speed [m/s] and direction the wind comes from (0&deg; = North, clockwise), e.g. output <code>V</code> of <a href=\"modelica://BuildSysPro.BoundaryConditions.Weather.Meteofile\">Meteofile</a>.</li>
<li><code>PORS</code>: orientation of the facade, counted from South (S = 0&deg;, E = -90&deg;, W = 90&deg;, N = 180&deg;).</li>
<li>Wind: by default, speed and direction come from the input <code>v</code> (weather file). For a test with a constant wind, set <code>VITVFixe = true</code> and give <code>VITVext</code> [m/s], and/or <code>DIRVFixe = true</code> and give <code>DIRVext</code> [&deg; from North].</li>
<li>Site: <code>ZFAIT</code> = height of the building (default 2.5 m), <code>ZMET</code> = height of the weather station anemometer (default 10 m), <code>NCL</code> = exponent of the wind profile, which depends on the terrain around the building (typical values: 0.14 open country, 0.22 suburbs, 0.33 city centre; default 0.2), <code>KV</code> = obstruction coefficient, which multiplies the wind speed (1 = open site, &lt; 1 = building sheltered by obstacles).</li>
<li>Choice of <code>CPMETH</code>:<ul>
<li>1 (default): for regulatory studies, or when nothing is known about the shape of the building. Set <code>PEXP</code> to the exposure of the building (simple or multiple).</li>
<li>2: when C<sub>p</sub> values are available for the shape and surroundings of the building (e.g. tables of the AIVC). Give C<sub>p</sub> for &theta; = 0, 45, 90, 135 and 180&deg; (<code>PCPA</code> to <code>PCPE</code>).</li>
<li>0: for a rectangular low-rise building, when C<sub>p</sub> should vary continuously with the wind direction and the proportions of the building. Give the length <code>PLONG</code>, the width <code>PLARG</code> and the orientation <code>PLNB</code> (&deg; from North, clockwise; see Known limits).</li>
</ul></li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<ul>
<li>The C<sub>p</sub> methods are intended for low-rise buildings (up to about 15 m).</li>
<li>&rho; = 1.2 kg/m&sup3; is fixed (it does not depend on the outdoor temperature).</li>
<li>Two angle conventions are used: the wind direction is counted from North, clockwise; the facade orientation from South (S = 0&deg;, E = -90&deg;, W = 90&deg;, N = 180&deg;).</li>
<li><code>CPMETH = 0</code> (Swami and Chandra): the side ratio of the facades is not computed correctly when <code>PLONG</code> &ne; <code>PLARG</code> (opposite facades can receive inverse ratios). Until this is corrected, keep <code>PLONG</code> = <code>PLARG</code> (square plan, default) or use another method (<code>CPMETH</code> = 1 or 2).</li>
<li><code>CPMETH = 2</code>: the default C<sub>p</sub> values (0.70, 0.70, -0.60, -0.40, -0.20) are those of a cubic isolated building (height / width = 1, depth / width = 1), from the tables of Liddament and Allen (1983) given by Fauconnier (pp. 76-77). For a building lower than it is wide, or a sheltered building, they overestimate C<sub>p</sub> at 45&deg; and 90&deg;: give values suited to the building.</li>
</ul>
<p><u><b>Validations</b></u></p>
<p>none</p>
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
<li>2024, Hasan Sayegh: Initial implementation.</li>
</ul>
</html>"),
  Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Ellipse(
          extent={{-2,64},{54,12}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,26},{70,-26}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-2,-8},{54,-60}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-60,10},{-60,-14},{20,-42},{20,40},{-60,10}},
          lineColor={28,108,200},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid),
        Line(
          points={{80,100},{80,-102}},
          color={28,108,200},
          thickness=1)}),                                        Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end WindEffectWall;
