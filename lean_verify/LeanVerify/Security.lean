import LeanVerify.Invariants
namespace LeanVerify
theorem tin_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tinMint st amt val = none := by
  simp [tinMint, hLock]

theorem tin_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tinUnitCostWei) : tinMint st amt val = none := by
  unfold tinMint
  simp [Nat.not_le_of_lt hUnder]

theorem tin_zero_owner_rejected (st : ContractState) :
    tinAcceptOwner st 0 = none := by
  simp [tinAcceptOwner]
end LeanVerify
