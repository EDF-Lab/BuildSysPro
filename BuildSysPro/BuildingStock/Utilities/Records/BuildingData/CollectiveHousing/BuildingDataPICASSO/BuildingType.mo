within BuildSysPro.BuildingStock.Utilities.Records.BuildingData.CollectiveHousing.BuildingDataPICASSO;
record BuildingType "List of Picasso collective housing construction dates"
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer UvitrageAF
    "Coefficient of heat transfert of the window with closing (conduction+convection)";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall PlancherInterm
    "Common floor";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall Porte "Door";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall PorteInt
    "Interior door";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall MurExt
    "Exterior wall";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall Cloisons
    "Partition wall";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall MurPalier "Landing wall";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall ParoiSousCombles
    "Building ceiling";
  replaceable parameter BuildSysPro.Utilities.Records.GenericWall PlancherBas
    "Building floor";
  parameter Real TauxRenouvAir "Air renewal rate in vol/h";

  replaceable parameter Modelica.Units.SI.ThermalConductance PontsTh_Generique
    "Value of thermal bridge common to all possible positions of the apartment (used in complete collective housing building assembly)";
  replaceable parameter Modelica.Units.SI.ThermalConductance PontsTh_Bas
    "Value of thermal bridge specific to an apartment on first floor (used in complete collective housing building assembly)";
  replaceable parameter Modelica.Units.SI.ThermalConductance PontsTh_Haut
    "Value of thermal bridge specific to an apartment on last floor (used in complete collective housing building assembly)";
  // Global exchange coefficients (convective and radiative)
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer Hsext=25
    "Surface exchange coefficient on the outer face of vertical walls";
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer Hsint=7.69
    "Surface exchange coefficient on the inner face of vertical walls";
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer HsParoiSousCombles=10
    "Surface exchange coefficient on the inner face of horizontal walls when the thermal flow is upwards";
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer HsPlancherBas=5.88
    "Surface exchange coefficient on the inner face of horizontal walls when the thermal flow is downwards";
  parameter BuildSysPro.Utilities.Types.InitCond InitType=BuildSysPro.Utilities.Types.InitCond.SteadyState;
  parameter Real alpha_ext=0.6
    "Absorption coefficient of exterior walls in the visible spectrum";
    /*annotation(Dialog(enable=(not ParoiInterne), group="General properties of the wall"))*/
  parameter Real eps=0.6
    "Emissivity of exterior walls for long wavelength radiation";
      /*annotation(Dialog(enable=GLOext, group="General properties of the wall"))*/
 annotation (Documentation(info="<html>
<p><i><b>Record of Picasso collective housing settings according to the date of construction</b></i></p>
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
</html>"));
end BuildingType;
