import LeanVerify.Correctness
namespace LeanVerify
def augurx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (augurx_kitMint augurx_kitInit 2 (2 * augurx_kitUnitCostWei)).isSome = true := by decide
example : augurx_kitMint { augurx_kitInit with locked := 2 } 1 augurx_kitUnitCostWei = none := by decide
example : augurx_kitAcceptOwner augurx_kitInit 0 = none := by decide
end LeanVerify
