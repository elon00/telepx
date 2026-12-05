import LeanVerify.Transitions
namespace LeanVerify
def telepxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= telepxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
