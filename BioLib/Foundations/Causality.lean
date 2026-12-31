import Mathlib.Data.Set.Basic

/-!
# Structural causal models and interventions

A structural causal model records parent sets, structural equations and an
acyclicity obligation. Equations depend only on declared parents. An
intervention replaces the equation for one target variable in an assignment;
it is not inferred from observational association.
-/

universe u v

namespace BioLib

structure StructuralCausalModel (Variable : Type u) (Value : Type v)
    [DecidableEq Variable] where
  parents : Variable → Set Variable
  equation : Variable → (Variable → Value) → Value
  depends_only_on_parents :
    ∀ variable x y,
      (∀ parent, parent ∈ parents variable → x parent = y parent) →
      equation variable x = equation variable y
  acyclic : WellFounded (fun parent child => parent ∈ parents child)

namespace StructuralCausalModel

variable {Variable : Type u} {Value : Type v} [DecidableEq Variable]

/-- The intervention operator replaces the target's structural equation. -/
def intervene (M : StructuralCausalModel Variable Value)
    (target : Variable) (value : Value) (assignment : Variable → Value) :
    Variable → Value :=
  fun variable =>
    if variable = target then value else M.equation variable assignment

@[simp] theorem intervene_target (M : StructuralCausalModel Variable Value)
    (target : Variable) (value : Value) (assignment : Variable → Value) :
    M.intervene target value assignment target = value := by
  simp [intervene]

theorem intervention_leaves_other_equations (M : StructuralCausalModel Variable Value)
    (target variable : Variable) (value : Value)
    (assignment : Variable → Value) (hne : variable ≠ target) :
    M.intervene target value assignment variable = M.equation variable assignment := by
  simp [intervene, hne]

end StructuralCausalModel
end BioLib
