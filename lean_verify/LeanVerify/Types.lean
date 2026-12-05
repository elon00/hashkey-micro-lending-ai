-- Grounded in hashkey-micro-lending-ai (contracts/HKLENDProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_micro_lending_aiUnitCostWei : Nat := 100000
def hashkey_micro_lending_aiMaxCap : Nat := 10000
def hashkey_micro_lending_aiDecimals : Nat := 9
inductive HashkeyMicroLendingAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
