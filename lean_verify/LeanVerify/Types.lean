-- Grounded in whisprx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def whisprxUnitCostWei : Nat := 1
def whisprxMaxCap : Nat := 10000
def whisprxDecimals : Nat := 9
inductive WhisprxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
