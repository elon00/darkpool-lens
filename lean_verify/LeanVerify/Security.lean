import LeanVerify.Invariants
namespace LeanVerify
theorem darkpool_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : darkpool_lensMint st amt val = none := by
  simp [darkpool_lensMint, hLock]

theorem darkpool_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * darkpool_lensUnitCostWei) : darkpool_lensMint st amt val = none := by
  unfold darkpool_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem darkpool_lens_zero_owner_rejected (st : ContractState) :
    darkpool_lensAcceptOwner st 0 = none := by
  simp [darkpool_lensAcceptOwner]
end LeanVerify
