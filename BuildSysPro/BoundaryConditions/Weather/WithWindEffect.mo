within BuildSysPro.BoundaryConditions.Weather;
model WithWindEffect
  "Boundary conditions taking wind effect into account"
  replaceable package Medium = Modelica.Media.Air.MoistAir;
  parameter Boolean TFixe=false "Temperature"
    annotation (Dialog(group="Choice of input data source",compact=false),choices(choice=false "weather", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Boolean PFixe=false "Pressure"
    annotation (Dialog(group="Choice of input data source",compact=false),choices(choice=false "weather", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Boolean HrFixe=false "Relative humidity"
    annotation (Dialog(group="Choice of input data source",compact=false),choices(choice=false "weather", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Boolean VITVFixe=false "Wind speed"
    annotation (Dialog(group="Choice of input data source",compact=false),choices(choice=false "weather", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Boolean DIRVFixe=false "Wind orientation"
    annotation (Dialog(group="Choice of input data source",compact=false),choices(choice=false "weather", choice=true
        "user",                                                                                          radioButtons=true));
  parameter Real Text=300 "Temperature (K)"
    annotation(Dialog(enable= TFixe==true, group="Choice of parameters imposed by the user"));
  parameter Real Pext=101325 "Total pressure (Pa)"
    annotation(Dialog(enable= PFixe==true, group="Choice of parameters imposed by the user"));
  parameter Real Hrext=0.4 "Relative humidity"
    annotation(Dialog(enable= HrFixe==true, group="Choice of parameters imposed by the user"));
  parameter Real VITVext=0 "Wind speed (m/s)"
    annotation(Dialog(enable= VITVFixe==true, group="Choice of parameters imposed by the user"));
  parameter Real DIRVext=0 "Wind direction relative to north (°)"
    annotation(Dialog(enable= DIRVFixe==true, group="Choice of parameters imposed by the user"));
  parameter Real PORS=0
    "|Parameter to calculate wall / south orientation|Orientation of the wall relative to south (°) (S=0°, E=-90°, W=90°, N=180°)";
  parameter Modelica.Units.SI.Length ZFAIT=2.5
    "|Parameters for calculating wind speed at the considered height|Building height";
  parameter Modelica.Units.SI.Length ZMET=10
    "|Parameters for calculating wind speed at the considered height|Weather mast height";
  parameter Real NCL=0.2
    "|Parameters for calculating wind speed at the considered height|Boundary layer effect exponent";
  parameter Real KV=1
    "|Parameters for calculating wind speed at the considered height|Obstruction coefficient";

  parameter Integer CPMETH=1
    "|Parameter for choice of pressure coefficient (Cp) calculation method|Cp calculation method (0: Swami&Chandra, 1: RT2000, 2: Liddament Table)";

  parameter Real PLNB=1
    "Building length orientation (°) (0: north, clockwise)"
    annotation(Dialog(enable= CPMETH==0, group="Parameters for calculating Cp using the Swami and Chandra formula"));
  parameter Modelica.Units.SI.Length PHAUT=1 "Building height (m)" annotation (
     Dialog(enable=CPMETH == 0, group=
          "Parameters for calculating Cp using the Swami and Chandra formula"));
  parameter Modelica.Units.SI.Length PLONG=1 "Building length (m)"
    annotation (Dialog(enable=CPMETH == 0, group=
          "Parameters for calculating Cp using the Swami and Chandra formula"));
  parameter Modelica.Units.SI.Length PLARG=1 "Building width (m)" annotation (
     Dialog(enable=CPMETH == 0, group=
          "Parameters for calculating Cp using the Swami and Chandra formula"));

  parameter Boolean PEXP=true "Building exposure"
    annotation (Dialog(group="Parameters for calculating Cp using the RT2000 method",compact=false),choices(choice=false "single", choice=true
        "multiple",                                                                                                  radioButtons=true));
  parameter Real PCPA=0.7 "Pressure coefficient alpha = 0°"
    annotation(Dialog(enable= CPMETH==2, group="Parameters for calculating Cp using Liddament table"));
  parameter Real PCPB=0.7 "Pressure coefficient alpha = 45°"
    annotation(Dialog(enable= CPMETH==2, group="Parameters for calculating Cp using Liddament table"));
  parameter Real PCPC=-0.6 "Pressure coefficient alpha = 90°"
    annotation(Dialog(enable= CPMETH==2, group="Parameters for calculating Cp using Liddament table"));
  parameter Real PCPD=-0.4 "Pressure coefficient alpha = 135°"
    annotation(Dialog(enable= CPMETH==2, group="Parameters for calculating Cp using Liddament table"));
  parameter Real PCPE=-0.2 "Pressure coefficient alpha = 180°"
    annotation(Dialog(enable= CPMETH==2, group="Parameters for calculating Cp using Liddament table"));

  Modelica.Units.SI.Temperature T(start=300) "Air temperature";
  Modelica.Units.SI.Pressure P(start=1e+5) "Total air pressure";
  Real Hr(start=0) "Relative humidity";
  Modelica.Units.SI.Velocity VitV(start=0) "Wind speed";
  Real DirV(start=0) "Wind direction (°)";
  Real PAPV(start=0) "Wall / north orientation (°)";
  Modelica.Units.SI.Velocity VitF(start=0) "Wind speed at ridge height";

  Medium.BaseProperties medium(preferredMediumStates=true);

  BuildSysPro.BaseClasses.Fluid.Interfaces.FluidPort_a port( redeclare package
              Medium =                                                                 Medium) annotation (
      Placement(transformation(extent={{40,-10},{60,10}}), iconTransformation(
          extent={{40,-10},{60,10}})));
  Modelica.Blocks.Interfaces.RealInput u[3] "1: T ; 2: P ; 3: Hr"
    annotation (Placement(transformation(extent={{-110,-98},{-70,-58}}),
        iconTransformation(extent={{-80,-20},{-40,20}})));
  Modelica.Blocks.Interfaces.RealInput v[2]
    "1: VitV (m/s) ; 2: DirV (coming from 0° - North, 90° - East, 180° - South, 270° - West)"
    annotation (Placement(transformation(extent={{-110,66},{-70,106}}),
        iconTransformation(extent={{-80,60},{-40,100}})));

protected
  Real CP(start=1) "Pressure coefficient";
  Real PAPVA;
  Real PAPVB;
  Real TRAD;
  Real PAPVL;
  Real PG;

algorithm
  //--Calculation of ridge height speed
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

  // TRAD=Modelica.Constants.pi/180.0; error !
  TRAD:=PAPV*Modelica.Constants.pi/180.0;
  PAPVL :=abs(PORS - PLNB);
  // if ((PAPVL/180.0)<90.0) then //MOD(PAPVL/180.0)
   if (mod(PAPVL,180.0)<90.0) then
      PG :=log(PLONG/PLARG);
   else
      PG :=log(PLARG/PLONG);
   end if;

 if CPMETH==0 then
   /*Calculation of Cp using Swami and Chandra formula*/
   //-- Variable change to have the angle in radians
    CP :=0.6*(log(1.248 - 0.703*sin(TRAD/2) - 1.175*sin(TRAD)*sin(TRAD) + 0.131*
      sin(2*TRAD*PG)*sin(2*TRAD*PG)*sin(2*TRAD*PG) + 0.769*cos(TRAD/2) + 0.07*
      PG*PG*sin(TRAD/2)*sin(TRAD/2) + 0.717*cos(TRAD/2)*cos(TRAD/2)));
 elseif CPMETH==1 then
   /*Calculation with Cp given by RT2000*/
   if PEXP==false then // multiple exposure. Conditions on height ??? (assumes Hbat < 15m)
     if PAPV<45.0 then // windward wall
        CP :=0.25;
     else              // leeward or side wall
        CP :=-0.50;
     end if;
   else            // single exposure
     if PAPV<45.0 then // windward wall
        CP :=0.05;
     else
        CP :=-0.05;    // leeward wall
     end if;
   end if;
 elseif CPMETH==2 then
   /*Calculation of CP using Liddament Table*/
   //-- Interval (0,45):
   if PAPV<45.0 then
      CP :=PAPV/45.0*PCPB + (1.0 - (PAPV/45.0))*PCPA;
   else
      //-- Interval (45,90):
     if PAPV<90.0 then
        CP :=(PAPV - 45.0)/45.0*PCPC + (1.0 - (PAPV - 45.0)/45.0)*PCPB;
     else
       //-- Interval (90,135):
       if PAPV<135.0 then
         CP :=(PAPV - 90.0)/45.0*PCPD + (1.0 - (PAPV - 90.0)/45.0)*PCPC;
       else
       //-- Interval (135,180):
          CP :=(PAPV - 135.0)/45.0*PCPE + (1.0 - (PAPV - 135.0)/45.0)*PCPD;
       end if;
     end if;
   end if;
 else
   CP:=0;// added CP in else otherwise unbalanced system of equations !
 end if;

equation
 /* if cardinality(u)==0 then
    T= Text;
    Pt= Pext; //+ AH.Pref;
    Hr= Hrext;
  else
    //--Reading of T, Pt, Hr from the weather file or from fixed values specified by the user.
    T= if TFixe == false then u[2] else Text;
    Pt= if PFixe == false then u[1] else Pext;
    Hr = if HrFixe == false then u[3] else Hrext;
  end if;
  //--Reading of wind speed and direction from the weather file or from fixed values specified by the user.
  if cardinality(v)==0 then
    VitV= VITVext;
    DirV= DIRVext;
  else
    VitV= if VITVFixe == false then v[1] else VITVext;
    DirV= if DIRVFixe == false then v[2] else DIRVext;
  end if;*/

  if TFixe==false then
    T=u[1];
  else
    T=Text;
  end if;

  if PFixe==false then
    P=u[2];
  else
    P=Pext;
  end if;

  if HrFixe==false then
    Hr=u[3];
  else
    Hr=Hrext;
    end if;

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

  medium.p=P;
  medium.T=T;
  medium.phi=Hr;
  port.p=P + 0.5*CP*1.2*VitF*VitF;
  port.h=medium.h;
  port.Xi = medium.Xi;

  annotation (Icon(graphics={
        Rectangle(
          extent={{-20,80},{20,-20}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0}),
        Ellipse(
          extent={{40,-80},{-40,0}},
          lineColor={0,0,255},
          lineThickness=0.5,
          fillPattern=FillPattern.VerticalCylinder,
          fillColor={255,0,0}),
        Line(
          points={{10,40},{30,40}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{10,20},{30,20}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{10,60},{30,60}},
          color={0,0,255},
          thickness=0.5,
          smooth=Smooth.None)}), Diagram(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}}),
                                         graphics),
    Documentation(info="<html>
<p>This model, using the weather reader, calculates the additional dynamic pressure term <i>P</i><sub>vent</sub> due to the wind speed on a building facade:</p>
<p align=\"center\"><i>P</i><sub>vent</sub> = &frac12; &middot; &rho; &middot; <i>C</i><sub>p</sub> &middot; <i>V</i><sub>ref</sub><sup>2</sup></p>
<p>with &rho; : air density (kg/m3), <i>C</i><sub>p</sub>: the pressure coefficient depending on the geometry and the windward orientation of the considered facade (dimensionless) and <i>V</i><sub>ref</sub> the wind speed at the considered height of the &quot;building&quot; (m/s).</p>
<p>The final pressure on the considered facade <i>P</i><sub>final</sub> is the sum of the total atmospheric pressure <i>P</i> and the dynamic pressure due to the wind:</p>
<p align=\"center\"><i>P</i><sub>final</sub> = <i>P</i> + <i>P</i><sub>vent</sub></p>
<p>The wind speed <i>V</i><sub>ref</sub> at the considered height <i>Z</i><sub>bat</sub> is calculated from the wind speed of the weather mast <i>V</i><sub>met</sub> located at a height <i>Z</i><sub>met</sub>, and depending on the close environment of the building [cf LIDDAMENT M. W. &quot;A guide to energy efficient ventilation&quot;, AIVC, Coventry, p.274, 1996]:</p>
<p align=\"center\"><i>V</i><sub>ref</sub> = <i>V</i><sub>met</sub> &middot; (<i>Z</i><sub>bat</sub> / <i>Z</i><sub>met</sub>)<sup><i>N</i></sup> &middot; <i>K</i><sub>v</sub></p>
<p>with <i>N</i> being the exponent depending on the environment and <i>K</i><sub>v</sub> the obstruction coefficient.</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Valeurs_NKv.pdf\">LIDDAMENT gives typical values for N and Kv here </a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/Aeraulique/Calcul_Cp.pdf\">The pressure coefficient Cp can be determined in several ways </a></p>
<p><u>Instructions and limits of use</u>:</p>
<p>This model normally connects on one side with the weather reader via 2 connectors u (T, P and RH) and v (VitV=Vmet, DirV) on the other hand, and on the other side with an airflow connector (generally an air inlet or infiltration). In this case, the model provides on output port b the correction of the pressure boundary condition such that P final = P weather + Pvent, T and RH remaining unchanged.</p>
<p>The user can specify T, P, RH as well as wind speed and direction as their own boundary conditions.</p>
<p>For the determination of Cp, prefer the Swami and Chandra correlation (CPMETH=0) which has the advantage of being a continuous formulation.</p>
<p>If the entered CPMETH parameter is different from 0, 1, or 2, then Cp=0 is assumed, and wind will have no influence on the considered facade (P final = P weather). This is equivalent to using the WithoutWindEffect converter.</p>
<p>In the current version of the airflow family, setting Zbat (&quot;building height&quot;) is equivalent to setting the height of the air inlets (equal to Zbat) since the air inlet model does not involve a hydrostatic pressure difference in &rho;&middot;<i>g</i>&middot;<i>h</i>. In this case, the final air pressure at the air inlets will be P + Pvent, with Pvent=f(Zbat). It is therefore advisable to enter, for Zbat, the height of the air inlets to try to have the most accurate final pressure possible at their level. As infiltrations behave in the same way, Zbat will also be the average height of infiltrations.</p>
<p>On the other hand, to determine Cp, only the building height (Z) is taken into account for the height/width ratio (Z can thus be different from Zbat).</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p></html>", revisions="<html>
<p>Gilles Plessis, Benoît Charrier 01/2016 : Redeclared the <code>MoistAir</code> package because the <code>PartialCondensingGases</code> package is now declared by default in <code>FluidPort</code>.</p>
<p>Benoît Charrier 01/2017 :<br>Corrected the inversion of the reference azimuth for the <code>PORS</code> parameter: 0° corresponds to south and not to north.<br>
Modified the order of variables in the input vector <code>u</code> to match the <code>Hygro</code> output of the <code>Meteofile</code>: changed from <code>(p, T, Hr)</code> to <code>(T, p, Hr)</code>.</p>
</html>"));
end WithWindEffect;