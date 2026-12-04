import LeanVerify.Correctness
namespace LeanVerify
def sibylxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sibylxMint sibylxInit 2 (2 * sibylxUnitCostWei)).isSome = true := by decide
example : sibylxMint { sibylxInit with locked := 2 } 1 sibylxUnitCostWei = none := by decide
example : sibylxAcceptOwner sibylxInit 0 = none := by decide
end LeanVerify
