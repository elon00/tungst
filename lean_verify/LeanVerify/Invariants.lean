import LeanVerify.Transitions
namespace LeanVerify
def tungstSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tungstMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
