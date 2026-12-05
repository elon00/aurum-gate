import LeanVerify.Invariants
namespace LeanVerify
theorem aurum_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aurum_gateMint st amt val = none := by
  simp [aurum_gateMint, hLock]

theorem aurum_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aurum_gateUnitCostWei) : aurum_gateMint st amt val = none := by
  unfold aurum_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem aurum_gate_zero_owner_rejected (st : ContractState) :
    aurum_gateAcceptOwner st 0 = none := by
  simp [aurum_gateAcceptOwner]
end LeanVerify
