import LeanVerify.Invariants
namespace LeanVerify
theorem tungst_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tungstMint st amt val = none := by
  simp [tungstMint, hLock]

theorem tungst_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tungstUnitCostWei) : tungstMint st amt val = none := by
  unfold tungstMint
  simp [Nat.not_le_of_lt hUnder]

theorem tungst_zero_owner_rejected (st : ContractState) :
    tungstAcceptOwner st 0 = none := by
  simp [tungstAcceptOwner]
end LeanVerify
