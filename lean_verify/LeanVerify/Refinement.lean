import LeanVerify.Correctness
namespace LeanVerify
def asura_multi_arm_executorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (asura_multi_arm_executorMint asura_multi_arm_executorInit 2 (2 * asura_multi_arm_executorUnitCostWei)).isSome = true := by decide
example : asura_multi_arm_executorMint { asura_multi_arm_executorInit with locked := 2 } 1 asura_multi_arm_executorUnitCostWei = none := by decide
example : asura_multi_arm_executorAcceptOwner asura_multi_arm_executorInit 0 = none := by decide
end LeanVerify
