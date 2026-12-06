import LeanVerify.State
namespace LeanVerify
def ocular_cybernetic_hudMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * ocular_cybernetic_hudUnitCostWei then none
  else if st.totalSupply + amount > ocular_cybernetic_hudMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def ocular_cybernetic_hudAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
