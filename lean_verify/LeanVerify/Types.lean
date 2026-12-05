-- Grounded in idgate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def idgate_runUnitCostWei : Nat := 100000
def idgate_runMaxCap : Nat := 10000
def idgate_runDecimals : Nat := 18
inductive IdgateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
