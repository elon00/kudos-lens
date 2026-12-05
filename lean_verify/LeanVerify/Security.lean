import LeanVerify.Invariants
namespace LeanVerify
theorem kudos_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kudos_lensMint st amt val = none := by
  simp [kudos_lensMint, hLock]

theorem kudos_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kudos_lensUnitCostWei) : kudos_lensMint st amt val = none := by
  unfold kudos_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem kudos_lens_zero_owner_rejected (st : ContractState) :
    kudos_lensAcceptOwner st 0 = none := by
  simp [kudos_lensAcceptOwner]
end LeanVerify
