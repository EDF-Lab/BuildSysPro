within BuildSysPro.BuildingStock.Utilities.Records.Geometry.CollectiveHousing;
record SettingsGauguin
  constant Modelica.Units.SI.Volume VolumeGauguin=238.48;

  constant Modelica.Units.SI.Length HauteurGauguin=2.50;

  constant Modelica.Units.SI.Area Surf_Refends=15.75;
  constant Modelica.Units.SI.Area Surf_Cloison=49.88;
  constant Modelica.Units.SI.Area Surf_PorteEntree=1.60;
  constant Modelica.Units.SI.Area Surf_PorteSeparations=15.00;
  constant Modelica.Units.SI.Area Surf_PlafondHaut=95.39;
  constant Modelica.Units.SI.Area Surf_PlancherBas=95.39;
  constant Modelica.Units.SI.Area Surf_MurEstMit=12.28;
  constant Modelica.Units.SI.Area Surf_MurEstCage=6.89;
  constant Modelica.Units.SI.Area Surf_MurEstPal=1.46;
  constant Modelica.Units.SI.Area Surf_MurSud=17.01;
  constant Modelica.Units.SI.Area Surf_MurOuest=25.25;
  constant Modelica.Units.SI.Area Surf_MurNord=16.83;
  constant Modelica.Units.SI.Area Surf_VitrageSud=7.05;
  constant Modelica.Units.SI.Area Surf_VitrageNord=7.05;
  constant Modelica.Units.SI.Area Surf_PlancherInt=95.39;
  constant Modelica.Units.SI.Area SommeDesSurfacesExterieures=Surf_PorteEntree
       + Surf_PlafondHaut + Surf_PlancherBas + Surf_MurEstMit +
      Surf_MurEstCage + Surf_MurEstPal + Surf_MurSud + Surf_MurOuest +
      Surf_MurNord + Surf_VitrageSud + Surf_VitrageNord;

  constant Modelica.Units.SI.Length H_VitrageNord=1.3;
  constant Modelica.Units.SI.Length H_VitrageSud=1.3;

  constant Modelica.Units.SI.Length H_BaieNord=2.1;
  constant Modelica.Units.SI.Length H_BaieSud=2.1;

  constant Real LongueursPonts[:] = {10,5,5,7.5,29.65,29.65,2.83,1.22,2.83,1.22,5.6,36.8};
  constant Real LongueursPontsPlancher[:]={29.65,4.05,6.21,19.39};
  constant Real LongueursPontsPlafond[:]={29.65,4.05,6.21,19.39};

  // Multizone data

// Room 1

  constant Modelica.Units.SI.Area Surf_VitrageNordC1=3.15;
  constant Modelica.Units.SI.Area Surf_MurNordC1=5.225;
  constant Modelica.Units.SI.Area Surf_MurOuestC1=10.75;
  constant Modelica.Units.SI.Area Surf_PlancherPlafondC1=14.407;
  constant Modelica.Units.SI.Length H_VitrageNordC1=2.1;
constant Real LongueursPontsC1[:] = {2.5,2.5,0,0,7.65,7.65,0,0,0,0,0,7.2};
constant Real LongueursPontsC1PlancherPlafond[:]={7.65,0,0,3.35};

// Room 2

  constant Modelica.Units.SI.Area Surf_MurNordC2=6.05;
  constant Modelica.Units.SI.Area Surf_VitrageNordC2=1.95;
  constant Modelica.Units.SI.Area Surf_PlancherPlafondC2=8.064;
  constant Modelica.Units.SI.Length H_VitrageNordC2=1.3;
constant Real LongueursPontsC2[:] = {0,0,0,0,3.2,3.2,0,0,0,0,0,5.6};
constant Real LongueursPontsC2PlancherPlafond[:]={3.2,0,0,0};

// Room 3

  constant Modelica.Units.SI.Area Surf_MurNordC3=5.55;
  constant Modelica.Units.SI.Area Surf_MurEstC3=6.3;
  constant Modelica.Units.SI.Area Surf_VitrageNordC3=1.95;
  constant Modelica.Units.SI.Area Surf_PlancherPlafondC3=8.801;
  constant Modelica.Units.SI.Length H_VitrageNordC3=1.3;
constant Real LongueursPontsC3[:] = {0,0,2.5,0,3,3,0,0,0,0,0,5.6};
constant Real LongueursPontsC3PlancherPlafond[:]={3,0,2.52,0};

// Entrance

  constant Modelica.Units.SI.Area Surf_MurEstEntree=4.25;
  constant Modelica.Units.SI.Area Surf_MurEstLNCEntree=1.4;
  constant Modelica.Units.SI.Area Surf_PlancherPlafondEntree=15.286;
constant Real LongueursPontsEntree[:] = {0,0,0,2.5,0,0,0,1.2,0,1.2,5.6,0};
constant Real LongueursPontsEntreePlancherPlafond[:]={0,1.1,1.77,4.14};

// Bathroom

  constant Modelica.Units.SI.Area Surf_PlancherPlafondSDB=3.774;
constant Real LongueursPontsSDB[:] = {0,0,0,0,0,0,0,0,0,0,0,0};
constant Real LongueursPontsSDBPlancherPlafond[:]={0,0,0,2.22};

// Washingroom

  constant Modelica.Units.SI.Area Surf_MurEstSDE=4.25;
  constant Modelica.Units.SI.Area Surf_PlancherPlafondSDE=3.264;
constant Real LongueursPontsSDE[:] = {0,0,0,0,0,0,0,0,0,0,0,0};
constant Real LongueursPontsSDEPlancherPlafond[:]={0,0,1.86,1.92};

// Kitchen

  constant Modelica.Units.SI.Area Surf_MurEstCuisine=6.875;
  constant Modelica.Units.SI.Area Surf_MurSudCuisine=7.5;
  constant Modelica.Units.SI.Area Surf_VitrageSudCuisine=1.95;
  constant Modelica.Units.SI.Area Surf_PlancherPlafondCuisine=8.25;
  constant Modelica.Units.SI.Length H_VitrageSudCuisine=1.3;
constant Real LongueursPontsCuisine[:] = {2.5,0,0,0,3,3,2.83,0,2.83,0,0,5.6};
constant Real LongueursPontsCuisinePlancherPlafond[:]={3,2.75,0,0};

// Living + Salon

  constant Modelica.Units.SI.Area Surf_MurSudSejour=11.45;
  constant Modelica.Units.SI.Area Surf_VitrageSudSejour=5.1;
  constant Modelica.Units.SI.Area Surf_MurOuestSejour=14.5;
  constant Modelica.Units.SI.Area Surf_PlancherPlafondSejour=33.83;
  constant Modelica.Units.SI.Length H_VitrageSudSejour=2.1;//1.3+2.1
constant Real LongueursPontsSejour[:] = {2.5,2.5,0,0,12.51,12.51,0,0,0,0,0,12.8};
constant Real LongueursPontsSejourPlancherPlafond[:]={12.51,0,0,3.35};

// Partition walls

  constant Modelica.Units.SI.Area Surf_CloisonLegSejourCuisine=5.375;
  constant Modelica.Units.SI.Area Surf_CloisonLegEntreeSejour=12;
  constant Modelica.Units.SI.Area Surf_CloisonLegSejourSejour=2.75;
  constant Modelica.Units.SI.Area Surf_CloisonLegEntreeCuisine=6;
  constant Modelica.Units.SI.Area Surf_CloisonLegEntreeEntree=7.25;
  constant Modelica.Units.SI.Area Surf_CloisonLegEntreeSDB=2.75;
  constant Modelica.Units.SI.Area Surf_CloisonLegEntreeC1=2.75;
  constant Modelica.Units.SI.Area Surf_CloisonLegEntreeC2=0.75;
  constant Modelica.Units.SI.Area Surf_CloisonLegEntreeC3=1;
  constant Modelica.Units.SI.Area Surf_CloisonLegC2SDB=5.55;
  constant Modelica.Units.SI.Area Surf_CloisonLegC1C2=6.3;
  constant Modelica.Units.SI.Area Surf_CloisonLegC2C3=6.3;
  constant Modelica.Units.SI.Area Surf_CloisonLegC3SDB=4.25;
  constant Modelica.Units.SI.Area Surf_CloisonLegC3SDE=7.55;

  constant Modelica.Units.SI.Area Surf_MurRefendC1Sejour=8.375;
  constant Modelica.Units.SI.Area Surf_MurRefendSDBEntree=5.55;
  constant Modelica.Units.SI.Area Surf_MurRefendSDEEntree=4.8;

  // Internal doors

  constant Modelica.Units.SI.Area Surf_PorteIntEntreeSejour=1.5*2;
  constant Modelica.Units.SI.Area Surf_PorteIntEntreeCuisine=1.5;
  constant Modelica.Units.SI.Area Surf_PorteIntEntreeC3=1.5;
  constant Modelica.Units.SI.Area Surf_PorteIntEntreeC2=1.5;
  constant Modelica.Units.SI.Area Surf_PorteIntEntreeC1=1.5;
  constant Modelica.Units.SI.Area Surf_PorteIntEntreeSDB=1.5;
  constant Modelica.Units.SI.Area Surf_PorteIntSDEC3=1.5;
  constant Modelica.Units.SI.Area Surf_PorteIntSejourCuisine=1.5;

  annotation (Documentation(info="<html>
<p><i><b>Record of geometric data for Gauguin collective housing.</b></i></p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>Site of the building stock library</p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E10-1996-02908-FR_Catalogue-batiments-types.pdf\">de Montureux, C., François, C., & Lapenu, L. (1996). <i>Catalogue de logements-types</i>, H-E10-1996-02908-FR, EDF-DER.</a></p>
<p><a href=\"modelica://BuildSysPro/Resources/Documentation/H-E13-2014-00591-FR_Modelisation_d_un_batiment_collectif_type_sous_Modelica.pdf\">Gastiger, F. (2014). <i>Modélisation d'un bâtiment collectif type sous Modelica</i>, H-E13-2014-00591-FR, EDF R&D.</a></p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p style=\"color:red\">Warning : The total sum of the thermal bridges lengths MM-ME, ME-MM, MLNC-AM and Refend-plancher of the concerned zones were not equal to that of the whole appartment as indicated in the note <a href=\"modelica://BuildSysPro/Resources/Documentation/H-E10-1996-02908-FR_Catalogue-batiments-types.pdf\">H-E10-1996-02908-FR</a> </p>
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
<p>Hasan Sayegh 06/2022 : adding zones information, doors and partition walls to be used in GauguinMulizone</p>
</html>"));
end SettingsGauguin;
