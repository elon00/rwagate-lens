-- Grounded in rwagate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rwagate_lensUnitCostWei : Nat := 100000
def rwagate_lensMaxCap : Nat := 10000
def rwagate_lensDecimals : Nat := 18
inductive RwagateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
