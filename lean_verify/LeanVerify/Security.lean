import LeanVerify.Invariants
namespace LeanVerify
theorem sibylx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sibylxMint st amt val = none := by
  simp [sibylxMint, hLock]

theorem sibylx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sibylxUnitCostWei) : sibylxMint st amt val = none := by
  unfold sibylxMint
  simp [Nat.not_le_of_lt hUnder]

theorem sibylx_zero_owner_rejected (st : ContractState) :
    sibylxAcceptOwner st 0 = none := by
  simp [sibylxAcceptOwner]
end LeanVerify
