import LeanVerify.Invariants
namespace LeanVerify
theorem escrowx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : escrowx_lensMint st amt val = none := by
  simp [escrowx_lensMint, hLock]

theorem escrowx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * escrowx_lensUnitCostWei) : escrowx_lensMint st amt val = none := by
  unfold escrowx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem escrowx_lens_zero_owner_rejected (st : ContractState) :
    escrowx_lensAcceptOwner st 0 = none := by
  simp [escrowx_lensAcceptOwner]
end LeanVerify
