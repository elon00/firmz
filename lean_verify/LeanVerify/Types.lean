-- Grounded in firmz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def firmzUnitCostWei : Nat := 1
def firmzMaxCap : Nat := 10000
def firmzDecimals : Nat := 9
inductive FirmzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
