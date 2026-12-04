import LeanVerify.Invariants
namespace LeanVerify
theorem layx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : layxMint st amt val = none := by
  simp [layxMint, hLock]

theorem layx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * layxUnitCostWei) : layxMint st amt val = none := by
  unfold layxMint
  simp [Nat.not_le_of_lt hUnder]

theorem layx_zero_owner_rejected (st : ContractState) :
    layxAcceptOwner st 0 = none := by
  simp [layxAcceptOwner]
end LeanVerify
