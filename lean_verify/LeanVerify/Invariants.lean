import LeanVerify.Transitions
namespace LeanVerify
def sibylxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sibylxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
