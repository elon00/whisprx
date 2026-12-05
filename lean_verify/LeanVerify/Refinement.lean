import LeanVerify.Correctness
namespace LeanVerify
def whisprxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (whisprxMint whisprxInit 2 (2 * whisprxUnitCostWei)).isSome = true := by decide
example : whisprxMint { whisprxInit with locked := 2 } 1 whisprxUnitCostWei = none := by decide
example : whisprxAcceptOwner whisprxInit 0 = none := by decide
end LeanVerify
