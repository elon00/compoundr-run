import LeanVerify.Correctness
namespace LeanVerify
def compoundr_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compoundr_runMint compoundr_runInit 2 (2 * compoundr_runUnitCostWei)).isSome = true := by decide
example : compoundr_runMint { compoundr_runInit with locked := 2 } 1 compoundr_runUnitCostWei = none := by decide
example : compoundr_runAcceptOwner compoundr_runInit 0 = none := by decide
end LeanVerify
