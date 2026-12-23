within BuildSysPro.BaseClasses.Media.Functions;
function f_Tsat_from_h "Solve h(T)=0 for T with given h"
    extends Modelica.Math.Nonlinear.Interfaces.partialScalarFunction;
    input Real h "SpecificEnthalpy";
protected
    constant Real Patm=101325;
    //Real xws = Modelica.Media.Air.ReferenceMoistAir.Utilities.xws_pT(Patm, u);
    Real xws = Modelica.Media.Air.MoistAir.xsaturation_pT(Patm, u);
algorithm
    y := Modelica.Media.Air.ReferenceMoistAir.Utilities.h_pTX(Patm, u, {xws, 1-xws}) - h; //(h+0*285085);

end f_Tsat_from_h;
