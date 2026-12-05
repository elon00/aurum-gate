-- Grounded in aurum-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aurum_gateUnitCostWei : Nat := 100000
def aurum_gateMaxCap : Nat := 10000
def aurum_gateDecimals : Nat := 18
inductive AurumGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
