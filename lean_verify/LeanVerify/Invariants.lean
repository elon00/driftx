import LeanVerify.Transitions
namespace LeanVerify
def driftxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= driftxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
