import LeanVerify.Invariants
namespace LeanVerify
theorem firmz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : firmzMint st amt val = none := by
  simp [firmzMint, hLock]

theorem firmz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * firmzUnitCostWei) : firmzMint st amt val = none := by
  unfold firmzMint
  simp [Nat.not_le_of_lt hUnder]

theorem firmz_zero_owner_rejected (st : ContractState) :
    firmzAcceptOwner st 0 = none := by
  simp [firmzAcceptOwner]
end LeanVerify
