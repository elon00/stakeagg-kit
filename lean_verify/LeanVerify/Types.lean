-- Grounded in stakeagg-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stakeagg_kitUnitCostWei : Nat := 100000
def stakeagg_kitMaxCap : Nat := 10000
def stakeagg_kitDecimals : Nat := 18
inductive StakeaggKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
