import LeanVerify.Transitions
namespace LeanVerify
def escrowx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= escrowx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
