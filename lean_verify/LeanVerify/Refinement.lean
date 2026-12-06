import LeanVerify.Correctness
namespace LeanVerify
def dark_matter_silent_archiveInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dark_matter_silent_archiveMint dark_matter_silent_archiveInit 2 (2 * dark_matter_silent_archiveUnitCostWei)).isSome = true := by decide
example : dark_matter_silent_archiveMint { dark_matter_silent_archiveInit with locked := 2 } 1 dark_matter_silent_archiveUnitCostWei = none := by decide
example : dark_matter_silent_archiveAcceptOwner dark_matter_silent_archiveInit 0 = none := by decide
end LeanVerify
