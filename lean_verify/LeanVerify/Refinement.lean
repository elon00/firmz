import LeanVerify.Correctness
namespace LeanVerify
def firmzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (firmzMint firmzInit 2 (2 * firmzUnitCostWei)).isSome = true := by decide
example : firmzMint { firmzInit with locked := 2 } 1 firmzUnitCostWei = none := by decide
example : firmzAcceptOwner firmzInit 0 = none := by decide
end LeanVerify
