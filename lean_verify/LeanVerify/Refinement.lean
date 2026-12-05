import LeanVerify.Correctness
namespace LeanVerify
def gerard_t_hooft_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (gerard_t_hooft_aiDisburse gerard_t_hooft_aiInitReserve 7 200).isSome = true := by decide
example : gerard_t_hooft_aiDisburse gerard_t_hooft_aiInitReserve 9 200 = none := by decide
example : gerard_t_hooft_aiDisburse gerard_t_hooft_aiInitReserve 7 600 = none := by decide
end LeanVerify
