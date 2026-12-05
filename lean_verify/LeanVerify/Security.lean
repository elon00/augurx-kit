import LeanVerify.Invariants
namespace LeanVerify
theorem augurx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : augurx_kitMint st amt val = none := by
  simp [augurx_kitMint, hLock]

theorem augurx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * augurx_kitUnitCostWei) : augurx_kitMint st amt val = none := by
  unfold augurx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem augurx_kit_zero_owner_rejected (st : ContractState) :
    augurx_kitAcceptOwner st 0 = none := by
  simp [augurx_kitAcceptOwner]
end LeanVerify
