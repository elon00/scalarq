import LeanVerify.Invariants
namespace LeanVerify
theorem scalarq_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : scalarqMint st amt val = none := by
  simp [scalarqMint, hLock]

theorem scalarq_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * scalarqUnitCostWei) : scalarqMint st amt val = none := by
  unfold scalarqMint
  simp [Nat.not_le_of_lt hUnder]

theorem scalarq_zero_owner_rejected (st : ContractState) :
    scalarqAcceptOwner st 0 = none := by
  simp [scalarqAcceptOwner]
end LeanVerify
