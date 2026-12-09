import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

/-- Complex linear maps between matrix algebras. -/
abbrev ChitambarCV.MatrixMap (A B R : Type*) [Semiring R] :=
  Matrix A A R →ₗ[R] Matrix B B R

/-- Tensor product of linear matrix maps, using the standard matrix-unit bases.
Adapted from Alex Meiburg, Physlib (Apache-2.0), as recorded in
TrureTuring's FiniteKrausChannel.lean at the cited fixed revision. -/
noncomputable def ChitambarCV.kron {A B C D R : Type*}
    [Fintype A] [DecidableEq A] [Fintype B] [Fintype C] [Fintype D] [DecidableEq C]
    [CommSemiring R] (M₁ : ChitambarCV.MatrixMap A B R)
    (M₂ : ChitambarCV.MatrixMap C D R) :
    ChitambarCV.MatrixMap (A × C) (B × D) R :=
  let h₁ := (LinearMap.toMatrix
      (Module.Basis.tensorProduct (Matrix.stdBasis R A A) (Matrix.stdBasis R C C))
      (Module.Basis.tensorProduct (Matrix.stdBasis R B B) (Matrix.stdBasis R D D)))
    (TensorProduct.map M₁ M₂)
  let r₁ := Equiv.prodProdProdComm B B D D
  let r₂ := Equiv.prodProdProdComm A A C C
  let h₂ := Matrix.reindex r₁ r₂ h₁
  Matrix.toLin (Matrix.stdBasis R (A × C) (A × C))
    (Matrix.stdBasis R (B × D) (B × D)) h₂

/-- Complete positivity and trace preservation. -/
def ChitambarCV.IsChannel {a b : ℕ} (N : ChitambarCV.MatrixMap (Fin a) (Fin b) ℂ) : Prop :=
  (∀ (n : ℕ) (X : Matrix (Fin a × Fin n) (Fin a × Fin n) ℂ),
    X.PosSemidef →
      (ChitambarCV.kron N (LinearMap.id : ChitambarCV.MatrixMap (Fin n) (Fin n) ℂ) X).PosSemidef) ∧
    ∀ X, trace (N X) = trace X

/-- Classical communication value, Eq. (1). -/
noncomputable def ChitambarCV.classicalCV {n n' : ℕ} (hn : 1 ≤ n)
    (P : Fin n' → Fin n → ℝ) : ℝ :=
  ∑ y, Finset.univ.sup' ⟨⟨0, hn⟩, Finset.mem_univ _⟩ (P y)

/-- Values of all finite state encodings and finite POVM decodings. -/
def ChitambarCV.commValues {a b : ℕ} (N : ChitambarCV.MatrixMap (Fin a) (Fin b) ℂ) : Set ℝ :=
  {v | ∃ (n n' : ℕ) (hn : 1 ≤ n), 1 ≤ n' ∧
    ∃ (ρ : Fin n → Matrix (Fin a) (Fin a) ℂ)
      (M : Fin n' → Matrix (Fin b) (Fin b) ℂ),
      (∀ x, (ρ x).PosSemidef ∧ trace (ρ x) = 1) ∧
      (∀ y, (M y).PosSemidef) ∧ ∑ y, M y = 1 ∧
      v = ChitambarCV.classicalCV hn (fun y x => (trace (M y * N (ρ x))).re)}

/-- Operational communication value, Definition 1. -/
noncomputable def ChitambarCV.commValue {a b : ℕ}
    (N : ChitambarCV.MatrixMap (Fin a) (Fin b) ℂ) : ℝ :=
  sSup (ChitambarCV.commValues N)

/-- Values over all finite shared states, local encoding channels and joint POVMs. -/
def ChitambarCV.eaCommValues {a b : ℕ} (N : ChitambarCV.MatrixMap (Fin a) (Fin b) ℂ) : Set ℝ :=
  {v | ∃ (a' b' n n' : ℕ) (hn : 1 ≤ n), 1 ≤ n' ∧
    ∃ (φ : Matrix (Fin a' × Fin b') (Fin a' × Fin b') ℂ)
      (E : Fin n → ChitambarCV.MatrixMap (Fin a') (Fin a) ℂ)
      (M : Fin n' → Matrix (Fin b × Fin b') (Fin b × Fin b') ℂ),
      (φ.PosSemidef ∧ trace φ = 1) ∧ (∀ x, ChitambarCV.IsChannel (E x)) ∧
      (∀ y, (M y).PosSemidef) ∧ ∑ y, M y = 1 ∧
      v = ChitambarCV.classicalCV hn (fun y x =>
        (trace (M y * ChitambarCV.kron (N ∘ₗ E x)
          (LinearMap.id : ChitambarCV.MatrixMap (Fin b') (Fin b') ℂ) φ)).re)}

/-- Entanglement-assisted communication value, Definition 3. -/
noncomputable def ChitambarCV.eaCommValue {a b : ℕ}
    (N : ChitambarCV.MatrixMap (Fin a) (Fin b) ℂ) : ℝ :=
  sSup (ChitambarCV.eaCommValues N)

/-- The unnumbered conjecture of Section VI, Eq. (100). -/
def wishpool_target_prop : Prop :=
  ∀ (a b : ℕ), 1 ≤ a → 1 ≤ b → ∀ N : ChitambarCV.MatrixMap (Fin a) (Fin b) ℂ,
    ChitambarCV.IsChannel N → ChitambarCV.eaCommValue N ≤ (b : ℝ) * ChitambarCV.commValue N
