import LeanVerify.Transitions
namespace LeanVerify
def layxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= layxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
