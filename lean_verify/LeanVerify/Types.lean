-- Grounded in cedar (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cedarUnitCostWei : Nat := 1
def cedarMaxCap : Nat := 10000
def cedarDecimals : Nat := 9
inductive CedarErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
