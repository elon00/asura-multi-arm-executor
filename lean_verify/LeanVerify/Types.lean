-- Grounded in asura-multi-arm-executor (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def asura_multi_arm_executorUnitCostWei : Nat := 100000
def asura_multi_arm_executorMaxCap : Nat := 10000
def asura_multi_arm_executorDecimals : Nat := 18
inductive AsuraMultiArmExecutorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
