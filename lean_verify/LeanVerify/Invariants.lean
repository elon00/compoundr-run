import LeanVerify.Transitions
namespace LeanVerify
def compoundr_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compoundr_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
