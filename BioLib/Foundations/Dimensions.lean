import Mathlib.Data.Real.Basic

/-!
# Dimension-indexed quantities

A quantity's physical dimension is part of its type. Magnitudes in distinct
dimensions cannot be combined through the operations defined here. Magnitudes
are understood in a declared canonical unit for each dimension; explicit unit
conversion belongs in a later metrology layer.
-/

universe u

namespace BioLib

/-- A real-valued quantity indexed by its physical dimension. -/
structure DimensionedQuantity (Dimension : Type u) (d : Dimension) where
  magnitude : ℝ

namespace DimensionedQuantity

variable {Dimension : Type u} {d : Dimension}

def add (x y : DimensionedQuantity Dimension d) :
    DimensionedQuantity Dimension d :=
  ⟨x.magnitude + y.magnitude⟩

@[simp] theorem magnitude_add (x y : DimensionedQuantity Dimension d) :
    (x.add y).magnitude = x.magnitude + y.magnitude := rfl

end DimensionedQuantity
end BioLib
