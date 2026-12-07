-- Grounded in camelus-low-bandwidth-sync (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def camelus_low_bandwidth_syncUnitCostWei : Nat := 100000
def camelus_low_bandwidth_syncMaxCap : Nat := 10000
def camelus_low_bandwidth_syncDecimals : Nat := 18
inductive CamelusLowBandwidthSyncErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
