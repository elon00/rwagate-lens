import LeanVerify.Transitions
namespace LeanVerify
def rwagate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rwagate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
