-- Grounded in driftx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def driftxUnitCostWei : Nat := 1
def driftxMaxCap : Nat := 10000
def driftxDecimals : Nat := 9
inductive DriftxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
