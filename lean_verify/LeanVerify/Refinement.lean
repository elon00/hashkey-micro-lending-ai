import LeanVerify.Correctness
namespace LeanVerify
def hashkey_micro_lending_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_micro_lending_aiMint hashkey_micro_lending_aiInit 2 (2 * hashkey_micro_lending_aiUnitCostWei)).isSome = true := by decide
example : hashkey_micro_lending_aiMint { hashkey_micro_lending_aiInit with locked := 2 } 1 hashkey_micro_lending_aiUnitCostWei = none := by decide
example : hashkey_micro_lending_aiAcceptOwner hashkey_micro_lending_aiInit 0 = none := by decide
end LeanVerify
