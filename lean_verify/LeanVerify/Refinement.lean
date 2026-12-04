import LeanVerify.Correctness
namespace LeanVerify
def blobstorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blobstorMint blobstorInit 2 (2 * blobstorUnitCostWei)).isSome = true := by decide
example : blobstorMint { blobstorInit with locked := 2 } 1 blobstorUnitCostWei = none := by decide
example : blobstorAcceptOwner blobstorInit 0 = none := by decide
end LeanVerify
