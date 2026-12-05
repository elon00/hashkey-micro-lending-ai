import LeanVerify.Transitions
namespace LeanVerify
def hashkey_micro_lending_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_micro_lending_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
