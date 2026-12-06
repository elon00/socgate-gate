import LeanVerify.Correctness
namespace LeanVerify
def socgate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (socgate_gateMint socgate_gateInit 2 (2 * socgate_gateUnitCostWei)).isSome = true := by decide
example : socgate_gateMint { socgate_gateInit with locked := 2 } 1 socgate_gateUnitCostWei = none := by decide
example : socgate_gateAcceptOwner socgate_gateInit 0 = none := by decide
end LeanVerify
