import LeanVerify.Invariants
namespace LeanVerify
theorem dark_matter_silent_archive_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dark_matter_silent_archiveMint st amt val = none := by
  simp [dark_matter_silent_archiveMint, hLock]

theorem dark_matter_silent_archive_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dark_matter_silent_archiveUnitCostWei) : dark_matter_silent_archiveMint st amt val = none := by
  unfold dark_matter_silent_archiveMint
  simp [Nat.not_le_of_lt hUnder]

theorem dark_matter_silent_archive_zero_owner_rejected (st : ContractState) :
    dark_matter_silent_archiveAcceptOwner st 0 = none := by
  simp [dark_matter_silent_archiveAcceptOwner]
end LeanVerify
