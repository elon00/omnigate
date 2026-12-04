-- Grounded in omnigate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def omnigateUnitCostWei : Nat := 100000
def omnigateMaxCap : Nat := 10000
def omnigateDecimals : Nat := 18
inductive OmnigateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
