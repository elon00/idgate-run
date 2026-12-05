import LeanVerify.Transitions
namespace LeanVerify
def idgate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= idgate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
