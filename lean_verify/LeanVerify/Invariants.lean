import LeanVerify.Transitions
namespace LeanVerify
def camelus_low_bandwidth_syncSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= camelus_low_bandwidth_syncMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
