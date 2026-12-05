import LeanVerify.Correctness
namespace LeanVerify
def kudos_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kudos_lensMint kudos_lensInit 2 (2 * kudos_lensUnitCostWei)).isSome = true := by decide
example : kudos_lensMint { kudos_lensInit with locked := 2 } 1 kudos_lensUnitCostWei = none := by decide
example : kudos_lensAcceptOwner kudos_lensInit 0 = none := by decide
end LeanVerify
