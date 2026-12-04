import LeanVerify.Correctness
namespace LeanVerify
def cedarInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cedarMint cedarInit 2 (2 * cedarUnitCostWei)).isSome = true := by decide
example : cedarMint { cedarInit with locked := 2 } 1 cedarUnitCostWei = none := by decide
example : cedarAcceptOwner cedarInit 0 = none := by decide
end LeanVerify
