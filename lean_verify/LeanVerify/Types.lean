-- Grounded in multinet-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multinet_lensUnitCostWei : Nat := 100000
def multinet_lensMaxCap : Nat := 10000
def multinet_lensDecimals : Nat := 18
inductive MultinetLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
