import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace LedermannFrame
open Matrix
variable {ι : Type*} [Fintype ι] [LinearOrder ι]
noncomputable def e (i : ι) : ι → ℝ := Pi.single i 1
noncomputable def q (A : Matrix ι ι ℝ) (x : ι → ℝ) := x ⬝ᵥ (A *ᵥ x)
/-- The coordinate probes and pair-sum probes in the paper's good frame
separate all real symmetric matrices in every finite size. -/
theorem good_frame (A B : Matrix ι ι ℝ) (sa : A.IsSymm) (sb : B.IsSymm)
    (diag : ∀ i, q A (e i) = q B (e i))
    (pairs : ∀ i j : ι, i < j → q A (e i+e j) = q B (e i+e j)) : A = B := by
  have hd (i : ι) : A i i = B i i := by
    simpa [q,e,Matrix.mulVec_single_one,single_dotProduct] using diag i
  have upper (i j : ι) (hij : i < j) : A i j = B i j := by
    have hp := pairs i j hij
    simp only [q,e,Matrix.mulVec_add,Matrix.mulVec_single_one,add_dotProduct,
      dotProduct_add,single_dotProduct,one_mul,Matrix.col_apply] at hp
    have ha := sa.apply i j
    have hb := sb.apply i j
    linarith [hd i,hd j]
  ext i j
  rcases lt_trichotomy i j with h|rfl|h
  · exact upper i j h
  · exact hd i
  · have ha := sa.apply i j
    have hb := sb.apply i j
    linarith [upper j i h]
end LedermannFrame
#print axioms LedermannFrame.good_frame
