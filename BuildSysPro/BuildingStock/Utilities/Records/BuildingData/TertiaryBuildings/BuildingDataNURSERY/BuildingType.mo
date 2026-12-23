within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.TertiaryBuildings.BuildingDataNURSERY;
record BuildingType
  "List of parameters relating to the dimensions of a nursery"

// Global Parameters

  parameter Modelica.Units.SI.Volume Vair;
  parameter Modelica.Units.SI.Area SH;
  parameter Modelica.Units.SI.Area[4] Smur;
  parameter Modelica.Units.SI.Area[4] Svitre;

  replaceable parameter BuildSysPro.Utilities.Records.GenericWall Mur
    "Vertical wall parameters" annotation (Dialog(tab=
          "Walls", group="Vertical walls"), choicesAllMatching=
        true);

  replaceable parameter BuildSysPro.Utilities.Records.GenericWall
    Plancher "Floor parameters" annotation (Dialog(tab=
          "Walls", group="Floor"), choicesAllMatching=true);

  replaceable parameter BuildSysPro.Utilities.Records.GenericWall
    Toiture "Roof parameters" annotation (Dialog(tab="Walls",
        group="Roof"), choicesAllMatching=true);

      parameter Real k_vitre "Thermal conductivity of the windows"
      annotation (Dialog(tab="Glazing", group="Windows"),
      choicesAllMatching=true);

  parameter Modelica.Units.SI.ThermalInsulance R_volet
    "Thermal resistance of the shutters"
    annotation (Dialog(tab="Glazing", group="Windows"));
    parameter Real tau_volet "Shutters opening rate"
                                  annotation (Dialog(tab="Glazing", group="Windows"));

        // Internal Gains
 parameter Real renouvAir "Air renewal value in vol/h"
    annotation(Dialog(tab="Internal Gains"));

 parameter Real Occ "Number of occupants"
   annotation(Dialog(tab="Internal Gains"));

 parameter Real Ecl "Lighting power (in W)"
 annotation(Dialog(tab="Internal Gains"));

    parameter Real Info "IT equipment power (in W)"
   annotation(Dialog(tab="Internal Gains"));

   parameter Real Div
    "Power relating to various electrical and other uses (in W)"
   annotation(Dialog(tab="Internal Gains"));

   //Losses

     parameter Real Inf "Infiltration value in vol/h"
     annotation(Dialog(tab="Losses", group="Infiltrations"));

  parameter Modelica.Units.SI.ThermalConductance G "Thermal bridges"
    annotation (Dialog(tab="Losses", group="Thermal bridges"));

  // Heating power
  parameter Real Pnom "Nominal power of the convector (W)" annotation(Dialog(tab="Internal Gains", group="Convector nominal power"));

 annotation (Dialog(tab="Global Parameters"),
      choicesAllMatching=true,
              Documentation(info="<html>
              <p><i><b>Record to fill in the parameters of a nursery according to the construction year</b></i></p>
<p><u><b>Assumptions and equations</b></u></p>
<p>none</p>
<p><u><b>Bibliography</b></u></p>
<p>Typical buildings library website</p>
<p><u><b>Instructions for use</b></u></p>
<p>none</p>
<p><u><b>Known limits of the model / Precautions for use</b></u></p>
<p>none</p>
<p><u><b>Validations performed</b></u></p>
<p>Model validated - Florian Pichard 07/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Florian PICHARD, EDF (2015)<br>
--------------------------------------------------------------</b></p>
</html>"));
end BuildingType;
