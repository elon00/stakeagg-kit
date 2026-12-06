import LeanVerify.Correctness
namespace LeanVerify
def stakeagg_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stakeagg_kitMint stakeagg_kitInit 2 (2 * stakeagg_kitUnitCostWei)).isSome = true := by decide
example : stakeagg_kitMint { stakeagg_kitInit with locked := 2 } 1 stakeagg_kitUnitCostWei = none := by decide
example : stakeagg_kitAcceptOwner stakeagg_kitInit 0 = none := by decide
end LeanVerify
