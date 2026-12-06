import LeanVerify.Transitions
namespace LeanVerify
def graphene_ballistic_busSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= graphene_ballistic_busMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
