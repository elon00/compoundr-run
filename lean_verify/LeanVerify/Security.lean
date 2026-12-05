import LeanVerify.Invariants
namespace LeanVerify
theorem compoundr_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compoundr_runMint st amt val = none := by
  simp [compoundr_runMint, hLock]

theorem compoundr_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compoundr_runUnitCostWei) : compoundr_runMint st amt val = none := by
  unfold compoundr_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem compoundr_run_zero_owner_rejected (st : ContractState) :
    compoundr_runAcceptOwner st 0 = none := by
  simp [compoundr_runAcceptOwner]
end LeanVerify
