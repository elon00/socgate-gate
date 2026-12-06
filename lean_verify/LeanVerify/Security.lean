import LeanVerify.Invariants
namespace LeanVerify
theorem socgate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : socgate_gateMint st amt val = none := by
  simp [socgate_gateMint, hLock]

theorem socgate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * socgate_gateUnitCostWei) : socgate_gateMint st amt val = none := by
  unfold socgate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem socgate_gate_zero_owner_rejected (st : ContractState) :
    socgate_gateAcceptOwner st 0 = none := by
  simp [socgate_gateAcceptOwner]
end LeanVerify
