import LeanVerify.Invariants
namespace LeanVerify
theorem many_worlds_branching_fork_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : many_worlds_branching_forkMint st amt val = none := by
  simp [many_worlds_branching_forkMint, hLock]

theorem many_worlds_branching_fork_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * many_worlds_branching_forkUnitCostWei) : many_worlds_branching_forkMint st amt val = none := by
  unfold many_worlds_branching_forkMint
  simp [Nat.not_le_of_lt hUnder]

theorem many_worlds_branching_fork_zero_owner_rejected (st : ContractState) :
    many_worlds_branching_forkAcceptOwner st 0 = none := by
  simp [many_worlds_branching_forkAcceptOwner]
end LeanVerify
