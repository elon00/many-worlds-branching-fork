import LeanVerify.Transitions
namespace LeanVerify
def many_worlds_branching_forkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= many_worlds_branching_forkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
