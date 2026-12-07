import LeanVerify.Security
namespace LeanVerify
theorem many_worlds_branching_fork_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : many_worlds_branching_forkMint st amt val = some st') :
    st'.totalSupply <= many_worlds_branching_forkMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold many_worlds_branching_forkMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem many_worlds_branching_fork_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : many_worlds_branching_forkMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold many_worlds_branching_forkMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
