import LeanVerify.Transitions
namespace LeanVerify
def omnigateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omnigateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
