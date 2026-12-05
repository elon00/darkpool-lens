import LeanVerify.Correctness
namespace LeanVerify
def darkpool_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (darkpool_lensMint darkpool_lensInit 2 (2 * darkpool_lensUnitCostWei)).isSome = true := by decide
example : darkpool_lensMint { darkpool_lensInit with locked := 2 } 1 darkpool_lensUnitCostWei = none := by decide
example : darkpool_lensAcceptOwner darkpool_lensInit 0 = none := by decide
end LeanVerify
