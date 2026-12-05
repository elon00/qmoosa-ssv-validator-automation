import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_ssv_validator_automationInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_ssv_validator_automationMint qmoosa_ssv_validator_automationInit 2 (2 * qmoosa_ssv_validator_automationUnitCostWei)).isSome = true := by decide
example : qmoosa_ssv_validator_automationMint { qmoosa_ssv_validator_automationInit with locked := 2 } 1 qmoosa_ssv_validator_automationUnitCostWei = none := by decide
example : qmoosa_ssv_validator_automationAcceptOwner qmoosa_ssv_validator_automationInit 0 = none := by decide
end LeanVerify
