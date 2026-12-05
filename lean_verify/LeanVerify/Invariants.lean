import LeanVerify.Transitions
namespace LeanVerify
def augurx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= augurx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
