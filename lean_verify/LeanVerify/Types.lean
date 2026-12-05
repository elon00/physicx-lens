-- Grounded in physicx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def physicx_lensUnitCostWei : Nat := 100000
def physicx_lensMaxCap : Nat := 10000
def physicx_lensDecimals : Nat := 18
inductive PhysicxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
