import LeanVerify.Transitions
namespace LeanVerify
def cedarSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cedarMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
