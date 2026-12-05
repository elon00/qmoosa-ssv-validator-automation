import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_ssv_validator_automation_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_ssv_validator_automationMint st amt val = none := by
  simp [qmoosa_ssv_validator_automationMint, hLock]

theorem qmoosa_ssv_validator_automation_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_ssv_validator_automationUnitCostWei) : qmoosa_ssv_validator_automationMint st amt val = none := by
  unfold qmoosa_ssv_validator_automationMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_ssv_validator_automation_zero_owner_rejected (st : ContractState) :
    qmoosa_ssv_validator_automationAcceptOwner st 0 = none := by
  simp [qmoosa_ssv_validator_automationAcceptOwner]
end LeanVerify
