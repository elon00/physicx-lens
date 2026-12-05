import LeanVerify.Correctness
namespace LeanVerify
def physicx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (physicx_lensMint physicx_lensInit 2 (2 * physicx_lensUnitCostWei)).isSome = true := by decide
example : physicx_lensMint { physicx_lensInit with locked := 2 } 1 physicx_lensUnitCostWei = none := by decide
example : physicx_lensAcceptOwner physicx_lensInit 0 = none := by decide
end LeanVerify
