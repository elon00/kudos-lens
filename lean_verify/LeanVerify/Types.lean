-- Grounded in kudos-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kudos_lensUnitCostWei : Nat := 100000
def kudos_lensMaxCap : Nat := 10000
def kudos_lensDecimals : Nat := 18
inductive KudosLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
