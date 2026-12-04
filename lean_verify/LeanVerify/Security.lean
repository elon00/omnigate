import LeanVerify.Invariants
namespace LeanVerify
theorem omnigate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omnigateMint st amt val = none := by
  simp [omnigateMint, hLock]

theorem omnigate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omnigateUnitCostWei) : omnigateMint st amt val = none := by
  unfold omnigateMint
  simp [Nat.not_le_of_lt hUnder]

theorem omnigate_zero_owner_rejected (st : ContractState) :
    omnigateAcceptOwner st 0 = none := by
  simp [omnigateAcceptOwner]
end LeanVerify
