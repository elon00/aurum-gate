import LeanVerify.Transitions
namespace LeanVerify
def aurum_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aurum_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
