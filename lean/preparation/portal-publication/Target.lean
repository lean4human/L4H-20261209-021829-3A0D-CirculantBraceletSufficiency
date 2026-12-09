import Mathlib.Analysis.Convex.DoublyStochasticMatrix
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Circulant
import Mathlib.LinearAlgebra.UnitaryGroup

open scoped BigOperators

/-- A circulant matrix is determined by a vector indexed by cyclic offsets. -/
def CirculantBracelet.IsCirculant {d : ℕ} (B : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  ∃ v : Fin d → ℝ, B = Matrix.circulant v

/-- Definition 7 and both bracelet inequalities, for distinct column and row pairs. -/
def CirculantBracelet.IsBracelet {d : ℕ} (B : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  B ∈ doublyStochastic ℝ (Fin d) ∧
    (∀ k l : Fin d, k ≠ l →
      2 * (⨆ j, Real.sqrt (B j k * B j l)) ≤ ∑ j, Real.sqrt (B j k * B j l)) ∧
    (∀ j k : Fin d, j ≠ k →
      2 * (⨆ l, Real.sqrt (B j l * B k l)) ≤ ∑ l, Real.sqrt (B j l * B k l))

/-- Definition 4 gives the squared moduli of a complex unitary matrix. -/
def CirculantBracelet.IsUnistochastic {d : ℕ} (B : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  ∃ U ∈ Matrix.unitaryGroup (Fin d) ℂ, B = Matrix.of (fun j k => ‖U j k‖ ^ 2)

/-- The higher-dimensional bracelet sufficiency question in Section V. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 4 < d → ∀ B : Matrix (Fin d) (Fin d) ℝ,
    CirculantBracelet.IsCirculant B → CirculantBracelet.IsBracelet B →
      CirculantBracelet.IsUnistochastic B
