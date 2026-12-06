-- Grounded in graphene-ballistic-bus (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def graphene_ballistic_busUnitCostWei : Nat := 100000
def graphene_ballistic_busMaxCap : Nat := 10000
def graphene_ballistic_busDecimals : Nat := 18
inductive GrapheneBallisticBusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
