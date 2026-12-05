-- Grounded in compoundr-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compoundr_runUnitCostWei : Nat := 100000
def compoundr_runMaxCap : Nat := 10000
def compoundr_runDecimals : Nat := 18
inductive CompoundrRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
