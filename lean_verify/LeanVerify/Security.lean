import LeanVerify.Invariants
namespace LeanVerify
theorem universities_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : universities_aiMint st amt val = none := by
  simp [universities_aiMint, hLock]

theorem universities_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * universities_aiUnitCostWei) : universities_aiMint st amt val = none := by
  unfold universities_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem universities_ai_zero_owner_rejected (st : ContractState) :
    universities_aiAcceptOwner st 0 = none := by
  simp [universities_aiAcceptOwner]
end LeanVerify
