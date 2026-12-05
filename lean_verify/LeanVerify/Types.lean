-- Grounded in darkpool-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def darkpool_lensUnitCostWei : Nat := 100000
def darkpool_lensMaxCap : Nat := 10000
def darkpool_lensDecimals : Nat := 18
inductive DarkpoolLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
