import LeanVerify.Transitions
namespace LeanVerify
def gerard_t_hooft_aiCurvePrice (supply : Nat) : Nat :=
  gerard_t_hooft_aiInitialPrice + gerard_t_hooft_aiSlope * supply
end LeanVerify
