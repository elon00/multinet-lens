import LeanVerify.Transitions
namespace LeanVerify
def multinet_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multinet_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
