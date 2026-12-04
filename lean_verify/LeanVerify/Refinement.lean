import LeanVerify.Correctness
namespace LeanVerify
def omnigateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omnigateMint omnigateInit 2 (2 * omnigateUnitCostWei)).isSome = true := by decide
example : omnigateMint { omnigateInit with locked := 2 } 1 omnigateUnitCostWei = none := by decide
example : omnigateAcceptOwner omnigateInit 0 = none := by decide
end LeanVerify
