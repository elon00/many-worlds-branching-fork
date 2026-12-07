-- Grounded in many-worlds-branching-fork (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def many_worlds_branching_forkUnitCostWei : Nat := 100000
def many_worlds_branching_forkMaxCap : Nat := 10000
def many_worlds_branching_forkDecimals : Nat := 18
inductive ManyWorldsBranchingForkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
