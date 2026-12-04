import LeanVerify.Correctness
namespace LeanVerify
def ampxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ampxMint ampxInit 2 (2 * ampxUnitCostWei)).isSome = true := by decide
example : ampxMint { ampxInit with locked := 2 } 1 ampxUnitCostWei = none := by decide
example : ampxAcceptOwner ampxInit 0 = none := by decide
end LeanVerify
