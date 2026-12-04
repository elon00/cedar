import LeanVerify.Invariants
namespace LeanVerify
theorem cedar_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cedarMint st amt val = none := by
  simp [cedarMint, hLock]

theorem cedar_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cedarUnitCostWei) : cedarMint st amt val = none := by
  unfold cedarMint
  simp [Nat.not_le_of_lt hUnder]

theorem cedar_zero_owner_rejected (st : ContractState) :
    cedarAcceptOwner st 0 = none := by
  simp [cedarAcceptOwner]
end LeanVerify
