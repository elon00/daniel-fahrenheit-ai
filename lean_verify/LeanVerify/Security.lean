import LeanVerify.Invariants
namespace LeanVerify
theorem daniel_fahrenheit_ai_curve_price_nonzero (supply : Nat) :
    daniel_fahrenheit_aiCurvePrice supply > 0 := by
  unfold daniel_fahrenheit_aiCurvePrice daniel_fahrenheit_aiInitialPrice
  omega

theorem daniel_fahrenheit_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : daniel_fahrenheit_aiDisburse st caller amt = none := by
  simp [daniel_fahrenheit_aiDisburse, hAuth]

theorem daniel_fahrenheit_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : daniel_fahrenheit_aiDisburse st caller amt = none := by
  unfold daniel_fahrenheit_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
