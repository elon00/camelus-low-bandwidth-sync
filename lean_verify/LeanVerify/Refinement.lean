import LeanVerify.Correctness
namespace LeanVerify
def camelus_low_bandwidth_syncInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (camelus_low_bandwidth_syncMint camelus_low_bandwidth_syncInit 2 (2 * camelus_low_bandwidth_syncUnitCostWei)).isSome = true := by decide
example : camelus_low_bandwidth_syncMint { camelus_low_bandwidth_syncInit with locked := 2 } 1 camelus_low_bandwidth_syncUnitCostWei = none := by decide
example : camelus_low_bandwidth_syncAcceptOwner camelus_low_bandwidth_syncInit 0 = none := by decide
end LeanVerify
