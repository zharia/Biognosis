import Mathlib.Data.Set.Basic

/-!
# Structural causal models and interventions

A structural causal model records parent sets, structural equations and an
acyclicity obligation. Equations depend only on declared parents. A
well-founded evaluator constructs the assignment recursively; an intervention
replaces one structural equation and reevaluates descendants through their
equations. This is structural semantics, not empirical causal discovery.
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

/-- Evaluate an acyclic structural model in parent-before-child order. -/
noncomputable def evaluate (M : StructuralCausalModel Variable Value)
    [Inhabited Value] : Variable → Value := by
  classical
  exact WellFounded.fix M.acyclic (fun node recurse =>
    M.equation node (fun parent =>
      if h : parent ∈ M.parents node then recurse parent h else default))

theorem evaluate_satisfies_equation (M : StructuralCausalModel Variable Value)
    [Inhabited Value] (node : Variable) :
    M.evaluate node = M.equation node M.evaluate := by
  classical
  unfold evaluate
  rw [WellFounded.fix_eq]
  apply M.depends_only_on_parents
  intro parent hparent
  simp [hparent]

/-- The intervention model replaces the target equation and preserves the DAG. -/
def intervene (M : StructuralCausalModel Variable Value)
    (target : Variable) (value : Value) :
    StructuralCausalModel Variable Value where
  parents := M.parents
  equation := fun node assignment =>
    if node = target then value else M.equation node assignment
  depends_only_on_parents := by
    intro node x y hparents
    by_cases hnode : node = target
    · simp [hnode]
    · simp [hnode, M.depends_only_on_parents node x y hparents]
  acyclic := M.acyclic

theorem intervene_target (M : StructuralCausalModel Variable Value)
    [Inhabited Value] (target : Variable) (value : Value) :
    (M.intervene target value).evaluate target = value := by
  rw [(M.intervene target value).evaluate_satisfies_equation]
  simp [intervene]

theorem intervene_recomputes_other_equations (M : StructuralCausalModel Variable Value)
    [Inhabited Value] (target node : Variable) (value : Value)
    (hne : node ≠ target) :
    (M.intervene target value).evaluate node =
      M.equation node (M.intervene target value).evaluate := by
  rw [(M.intervene target value).evaluate_satisfies_equation]
  simp [intervene, hne]

end StructuralCausalModel
end BioLib
