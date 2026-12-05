import LeanVerify.Invariants
namespace LeanVerify
theorem idgate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : idgate_runMint st amt val = none := by
  simp [idgate_runMint, hLock]

theorem idgate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * idgate_runUnitCostWei) : idgate_runMint st amt val = none := by
  unfold idgate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem idgate_run_zero_owner_rejected (st : ContractState) :
    idgate_runAcceptOwner st 0 = none := by
  simp [idgate_runAcceptOwner]
end LeanVerify
