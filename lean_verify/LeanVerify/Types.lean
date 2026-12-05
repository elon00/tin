-- Grounded in tin (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tinUnitCostWei : Nat := 1
def tinMaxCap : Nat := 10000
def tinDecimals : Nat := 9
inductive TinErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
