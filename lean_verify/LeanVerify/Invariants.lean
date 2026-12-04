import LeanVerify.Transitions
namespace LeanVerify
def ampxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ampxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
