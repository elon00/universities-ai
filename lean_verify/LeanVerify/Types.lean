-- Grounded in universities-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def universities_aiUnitCostWei : Nat := 1
def universities_aiMaxCap : Nat := 10000
def universities_aiDecimals : Nat := 9
inductive UniversitiesAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
