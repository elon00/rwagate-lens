import LeanVerify.Invariants
namespace LeanVerify
theorem rwagate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rwagate_lensMint st amt val = none := by
  simp [rwagate_lensMint, hLock]

theorem rwagate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rwagate_lensUnitCostWei) : rwagate_lensMint st amt val = none := by
  unfold rwagate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem rwagate_lens_zero_owner_rejected (st : ContractState) :
    rwagate_lensAcceptOwner st 0 = none := by
  simp [rwagate_lensAcceptOwner]
end LeanVerify
