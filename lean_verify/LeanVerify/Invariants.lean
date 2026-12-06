import LeanVerify.Transitions
namespace LeanVerify
def parker_solar_probe_shieldSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= parker_solar_probe_shieldMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
