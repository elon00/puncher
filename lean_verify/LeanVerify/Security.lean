import LeanVerify.Invariants
namespace LeanVerify
theorem puncher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : puncherMint st amt val = none := by
  simp [puncherMint, hLock]

theorem puncher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * puncherUnitCostWei) : puncherMint st amt val = none := by
  unfold puncherMint
  simp [Nat.not_le_of_lt hUnder]

theorem puncher_zero_owner_rejected (st : ContractState) :
    puncherAcceptOwner st 0 = none := by
  simp [puncherAcceptOwner]
end LeanVerify
