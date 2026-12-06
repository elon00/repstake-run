import LeanVerify.Transitions
namespace LeanVerify
def repstake_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= repstake_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
