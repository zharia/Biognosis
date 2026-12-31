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
    ∀ node x y,
      (∀ parent, parent ∈ parents node → x parent = y parent) →
      equation node x = equation node y
  acyclic : WellFounded (fun parent child => parent ∈ parents child)

namespace StructuralCausalModel

variable {Variable : Type u} {Value : Type v} [DecidableEq Variable]

def intervene (M : StructuralCausalModel Variable Value)
    (target : Variable) (value : Value) (assignment : Variable → Value) :
    Variable → Value :=
  fun node =>
    if node = target then value else M.equation node assignment

@[simp] theorem intervene_target (M : StructuralCausalModel Variable Value)
    (target : Variable) (value : Value) (assignment : Variable → Value) :
    M.intervene target value assignment target = value := by
  simp [intervene]

theorem intervention_leaves_other_equations (M : StructuralCausalModel Variable Value)
    (target node : Variable) (value : Value)
    (assignment : Variable → Value) (hne : node ≠ target) :
    M.intervene target value assignment node = M.equation node assignment := by
  simp [intervene, hne]

end StructuralCausalModel
end BioLib
