import LeanVerify.Correctness
namespace LeanVerify
def escrowx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (escrowx_lensMint escrowx_lensInit 2 (2 * escrowx_lensUnitCostWei)).isSome = true := by decide
example : escrowx_lensMint { escrowx_lensInit with locked := 2 } 1 escrowx_lensUnitCostWei = none := by decide
example : escrowx_lensAcceptOwner escrowx_lensInit 0 = none := by decide
end LeanVerify
