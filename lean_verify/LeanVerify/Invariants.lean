import LeanVerify.Transitions
namespace LeanVerify
def synckit_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synckit_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
