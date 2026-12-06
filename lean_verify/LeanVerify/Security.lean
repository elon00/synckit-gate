import LeanVerify.Invariants
namespace LeanVerify
theorem synckit_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synckit_gateMint st amt val = none := by
  simp [synckit_gateMint, hLock]

theorem synckit_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synckit_gateUnitCostWei) : synckit_gateMint st amt val = none := by
  unfold synckit_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem synckit_gate_zero_owner_rejected (st : ContractState) :
    synckit_gateAcceptOwner st 0 = none := by
  simp [synckit_gateAcceptOwner]
end LeanVerify
