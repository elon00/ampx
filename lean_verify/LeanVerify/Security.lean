import LeanVerify.Invariants
namespace LeanVerify
theorem ampx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ampxMint st amt val = none := by
  simp [ampxMint, hLock]

theorem ampx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ampxUnitCostWei) : ampxMint st amt val = none := by
  unfold ampxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ampx_zero_owner_rejected (st : ContractState) :
    ampxAcceptOwner st 0 = none := by
  simp [ampxAcceptOwner]
end LeanVerify
