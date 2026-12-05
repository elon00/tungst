import LeanVerify.Security
namespace LeanVerify
theorem tungst_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tungstMint st amt val = some st') :
    st'.totalSupply <= tungstMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tungstMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tungst_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tungstMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tungstMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
