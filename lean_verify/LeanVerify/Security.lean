import LeanVerify.Invariants
namespace LeanVerify
theorem mandrill_spectral_monitor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mandrill_spectral_monitorMint st amt val = none := by
  simp [mandrill_spectral_monitorMint, hLock]

theorem mandrill_spectral_monitor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mandrill_spectral_monitorUnitCostWei) : mandrill_spectral_monitorMint st amt val = none := by
  unfold mandrill_spectral_monitorMint
  simp [Nat.not_le_of_lt hUnder]

theorem mandrill_spectral_monitor_zero_owner_rejected (st : ContractState) :
    mandrill_spectral_monitorAcceptOwner st 0 = none := by
  simp [mandrill_spectral_monitorAcceptOwner]
end LeanVerify
