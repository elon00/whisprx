import LeanVerify.Transitions
namespace LeanVerify
def whisprxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= whisprxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
