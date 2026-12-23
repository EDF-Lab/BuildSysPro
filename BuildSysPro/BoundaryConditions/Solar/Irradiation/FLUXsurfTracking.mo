within BuildSysPro.BoundaryConditions.Solar.Irradiation;
model FLUXsurfTracking "Calculation of irradiance on a particular surface"

 parameter Boolean use_Albedo_in=false "Variable albedo"
  annotation(choices(choice=true "yes", choice=false "no (constant)",radioButtons=true));
parameter Real albedo=0.2 "Albedo of the environment" annotation(Dialog(enable=not use_Albedo_in));

 parameter Integer diffuse_model=1
    "1 - isotropic diffuse ; 2 - anisotropic diffuse (Hay Davies Klucher Reindl); 3 - Perez (25° circumsolar model)"
     annotation (Dialog(tab="Solar calculations"),
       choices(
       choice=1 "Isotropic diffuse",
       choice=2 "Diffuse HDKR (including circumsolar)",
       choice=3 "Perez",
       radioButtons=true));

// Model parameterization: selection of a specific time, of time interval for measurement of fluxes and input data fluxes

  Modelica.Units.SI.HeatFlux DIRH "Direct horizontal";
  Modelica.Units.SI.HeatFlux DIRN "Direct normal";
  Modelica.Units.SI.HeatFlux DIRN_ "Direct normal";
  Modelica.Units.SI.HeatFlux GLOH "Global horizontal";
  Modelica.Units.SI.HeatFlux DIFH "Diffuse horizontal";

  Modelica.Units.SI.HeatFlux DiffusSol
    "Part of the diffuse irradiance from the ground reflection";

output Real sinh;
output Real cosi;

Modelica.Blocks.Interfaces.RealInput incl
    "Tilt of the surface relative to the horizontal - toward the ground=180°, toward the sky=0°, vertical=90°"
           annotation (Placement(
        transformation(extent={{-108,-51},{-88,-31}}),
                                                    iconTransformation(
          extent={{-100,-55},{-80,-35}})));

Modelica.Blocks.Interfaces.RealInput azimut
    "Surface azimuth (Orientation relative to the south) - S=0°, E=-90°, W=90°, N=180°"
           annotation (Placement(
        transformation(extent={{-107,-82},{-87,-62}}),
                                                    iconTransformation(
          extent={{-100,-80},{-80,-60}})));

Modelica.Blocks.Interfaces.RealInput G[10]
    "Inputs data {DIFH, DIRN, DIRH, GLOH, t0, CosDir[1:3], solar azimuth angle, solar elevation angle}"
    annotation (Placement(transformation(extent={{-119,-20},{-79,20}},
        rotation=0), iconTransformation(extent={{-99,0},{-79,20}})));
BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxOutput FLUX[3]
    "Surface irradiance in [W/m²] 1-Diffuse, 2-Direct and 3-Cosi"
    annotation (Placement(transformation(extent={{83,-26},{117,8}}, rotation=0),
        iconTransformation(extent={{100,-11},{120,9}})));                 //!!!!! FluxIncExt (in the FluxSurf model)
Modelica.Blocks.Interfaces.RealOutput AzHSol[3] "Solar azimuth and elevation angle and diffuse irradiation"
    annotation (Placement(transformation(extent={{100,70},{120,90}}),
        iconTransformation(extent={{100,70},{120,90}})));

Modelica.Blocks.Interfaces.RealOutput Int_Flux;

Modelica.Blocks.Interfaces.RealInput Albedo_in if use_Albedo_in "Albedo"
    annotation (Placement(transformation(extent={{-119,54},{-79,94}},
        rotation=0), iconTransformation(extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-110})));

// Connecteur interne
protected
  Modelica.Blocks.Interfaces.RealInput Albedo_in_internal
    "Internal connector required in the case of conditional connection";

public
  constant Real d2r=Modelica.Constants.pi/180;
  constant Modelica.Units.SI.HeatFlux Isc=1367 "solar constant";
 Real coef1;
 Real coef2;
 Real coef3;
 Real s "Surface tilt";
 Real g "Orientation";
  // Direction cosines of the plan
 Real l;
 Real m;
 Real n;
  //cosi:=max(0,{l,m,n}*CosDir);
  // For the HDKR model
  Real AI "anisotropy index";
  Real f "correction factor for the horizon irradiance";
  Modelica.Units.SI.HeatFlux I0
    "extraterrestrial illumination on a horizontal surface (outside the atmosphere)";

    //Variables used in the Perez model
  final parameter Real[8,6] Ftable={{-0.011,0.748,-0.080,-0.048,0.073,-0.024},{-0.038,1.115,-0.109,-0.023,0.106,-0.037},{0.166,0.909,-0.179,0.062,-0.021,-0.050},{0.419,0.646,-0.262,0.140,-0.167,-0.042},
  {0.710,0.025,-0.290,0.243,-0.511,-0.004},{0.857,-0.370,-0.279,0.267,-0.792,0.076},{0.734,-0.073,-0.228,0.231,-1.180,0.199},{0.421,-0.661,0.097,0.119,-2.125,0.0446}}
    " generic coefficient for the 25° model";
  Real F11, F12,F13,F21,F22,F23, F1_p, F2_p;
  Real Eps "sky clearness parameter";
  Real delta "new sky brightess parameter";
  Real air_mass,b,Ea;
  Real a, c "solid angle occupied by the circumsolar region";
  Real Xc, Xh, phi_c, phi_h, alpha, inc_ang,sza;
  Integer Ebin, Ebin_s;
  Real Dc;
  Real Dc_s, a_s, c_s, Eps_s, F1_p_s, F2_p_s, F11_s, F12_s,F13_s,F21_s,F22_s,F23_s;

       final parameter Real[8,6] Ftable_s={
{  -0.008,  0.588,  -0.062,  -0.06,  0.072,  -0.022},
{  0.13,  0.683,  -0.151,  -0.019,  0.066,  -0.029},
{  0.33,  0.487,  -0.221,  0.055,  -0.064,  -0.026},
{  0.568,  0.187,  -0.295,  0.109,  -0.152,  -0.014},
{  0.873,  -0.392,  -0.362,  0.226,  -0.462,  0.001},
{  1.132,  -1.237,  -0.412,  0.288,  -0.823,  0.056},
{  1.06,  -1.6,  -0.359,  0.264,  -1.127,  0.131},
{  0.678,  -0.327,  -0.25,  0.156,  -1.377,  0.251}};

constant Real pi=Modelica.Constants.pi;
Real rIncl=d2r*incl;
Real rAzimut=d2r*azimut;
Real c_incl=cos(rIncl);
Real s_incl=sin(rIncl);
Real t_incl=tan(rIncl);
Real c_azim=cos(d2r*azimut);
Real s_azim=sin(rAzimut);

algorithm
    DIFH:=G[1];
  DIRN_:=G[2];
  DIRH:=G[3];
  GLOH:=G[4];

  if G[10]<2 then
    DIRN:=2*DIRH;
  else
    DIRN:=DIRN_;
  end if;

//// Calculation of the associated tracking angles
  coef1 :=0.5*(1 - cos(incl*d2r));
  coef2 :=0.5*(1 + cos(incl*d2r));
  coef3 :=sin(incl*d2r/2)^3;
  s :=incl*d2r "Surface tilt";
  g :=azimut*d2r "Orientation";
      // Direction cosines of the plan
  l :=cos(s);
  m :=sin(s)*sin(g);
  n :=sin(s)*cos(g);
  // Calculation of sinh and cosi
  sinh :=G[6];  //First direction cosine for the solar vector
  cosi :=min(1, max(0, l*G[6] + m*G[7] + n*G[8]));
  // Calculation of the parameters for the diffuse modelling following HDKR model
  I0 :=max(0, Isc*(1 + 0.033*cos(360*(floor((time + G[5])/86400) + 1)/365))*
    sinh);
  AI :=if noEvent(sinh > 0) then DIRH/I0 else 0;
  f :=if noEvent(DIRH > 0 and GLOH > 0) then sqrt(DIRH/GLOH) else 0;

   // Perez diffuse model calculation
  alpha:=25*d2r "circumsolar region half angle";

  sza:=(90-G[10])*d2r "solar zenith angle";
  inc_ang:=Modelica.Math.acos(min(1, cosi)) "incident angle on the tilted plane";

  phi_h:= if sza> pi/2 - alpha then (pi/2 -sza + alpha)/(2*alpha) else 1;
  Xh:= if sza< pi/2 - alpha then cos(sza) else phi_h*sin(phi_h*alpha);
  c:= 2*(1-cos(alpha))*Xh
    "solid angle occupied by the circumsolar region weighted by its average influence on the horizontal";

  phi_c:=((pi/2 - inc_ang + alpha)/alpha)*0.5;
  if inc_ang< pi/2 - alpha then
    Xc:=phi_h*cosi;
  elseif inc_ang>= pi/2 - alpha and inc_ang<=pi/2 + alpha then
    Xc:= phi_h*phi_c*sin(phi_c*alpha);
  else
    Xc:=0;
  end if;
  a:= 2*(1-cos(alpha))*Xc
    "solid angle occupied by the circumsolar region weighted by its average influence on the slope";

  Eps:=if noEvent(DIFH>0) then (DIFH+DIRN)/DIFH else 0;

  if Eps<=1.056 then
    Ebin:=1;
  elseif Eps>1.056 and Eps<=1.253 then
    Ebin:=2;
  elseif Eps>1.253 and Eps<=1.586 then
    Ebin:=3;
  elseif Eps>1.586 and Eps<=2.134 then
    Ebin:=4;
  elseif Eps>2.134 and Eps<3.230 then
    Ebin:=5;
  elseif Eps>3.230 and Eps<=5.980 then
    Ebin:=6;
  elseif Eps>5.98 and Eps<=10.08 then
    Ebin:=7;
  else
    Ebin:=8;
  end if;

  F11:=Ftable[Ebin,1];
  F12:=Ftable[Ebin,2];
  F13:=Ftable[Ebin,3];
  F21:=Ftable[Ebin,4];
  F22:=Ftable[Ebin,5];
  F23:=Ftable[Ebin,6];

  air_mass:=if noEvent(G[10]>2) then (1/cos(sza)) else 0
    "simple approximation of air mass at sea level";

  b := floor(time/86400+1) * 2.0 * pi / 365.0;
  Ea:= 1367.0 * (1.0011 + 0.034221 * cos(b) + 0.00128 * sin(b) + 0.000719 * cos(2.0 * b) + 0.000077*sin(2.0*b));
  delta:=DIFH*air_mass/Ea "Isc constant";

  F1_p:= F11 + F12*delta + F13*sza "general circumsolar coefficient";
  F2_p:= F21 + F22*delta + F23*sza
    "general horizon brightening coefficient";

  Dc:=DIFH*((1-F1_p)+F1_p*(a/c)+F2_p*s_incl) "governing equation";

  //Perez according to Sandia

  Eps_s:=if noEvent(DIFH>0) then (((DIFH+DIRN)/DIFH)+1.041*sza^3)/(1+1.041*sza^3) else 0;

  if Eps_s<=1.065 then
    Ebin_s:=1;
  elseif Eps_s>1.065 and Eps_s<=1.23 then
    Ebin_s:=2;
  elseif Eps_s>1.23 and Eps_s<=1.5 then
    Ebin_s:=3;
  elseif Eps_s>1.5 and Eps_s<=1.95 then
    Ebin_s:=4;
  elseif Eps_s>1.95 and Eps_s<2.8 then
    Ebin_s:=5;
  elseif Eps_s>2.8 and Eps_s<=4.5 then
    Ebin_s:=6;
  elseif Eps_s>4.5 and Eps_s<=6.2 then
    Ebin_s:=7;
  else
    Ebin_s:=8;
  end if;

  F11_s:=Ftable_s[Ebin_s,1];
  F12_s:=Ftable_s[Ebin_s,2];
  F13_s:=Ftable_s[Ebin_s,3];
  F21_s:=Ftable_s[Ebin_s,4];
  F22_s:=Ftable_s[Ebin_s,5];
  F23_s:=Ftable_s[Ebin_s,6];

  a_s:=max(0,cosi);
  c_s:=max(cos(85*d2r),cos(sza));
  F1_p_s:=max(0,F11_s + F12_s*delta + F13_s*sza);
  F2_p_s:=F21_s + F22_s*delta + F23_s*sza;
  Dc_s:=DIFH*(1-F1_p_s)+DIFH*F2_p_s*s_incl+DIFH*F1_p_s*(a_s/c_s);

equation

connect(Albedo_in, Albedo_in_internal);
  if not use_Albedo_in then
    Albedo_in_internal=albedo;
  end if;

//// irradiance CALCULATION

  // Vector FLUX on an output inclined surface: diffuse, direct, cosi
  DiffusSol = max(0, coef1*GLOH*Albedo_in_internal);
  FLUX[1] = if diffuse_model == 1 then max(0, coef2*DIFH) + DiffusSol elseif diffuse_model == 3 then max(0, coef2*DIFH*((1-F1_p_s))+DIFH*F2_p_s*s_incl)+ DiffusSol else
  max(0, coef2*(1 - AI)*(1 + f*coef3)*DIFH) + DiffusSol;
  FLUX[2] = if noEvent(sinh > 0.01) then (if diffuse_model == 1 then max(0,cosi)*max(0, DIRN) elseif diffuse_model==3 then max(0,cosi)*max(0, DIRN) + max(0,DIFH*F1_p_s*(a_s/c_s)) else max(0, cosi)*max(0, DIRN) + max(0, AI*cosi*DIFH/sinh)) else 0;
  //To avoid cases with a non-zero direct irradiance when the sun is below the horizon
  FLUX[3] = cosi;
  AzHSol[1] = G[9];
  AzHSol[2] = G[10];
  AzHSol[3] = DiffusSol;

  der(Int_Flux)=FLUX[1]+FLUX[2]+FLUX[3];
annotation (Documentation(info="<html>
<p><i><b> Calculation of diffuse and direct incident irradiance on a particular surface (tilt and azimuth prescribed) </b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>In the diffuse isotropic model, the total irradiance on a particular surface is given by:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/diffus_isotrope.png\" alt=\"FLUX_tot=cos(incidence)*FLUX_DIRN+(1+cos(inclinaison))/2*FLUX_DIFH+(1-cos(inclinaison))/2*albedo*FLUX_GLOH\"/></p>
<p>In the HDKR (Hay, Davies, Klucher, Reindl) model, the total radiation on an inclined surface is given by:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/diffus_HDKR.png\"/></p>
<p>where:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/AI_HDKR.png\"/>,</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/f_HDKR.png\"/>,</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV/equations/GLOH_extraterrestre.png\"/></p>
<p>where n is the calendar day (day number within the month) and Isc the solar constant (in this model Isc = 1367 W / m²). </p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>Model which takes as input the vector G from a weather reader to calculate the surface irradiance on a particular surface (tilt and orientation given). G contains:</p>
<ul>
 <li>(1) Horizontal diffuse flow</li>
 <li>(2) Normal direct flow</li>
 <li>(3) Horizontal direct flow</li>
 <li>(4) Horizontal overall flow</li>
 <li>(5) Time in UTC at time t = 0 (start of the simulation)</li>
 <li>(6-7-8) Sun's direction cosines (6-sinH, 7-cosW, 8-cosS)</li>
 <li>(9) Solar azimuth angle</li>
 <li>(10) Solar elevation angle</li>
</ul>
<p>You can choose which diffuse model to use. The isotropic diffuse model is considered more conservative (tendency to underestimate the incident radiation on an inclined plane) but is easier to use. The diffuse model Hay Davies Klucher Reindl (HDKR) is preferred in solar applications (photovoltaic, solar thermal ...).</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>The original model (<a href=\"modelica://BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXsurf\"><code>BuildSysPro.BoundaryConditions.Solar.Irradiation.FLUXsurf</code></a>) is validated: </p>
 <ul>
 <li> Aurélie Kaemmerlen 02/2011:
Validation of similar model developed for BESTEST (time in RST) and DIRH and GLOH input fluxes: verification with TRNSYSv16: TMY reading with Type89i and calculation of incidents fluxes with Type16g
Analytical Validation (Via Excel calculations) on the model parameterization: type of weather, type of average and flows considered </li>
 <li>Amy Lindsay 03/2013: validation of the HDKR diffuse model on solar radiation data at PV ZEN </li>
 </ul>
<p>The new model with tracking ability is not validated yet</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author: Matthieu CHIODETTI, EDF (2019)<br>
--------------------------------------------------------------</b></p>
</html>",                                                                    revisions="<html>
</html>"), Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-100,
            -100},{100,100}},
        grid={1,1},
        initialScale=0.1)),
    Icon(coordinateSystem(preserveAspectRatio=false,extent={{-100,-100},{100,
            100}},
        grid={1,1},
        initialScale=0.1), graphics={
        Ellipse(
          extent={{-92,81},{41,-53}},
          lineColor={255,170,85},
          fillColor={255,255,85},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-100,-83},{100,-23},{100,-42},{-100,-100},{-100,-83}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={225,206,155},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-102,104},{98,51}},
          lineColor={0,0,0},
          fillColor={225,206,155},
          fillPattern=FillPattern.Solid,
          textString="Az = %azimuth °"),
        Text(
          extent={{-125,65},{126,14}},
          lineColor={0,0,0},
          fillColor={225,206,155},
          fillPattern=FillPattern.Solid,
          textString="Incl = %incl °")}));
end FLUXsurfTracking;
