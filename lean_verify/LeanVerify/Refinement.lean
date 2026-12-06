import LeanVerify.Correctness
namespace LeanVerify
def ocular_cybernetic_hudInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ocular_cybernetic_hudMint ocular_cybernetic_hudInit 2 (2 * ocular_cybernetic_hudUnitCostWei)).isSome = true := by decide
example : ocular_cybernetic_hudMint { ocular_cybernetic_hudInit with locked := 2 } 1 ocular_cybernetic_hudUnitCostWei = none := by decide
example : ocular_cybernetic_hudAcceptOwner ocular_cybernetic_hudInit 0 = none := by decide
end LeanVerify
