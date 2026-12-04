import LeanVerify.Invariants
namespace LeanVerify
theorem blobstor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blobstorMint st amt val = none := by
  simp [blobstorMint, hLock]

theorem blobstor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blobstorUnitCostWei) : blobstorMint st amt val = none := by
  unfold blobstorMint
  simp [Nat.not_le_of_lt hUnder]

theorem blobstor_zero_owner_rejected (st : ContractState) :
    blobstorAcceptOwner st 0 = none := by
  simp [blobstorAcceptOwner]
end LeanVerify
