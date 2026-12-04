import LeanVerify.Transitions
namespace LeanVerify
def scalarqSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= scalarqMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
