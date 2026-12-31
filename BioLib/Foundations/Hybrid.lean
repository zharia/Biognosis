import BioLib.Foundations.Dynamics

/-!
# Hybrid systems

A hybrid automaton combines a continuous flow within each mode with guarded
discrete jumps and reset maps between modes. Continuous flow and discrete reset
invariants are explicit obligations. This interface does not assert time
divergence or exclude Zeno behaviour; those are model-specific proof obligations.
-/

universe u v

namespace BioLib

structure HybridAutomaton (Mode : Type u) (ContinuousState : Type v)
    [TopologicalSpace ContinuousState] where
  flow : Mode → ContinuousEvolution ContinuousState
  invariant : Mode → ContinuousState → Prop
  flow_preserves_invariant :
    ∀ mode x t, invariant mode x →
      invariant mode ((flow mode).evolve t x)
  guard : Mode → Mode → ContinuousState → Prop
  reset : Mode → Mode → ContinuousState → ContinuousState
  reset_preserves_invariant :
    ∀ {m m' x}, invariant m x → guard m m' x →
      invariant m' (reset m m' x)

namespace HybridAutomaton

variable {Mode : Type u} {ContinuousState : Type v}
  [TopologicalSpace ContinuousState]

def Jump (H : HybridAutomaton Mode ContinuousState)
    (before after : Mode × ContinuousState) : Prop :=
  H.guard before.1 after.1 before.2 ∧
    after.2 = H.reset before.1 after.1 before.2

theorem jump_preserves_invariant (H : HybridAutomaton Mode ContinuousState)
    {before after : Mode × ContinuousState}
    (hInv : H.invariant before.1 before.2)
    (hJump : H.Jump before after) :
    H.invariant after.1 after.2 := by
  rw [hJump.2]
  exact H.reset_preserves_invariant hInv hJump.1

theorem flow_preserves_invariant (H : HybridAutomaton Mode ContinuousState)
    (mode : Mode) (x : ContinuousState) (t : ℝ)
    (hInv : H.invariant mode x) :
    H.invariant mode ((H.flow mode).evolve t x) :=
  H.flow_preserves_invariant mode x t hInv

end HybridAutomaton
end BioLib
