-- Grounded in socgate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def socgate_gateUnitCostWei : Nat := 100000
def socgate_gateMaxCap : Nat := 10000
def socgate_gateDecimals : Nat := 18
inductive SocgateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
