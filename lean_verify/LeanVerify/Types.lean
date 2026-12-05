-- Grounded in sibylx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sibylxUnitCostWei : Nat := 1
def sibylxMaxCap : Nat := 10000
def sibylxDecimals : Nat := 9
inductive SibylxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
