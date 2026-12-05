import LeanVerify.Invariants
namespace LeanVerify
theorem physicx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : physicx_lensMint st amt val = none := by
  simp [physicx_lensMint, hLock]

theorem physicx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * physicx_lensUnitCostWei) : physicx_lensMint st amt val = none := by
  unfold physicx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem physicx_lens_zero_owner_rejected (st : ContractState) :
    physicx_lensAcceptOwner st 0 = none := by
  simp [physicx_lensAcceptOwner]
end LeanVerify
