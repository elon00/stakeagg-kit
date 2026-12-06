import LeanVerify.Transitions
namespace LeanVerify
def stakeagg_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stakeagg_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
