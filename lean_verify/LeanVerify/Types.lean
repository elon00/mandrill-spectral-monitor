-- Grounded in mandrill-spectral-monitor (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mandrill_spectral_monitorUnitCostWei : Nat := 100000
def mandrill_spectral_monitorMaxCap : Nat := 10000
def mandrill_spectral_monitorDecimals : Nat := 18
inductive MandrillSpectralMonitorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
