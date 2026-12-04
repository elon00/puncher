import LeanVerify.Correctness
namespace LeanVerify
def puncherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (puncherMint puncherInit 2 (2 * puncherUnitCostWei)).isSome = true := by decide
example : puncherMint { puncherInit with locked := 2 } 1 puncherUnitCostWei = none := by decide
example : puncherAcceptOwner puncherInit 0 = none := by decide
end LeanVerify
