import LeanVerify.Transitions
namespace LeanVerify
def puncherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= puncherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
