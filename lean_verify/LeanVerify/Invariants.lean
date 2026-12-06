import LeanVerify.Transitions
namespace LeanVerify
def socgate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= socgate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
