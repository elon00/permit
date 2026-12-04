import LeanVerify.Transitions
namespace LeanVerify
def permitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= permitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
