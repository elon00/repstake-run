import LeanVerify.Correctness
namespace LeanVerify
def repstake_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (repstake_runMint repstake_runInit 2 (2 * repstake_runUnitCostWei)).isSome = true := by decide
example : repstake_runMint { repstake_runInit with locked := 2 } 1 repstake_runUnitCostWei = none := by decide
example : repstake_runAcceptOwner repstake_runInit 0 = none := by decide
end LeanVerify
