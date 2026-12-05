import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_micro_lending_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_micro_lending_aiMint st amt val = none := by
  simp [hashkey_micro_lending_aiMint, hLock]

theorem hashkey_micro_lending_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_micro_lending_aiUnitCostWei) : hashkey_micro_lending_aiMint st amt val = none := by
  unfold hashkey_micro_lending_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_micro_lending_ai_zero_owner_rejected (st : ContractState) :
    hashkey_micro_lending_aiAcceptOwner st 0 = none := by
  simp [hashkey_micro_lending_aiAcceptOwner]
end LeanVerify
