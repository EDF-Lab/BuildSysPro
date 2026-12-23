within BuildSysPro.Systems.HVAC.Emission.Radiator;
model RadiatorsMozartMultizone

  BuildSysPro.Systems.HVAC.Emission.Radiator.RadiatorRoom R_Cuisine(nNom=nNom, Pnom=P3)
    annotation (Placement(transformation(extent={{-120,48},{-74,82}})));
  BuildSysPro.Systems.HVAC.Emission.Radiator.RadiatorRoom R_C1(nNom=nNom, Pnom=P4)
    annotation (Placement(transformation(extent={{-54,48},{-8,82}})));
  BuildSysPro.Systems.HVAC.Emission.Radiator.RadiatorRoom R_C2(nNom=nNom, Pnom=P5)
    annotation (Placement(transformation(extent={{8,48},{54,82}})));
  BuildSysPro.Systems.HVAC.Emission.Radiator.RadiatorRoom R_C3(nNom=nNom, Pnom=P6)
    annotation (Placement(transformation(extent={{72,48},{118,82}})));
  BuildSysPro.Systems.HVAC.Emission.Radiator.RadiatorRoom R_SDB(nNom=nNom, Pnom=P7)
    annotation (Placement(transformation(extent={{112,-46},{66,-12}})));
  BuildSysPro.Systems.HVAC.Emission.Radiator.RadiatorRoom R_Entree(nNom=nNom, Pnom=P8)
    annotation (Placement(transformation(extent={{46,-46},{0,-12}})));
  BuildSysPro.Systems.HVAC.Emission.Radiator.RadiatorRoom R_Sejour2(nNom=nNom, Pnom=P2)
    annotation (Placement(transformation(extent={{-134,-44},{-88,-10}})));
  BuildSysPro.Systems.HVAC.Emission.Radiator.RadiatorRoom R_Sejour1(nNom=nNom, Pnom=P1)
    annotation (Placement(transformation(extent={{-200,-44},{-154,-10}})));
  Modelica.Blocks.Interfaces.RealInput water_inlet[2] "1:Temp / 2:m_flow"
    annotation (Placement(transformation(extent={{-362,16},{-328,50}}),
        iconTransformation(extent={{-362,16},{-328,50}})));
  Modelica.Blocks.Interfaces.RealOutput water_outlet[2] "1:Temp / 2:m_flow"
    annotation (Placement(transformation(extent={{-330,-80},{-362,-46}}),
        iconTransformation(extent={{-330,-80},{-362,-46}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b Sejour
    annotation (Placement(transformation(extent={{158,144},{198,184}}),
        iconTransformation(extent={{140,134},{180,174}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b Entree
    annotation (Placement(transformation(extent={{158,-154},{198,-114}}),
        iconTransformation(extent={{140,-164},{180,-124}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b SDB annotation (
      Placement(transformation(extent={{158,-104},{198,-64}}),
                                                            iconTransformation(
          extent={{140,-114},{180,-74}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b C3
    annotation (Placement(transformation(extent={{158,-54},{198,-14}}),
        iconTransformation(extent={{140,-64},{180,-24}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b C1
    annotation (Placement(transformation(extent={{158,46},{198,86}}),
        iconTransformation(extent={{140,36},{180,76}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b C2
    annotation (Placement(transformation(extent={{158,-4},{198,36}}),
        iconTransformation(extent={{140,-14},{180,26}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b Cuisine
    annotation (Placement(transformation(extent={{158,96},{198,136}}),
        iconTransformation(extent={{140,86},{180,126}})));
public
  Modelica.Blocks.Interfaces.RealInput T_sp_input[8]
    "[K] Indoor set point temperature [1:LivingRoom1/2:LivingRoom2/3:Kitchen/4:Bedroom1/5:Bedroom2/6:Bedroom3/7:Bathroom/8:Entrance]"
                                                     annotation (Placement(
        transformation(
        extent={{-39,-39},{39,39}},
        rotation=270,
        origin={-293,223}), iconTransformation(
        extent={{-15,-15},{15,15}},
        rotation=270,
        origin={-77,231})));
public
  Modelica.Blocks.Interfaces.RealInput Max_MFR[8]
    "[kg/s]Radiator max water mass flow rate [1:LivingRoom1/2:LivingRoom2/3:Kitchen/4:Bedroom1/5:Bedroom2/6:Bedroom3/7:Bathroom/8:Entrance]"
    annotation (Placement(transformation(
        extent={{-39,-39},{39,39}},
        rotation=90,
        origin={-153,-179}), iconTransformation(
        extent={{-39,-39},{39,39}},
        rotation=90,
        origin={-78,-204})));

  parameter Modelica.Units.SI.EnergyFlowRate P1=2700
    "Nominal power of radiator 1: LIVING ROOM 1";
  parameter Modelica.Units.SI.EnergyFlowRate P2=2930
    "Nominal power of radiator 2: LIVING ROOM 2";
  parameter Modelica.Units.SI.EnergyFlowRate P3=1300
    "Nominal power of radiator 3: KITCHEN";
  parameter Modelica.Units.SI.EnergyFlowRate P4=1400
    "Nominal power of radiator 4: BEDROOM 1";
  parameter Modelica.Units.SI.EnergyFlowRate P5=1900
    "Nominal power of radiator 5: BEDROOM 2";
  parameter Modelica.Units.SI.EnergyFlowRate P6=2260
    "Nominal power of radiator 6: BEDROOM 3";
  parameter Modelica.Units.SI.EnergyFlowRate P7=900
    "Nominal power of radiator 7: BATHROOM";
  parameter Modelica.Units.SI.EnergyFlowRate P8=1800
    "Nominal power of radiator 8: ENTRANCE";
  parameter Real nNom=1.29 "Slope of the emission line";

equation
    //Temperature setpoint for each room (Position of TRV)
  R_Cuisine.T_setpoint  =  T_sp_input[3];
  R_C1.T_setpoint       =  T_sp_input[4];
  R_C2.T_setpoint       =  T_sp_input[5];
  R_C3.T_setpoint       =  T_sp_input[6];
  R_SDB.T_setpoint      =  T_sp_input[7];
  R_Entree.T_setpoint   =  T_sp_input[8];

  R_Sejour1.T_setpoint=T_sp_input[1];
   R_Sejour2.T_setpoint=T_sp_input[2];

  connect(R_Sejour1.T_room_i,Sejour)
                                    annotation (Line(
      points={{-161.712,-12.2231},{-161.712,-4},{-159.856,-4},{-159.856,164},{
          178,164}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(R_Sejour2.T_room_i,Sejour)
                                    annotation (Line(
      points={{-95.7118,-12.2231},{-95.7118,-2},{-160.856,-2},{-160.856,164},{
          178,164}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(R_Cuisine.T_room_i,Cuisine)      annotation (Line(
      points={{-81.7118,79.7769},{-81.7118,116},{178,116}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(R_C1.T_room_i,C1)            annotation (Line(
      points={{-15.7118,79.7769},{-15.7118,108},{164,108},{164,66},{178,66}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(R_C2.T_room_i,C2)            annotation (Line(
      points={{46.2882,79.7769},{46.2882,94},{158,94},{158,16},{178,16}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(R_C3.T_room_i,C3)            annotation (Line(
      points={{110.288,79.7769},{150,79.7769},{150,-34},{178,-34}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(R_Entree.T_room_i,Entree)        annotation (Line(
      points={{7.71176,-14.2231},{7.71176,-4},{-24,-4},{-24,-134},{178,-134}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(R_SDB.T_room_i,SDB)  annotation (Line(
      points={{73.7118,-14.2231},{73.7118,-6},{144,-6},{144,-84},{178,-84}},
      color={191,0,0},
      smooth=Smooth.None));
  connect(R_Sejour1.HOT_OUT,R_Sejour2. HOT_IN) annotation (Line(
      points={{-152.512,-33.6692},{-145.73,-33.6692},{-145.73,-33.6692},{
          -135.488,-33.6692}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_Sejour1.COLD_IN,R_Sejour2. COLD_OUT) annotation (Line(
      points={{-153.594,-40.2077},{-145.135,-40.2077},{-145.135,-40.2077},{
          -135.488,-40.2077}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_Sejour2.COLD_IN,R_Cuisine. COLD_OUT) annotation (Line(
      points={{-87.5941,-40.2077},{-74,-40.2077},{-74,30},{-128,30},{-128,
          51.7923},{-121.488,51.7923}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_Sejour2.HOT_OUT,R_Cuisine. HOT_IN) annotation (Line(
      points={{-86.5118,-33.6692},{-82,-33.6692},{-82,24},{-132,24},{-132,
          58.3308},{-121.488,58.3308}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_Cuisine.HOT_OUT,R_C1. HOT_IN) annotation (Line(
      points={{-72.5118,58.3308},{-64.7294,58.3308},{-64.7294,58.3308},{
          -55.4882,58.3308}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_Cuisine.COLD_IN,R_C1. COLD_OUT) annotation (Line(
      points={{-73.5941,51.7923},{-64.1353,51.7923},{-64.1353,51.7923},{
          -55.4882,51.7923}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_C1.HOT_OUT,R_C2. HOT_IN) annotation (Line(
      points={{-6.51176,58.3308},{0.2706,58.3308},{0.2706,58.3308},{6.51176,
          58.3308}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_C1.COLD_IN,R_C2. COLD_OUT) annotation (Line(
      points={{-7.59412,51.7923},{-1.1353,51.7923},{-1.1353,51.7923},{6.51176,
          51.7923}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_C2.HOT_OUT,R_C3. HOT_IN) annotation (Line(
      points={{55.4882,58.3308},{62.2706,58.3308},{62.2706,58.3308},{70.5118,
          58.3308}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_C3.COLD_OUT,R_C2. COLD_IN) annotation (Line(
      points={{70.5118,51.7923},{61.7824,51.7923},{61.7824,51.7923},{54.4059,
          51.7923}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_SDB.HOT_IN,R_C3. HOT_OUT) annotation (Line(
      points={{113.488,-35.6692},{138,-35.6692},{138,58.3308},{119.488,58.3308}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_C3.COLD_IN,R_SDB. COLD_OUT) annotation (Line(
      points={{118.406,51.7923},{130,51.7923},{130,-42.2077},{113.488,-42.2077}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_Entree.HOT_IN,R_SDB. HOT_OUT) annotation (Line(
      points={{47.4882,-35.6692},{58.15,-35.6692},{58.15,-35.6692},{64.5118,
          -35.6692}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_Entree.COLD_OUT,R_SDB. COLD_IN) annotation (Line(
      points={{47.4882,-42.2077},{58.2176,-42.2077},{58.2176,-42.2077},{65.5941,
          -42.2077}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(R_Entree.COLD_IN,R_Entree. HOT_OUT) annotation (Line(
      points={{-0.405882,-42.2077},{-8,-42.2077},{-8,-35.6692},{-1.48824,
          -35.6692}},
      color={0,0,127},
      smooth=Smooth.None));
  connect(water_inlet, R_Sejour1.HOT_IN) annotation (Line(points={{-345,33},{
          -264,33},{-264,-33.6692},{-201.488,-33.6692}},
                                            color={0,0,127}));
  connect(R_Sejour1.COLD_OUT, water_outlet) annotation (Line(points={{-201.488,
          -40.2077},{-264.217,-40.2077},{-264.217,-63},{-346,-63}},
                                                          color={0,0,127}));
  connect(Max_MFR[1], R_Sejour1.D_max_rad);
  connect(Max_MFR[2], R_Sejour2.D_max_rad);
  connect(R_Cuisine.D_max_rad,Max_MFR [3]);
  connect(Max_MFR[4], R_C1.D_max_rad);
  connect(R_C2.D_max_rad,Max_MFR [5]);
  connect(R_C3.D_max_rad,Max_MFR [6]);
  connect(R_Entree.D_max_rad,Max_MFR [8]);
  connect(R_SDB.D_max_rad,Max_MFR [7]);
  annotation (Diagram(coordinateSystem(extent={{-400,-180},{320,260}},
          preserveAspectRatio=false)), Icon(coordinateSystem(extent={{-400,
            -180},{320,260}},
                        preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-132,200},{-24,140}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{-118,196},{-122,190},{-122,152},{-118,146},{-114,152},{-114,190},
              {-118,196}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-102,196},{-106,190},{-106,152},{-102,146},{-98,152},{-98,190},
              {-102,196}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-86,196},{-90,190},{-90,152},{-86,146},{-82,152},{-82,190},{-86,
              196}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-70,196},{-74,190},{-74,152},{-70,146},{-66,152},{-66,190},{-70,
              196}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-54,196},{-58,190},{-58,152},{-54,146},{-50,152},{-50,190},{-54,
              196}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-40,196},{-44,190},{-44,152},{-40,146},{-36,152},{-36,190},{-40,
              196}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-142,196},{-132,190}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-24,150},{-12,144}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{6,156},{6,140},{-6,146},{-6,150},{6,156}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-18,156},{-18,140},{-6,146},{-6,150},{-18,156}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-138,202},{-138,186},{-150,192},{-150,196},{-138,202}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-162,202},{-162,186},{-150,192},{-150,196},{-162,202}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-172,-68},{-164,194}},
          lineColor={255,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{8,150},{16,-146}},
          lineColor={128,0,255},
          fillColor={128,0,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-132,112},{-24,52}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{-118,108},{-122,102},{-122,64},{-118,58},{-114,64},{-114,102},
              {-118,108}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-102,108},{-106,102},{-106,64},{-102,58},{-98,64},{-98,102},{
              -102,108}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-86,108},{-90,102},{-90,64},{-86,58},{-82,64},{-82,102},{-86,
              108}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-70,108},{-74,102},{-74,64},{-70,58},{-66,64},{-66,102},{-70,
              108}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-54,108},{-58,102},{-58,64},{-54,58},{-50,64},{-50,102},{-54,
              108}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-40,108},{-44,102},{-44,64},{-40,58},{-36,64},{-36,102},{-40,
              108}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-142,108},{-132,102}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-24,62},{-12,56}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{6,68},{6,52},{-6,58},{-6,62},{6,68}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-18,68},{-18,52},{-6,58},{-6,62},{-18,68}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-138,114},{-138,98},{-150,104},{-150,108},{-138,114}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-162,114},{-162,98},{-150,104},{-150,108},{-162,114}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-132,24},{-24,-36}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{-118,20},{-122,14},{-122,-24},{-118,-30},{-114,-24},{-114,14},
              {-118,20}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-102,20},{-106,14},{-106,-24},{-102,-30},{-98,-24},{-98,14},{
              -102,20}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-86,20},{-90,14},{-90,-24},{-86,-30},{-82,-24},{-82,14},{-86,
              20}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-70,20},{-74,14},{-74,-24},{-70,-30},{-66,-24},{-66,14},{-70,
              20}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-54,20},{-58,14},{-58,-24},{-54,-30},{-50,-24},{-50,14},{-54,
              20}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-40,20},{-44,14},{-44,-24},{-40,-30},{-36,-24},{-36,14},{-40,
              20}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-142,20},{-132,14}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-24,-26},{-12,-32}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{6,-20},{6,-36},{-6,-30},{-6,-26},{6,-20}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-18,-20},{-18,-36},{-6,-30},{-6,-26},{-18,-20}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-138,26},{-138,10},{-150,16},{-150,20},{-138,26}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-162,26},{-162,10},{-150,16},{-150,20},{-162,26}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-132,-58},{-24,-118}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{-118,-62},{-122,-68},{-122,-106},{-118,-112},{-114,-106},{
              -114,-68},{-118,-62}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-102,-62},{-106,-68},{-106,-106},{-102,-112},{-98,-106},{-98,
              -68},{-102,-62}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-86,-62},{-90,-68},{-90,-106},{-86,-112},{-82,-106},{-82,-68},
              {-86,-62}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-70,-62},{-74,-68},{-74,-106},{-70,-112},{-66,-106},{-66,-68},
              {-70,-62}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-54,-62},{-58,-68},{-58,-106},{-54,-112},{-50,-106},{-50,-68},
              {-54,-62}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Polygon(
          points={{-40,-62},{-44,-68},{-44,-106},{-40,-112},{-36,-106},{-36,-68},
              {-40,-62}},
          pattern=LinePattern.None,
          smooth=Smooth.None,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-142,-62},{-132,-68}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Rectangle(
          extent={{-24,-108},{-12,-114}},
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Polygon(
          points={{6,-102},{6,-118},{-6,-112},{-6,-108},{6,-102}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-18,-102},{-18,-118},{-6,-112},{-6,-108},{-18,-102}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-138,-56},{-138,-72},{-150,-66},{-150,-62},{-138,-56}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-162,-56},{-162,-72},{-150,-66},{-150,-62},{-162,-56}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-310,30},{-166,38}},
          lineColor={255,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-222,-146},{14,-138}},
          lineColor={128,0,255},
          fillColor={128,0,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-230,-64},{-222,-146}},
          lineColor={128,0,255},
          fillColor={128,0,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-316,-66},{-222,-58}},
          lineColor={128,0,255},
          fillColor={128,0,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-270,0},{-262,30}},
          lineColor={255,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-270,-23},{-262,-65}},
          lineColor={128,0,255},
          fillColor={128,0,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{6,8},{6,-8},{-6,-2},{-6,2},{6,8}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          origin={-266,-6},
          rotation=90),
        Polygon(
          points={{-6,8},{-6,-8},{6,-2},{6,2},{-6,8}},
          lineColor={0,0,0},
          smooth=Smooth.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          origin={-266,-18},
          rotation=90),
        Rectangle(
          extent={{-294,214},{176,-166}},
          lineColor={0,0,0},
          lineThickness=0.5),
        Text(
          extent={{48,116},{132,94}},
          lineColor={0,0,0},
          textString="Kitchen"),
        Text(
          extent={{48,68},{132,46}},
          lineColor={0,0,0},
          textString="Bedroom 1"),
        Text(
          extent={{48,14},{132,-8}},
          lineColor={0,0,0},
          textString="Bedroom 2"),
        Text(
          extent={{48,-34},{132,-56}},
          lineColor={0,0,0},
          textString="Bedroom 3"),
        Text(
          extent={{48,-88},{132,-110}},
          lineColor={0,0,0},
          textString="Bathroom"),
        Text(
          extent={{48,-136},{132,-158}},
          lineColor={0,0,0},
          textString="Entrance"),
        Text(
          extent={{48,164},{132,142}},
          lineColor={0,0,0},
          textString="LivingRoom")}),
    Documentation(info="<html>
<p>Hot water radiators network for Mozart</p>
<p><u><b>Hypothesis and equations</b></u></p>
<p>Ready-to-use assembly of the hot water heating network of a Mozart multizone building model.</p>
<p><u><b>Bibliography</b></u></p>
<p>None</p>
<p><u><b>Instructions for use</b></u></p>
<p>Connect :
<ul>
<li>each radiator to the thermal port of the room</li>
<li>water inlet/outlet to an hydraulic heating system</li>
<li>vector of rooms setpoint temperatures</li>
<li>vector of radiators max water mass flow rate</li>
</ul>
</p>
<p>Model characteristics :</p>
<ul>
<li><b>P1 to P8 </b>: nominal heating power of each radiator</li>
<li><b>nNom :</b> radiator emission slope</li>
</ul>
<p><u><b>Known limits / Use precautions</b></u></p>
<p>None</p>
<p><u><b>Validations</b></u></p>
<p>Validated model - Alberto Tejeda 12/2015</p>
<p><b>--------------------------------------------------------------<br>
Copyright &copy; EDF 2009 - 2026<br>
BuildSysPro version 4.0.0<br>
Author : Alberto TEJEDA, EDF (2015)<br>
--------------------------------------------------------------</b></p>
</html>"));
end RadiatorsMozartMultizone;
