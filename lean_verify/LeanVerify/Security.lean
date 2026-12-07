import LeanVerify.Invariants
namespace LeanVerify
theorem sri_lanka_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : sri_lanka_sovereign_aiExecute st n c sig = none := by
  simp [sri_lanka_sovereign_aiExecute, hP]

theorem sri_lanka_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    sri_lanka_sovereign_aiExecute st n c false = none := by
  simp [sri_lanka_sovereign_aiExecute]

theorem sri_lanka_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : sri_lanka_sovereign_aiExecute st n c sig = none := by
  unfold sri_lanka_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
