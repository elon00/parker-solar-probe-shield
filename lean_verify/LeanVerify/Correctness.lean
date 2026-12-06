import LeanVerify.Security
namespace LeanVerify
theorem parker_solar_probe_shield_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : parker_solar_probe_shieldMint st amt val = some st') :
    st'.totalSupply <= parker_solar_probe_shieldMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold parker_solar_probe_shieldMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem parker_solar_probe_shield_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : parker_solar_probe_shieldMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold parker_solar_probe_shieldMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
