import LeanVerify.Security
namespace LeanVerify
theorem graphene_ballistic_bus_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : graphene_ballistic_busMint st amt val = some st') :
    st'.totalSupply <= graphene_ballistic_busMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold graphene_ballistic_busMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem graphene_ballistic_bus_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : graphene_ballistic_busMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold graphene_ballistic_busMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
