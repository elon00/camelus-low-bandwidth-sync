import LeanVerify.Invariants
namespace LeanVerify
theorem camelus_low_bandwidth_sync_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : camelus_low_bandwidth_syncMint st amt val = none := by
  simp [camelus_low_bandwidth_syncMint, hLock]

theorem camelus_low_bandwidth_sync_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * camelus_low_bandwidth_syncUnitCostWei) : camelus_low_bandwidth_syncMint st amt val = none := by
  unfold camelus_low_bandwidth_syncMint
  simp [Nat.not_le_of_lt hUnder]

theorem camelus_low_bandwidth_sync_zero_owner_rejected (st : ContractState) :
    camelus_low_bandwidth_syncAcceptOwner st 0 = none := by
  simp [camelus_low_bandwidth_syncAcceptOwner]
end LeanVerify
