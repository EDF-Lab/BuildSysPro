within BuildSysPro.Systems.Solar.Hybrid.BaseClasses.Optics;
model GlassTransmission
  "Model for calculating direct, diffuse and albedo transmission factors of incident rays on a glass layer"

  //Model parameters
  parameter Modelica.Units.NonSI.Angle_deg incl=30
    "inclination of the glass with respect to the horizontal (0° upwards, 180° towards the ground)";
  parameter Modelica.Units.NonSI.Angle_deg azimut=0
    "azimuth of the glass - orientation with respect to the South (S=0°, E=-90°, W=90°, N=180°)";
  parameter Modelica.Units.SI.RefractiveIndex n=1.526
    "refractive index of glass";

  //Intermediate variables
protected
  Real cosIncidence
    "cosine of the angle of incident rays with respect to the normal";
  Modelica.Units.NonSI.Angle_deg angle_incidence "incidence angle in °";
  Modelica.Units.NonSI.Angle_deg angle_refraction "refraction angle in °";
  Modelica.Units.NonSI.Angle_deg angle_incidence_diffus
    "equivalent diffuse incidence angle in °";
  Modelica.Units.NonSI.Angle_deg angle_refraction_diffus
    "equivalent diffuse refraction angle in °";
  Modelica.Units.NonSI.Angle_deg angle_incidence_albedo
    "equivalent albedo incidence angle in °";
  Modelica.Units.NonSI.Angle_deg angle_refraction_albedo
    "equivalent albedo refraction angle in °";

public
  BuildSysPro.BoundaryConditions.Solar.Interfaces.SolarFluxInput G[10]
    "solar flux" annotation (Placement(transformation(extent={{-120,-20},{-80,
            20}}), iconTransformation(extent={{-100,-20},{-60,20}})));
  Modelica.Blocks.Interfaces.RealOutput FT_B "direct transmission factor"
                                     annotation (Placement(transformation(
          extent={{40,10},{60,30}}), iconTransformation(extent={{40,20},{60,
            40}})));
  Modelica.Blocks.Interfaces.RealOutput FT_D
    "isotropic diffuse transmission factor" annotation (Placement(
        transformation(extent={{40,-10},{60,10}}), iconTransformation(
          extent={{40,-10},{60,10}})));
  Modelica.Blocks.Interfaces.RealOutput FT_A
    "albedo reflection transmission factor" annotation (Placement(
        transformation(extent={{40,-30},{60,-10}}), iconTransformation(
          extent={{40,-40},{60,-20}})));

equation
  cosIncidence = BuildSysPro.BoundaryConditions.Solar.Utilities.CosI(
    azimut=azimut,
    incl=incl,
    CosDir=G[6:8]);
  angle_incidence = 180*acos(min(1, max(-1, cosIncidence)))/Modelica.Constants.pi;
  angle_refraction=180*asin(sin(angle_incidence*Modelica.Constants.pi/180)/n)/Modelica.Constants.pi;
  angle_incidence_diffus=59.7-0.1388*incl+0.001497*incl^2;
  angle_refraction_diffus=180*asin(sin(angle_incidence*Modelica.Constants.pi/180)/n)/Modelica.Constants.pi;
  angle_incidence_albedo=90-0.5788*incl+0.002693*incl^2;
  angle_refraction_albedo=180*asin(sin(angle_incidence*Modelica.Constants.pi/180)/n)/Modelica.Constants.pi;

  FT_B = if noEvent(angle_incidence < 90) then (if noEvent(angle_incidence<0 or angle_incidence>0) then 1-(1/2)*((sin((angle_refraction-angle_incidence)*Modelica.Constants.pi/180)^2/sin((angle_refraction+angle_incidence)*Modelica.Constants.pi/180)^2)+(tan((angle_refraction-angle_incidence)*Modelica.Constants.pi/180)^2/tan((angle_refraction+angle_incidence)*Modelica.Constants.pi/180)^2)) else 1-((n-1)/(n+1))^2) else 0;
  FT_D = 1-(1/2)*((sin((angle_refraction_diffus-angle_incidence_diffus)*Modelica.Constants.pi/180)^2/sin((angle_refraction_diffus+angle_incidence_diffus)*Modelica.Constants.pi/180)^2)+(tan((angle_refraction_diffus-angle_incidence_diffus)*Modelica.Constants.pi/180)^2/tan((angle_refraction_diffus+angle_incidence_diffus)*Modelica.Constants.pi/180)^2));
  FT_A = 1-(1/2)*((sin((angle_refraction_albedo-angle_incidence_albedo)*Modelica.Constants.pi/180)^2/sin((angle_refraction_albedo+angle_incidence_albedo)*Modelica.Constants.pi/180)^2)+(tan((angle_refraction_albedo-angle_incidence_albedo)*Modelica.Constants.pi/180)^2/tan((angle_refraction_albedo+angle_incidence_albedo)*Modelica.Constants.pi/180)^2));

  annotation (
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
            100}}),      graphics),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
                        graphics={Rectangle(extent={{-40,40},{40,-40}},
            lineColor={0,0,255}), Text(
          extent={{-36,32},{40,-36}},
          lineColor={0,0,255},
          textString="Glass
transmission"),                          Text(
          extent={{48,54},{60,26}},
          lineColor={0,0,255},
          textString="Direct"),   Text(
          extent={{48,24},{60,-4}},
          lineColor={0,0,255},
          textString="Diffuse"),   Text(
          extent={{48,-6},{60,-34}},
          lineColor={0,0,255},
          textString="Albedo"),
        Line(
          points={{-40,20},{-76,62}},
          color={255,192,1},
          smooth=Smooth.None,
          pattern=LinePattern.Dot,
          thickness=0.5),
        Line(
          points={{-76,62},{-76,58}},
          color={255,192,1},
          pattern=LinePattern.Dot,
          smooth=Smooth.None,
          thickness=0.5),
        Line(
          points={{-72,62},{-76,62}},
          color={255,192,1},
          pattern=LinePattern.Dot,
          smooth=Smooth.None,
          thickness=0.5),
        Line(
          points={{-40,-10},{-54,58}},
          color={255,192,1},
          smooth=Smooth.None,
          pattern=LinePattern.Dot,
          thickness=0.5),
        Line(
          points={{-54,58},{-56,54}},
          color={255,192,1},
          pattern=LinePattern.Dot,
          smooth=Smooth.None,
          thickness=0.5),
        Line(
          points={{-50,56},{-54,58}},
          color={255,192,1},
          pattern=LinePattern.Dot,
          smooth=Smooth.None,
          thickness=0.5),
        Line(
          points={{-40,0},{40,32}},
          color={255,192,1},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{40,32},{34,32}},
          color={255,192,1},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{40,32},{36,28}},
          color={255,192,1},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{-40,0},{40,0}},
          color={255,192,1},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{40,0},{36,2}},
          color={255,192,1},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{40,0},{36,-2}},
          color={255,192,1},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{-40,0},{40,-30}},
          color={255,192,1},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{40,-30},{36,-32}},
          color={255,192,1},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{40,-30},{38,-26}},
          color={255,192,1},
          thickness=0.5,
          smooth=Smooth.None)}),
    Documentation(info="<html>
<p><i><b>Model for calculating direct, diffuse and albedo transmission factors of incident rays on a glass layer.</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>According to Snell-Descartes laws, when an incident ray of angle &theta;<sub>1</sub> passes from a medium of refractive index <i>n</i><sub>1</sub> to a medium of refractive index <i>n</i><sub>2</sub> then the angle of the outgoing ray &theta;<sub>2</sub> obeys the following law:</p>
<p align=\"center\"><i>n</i><sub>1</sub> &middot; sin(&theta;<sub>1</sub>) = <i>n</i><sub>2</sub> &middot; sin(&theta;<sub>2</sub>)</p>
<p>For a very weakly polarized light, the parallel and perpendicular components of the light ray undergo the following reflection rates:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/reflexion_perpendiculaire.png\" alt=\"r_perpendiculaire=sin(theta_2-theta_1)^2/sin(theta_2+theta_1)^2\"/></p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/reflexion_parallele.png\" alt=\"r_parallele=tan(theta_2-theta_1)^2/tan(theta_2+theta_1)^2\"/></p>
<p>The overall reflection rate can then be expressed as follows:</p>
<p><img src=\"modelica://BuildSysPro/Resources/Images/PV-T/equations/reflexion.png\" alt=\"r=(r_parallele+r_perpendiculaire)/2\"/></p>
<p>When the incidence is normal:</p>
<p align=\"center\">&rho;<sub>0</sub> = [ (<i>n</i><sub>1</sub> - <i>n</i><sub>2</sub>) / (<i>n</i><sub>1</sub> + <i>n</i><sub>2</sub>) ]<sup>2</sup></p>
<p><br>The equivalent incidence angles for diffuse and reflected are:</p>
<p align=\"center\">&theta;<sub>equiv,diffus</sub> = 59.7 - 0.1388&middot;&beta; + 0.001497&middot;&beta;<sup>2</sup></p>
<p align=\"center\">&theta;<sub>equiv,albedo</sub> = 90 - 0.5788&middot;&beta; + 0.002693&middot;&beta;<sup>2</sup></p>
<p>with &beta; the inclination of the glass layer</p>
<p><br><br><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p><br>Solar Engineering of Thermal processes, Duffie &amp; Beckmann, Wiley, 2006, p. 205; p.215</p><p><br><u><b>Known limits / Use precautions</b></u></p>
<p>none</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Amy Lindsay 02/2014</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Amy LINDSAY, EDF (2014)<br>
--------------------------------------------------------------</b></p></html>",
      revisions="<html>
<p>Agapoff Serge&iuml; 04/2012 : Model creation</p>
</html>"));
end GlassTransmission;
