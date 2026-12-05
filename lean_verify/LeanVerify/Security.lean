import LeanVerify.Invariants
namespace LeanVerify
theorem telepx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : telepxMint st amt val = none := by
  simp [telepxMint, hLock]

theorem telepx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * telepxUnitCostWei) : telepxMint st amt val = none := by
  unfold telepxMint
  simp [Nat.not_le_of_lt hUnder]

theorem telepx_zero_owner_rejected (st : ContractState) :
    telepxAcceptOwner st 0 = none := by
  simp [telepxAcceptOwner]
end LeanVerify
