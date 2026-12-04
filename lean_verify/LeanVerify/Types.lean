-- Grounded in ampx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ampxUnitCostWei : Nat := 1
def ampxMaxCap : Nat := 10000
def ampxDecimals : Nat := 9
inductive AmpxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
