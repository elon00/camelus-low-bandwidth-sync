import LeanVerify.State
namespace LeanVerify
def camelus_low_bandwidth_syncMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * camelus_low_bandwidth_syncUnitCostWei then none
  else if st.totalSupply + amount > camelus_low_bandwidth_syncMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def camelus_low_bandwidth_syncAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
