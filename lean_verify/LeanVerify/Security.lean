import LeanVerify.Invariants
namespace LeanVerify
theorem asura_multi_arm_executor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : asura_multi_arm_executorMint st amt val = none := by
  simp [asura_multi_arm_executorMint, hLock]

theorem asura_multi_arm_executor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * asura_multi_arm_executorUnitCostWei) : asura_multi_arm_executorMint st amt val = none := by
  unfold asura_multi_arm_executorMint
  simp [Nat.not_le_of_lt hUnder]

theorem asura_multi_arm_executor_zero_owner_rejected (st : ContractState) :
    asura_multi_arm_executorAcceptOwner st 0 = none := by
  simp [asura_multi_arm_executorAcceptOwner]
end LeanVerify
