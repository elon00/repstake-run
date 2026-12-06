-- Grounded in repstake-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def repstake_runUnitCostWei : Nat := 100000
def repstake_runMaxCap : Nat := 10000
def repstake_runDecimals : Nat := 18
inductive RepstakeRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
