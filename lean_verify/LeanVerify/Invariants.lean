import LeanVerify.Transitions
namespace LeanVerify
def universities_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= universities_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
