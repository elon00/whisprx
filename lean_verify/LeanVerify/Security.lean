import LeanVerify.Invariants
namespace LeanVerify
theorem whisprx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : whisprxMint st amt val = none := by
  simp [whisprxMint, hLock]

theorem whisprx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * whisprxUnitCostWei) : whisprxMint st amt val = none := by
  unfold whisprxMint
  simp [Nat.not_le_of_lt hUnder]

theorem whisprx_zero_owner_rejected (st : ContractState) :
    whisprxAcceptOwner st 0 = none := by
  simp [whisprxAcceptOwner]
end LeanVerify
