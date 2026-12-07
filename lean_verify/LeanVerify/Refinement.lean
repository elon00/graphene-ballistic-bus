import LeanVerify.Correctness
namespace LeanVerify
def graphene_ballistic_busInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (graphene_ballistic_busMint graphene_ballistic_busInit 2 (2 * graphene_ballistic_busUnitCostWei)).isSome = true := by decide
example : graphene_ballistic_busMint { graphene_ballistic_busInit with locked := 2 } 1 graphene_ballistic_busUnitCostWei = none := by decide
example : graphene_ballistic_busAcceptOwner graphene_ballistic_busInit 0 = none := by decide
end LeanVerify
