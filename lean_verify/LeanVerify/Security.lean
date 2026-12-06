import LeanVerify.Invariants
namespace LeanVerify
theorem multinet_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multinet_lensMint st amt val = none := by
  simp [multinet_lensMint, hLock]

theorem multinet_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multinet_lensUnitCostWei) : multinet_lensMint st amt val = none := by
  unfold multinet_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem multinet_lens_zero_owner_rejected (st : ContractState) :
    multinet_lensAcceptOwner st 0 = none := by
  simp [multinet_lensAcceptOwner]
end LeanVerify
