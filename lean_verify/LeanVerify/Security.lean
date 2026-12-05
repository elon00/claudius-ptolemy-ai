import LeanVerify.Invariants
namespace LeanVerify
theorem claudius_ptolemy_ai_curve_price_nonzero (supply : Nat) :
    claudius_ptolemy_aiCurvePrice supply > 0 := by
  unfold claudius_ptolemy_aiCurvePrice claudius_ptolemy_aiInitialPrice
  omega

theorem claudius_ptolemy_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : claudius_ptolemy_aiDisburse st caller amt = none := by
  simp [claudius_ptolemy_aiDisburse, hAuth]

theorem claudius_ptolemy_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : claudius_ptolemy_aiDisburse st caller amt = none := by
  unfold claudius_ptolemy_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
