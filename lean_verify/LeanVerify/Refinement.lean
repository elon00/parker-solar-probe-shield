import LeanVerify.Correctness
namespace LeanVerify
def parker_solar_probe_shieldInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (parker_solar_probe_shieldMint parker_solar_probe_shieldInit 2 (2 * parker_solar_probe_shieldUnitCostWei)).isSome = true := by decide
example : parker_solar_probe_shieldMint { parker_solar_probe_shieldInit with locked := 2 } 1 parker_solar_probe_shieldUnitCostWei = none := by decide
example : parker_solar_probe_shieldAcceptOwner parker_solar_probe_shieldInit 0 = none := by decide
end LeanVerify
