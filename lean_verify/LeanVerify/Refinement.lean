import LeanVerify.Correctness
namespace LeanVerify
def tungstInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tungstMint tungstInit 2 (2 * tungstUnitCostWei)).isSome = true := by decide
example : tungstMint { tungstInit with locked := 2 } 1 tungstUnitCostWei = none := by decide
example : tungstAcceptOwner tungstInit 0 = none := by decide
end LeanVerify
