import Mathlib

open scoped BigOperators Matrix Matrix.Norms.L2Operator ComplexOrder

/-- Each effect is positive semidefinite and the effects sum to the identity. -/
def maxCoherenceIsPOVM {n d : Nat}
    (A : Fin n → Matrix (Fin d) (Fin d) Complex) : Prop :=
  (∀ x, (A x).PosSemidef) ∧ ∑ x, A x = 1

/-- Incoherent POVMs have diagonal effects in the coordinate basis. -/
def maxCoherenceIsIncoherent {n d : Nat}
    (B : Fin n → Matrix (Fin d) (Fin d) Complex) : Prop :=
  maxCoherenceIsPOVM B ∧ ∀ x, (B x).IsDiag

/-- The distance uses the operator norm induced by the Euclidean vector norm. -/
noncomputable def maxCoherenceSpectralDistance {n d : Nat}
    (A B : Fin n → Matrix (Fin d) (Fin d) Complex) : Real :=
  (1 / 2) * ∑ x, ‖A x - B x‖

noncomputable def maxCoherenceFixedBasis {n d : Nat}
    (A : Fin n → Matrix (Fin d) (Fin d) Complex) : Real :=
  sInf {r | ∃ B, maxCoherenceIsIncoherent B ∧ r = maxCoherenceSpectralDistance A B}

noncomputable def maxCoherenceOptimized {n d : Nat}
    (A : Fin n → Matrix (Fin d) (Fin d) Complex) : Real :=
  sSup {r | ∃ U ∈ Matrix.unitaryGroup (Fin d) Complex,
    r = maxCoherenceFixedBasis (fun x => star U * A x * U)}

/-- Finite Kraus representation of a completely positive unital map. -/
def maxCoherenceIsCPUnitalDual {d e : Nat}
    (Phi : Matrix (Fin d) (Fin d) Complex → Matrix (Fin e) (Fin e) Complex) : Prop :=
  ∃ (k : Nat) (K : Fin k → Matrix (Fin d) (Fin e) Complex),
    ∑ j, (K j)ᴴ * K j = 1 ∧ ∀ X, Phi X = ∑ j, (K j)ᴴ * X * K j

/-- Spectral-distance maximal coherence is monotone under every fuzzifying operation. -/
def wishpool_target_prop : Prop :=
  ∀ (d e n : Nat) (A : Fin n → Matrix (Fin d) (Fin d) Complex)
    (Phi : Matrix (Fin d) (Fin d) Complex → Matrix (Fin e) (Fin e) Complex)
    (alpha : Real) (q : Fin n → Real),
    2 < n → maxCoherenceIsPOVM A → maxCoherenceIsCPUnitalDual Phi →
    0 ≤ alpha → alpha ≤ 1 → (∀ x, 0 ≤ q x) → ∑ x, q x = 1 →
    maxCoherenceOptimized (fun x => (alpha : Complex) • Phi (A x) +
      (((1 - alpha) * q x : Real) : Complex) • (1 : Matrix (Fin e) (Fin e) Complex)) ≤
      maxCoherenceOptimized A
