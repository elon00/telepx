-- Grounded in telepx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def telepxUnitCostWei : Nat := 1
def telepxMaxCap : Nat := 10000
def telepxDecimals : Nat := 9
inductive TelepxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
