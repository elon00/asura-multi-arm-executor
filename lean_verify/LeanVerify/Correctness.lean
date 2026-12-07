import LeanVerify.Security
namespace LeanVerify
theorem asura_multi_arm_executor_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : asura_multi_arm_executorMint st amt val = some st') :
    st'.totalSupply <= asura_multi_arm_executorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold asura_multi_arm_executorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem asura_multi_arm_executor_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : asura_multi_arm_executorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold asura_multi_arm_executorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
