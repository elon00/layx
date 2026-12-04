import LeanVerify.Correctness
namespace LeanVerify
def layxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (layxMint layxInit 2 (2 * layxUnitCostWei)).isSome = true := by decide
example : layxMint { layxInit with locked := 2 } 1 layxUnitCostWei = none := by decide
example : layxAcceptOwner layxInit 0 = none := by decide
end LeanVerify
