import LeanVerify.Transitions
namespace LeanVerify
def ocular_cybernetic_hudSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ocular_cybernetic_hudMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
