import LeanVerify.Transitions
namespace LeanVerify
def asura_multi_arm_executorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= asura_multi_arm_executorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
