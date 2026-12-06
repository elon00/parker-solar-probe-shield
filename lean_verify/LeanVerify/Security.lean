import LeanVerify.Invariants
namespace LeanVerify
theorem parker_solar_probe_shield_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : parker_solar_probe_shieldMint st amt val = none := by
  simp [parker_solar_probe_shieldMint, hLock]

theorem parker_solar_probe_shield_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * parker_solar_probe_shieldUnitCostWei) : parker_solar_probe_shieldMint st amt val = none := by
  unfold parker_solar_probe_shieldMint
  simp [Nat.not_le_of_lt hUnder]

theorem parker_solar_probe_shield_zero_owner_rejected (st : ContractState) :
    parker_solar_probe_shieldAcceptOwner st 0 = none := by
  simp [parker_solar_probe_shieldAcceptOwner]
end LeanVerify
