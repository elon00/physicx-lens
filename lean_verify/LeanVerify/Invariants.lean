import LeanVerify.Transitions
namespace LeanVerify
def physicx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= physicx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
