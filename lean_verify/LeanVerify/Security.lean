import LeanVerify.Invariants
namespace LeanVerify
theorem stakeagg_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stakeagg_kitMint st amt val = none := by
  simp [stakeagg_kitMint, hLock]

theorem stakeagg_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stakeagg_kitUnitCostWei) : stakeagg_kitMint st amt val = none := by
  unfold stakeagg_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem stakeagg_kit_zero_owner_rejected (st : ContractState) :
    stakeagg_kitAcceptOwner st 0 = none := by
  simp [stakeagg_kitAcceptOwner]
end LeanVerify
