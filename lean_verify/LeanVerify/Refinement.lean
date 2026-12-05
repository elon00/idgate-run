import LeanVerify.Correctness
namespace LeanVerify
def idgate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (idgate_runMint idgate_runInit 2 (2 * idgate_runUnitCostWei)).isSome = true := by decide
example : idgate_runMint { idgate_runInit with locked := 2 } 1 idgate_runUnitCostWei = none := by decide
example : idgate_runAcceptOwner idgate_runInit 0 = none := by decide
end LeanVerify
