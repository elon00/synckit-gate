-- Grounded in synckit-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synckit_gateUnitCostWei : Nat := 100000
def synckit_gateMaxCap : Nat := 10000
def synckit_gateDecimals : Nat := 18
inductive SynckitGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
