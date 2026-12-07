import LeanVerify.Correctness
namespace LeanVerify
def mandrill_spectral_monitorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mandrill_spectral_monitorMint mandrill_spectral_monitorInit 2 (2 * mandrill_spectral_monitorUnitCostWei)).isSome = true := by decide
example : mandrill_spectral_monitorMint { mandrill_spectral_monitorInit with locked := 2 } 1 mandrill_spectral_monitorUnitCostWei = none := by decide
example : mandrill_spectral_monitorAcceptOwner mandrill_spectral_monitorInit 0 = none := by decide
end LeanVerify
