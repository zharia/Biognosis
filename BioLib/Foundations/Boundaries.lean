import BioLib.Foundations.States

/-!
# System identity, boundaries, and environments

Identity, state, and boundary are separate mathematical data. An open system
exchanges state with an explicitly represented environment; no geometry or
fixed component set is assumed.
-/

universe u

namespace BioLib

/-- An equivalence relation expressing identity at the entity level. -/
structure SystemIdentity (Entity : Type u) where
  same : Entity → Entity → Prop
  refl : ∀ x, same x x
  symm : ∀ {x y}, same x y → same y x
  trans : ∀ {x y z}, same x y → same y z → same x z

/-- A boundary classifies components without requiring a spatial embedding. -/
structure SystemBoundary (Component : Type u) where
  internal : Component → Prop

/-- An open system couples an admissible internal state to an environment. -/
structure OpenSystem where
  internal : StateSpace
  Environment : Type u
  environmentAdmissible : Environment → Prop := fun _ => True
  exchange :
    internal.State → Environment →
    internal.State → Environment → Prop

namespace OpenSystem

/-- A legal exchange preserves admissibility on both sides of the interface. -/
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

end OpenSystem
end BioLib
