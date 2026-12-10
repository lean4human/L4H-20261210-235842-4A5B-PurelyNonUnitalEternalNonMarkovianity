import Mathlib

open scoped ComplexOrder MatrixOrder

def wishpool_target_prop : Prop :=
  let Mat (d : ℕ) := Matrix (Fin d) (Fin d) ℂ
  let MatMap (d : ℕ) := Mat d →ₗ[ℂ] Mat d
  let choi (d : ℕ) (A : MatMap d) : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
    fun (i, a) (j, b) => A (Matrix.single a b 1) i j
  let isCPTP (d : ℕ) (A : MatMap d) : Prop :=
    (choi d A).PosSemidef ∧ ∀ X : Mat d, (A X).trace = X.trace
  let unitalPart (d : ℕ) (Phi : ℝ → MatMap d) (t : ℝ) (X : Mat d) : Mat d :=
    Phi t X - (X.trace / (d : ℂ)) • (Phi t 1 - 1)
  let purelyNonunital (d : ℕ) (Phi : ℝ → MatMap d) : Prop :=
    (∀ t : ℝ, 0 < t → Phi t 1 ≠ 1) ∧
    ∀ s t : ℝ, 0 ≤ s → s ≤ t → ∃ V : MatMap d, isCPTP d V ∧
      ∀ X : Mat d, V (unitalPart d Phi s X) = unitalPart d Phi t X
  let condCP (d : ℕ) (L : MatMap d) : Prop :=
    ∀ v : Fin d × Fin d → ℂ, Finset.univ.sum (fun i : Fin d => v (i, i)) = 0 →
      0 ≤ (dotProduct (star v) (Matrix.mulVec (choi d L) v)).re
  let isGeneratorAt (d : ℕ) (Phi : ℝ → MatMap d) (t : ℝ) (L : MatMap d) : Prop :=
    ∀ (X : Mat d) (i j : Fin d), HasDerivAt (fun u : ℝ => Phi u X i j) (L (Phi t X) i j) t
  let eternallyNonMarkovian (d : ℕ) (Phi : ℝ → MatMap d) : Prop :=
    ∀ t : ℝ, 0 < t → ∃ L : MatMap d, isGeneratorAt d Phi t L ∧ ¬ condCP d L
  ∀ d : ℕ, 2 ≤ d → ∀ Phi : ℝ → MatMap d,
    (∀ t : ℝ, 0 ≤ t → isCPTP d (Phi t)) → (∀ X : Mat d, Phi 0 X = X) →
    purelyNonunital d Phi → ¬ eternallyNonMarkovian d Phi
