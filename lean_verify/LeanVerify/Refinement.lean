import LeanVerify.Correctness
namespace LeanVerify
def many_worlds_branching_forkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (many_worlds_branching_forkMint many_worlds_branching_forkInit 2 (2 * many_worlds_branching_forkUnitCostWei)).isSome = true := by decide
example : many_worlds_branching_forkMint { many_worlds_branching_forkInit with locked := 2 } 1 many_worlds_branching_forkUnitCostWei = none := by decide
example : many_worlds_branching_forkAcceptOwner many_worlds_branching_forkInit 0 = none := by decide
end LeanVerify
