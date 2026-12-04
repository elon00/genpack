import LeanVerify.Invariants
namespace LeanVerify
theorem genpack_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : genpackMint st amt val = none := by
  simp [genpackMint, hLock]

theorem genpack_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * genpackUnitCostWei) : genpackMint st amt val = none := by
  unfold genpackMint
  simp [Nat.not_le_of_lt hUnder]

theorem genpack_zero_owner_rejected (st : ContractState) :
    genpackAcceptOwner st 0 = none := by
  simp [genpackAcceptOwner]
end LeanVerify
