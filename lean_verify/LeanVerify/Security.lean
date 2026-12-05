import LeanVerify.Invariants
namespace LeanVerify
theorem gerard_t_hooft_ai_curve_price_nonzero (supply : Nat) :
    gerard_t_hooft_aiCurvePrice supply > 0 := by
  unfold gerard_t_hooft_aiCurvePrice gerard_t_hooft_aiInitialPrice
  omega

theorem gerard_t_hooft_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : gerard_t_hooft_aiDisburse st caller amt = none := by
  simp [gerard_t_hooft_aiDisburse, hAuth]

theorem gerard_t_hooft_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : gerard_t_hooft_aiDisburse st caller amt = none := by
  unfold gerard_t_hooft_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
