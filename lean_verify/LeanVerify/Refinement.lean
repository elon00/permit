import LeanVerify.Correctness
namespace LeanVerify
def permitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (permitMint permitInit 2 (2 * permitUnitCostWei)).isSome = true := by decide
example : permitMint { permitInit with locked := 2 } 1 permitUnitCostWei = none := by decide
example : permitAcceptOwner permitInit 0 = none := by decide
end LeanVerify
