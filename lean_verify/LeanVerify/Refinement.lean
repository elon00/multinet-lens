import LeanVerify.Correctness
namespace LeanVerify
def multinet_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multinet_lensMint multinet_lensInit 2 (2 * multinet_lensUnitCostWei)).isSome = true := by decide
example : multinet_lensMint { multinet_lensInit with locked := 2 } 1 multinet_lensUnitCostWei = none := by decide
example : multinet_lensAcceptOwner multinet_lensInit 0 = none := by decide
end LeanVerify
