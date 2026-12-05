import LeanVerify.Transitions
namespace LeanVerify
def darkpool_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= darkpool_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
