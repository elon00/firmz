import LeanVerify.Transitions
namespace LeanVerify
def firmzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= firmzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
