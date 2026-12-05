import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_ssv_validator_automationSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_ssv_validator_automationMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
