import LeanVerify.Correctness
namespace LeanVerify
def aurum_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aurum_gateMint aurum_gateInit 2 (2 * aurum_gateUnitCostWei)).isSome = true := by decide
example : aurum_gateMint { aurum_gateInit with locked := 2 } 1 aurum_gateUnitCostWei = none := by decide
example : aurum_gateAcceptOwner aurum_gateInit 0 = none := by decide
end LeanVerify
