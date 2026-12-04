-- Grounded in qmoosa-ssv-validator-automation (contracts/SSVClusterManager.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_ssv_validator_automationUnitCostWei : Nat := 100000
def qmoosa_ssv_validator_automationMaxCap : Nat := 10000
def qmoosa_ssv_validator_automationDecimals : Nat := 18
inductive QmoosaSsvValidatorAutomationErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
