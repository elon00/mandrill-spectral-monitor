import LeanVerify.Transitions
namespace LeanVerify
def mandrill_spectral_monitorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mandrill_spectral_monitorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
