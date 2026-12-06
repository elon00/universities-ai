import LeanVerify.Correctness
namespace LeanVerify
def universities_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (universities_aiMint universities_aiInit 2 (2 * universities_aiUnitCostWei)).isSome = true := by decide
example : universities_aiMint { universities_aiInit with locked := 2 } 1 universities_aiUnitCostWei = none := by decide
example : universities_aiAcceptOwner universities_aiInit 0 = none := by decide
end LeanVerify
