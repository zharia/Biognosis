import BioLib.Foundations.Viability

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
  environment_nonempty : ∃ e, environmentAdmissible e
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

/-- Internal transitions existentially abstract over admissible environments. -/
def InternalStep (S : OpenSystem) (s s' : S.internal.State) : Prop :=
  ∃ e e', S.environmentAdmissible e ∧
    S.environmentAdmissible e' ∧ S.exchange s e s' e'

/-- The safe transition system induced by an open system's maintenance contract. -/
def maintenanceSystem (S : OpenSystem)
    (safe : S.internal.State → Prop) : DynamicalSystem where
  states := S.internal
  step := fun s s' => S.InternalStep s s' ∧ safe s'

theorem maintenanceSystem_safe_invariant (S : OpenSystem)
    (safe : S.internal.State → Prop) :
    (S.maintenanceSystem safe).IsInvariant safe := by
  intro s s' hs hstep
  exact hstep.2

theorem maintenanceSystem_total_of_supportsMaintenance (S : OpenSystem)
    (safe : S.internal.State → Prop)
    (hMaint : S.SupportsMaintenance safe) :
    ∀ ⦃s⦄, S.internal.admissible s →
      ∃ s', (S.maintenanceSystem safe).step s s' := by
  intro s hs
  obtain ⟨e, he⟩ := S.environment_nonempty
  obtain ⟨s', e', hex, hs', he', hsafe⟩ := hMaint hs he
  exact ⟨s', ⟨⟨e, e', he, he', hex⟩, hsafe⟩⟩

/-- Environmental maintenance yields viability at every finite horizon. -/
theorem persistentlyViable_of_supportsMaintenance (S : OpenSystem)
    (safe : S.internal.State → Prop)
    (hMaint : S.SupportsMaintenance safe)
    (hsafeAdmissible : ∀ ⦃x⦄, safe x → S.internal.admissible x)
    {s : S.internal.State}
    (hs : S.internal.admissible s) (hsafe : safe s) :
    (S.maintenanceSystem safe).PersistentlyViable safe s :=
  DynamicalSystem.persistentlyViable_of_invariant_and_total
    (S.maintenanceSystem safe) safe
    (S.maintenanceSystem_safe_invariant safe)
    (fun hsafeState =>
      S.maintenanceSystem_total_of_supportsMaintenance safe hMaint
        (hsafeAdmissible hsafeState))
    hsafe

end OpenSystem
end BioLib
