-- Grounded in genpack (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def genpackUnitCostWei : Nat := 100000
def genpackMaxCap : Nat := 10000
def genpackDecimals : Nat := 18
inductive GenpackErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
