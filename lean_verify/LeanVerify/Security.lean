import LeanVerify.Invariants
namespace LeanVerify
theorem driftx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : driftxMint st amt val = none := by
  simp [driftxMint, hLock]

theorem driftx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * driftxUnitCostWei) : driftxMint st amt val = none := by
  unfold driftxMint
  simp [Nat.not_le_of_lt hUnder]

theorem driftx_zero_owner_rejected (st : ContractState) :
    driftxAcceptOwner st 0 = none := by
  simp [driftxAcceptOwner]
end LeanVerify
