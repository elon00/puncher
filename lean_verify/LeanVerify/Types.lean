-- Grounded in puncher (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def puncherUnitCostWei : Nat := 100000
def puncherMaxCap : Nat := 10000
def puncherDecimals : Nat := 18
inductive PuncherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
