import LeanVerify.Security
namespace LeanVerify
theorem ocular_cybernetic_hud_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ocular_cybernetic_hudMint st amt val = some st') :
    st'.totalSupply <= ocular_cybernetic_hudMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ocular_cybernetic_hudMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ocular_cybernetic_hud_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ocular_cybernetic_hudMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ocular_cybernetic_hudMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
