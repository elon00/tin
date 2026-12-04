import LeanVerify.Transitions
namespace LeanVerify
def tinSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tinMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
