import BioLib.Foundations.States

/-!
# System identity, boundaries, and environments

Identity, state, and boundary are separate mathematical data. Static and
state-dependent boundaries are distinct interfaces. An open system exchanges
state with an explicitly represented environment; no geometry or fixed
component set is assumed.
-/

universe u v

namespace BioLib

structure SystemIdentity (Entity : Type u) where
  same : Entity → Entity → Prop
  refl : ∀ x, same x x
  symm : ∀ {x y}, same x y → same y x
  trans : ∀ {x y z}, same x y → same y z → same x z

structure SystemBoundary (Component : Type u) where
  internal : Component → Prop

structure DynamicBoundary (State : Type u) (Component : Type v) where
  internal : State → Component → Prop

structure OpenSystem where
  internal : StateSpace
  Environment : Type u
  environmentAdmissible : Environment → Prop := fun _ => True
  exchange :
    internal.State → Environment →
    internal.State → Environment → Prop

namespace OpenSystem

def WellFormed (S : OpenSystem) : Prop :=
  ∀ ⦃s e s' e'⦄, S.internal.admissible s →
    S.environmentAdmissible e →
    S.exchange s e s' e' →
    S.internal.admissible s' ∧ S.environmentAdmissible e'

theorem exchange_preserves_admissibility (S : OpenSystem)
    (h : S.WellFormed) {s e s' e'}
    (hs : S.internal.admissible s) (he : S.environmentAdmissible e)
    (hex : S.exchange s e s' e') :
    S.internal.admissible s' ∧ S.environmentAdmissible e' :=
  h hs he hex

/-- Every admissible state/environment pair has a safe, admissible continuation. -/
def SupportsMaintenance (S : OpenSystem)
    (safe : S.internal.State → Prop) : Prop :=
  ∀ ⦃s e⦄, S.internal.admissible s →
    S.environmentAdmissible e →
    ∃ s' e', S.exchange s e s' e' ∧
      S.internal.admissible s' ∧ S.environmentAdmissible e' ∧ safe s'

end OpenSystem
end BioLib
