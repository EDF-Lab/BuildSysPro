within BuildSysPro.Systems.Solar.PV.BaseClasses.Optics;
model TrackingType
  "Defines the tracking type : fix (no tracking), 1 axis or 2 axes"

public
  Modelica.Blocks.Interfaces.RealInput G[10]
           annotation (Placement(
        transformation(extent={{-122,-22},{-78,22}}),
                                                    iconTransformation(
          extent={{-100,-12},{-80,8}})));
 Modelica.Blocks.Interfaces.RealOutput incl
    "Tilt of the surface relative to the horizontal (0° upward, 180° downward, vertical 90°)"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={98,-60}),  iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={90,0})));
 Modelica.Blocks.Interfaces.RealOutput azimut
    "Azimuth of the surface - orientation relative to the South (S=0°, E=-90°, W=90°, N=180°)"
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={98,60}),   iconTransformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={90,-50})));

parameter Integer TypeTracking=2 annotation(choices(
choice=1 "Fix",
choice=2 "Tracking 1 axis (tilt)",
choice=3 "Tracking 1 axis (azimut)",
choice=4 "Tracking 2 axes", radioButtons=true),Dialog(tab="Tracking type"));

      parameter Real Incl=30
    "Tilt of the surface relative to the horizontal"
    annotation (Dialog(tab="Tracking type",enable=((TypeTracking == 1) or (TypeTracking == 3))));

    parameter Real Azimut=0
    "Azimut of the surface (orientation relative to the south)"
    annotation (Dialog(tab="Tracking type",enable=(TypeTracking == 1 or TypeTracking == 2)));

parameter Real TrackingErrorIncl=0
    "Systematic tracking error (tilt) that can be either positive or negative"
    annotation (Dialog(tab="Tracking type",enable=(TypeTracking == 2 or TypeTracking == 4)));

parameter Real TrackingErrorAzimut=0
    "Systematic tracking error (azimut) that can be either positive or negative"
    annotation (Dialog(tab="Tracking type",enable=(TypeTracking == 3 or TypeTracking == 4)));
parameter Boolean Backtracking=false
    "Backtracking: true if backtracking is active, false otherwise"
    annotation (Dialog(tab="Tracking type",enable=TypeTracking == 2));
    parameter Real H0=4 "Height of the stand in m"
    annotation (Dialog(tab="Tracking type",enable=Backtracking));
    parameter Real D=10 "Distance between two strings in m" annotation (Evaluate=false,Dialog(tab="Tracking type",enable=Backtracking));

// Discrete Tracking parameters

parameter Boolean DiscreteTracking=false
    "Discrete tracking: true if the tracking is discrete, false otherwise"
    annotation (Dialog(tab="Tracking type",enable=(TypeTracking == 2 and Backtracking==false)));
    parameter Integer N=3
    "Number of tracking position (integer between 2 and 7)"
    annotation (Dialog(tab="Tracking type",enable=(DiscreteTracking)));
    parameter Real  incl1=50
    "First and last tracking position of the day"
    annotation (Evaluate=false,Dialog(tab="Tracking type",enable=(DiscreteTracking)));
    parameter Real incl2=30
    "Second and second to last tracking position of the day (must be <incl1)"
    annotation (Evaluate=false,Dialog(tab="Tracking type",enable=(DiscreteTracking and N>3)));
    parameter Real incl3=10
    "Third and third to last tracking position of the day (must be <incl2)"
    annotation (Evaluate=false,Dialog(tab="Tracking type",enable=(DiscreteTracking and N>5)));

protected
constant Real d2r=Modelica.Constants.pi/180;

Real incl_temp;

equation
 if noEvent(abs(G[9]-Azimut)>0) then
  incl_temp= 90 - (1/d2r)*atan(tan(d2r*G[10])/cos(d2r*(G[9] - Azimut)));
 else
   incl_temp=TrackingErrorIncl;
 end if;
  if TypeTracking == 1 then
    incl= Incl;
    azimut= Azimut "Without tracking, incl and azimut have to be defined";
  elseif TypeTracking == 2 then
    // if the sun is up
    if noEvent(G[10]>Modelica.Constants.eps) then
      // if the panel is in evening position
       if noEvent(((mod(G[9]-Azimut+180,360)<270) and (mod(G[9]-Azimut+180,360)>90))) then
         //if the backtracking is on and the backtracking condition is fulfild
            if noEvent(((90-incl_temp)<((1/d2r)*asin(H0/D))) and Backtracking) then
              azimut= Azimut;
              // resolution of the backtracking equation
          incl = max(0,
            BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
            f=function BuildSysPro.Systems.Solar.PV.BaseClasses.Optics.Functions.Tilt_correction(
              sun_azimut=G[9],
              sun_elevation=G[10],
              D=D,
              H0=H0,
              azimut=azimut,
              tol=10e-7),
            u=((1/d2r)*asin(H0/D)),
            eps=1e-4,
            tol=10e-7));
        // if the discrete tracking is on
            elseif DiscreteTracking then
              azimut=Azimut;
              if N==2 then
                incl=incl1;
              elseif N==3 then
                if noEvent(G[10]<(1/d2r)*atan(tan(d2r*(180-(incl1+0))/2)*cos(d2r*(G[9] - Azimut)))) then
                  incl=incl1;
                else
                  incl=0;
                end if;
              elseif N==4 then
                if noEvent(G[10]<(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - Azimut)))) then
                  incl=incl1;
                else incl=incl2;
                end if;
              elseif N==5 then
                 if noEvent(G[10]<(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - Azimut)))) then
                  incl=incl1;
                 elseif noEvent(G[10]>=(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - Azimut))) and G[10]<(1/d2r)*atan(tan(d2r*(180-(incl2+0))/2)*cos(d2r*(G[9] - Azimut)))) then
                   incl=incl2;
                 else incl=0;
                 end if;
              elseif N==6 then
                 if noEvent(G[10]<(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - Azimut)))) then
                  incl=incl1;
                 elseif noEvent(G[10]>=(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - Azimut))) and G[10]<(1/d2r)*atan(tan(d2r*(180-(incl2+incl3))/2)*cos(d2r*(G[9] - Azimut)))) then
                   incl=incl2;
                 else incl=incl3;
                 end if;
              else
                if noEvent(G[10]<(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - Azimut)))) then
                  incl=incl1;
                 elseif noEvent(G[10]>=(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - Azimut))) and G[10]<(1/d2r)*atan(tan(d2r*(180-(incl2+incl3))/2)*cos(d2r*(G[9] - Azimut)))) then
                  incl=incl2;
                elseif noEvent(G[10]>=(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - Azimut))) and G[10]<(1/d2r)*atan(tan(d2r*(180-(incl3+0))/2)*cos(d2r*(G[9] - Azimut)))) then
                  incl=incl3;
                else incl=0;
                end if;
              end if;
              // no backtracking and no discrete tracking
            else
              azimut= Azimut;
              incl= incl_temp+TrackingErrorIncl;
            end if;
      // if the panel is on morning position
       else
         // if the backtracking is on
         if noEvent(((incl_temp-90)<((1/d2r)*asin(H0/D))) and Backtracking) then
           azimut= Azimut-180;
           // resolves the backtracking equation
          incl = max(0,
            BuildSysPro.Utilities.Math.Solvers.SolveOneNonlinearEquation.Algorithms.Newton(
            f=function BuildSysPro.Systems.Solar.PV.BaseClasses.Optics.Functions.Tilt_correction(
              sun_azimut=G[9],
              sun_elevation=G[10],
              D=D,
              H0=H0,
              azimut=azimut,
              tol=10e-7),
            u=((1/d2r)*asin(H0/D)),
            eps=1e-4,
            tol=10e-7));
        // if the discrete tracking is on
         // if the discrete tracking is on
            elseif DiscreteTracking then
              azimut=Azimut-180;
              if N==2 then
                incl=incl1;
              elseif N==3 then
                if noEvent(G[10]<(1/d2r)*atan(tan(d2r*(180-(incl1+0))/2)*cos(d2r*(G[9] - azimut)))) then
                  incl=incl1;
                else
                  incl=0;
                end if;
              elseif N==4 then
                if noEvent(G[10]<(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - azimut)))) then
                  incl=incl1;
                else incl=incl2;
                end if;
              elseif N==5 then
                 if noEvent(G[10]<(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - azimut)))) then
                  incl=incl1;
                 elseif noEvent(G[10]>=(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - azimut))) and G[10]<(1/d2r)*atan(tan(d2r*(180-(incl2+0))/2)*cos(d2r*(G[9] - azimut)))) then
                   incl=incl2;
                 else incl=0;
                 end if;
              elseif N==6 then
                 if noEvent(G[10]<(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - azimut)))) then
                  incl=incl1;
                 elseif noEvent(G[10]>=(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - azimut))) and G[10]<(1/d2r)*atan(tan(d2r*(180-(incl2+incl3))/2)*cos(d2r*(G[9] - azimut)))) then
                   incl=incl2;
                 else incl=incl3;
                 end if;
              else
                if noEvent(G[10]<(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - azimut)))) then
                  incl=incl1;
                 elseif noEvent(G[10]>=(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - azimut))) and G[10]<(1/d2r)*atan(tan(d2r*(180-(incl2+incl3))/2)*cos(d2r*(G[9] - azimut)))) then
                  incl=incl2;
                elseif noEvent(G[10]>=(1/d2r)*atan(tan(d2r*(180-(incl1+incl2))/2)*cos(d2r*(G[9] - azimut))) and G[10]<(1/d2r)*atan(tan(d2r*(180-(incl3+0))/2)*cos(d2r*(G[9] - azimut)))) then
                  incl=incl3;
                else incl=0;
                end if;
              end if;
         // no backtracking and no discrete tracking
         else
           azimut= Azimut-180;
           incl= 180-incl_temp-TrackingErrorIncl;
         end if;
       end if;
    else azimut=Azimut;
         incl=0;
    end if
      "With an 1 axe Tracking, incl is conciderd perfect with an optional systematic tracking error, the fixed azimut has to be defined";
  elseif TypeTracking == 3 then
    incl=Incl;
    azimut= G[9];
  else  azimut= G[9]+TrackingErrorAzimut;
    if (G[10]>0) then incl= 90-G[10]+TrackingErrorIncl;
    else incl= 90+TrackingErrorIncl;
    end if
      "With a 2 axes Tracking, the Tracking follows perfectly the suns position with an optional systematic error on both angles";
  end if;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}), graphics={
        Rectangle(extent={{30,22},{-24,-30}}, lineColor={28,108,200}),
        Line(points={{-58,56},{-8,6}}, color={28,108,200}),
        Ellipse(
          extent={{-50,98},{-98,50}},
          lineColor={28,108,200},
          fillColor={255,255,0},
          fillPattern=FillPattern.Solid)}), Diagram(coordinateSystem(
          preserveAspectRatio=false, extent={{-100,-100},{100,100}})),
    Documentation(revisions="<html>
</html>", info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>This tracking model allows the following configurations:</p>
<ol>
<li>Fixed tilt configurations</li>
<li>Horizontal single axis tracker (azimut=90&deg; for the classical EW tracking). Following aditional algorithm are also implemented<br>-<span style=\"font-family: MS Shell Dlg 2;\">Classical tracking algorithm (perfect tracking)<br>-Backtracking algorithm (no mutual shading)<br>-Discrete N positions tracking (with N between 2 and 7) </span></li>
<li>Azimuth tracking (also called vertical single axis tracking)</li>
<li>Dual axis tracking</li>
</ol>
<p><br>These tracking techniques are strictly based on astronomical considerations and were developped to optimize the beam radiation received by the front side of a module. 
Moreover, the configurations 3 and 4 are not adapted to bifacial installations yet, as the view factors do not take more complex installations configurations into account 
(like the diamond configuration for example).</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>When the option \"backtracking\" is active, an error resulting in an under-estimation of 0.2 to 1% of the productible is known.</p>
<p><u><b>Validations</b></u></p>
<p>Model not validated yet</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Matthieu CHIODETTI, EDF (2019)<br>
--------------------------------------------------------------</b></p>
</html>"));
end TrackingType;
