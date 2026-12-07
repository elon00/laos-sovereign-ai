import LeanVerify.Invariants
namespace LeanVerify
theorem laos_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : laos_sovereign_aiExecute st n c sig = none := by
  simp [laos_sovereign_aiExecute, hP]

theorem laos_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    laos_sovereign_aiExecute st n c false = none := by
  simp [laos_sovereign_aiExecute]

theorem laos_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : laos_sovereign_aiExecute st n c sig = none := by
  unfold laos_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
