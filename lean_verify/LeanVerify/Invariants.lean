import LeanVerify.Transitions
namespace LeanVerify
def blobstorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blobstorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
