import LeanVerify.Transitions
namespace LeanVerify
def kudos_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kudos_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
