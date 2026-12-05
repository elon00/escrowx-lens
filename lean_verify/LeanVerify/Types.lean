-- Grounded in escrowx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def escrowx_lensUnitCostWei : Nat := 100000
def escrowx_lensMaxCap : Nat := 10000
def escrowx_lensDecimals : Nat := 18
inductive EscrowxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
