import LeanVerify.Correctness
namespace LeanVerify
def synckit_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synckit_gateMint synckit_gateInit 2 (2 * synckit_gateUnitCostWei)).isSome = true := by decide
example : synckit_gateMint { synckit_gateInit with locked := 2 } 1 synckit_gateUnitCostWei = none := by decide
example : synckit_gateAcceptOwner synckit_gateInit 0 = none := by decide
end LeanVerify
