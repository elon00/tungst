-- Grounded in tungst (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tungstUnitCostWei : Nat := 1
def tungstMaxCap : Nat := 10000
def tungstDecimals : Nat := 9
inductive TungstErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
