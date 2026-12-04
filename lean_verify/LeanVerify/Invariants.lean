import LeanVerify.Transitions
namespace LeanVerify
def genpackSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= genpackMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
