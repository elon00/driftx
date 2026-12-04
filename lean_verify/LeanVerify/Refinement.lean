import LeanVerify.Correctness
namespace LeanVerify
def driftxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (driftxMint driftxInit 2 (2 * driftxUnitCostWei)).isSome = true := by decide
example : driftxMint { driftxInit with locked := 2 } 1 driftxUnitCostWei = none := by decide
example : driftxAcceptOwner driftxInit 0 = none := by decide
end LeanVerify
