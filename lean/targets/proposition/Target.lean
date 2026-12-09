import Mathlib

open scoped BigOperators Matrix

/-- One period of a translation-invariant matrix-product family. -/
noncomputable def FourLevelU1MPS.amplitude {D : ℕ}
    (A : Fin 4 → Matrix (Fin D) (Fin D) ℂ) (N : ℕ) (w : Fin N → Fin 4) : ℂ :=
  (List.ofFn (fun i => A (w i))).prod.trace

/-- The one-site transformation in the unitary eigenbasis of the generator. -/
noncomputable def FourLevelU1MPS.oneSite
    (W : Matrix.unitaryGroup (Fin 4) ℂ) (charges : Fin 4 → ℝ) (φ : ℝ) :
    Matrix (Fin 4) (Fin 4) ℂ :=
  Unitary.conjStarAlgAut ℂ (Matrix (Fin 4) (Fin 4) ℂ) W
    (Matrix.diagonal (fun k => Complex.exp (φ * charges k * Complex.I)))

/-- The matrix of the tensor power of a one-site transformation. -/
noncomputable def FourLevelU1MPS.tensorPower (u : Matrix (Fin 4) (Fin 4) ℂ) (N : ℕ) :
    Matrix (Fin N → Fin 4) (Fin N → Fin 4) ℂ :=
  fun v w => ∏ i, u (v i) (w i)

/-- Symmetry of every positive-length amplitude vector up to a phase. -/
def FourLevelU1MPS.isSymmetric {D : ℕ} (A : Fin 4 → Matrix (Fin D) (Fin D) ℂ)
    (W : Matrix.unitaryGroup (Fin 4) ℂ) (charges : Fin 4 → ℝ) : Prop :=
  ∀ (φ : ℝ) (N : ℕ), 0 < N → ∃ θ : ℝ,
    (FourLevelU1MPS.tensorPower (FourLevelU1MPS.oneSite W charges φ) N).mulVec
        (FourLevelU1MPS.amplitude A N) =
      fun w => Complex.exp (θ * Complex.I) * FourLevelU1MPS.amplitude A N w

/-- Injectivity of the boundary-to-state trace map at some block length. -/
def FourLevelU1MPS.isInjective {D : ℕ} (A : Fin 4 → Matrix (Fin D) (Fin D) ℂ) : Prop :=
  ∃ n, Function.Injective (fun X : Matrix (Fin D) (Fin D) ℂ =>
    fun w : Fin n → Fin 4 => (X * (List.ofFn (fun i => A (w i))).prod).trace)

/-- The proposed obstruction in the general-generator reading of the four-level question. -/
def wishpool_target_prop : Prop :=
  ∀ (D : ℕ) (A : Fin 4 → Matrix (Fin D) (Fin D) ℂ)
    (W : Matrix.unitaryGroup (Fin 4) ℂ) (charges : Fin 4 → ℝ),
    (∀ k, A k ≠ 0) → (∑ k, A k * star (A k)) = 1 →
    (∀ k, charges k ≠ 0) → (∃ k l, charges k ≠ charges l) →
    FourLevelU1MPS.isSymmetric A W charges → ¬ FourLevelU1MPS.isInjective A
