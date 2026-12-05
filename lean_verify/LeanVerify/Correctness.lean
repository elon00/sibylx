import LeanVerify.Security
namespace LeanVerify
theorem sibylx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : sibylxMint st amt val = some st') :
    st'.totalSupply <= sibylxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold sibylxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem sibylx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : sibylxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold sibylxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
