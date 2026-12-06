import LeanVerify.Security
namespace LeanVerify
theorem camelus_low_bandwidth_sync_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : camelus_low_bandwidth_syncMint st amt val = some st') :
    st'.totalSupply <= camelus_low_bandwidth_syncMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold camelus_low_bandwidth_syncMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem camelus_low_bandwidth_sync_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : camelus_low_bandwidth_syncMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold camelus_low_bandwidth_syncMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
