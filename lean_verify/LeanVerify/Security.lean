import LeanVerify.Invariants
namespace LeanVerify
theorem repstake_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : repstake_runMint st amt val = none := by
  simp [repstake_runMint, hLock]

theorem repstake_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * repstake_runUnitCostWei) : repstake_runMint st amt val = none := by
  unfold repstake_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem repstake_run_zero_owner_rejected (st : ContractState) :
    repstake_runAcceptOwner st 0 = none := by
  simp [repstake_runAcceptOwner]
end LeanVerify
