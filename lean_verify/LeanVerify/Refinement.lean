import LeanVerify.Correctness
namespace LeanVerify
def scalarqInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (scalarqMint scalarqInit 2 (2 * scalarqUnitCostWei)).isSome = true := by decide
example : scalarqMint { scalarqInit with locked := 2 } 1 scalarqUnitCostWei = none := by decide
example : scalarqAcceptOwner scalarqInit 0 = none := by decide
end LeanVerify
