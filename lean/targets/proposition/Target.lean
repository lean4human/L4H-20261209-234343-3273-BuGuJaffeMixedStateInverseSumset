import Mathlib

/- The matrix definitions and proposition are adapted from TrureTuring
(Apache-2.0) at b253d330cf4d798996da941c53ba792e34f46e40. -/

open Matrix Finset
open scoped BigOperators ComplexOrder Kronecker MatrixOrder

open scoped CStarAlgebra in
/-- A positive semidefinite complex matrix of trace one. -/
def BuGuJaffeMixedState.DensityState (n : Type*) [Fintype n] [DecidableEq n] :=
  {rho : CStarMatrix n n ℂ // 0 ≤ rho ∧ Matrix.trace rho = 1}

open scoped CStarAlgebra in
/-- The von Neumann entropy in nats. -/
noncomputable def BuGuJaffeMixedState.vonNeumannEntropy
    {n : Type*} [Fintype n] [DecidableEq n] (rho : BuGuJaffeMixedState.DensityState n) : ℝ :=
  -(Matrix.trace (rho.1 * CFC.log rho.1)).re

open scoped CStarAlgebra in
/-- The quantum relative-entropy trace expression. -/
noncomputable def BuGuJaffeMixedState.quantumRelativeEntropy
    {n : Type*} [Fintype n] [DecidableEq n]
    (rho sigma : BuGuJaffeMixedState.DensityState n) : ℝ :=
  (Matrix.trace (rho.1 * (CFC.log rho.1 - CFC.log sigma.1))).re

/-- The primitive root for the cyclic computational basis. -/
noncomputable def BuGuJaffeMixedState.windowRoot (d : ℕ) : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / d)

open BuGuJaffeMixedState
open scoped Matrix.Norms.L2Operator

/-- The clock operator in the computational basis. -/
noncomputable def BuGuJaffeMixedState.clockMatrix (d : ℕ) : Matrix (ZMod d) (ZMod d) ℂ :=
  Matrix.diagonal (fun i => windowRoot d ^ i.val)

/-- The shift operator sends the basis vector at level `j` to level `j + 1`. -/
def BuGuJaffeMixedState.shiftMatrix (d : ℕ) [NeZero d] : Matrix (ZMod d) (ZMod d) ℂ :=
  Matrix.circulant (fun i => if i = 1 then 1 else 0)

/-- The source's Weyl operator for odd prime dimension. -/
noncomputable def BuGuJaffeMixedState.weyl (d : ℕ) [NeZero d] (p q : ZMod d) :
    Matrix (ZMod d) (ZMod d) ℂ :=
  (windowRoot d ^ ((d + 1) / 2)) ^ (- (p * q)).val •
    (clockMatrix d ^ p.val * shiftMatrix d ^ q.val)

/-- The characteristic function evaluated using the negative Weyl argument. -/
noncomputable def BuGuJaffeMixedState.charFun {d : ℕ} [NeZero d]
    (ρ : Matrix (ZMod d) (ZMod d) ℂ) (x : ZMod d × ZMod d) : ℂ :=
  trace (ρ * weyl d (-x.1) (-x.2))

/-- Reconstruct the mean state from the characteristic coefficients of modulus one. -/
noncomputable def BuGuJaffeMixedState.meanState {d : ℕ} [NeZero d]
    (ρ : Matrix (ZMod d) (ZMod d) ℂ) : Matrix (ZMod d) (ZMod d) ℂ :=
  (d : ℂ)⁻¹ • ∑ x ∈ univ.filter (fun x => ‖charFun ρ x‖ = 1),
    charFun ρ x • weyl d x.1 x.2

/-- The matrix rank of the mean state. -/
noncomputable def BuGuJaffeMixedState.meanRank {d : ℕ} [NeZero d]
    (ρ : Matrix (ZMod d) (ZMod d) ℂ) : ℕ :=
  (meanState ρ).rank

/-- The magic gap with the source's convention for the empty set. -/
noncomputable def BuGuJaffeMixedState.magicGap {d : ℕ} [NeZero d]
    (ρ : Matrix (ZMod d) (ZMod d) ℂ) : ℝ :=
  let a := univ.filter (fun x => charFun ρ x ≠ 0 ∧ ‖charFun ρ x‖ ≠ 1)
  if h : a.Nonempty then 1 - a.sup' h (fun x => ‖charFun ρ x‖) else 0

/-- The factor lambda in equation (58). -/
noncomputable def BuGuJaffeMixedState.gapFactor {d : ℕ} [NeZero d]
    (ρ : Matrix (ZMod d) (ZMod d) ℂ) : ℝ :=
  (1 - magicGap ρ) ^ 2

/-- The trace of the square of a density matrix. -/
noncomputable def BuGuJaffeMixedState.purity {d : ℕ} [NeZero d]
    (ρ : Matrix (ZMod d) (ZMod d) ℂ) : ℝ :=
  (trace (ρ * ρ)).re

/-- The partial trace over the right factor in the product basis. -/
noncomputable def BuGuJaffeMixedState.partialTraceRight {A B : Type*} [Fintype B]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun a c => ∑ b, joint (a, b) (c, b)

/-- Quantum convolution for the admissible parameters of Definition 10. -/
noncomputable def BuGuJaffeMixedState.convolution {d : ℕ} [NeZero d] (s t : ZMod d)
    (ρ σ : Matrix (ZMod d) (ZMod d) ℂ) : Matrix (ZMod d) (ZMod d) ℂ :=
  let u : Matrix (ZMod d × ZMod d) (ZMod d × ZMod d) ℂ :=
    fun a b => if a = (s * b.1 + t * b.2, -t * b.1 + s * b.2) then 1 else 0
  partialTraceRight (u * (ρ ⊗ₖ σ) * uᴴ)

/-- Equation (58) in Remark 45 for one qudit with a positive denominator. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [NeZero d], d.Prime → ∀ (s t : ZMod d),
    s ≠ 0 → t ≠ 0 → s ^ 2 + t ^ 2 = 1 →
    ∀ (ρ σ τ : DensityState (ZMod d)) (c : ℝ),
      σ.1 = CStarMatrix.ofMatrix (meanState ρ.1) →
      τ.1 = CStarMatrix.ofMatrix (convolution s t ρ.1 ρ.1) →
      let δ := Real.exp (vonNeumannEntropy τ - vonNeumannEntropy ρ)
      let r := (meanRank ρ.1 : ℝ)
      let l := gapFactor ρ.1
      1 < δ → δ ≤ c → 0 < 1 + l * (r * purity ρ.1 - 1) →
      0 < Real.log r - Real.log (1 + l * (r * purity ρ.1 - 1)) →
      quantumRelativeEntropy ρ σ ≤
        Real.log r / (Real.log r - Real.log (1 + l * (r * purity ρ.1 - 1))) * Real.log c
