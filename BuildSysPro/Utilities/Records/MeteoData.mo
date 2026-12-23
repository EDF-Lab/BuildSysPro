within BuildSysPro.Utilities.Records;
record MeteoData "Record to facilitate weather data entry"

  parameter Real Fh=1 "Time zone >0 to the East, <0 to the West. E.g.: Fh=+1 Paris, Fh=-8 Los Angeles" annotation(choices(
  choice=-11 "UTC-11 Midway",
  choice=-10 "UTC-10 Papeete - Hawaii - Cook Islands",
  choice=-9 "UTC-9 Alaska - Gambier Islands",
  choice=-8 "UTC-8 Los Angeles - Vancouver - Dawson - Pitcairn",
  choice=-7 "UTC-7 Phoenix - Calgary - Denver - Edmonton",
  choice=-6 "UTC-6 Mexico - Chicago - Dallas - Winnipeg",
  choice=-5 "UTC-5 New York - Toronto - Quebec - Washington - Lima - Bogota - Cuba",
  choice=-4 "UTC-4 Halifax - Guadeloupe - Martinique - Caracas - Manaus - La Paz - Asuncion - Santiago",
  choice=-3 "UTC-3 Brasilia - Buenos Aires - Sao Paulo - Greenland",
  choice=-2 "UTC-2 Trinidad",
  choice=-1 "UTC-1 Cape Verde - Azores",
  choice=0 "UTC+0 London - Dublin - Lisbon - Mali - Ivory Coast - Senegal",
  choice=1 "UTC+1 Paris - Berlin - Madrid - Rome - Algiers - Casablanca",
  choice=2 "UTC+2 Bucharest - Helsinki - Kiev - Athens",
  choice=3 "UTC+3 Moscow - Istanbul - Riyadh",
  choice=4 "UTC+4 Dubai",
  choice=5 "UTC+5 Maldives - Pakistan",
  choice=6 "UTC+6 Omsk - Kazakhstan",
  choice=7 "UTC+7 Bangkok - Hanoi - Jakarta",
  choice=8 "UTC+8 Beijing - Shanghai - Hong Kong - Singapore - Taiwan - Perth",
  choice=9 "UTC+9 Seoul - Tokyo",
  choice=10 "UTC+10 Melbourne - Sydney - New Guinea",
  choice=11 "UTC+11 Vanuatu - Solomon Islands - New Caledonia",
  choice=12 "UTC+12 Fiji - Tuvalu - Auckland - Marshall Islands",
  choice=13 "UTC+13 Samoa - Tonga",
  choice=14 "UTC+14 Line Islands"));

  parameter Integer correctif=0 "Winter/summer correction: 0 in winter, 1 in summer" annotation(choices(
  choice=0 "Winter time", choice=1 "Summer time"));

    parameter Real d0 = 1 "Number of the day in the year at t=0";
    //    parameter Boolean Est = false // DC correction of 10/29/2024
    parameter Boolean Est = true
    "Longitude >0 in °East (<0 in °West): East=true (like Meteonorm). Longitude >0 in °West (<0 in °East): East=false";

// Configuration of the model : choice of input flux
parameter Integer CoupleFlux=2 "Solar flux 1 and 2 given in the G input vector"
                                                     annotation(choices(
choice=1 "GLOH DIFH", choice=2 "DIRN DIFH",choice=3 "DIFH DIRH", choice=4
        "GLOH DIRH", choice=5 "GLOH DIRN",radioButtons=true));
Modelica.Units.NonSI.Time_hour h0=-(Fh+correctif)
    "Universal time (in hours) at t=0 / h0=-1 for Meteonorm because data are in TU+1";
  annotation (Documentation(revisions="<html>
<p>11/2014 Amy Lindsay: removal of MoyFlux parameters and time interval which become obsolete with the new Meteofile. Choice to always reduce to the middle of the measured and averaged flux interval</p>
<p>10/2024 Denis Covalet: for custom weather data (<b>personal</b>):</p>
<ul>
<li> in model parameters: replacement of h0 (weather time offset for solar fluxes, source of confusion) by the time zone (Fh) and the winter (0)/summer (1) correction, knowing that h0=-(Fh+correctif).</li>
<li> by default longitude is now counted positively to the East and negatively to the West (East=true). It was the opposite before (Est = false by default) </li>
</ul>
</html>", info="<html>
<p><u><b>Hypothesis and equations</b></u></p>
<p>None</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>None</p>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model</p>
<p><b>--------------------------------------------------------------<br>
Licensed by EDF under a 3-clause BSD-license<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : EDF<br>
--------------------------------------------------------------</b></p>
</html>"));
end MeteoData;
