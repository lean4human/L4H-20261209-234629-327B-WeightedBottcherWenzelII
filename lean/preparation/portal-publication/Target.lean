import Mathlib

open Matrix
open scoped ComplexOrder

/-- The squared weighted Frobenius norm with the weight on the right. -/
noncomputable def WeightedBottcherWenzelII.weightedFrobeniusSq {n : ℕ}
    (A W : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  (Matrix.trace (Aᴴ * A * W)).re

/-- The squared ordinary Frobenius norm. -/
noncomputable def WeightedBottcherWenzelII.frobeniusSq {n : ℕ}
    (A : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  (Matrix.trace (Aᴴ * A)).re

/-- The smallest and largest eigenvalues of the Hermitian weight. -/
def WeightedBottcherWenzelII.SpectralExtrema {n : ℕ}
    (W : Matrix (Fin n) (Fin n) ℂ) (lo hi : ℝ) : Prop :=
  ∃ h : W.IsHermitian,
    (∀ i, lo ≤ h.eigenvalues i ∧ h.eigenvalues i ≤ hi) ∧
    (∃ i, h.eigenvalues i = lo) ∧ (∃ i, h.eigenvalues i = hi)

/-- The squared upper bound in Conjecture 1(ii), Eq. (15) of arXiv:2403.04199v2. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n → ∀ (W : Matrix (Fin n) (Fin n) ℂ) (lo hi : ℝ),
    W.PosDef → 0 < lo → WeightedBottcherWenzelII.SpectralExtrema W lo hi →
    ∀ A B : Matrix (Fin n) (Fin n) ℂ,
      WeightedBottcherWenzelII.weightedFrobeniusSq (A * B - B * A) W ≤
        (1 + hi / lo) * WeightedBottcherWenzelII.weightedFrobeniusSq A W *
          WeightedBottcherWenzelII.frobeniusSq B
