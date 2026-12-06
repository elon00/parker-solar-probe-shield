-- Grounded in parker-solar-probe-shield (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def parker_solar_probe_shieldUnitCostWei : Nat := 100000
def parker_solar_probe_shieldMaxCap : Nat := 10000
def parker_solar_probe_shieldDecimals : Nat := 18
inductive ParkerSolarProbeShieldErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
