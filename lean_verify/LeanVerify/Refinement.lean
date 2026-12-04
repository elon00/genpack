import LeanVerify.Correctness
namespace LeanVerify
def genpackInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (genpackMint genpackInit 2 (2 * genpackUnitCostWei)).isSome = true := by decide
example : genpackMint { genpackInit with locked := 2 } 1 genpackUnitCostWei = none := by decide
example : genpackAcceptOwner genpackInit 0 = none := by decide
end LeanVerify
