import LeanVerify.Transitions
namespace LeanVerify
def dark_matter_silent_archiveSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dark_matter_silent_archiveMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
