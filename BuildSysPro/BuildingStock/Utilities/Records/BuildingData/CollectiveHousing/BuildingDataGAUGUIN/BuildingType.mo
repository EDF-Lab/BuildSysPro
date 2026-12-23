within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.CollectiveHousing.BuildingDataGAUGUIN;
record BuildingType "List of Gauguin collective housing construction dates"

  // Glazings
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer UvitrageAF
    "Coefficient of heat transfert of the window with closing (conduction+convection)";
    parameter Modelica.Units.SI.CoefficientOfHeatTransfer UvitrageSF
    "Coefficient of heat transfert of the window without closing (conduction+convection)"
    annotation (Dialog(tab="Windows"));

  // Walls
  // Wall type
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall
    PlancherMitoyen "Common floor";
    replaceable parameter BuildSysPro.Utilities.Records.GenericWall
    PlafondMitoyen "Common ceiling" annotation (Dialog(tab="Walls", group="Interior walls"),
      choicesAllMatching=true);
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall Porte "Door";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall PorteInt
    "Interior door";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall MurExt
    "Exterior wall";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall Cloisons
    "Partition wall";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall Refends
    "Supporting wall";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall MurPalier
    "Landing wall";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall MurCage
    "Stairwell wall";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall
    PlafondImmeuble "Building ceiling";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall PlancherImmeuble
    "Building floor";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall MurMitoyen
    "Common wall";

  // Air renewal and infiltration
  parameter Real renouvAir "Air renewal rate in vol/h";

    // Description of windows or French windows
  parameter Real transmissionMenuiserieFenetres=(1-0.3)*0.9
    "Light transmission due to window frame" annotation (Dialog(tab="Windows"));
  parameter Real eps_vitrage=0 "Emissivity in long wavelength radiation" annotation (Dialog(tab="Windows"));

  // Thermal bridges
    parameter Real ValeursK[12]
    "K coefficient for each linear heat loss relating to a thermal bridge in [W/(m.K)]"                    annotation(Dialog(tab="Thermal bridges"));
  parameter Real TauPonts[12] "Tau reduction coefficient of each thermal bridge"
                                                       annotation(Dialog(tab="Thermal bridges"));
  parameter Real ValeursKPlafond[4]
    "K coefficient for each linear heat loss relating to a thermal bridge on ceiling in [W/(m.K)]"         annotation(Dialog(tab="Thermal bridges"));
  parameter Real TauPontsPlafond[4]
    "Tau reduction coefficient of each thermal bridge on ceiling" annotation(Dialog(tab="Thermal bridges"));
  parameter Real ValeursKPlancher[4]
    "K coefficient for each linear heat loss relating to a thermal bridge on floor in [W/(m.K)]"           annotation(Dialog(tab="Thermal bridges"));
  parameter Real TauPontsPlancher[4]
    "Tau reduction coefficient of each thermal bridge on floor" annotation(Dialog(tab="Thermal bridges"));
  replaceable parameter Modelica.Units.SI.ThermalConductance PontsTh_Generique
    "Value of thermal bridge common to all possible positions of the apartment (used in complete collective housing building assembly)";
  replaceable parameter Modelica.Units.SI.ThermalConductance PontsTh_Bas
    "Value of thermal bridge specific to an apartment on first floor (used in complete collective housing building assembly)";
  replaceable parameter Modelica.Units.SI.ThermalConductance PontsTh_Haut
    "Value of thermal bridge specific to an apartment on last floor (used in complete collective housing building assembly)";

  // Global exchange coefficients (convective and radiative)
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hsExtVert=25
    "Surface exchange coefficient on the outer face of vertical walls";
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hsIntVert=7.69
    "Surface exchange coefficient on the inner face of vertical walls";
    parameter Modelica.Units.SI.CoefficientOfHeatTransfer hsExtHor=25
    "Surface exchange coefficient on the outer face of horizontal walls"
    annotation (Dialog(tab="Thermal flows", group=
          "Surface exchange coefficients (Warning : take care to consider or not long wavelength radiation exchanges according to GLOEXT parameter)"));
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hsIntHorHaut=10
    "Surface exchange coefficient on the inner face of horizontal walls when the thermal flow is upwards";
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer hsIntHorBas=5.88
    "Surface exchange coefficient on the inner face of horizontal walls when the thermal flow is downwards";
    parameter BuildSysPro.Utilities.Types.InitCond InitType=BuildSysPro.Utilities.Types.InitCond.SteadyState;

  // Optical properties
  parameter Real alphaExt=0.6
    "Absorption coefficient of exterior walls in the visible spectrum";
  parameter Real eps=0.6
    "Emissivity of exterior walls for long wavelength radiation";

 // Boundary conditions
  parameter Real     bLNC=0.1
    "Weighting coefficient of boundary conditions in temperature for unheated rooms"                   annotation(Dialog(tab="Boundary conditions in temperature"));
  parameter Real     bPlancher
    "Weighting coefficient of boundary conditions in temperature for floor"               annotation(Dialog(tab="Boundary conditions in temperature"));
  parameter Real     bPlafond
    "Weighting coefficient of boundary conditions in temperature for ceiling"            annotation(Dialog(tab="Boundary conditions in temperature"));

 annotation (Documentation(info="<html>
<p><i><b>Record of Gauguin collective housing settings according to the date of construction</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>Site of the building stock library</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E10-1996-02908-FR_Catalogue-batiments-types.pdf\">de Montureux, C., François, C., & Lapenu, L. (1996). <i>Catalogue de logements-types</i>, H-E10-1996-02908-FR, EDF-DER.</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-00591-FR_Modelisation_d_un_batiment_collectif_type_sous_Modelica.pdf\">Gastiger, F. (2014). <i>Modélisation d'un bâtiment collectif type sous Modelica</i>, H-E13-2014-00591-FR, EDF R&D.</a></p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Frédéric Gastiger 01/2014</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Frédéric GASTIGER, EDF (2014)<br>
--------------------------------------------------------------</b></p>
</html>", revisions="<html>
<p>Hasan Sayegh 06/2022 : adding parameters to be used in GauguinMulizone</p>
</html>"));
end BuildingType;
