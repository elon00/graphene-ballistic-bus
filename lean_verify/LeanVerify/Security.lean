import LeanVerify.Invariants
namespace LeanVerify
theorem graphene_ballistic_bus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : graphene_ballistic_busMint st amt val = none := by
  simp [graphene_ballistic_busMint, hLock]

theorem graphene_ballistic_bus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * graphene_ballistic_busUnitCostWei) : graphene_ballistic_busMint st amt val = none := by
  unfold graphene_ballistic_busMint
  simp [Nat.not_le_of_lt hUnder]

theorem graphene_ballistic_bus_zero_owner_rejected (st : ContractState) :
    graphene_ballistic_busAcceptOwner st 0 = none := by
  simp [graphene_ballistic_busAcceptOwner]
end LeanVerify
