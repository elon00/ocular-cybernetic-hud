import LeanVerify.Invariants
namespace LeanVerify
theorem ocular_cybernetic_hud_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ocular_cybernetic_hudMint st amt val = none := by
  simp [ocular_cybernetic_hudMint, hLock]

theorem ocular_cybernetic_hud_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ocular_cybernetic_hudUnitCostWei) : ocular_cybernetic_hudMint st amt val = none := by
  unfold ocular_cybernetic_hudMint
  simp [Nat.not_le_of_lt hUnder]

theorem ocular_cybernetic_hud_zero_owner_rejected (st : ContractState) :
    ocular_cybernetic_hudAcceptOwner st 0 = none := by
  simp [ocular_cybernetic_hudAcceptOwner]
end LeanVerify
