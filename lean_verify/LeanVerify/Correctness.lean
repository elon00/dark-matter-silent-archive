import LeanVerify.Security
namespace LeanVerify
theorem dark_matter_silent_archive_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : dark_matter_silent_archiveMint st amt val = some st') :
    st'.totalSupply <= dark_matter_silent_archiveMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold dark_matter_silent_archiveMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem dark_matter_silent_archive_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : dark_matter_silent_archiveMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold dark_matter_silent_archiveMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
