-- Grounded in blobstor (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blobstorUnitCostWei : Nat := 1
def blobstorMaxCap : Nat := 10000
def blobstorDecimals : Nat := 9
inductive BlobstorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
