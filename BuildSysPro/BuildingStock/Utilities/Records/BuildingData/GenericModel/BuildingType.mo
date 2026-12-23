within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.GenericModel;
record BuildingType

parameter Integer NbNiveaux=1 "Number of levels, minimum = 1";
  parameter Modelica.Units.SI.Height hSP=3.0 "Ceiling height [m]";
  parameter Modelica.Units.SI.Area Su=100 "Useful floor area";
parameter Real renouvAir(unit="1/h")=2.6
    "Air renewal by ventilation and infiltration [vol/h]";
  parameter Modelica.Units.SI.ThermalConductance pontsThermiques=50
    "Losses due to thermal bridges";
//parameter Boolean plancherHautExterne=false "Upper floor directly opening to the outside (true for a roof terrace, false for a roof under lost attics), in
//this case the wall receives an incident solar flux and undergoes radiative exchanges";
// Glazing
parameter Boolean VitrToit=false "Roof glazing";
parameter Boolean VitrNord=true "North glazing";
parameter Boolean VitrEst=true "East glazing";
parameter Boolean VitrSud=true "South glazing";
parameter Boolean VitrOuest=true "West glazing";
  parameter Modelica.Units.SI.Area SurfaceVitreeToit=1.0
    "Roof glazed area";
  parameter Modelica.Units.SI.Area SurfaceVitreeNord=1.0 "North glazed area";
  parameter Modelica.Units.SI.Area SurfaceVitreeEst=1.0 "East glazed area";
  parameter Modelica.Units.SI.Area SurfaceVitreeSud=1.0 "South glazed area";
  parameter Modelica.Units.SI.Area SurfaceVitreeOuest=1.0
    "West glazed area";

// Exterior walls
parameter Boolean MurExtNord=true "Walls on the outside facing North";
parameter Boolean MurExtEst=false "Walls on the outside facing East";
parameter Boolean MurExtSud=true "Walls on the outside facing South";
parameter Boolean MurExtOuest=true "Walls on the outside facing West";
parameter Boolean PorteEntree=false "Entrance door";
parameter Boolean MurSurLocal=false "Wall on adjacent room";
parameter Boolean MurRefend=true "Shear wall";
//parameter Boolean MurIntMitoyen=false "Party wall with another thermal zone";
  parameter Modelica.Units.SI.Area SurfacePlancherHaut=1.0
    "Upper floor area";
  parameter Modelica.Units.SI.Area SurfacePlancherBas=1.0
    "Lower floor area";
  parameter Modelica.Units.SI.Area SurfacePlancherInt=1.0
    "Intermediate floor area";
  parameter Modelica.Units.SI.Area SurfaceMursNord=1.0 "North wall area";
  parameter Modelica.Units.SI.Area SurfaceMursEst=1.0 "East wall area";
  parameter Modelica.Units.SI.Area SurfaceMursSud=1.0 "South wall area";
  parameter Modelica.Units.SI.Area SurfaceMursOuest=1.0 "West wall area";
  parameter Modelica.Units.SI.Area SurfacePorteEntree=1.0
    "Entrance door area";
  parameter Modelica.Units.SI.Area SurfaceMursMitoyen=0.0 "Party wall area";
  parameter Modelica.Units.SI.Area SurfaceMurslocal=0.0
    "Area of wall adjacent to unheated room";
  parameter Modelica.Units.SI.Area SurfaceMursRefend=1.0 "Shear wall area";
parameter Real bMurSurLocal=0.75 "b coefficient of the wall adjacent to adjacent room";
// Upper floor
//parameter Boolean PlancherHautMitoyen=false "Upper floor shared with another thermal zone";

parameter Real bPlancherHaut=1.0 "b coefficient of the upper floor";

 // Lower floor
//parameter Boolean PlancherBasMitoyen=false "Lower floor shared with another thermal zone";
parameter Real bPlancherBas=1.0 "b coefficient of the lower floor";
  annotation (Documentation(info="<html>
<p><i><b>Record of data for the <code>GenericBox</code> building model</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Vincent Magnaudeix 07/2016</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Vincent MAGNAUDEIX, EDF (2016)<br>
--------------------------------------------------------------</b></p>
</html>"));
end BuildingType;
