import LeanVerify.Correctness
namespace LeanVerify
def tinInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tinMint tinInit 2 (2 * tinUnitCostWei)).isSome = true := by decide
example : tinMint { tinInit with locked := 2 } 1 tinUnitCostWei = none := by decide
example : tinAcceptOwner tinInit 0 = none := by decide
end LeanVerify
