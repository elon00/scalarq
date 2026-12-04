-- Grounded in scalarq (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def scalarqUnitCostWei : Nat := 1
def scalarqMaxCap : Nat := 10000
def scalarqDecimals : Nat := 9
inductive ScalarqErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
