import LeanVerify.Invariants
namespace LeanVerify
theorem permit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : permitMint st amt val = none := by
  simp [permitMint, hLock]

theorem permit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * permitUnitCostWei) : permitMint st amt val = none := by
  unfold permitMint
  simp [Nat.not_le_of_lt hUnder]

theorem permit_zero_owner_rejected (st : ContractState) :
    permitAcceptOwner st 0 = none := by
  simp [permitAcceptOwner]
end LeanVerify
