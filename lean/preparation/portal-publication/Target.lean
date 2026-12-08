import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Rank

open scoped BigOperators ComplexOrder

/-- A density matrix is positive semidefinite and has trace one. -/
def SedlakAncillaFree.IsDensity {x : Type} [Fintype x] (ρ : Matrix x x ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- A tester has positive effects summing to the output identity tensored with a density matrix. -/
def SedlakAncillaFree.IsTester {y x j : Type} [Fintype y] [DecidableEq y]
    [Fintype x] [Fintype j] (a : j → Matrix (y × x) (y × x) ℂ) : Prop :=
  (∀ u, (a u).PosSemidef) ∧
    ∃ σ : Matrix x x ℂ, IsDensity σ ∧ ∑ u, a u = Matrix.kronecker 1 σ

/-- With separate tester noises, the two mixtures are marginals of one joint tester. -/
def SedlakAncillaFree.TesterCompatibleAt {y x j k : Type} [Fintype y] [DecidableEq y]
    [Fintype x] [Fintype j] [Fintype k] (weight : ℝ)
    (a : j → Matrix (y × x) (y × x) ℂ) (b : k → Matrix (y × x) (y × x) ℂ) : Prop :=
  ∃ (e : j → Matrix (y × x) (y × x) ℂ) (f : k → Matrix (y × x) (y × x) ℂ)
    (c : j × k → Matrix (y × x) (y × x) ℂ),
    IsTester e ∧ IsTester f ∧ IsTester c ∧
      (∀ u, ∑ v, c (u, v) = (1 - weight) • a u + weight • e u) ∧
      (∀ v, ∑ u, c (u, v) = (1 - weight) • b v + weight • f v)

/-- The infimum of the feasible tester noise weights in the unit interval. -/
noncomputable def SedlakAncillaFree.testerRobustness {y x j k : Type} [Fintype y] [DecidableEq y]
    [Fintype x] [Fintype j] [Fintype k]
    (a : j → Matrix (y × x) (y × x) ℂ) (b : k → Matrix (y × x) (y × x) ℂ) : ℝ :=
  sInf {weight : ℝ | 0 ≤ weight ∧ weight ≤ 1 ∧ TesterCompatibleAt weight a b}

/-- With separate POVM noises, the two mixtures are marginals of one joint POVM. -/
def SedlakAncillaFree.POVMCompatibleAt {z j k : Type} [Fintype z] [DecidableEq z]
    [Fintype j] [Fintype k] (weight : ℝ)
    (p : j → Matrix z z ℂ) (q : k → Matrix z z ℂ) : Prop :=
  ∃ (e : j → Matrix z z ℂ) (f : k → Matrix z z ℂ) (g : j × k → Matrix z z ℂ),
    ((∀ u, (e u).PosSemidef) ∧ ∑ u, e u = 1) ∧
    ((∀ v, (f v).PosSemidef) ∧ ∑ v, f v = 1) ∧
    ((∀ uv, (g uv).PosSemidef) ∧ ∑ uv, g uv = 1) ∧
      (∀ u, ∑ v, g (u, v) = (1 - weight) • p u + weight • e u) ∧
      (∀ v, ∑ u, g (u, v) = (1 - weight) • q v + weight • f v)

/-- The infimum of the feasible POVM noise weights in the unit interval. -/
noncomputable def SedlakAncillaFree.povmRobustness {z j k : Type} [Fintype z] [DecidableEq z]
    [Fintype j] [Fintype k] (p : j → Matrix z z ℂ) (q : k → Matrix z z ℂ) : ℝ :=
  sInf {weight : ℝ | 0 ≤ weight ∧ weight ≤ 1 ∧ POVMCompatibleAt weight p q}

open SedlakAncillaFree

/-- The equality from VI.C for ancilla-free testers with a common normalization state. -/
def wishpool_target_prop : Prop :=
  ∀ (y x j k : Type) [Fintype y] [DecidableEq y] [Fintype x] [DecidableEq x]
    [Fintype j] [DecidableEq j] [Fintype k] [DecidableEq k]
    [Nonempty y] [Nonempty x] [Nonempty j] [Nonempty k]
    (ρ : Matrix x x ℂ) (m : j → Matrix y y ℂ) (n : k → Matrix y y ℂ),
    IsDensity ρ → ((∀ u, (m u).PosSemidef) ∧ ∑ u, m u = 1) →
    ((∀ v, (n v).PosSemidef) ∧ ∑ v, n v = 1) →
      testerRobustness (fun u => Matrix.kronecker (m u) ρ)
        (fun v => Matrix.kronecker (n v) ρ) =
      povmRobustness (fun u => Matrix.kronecker (m u)
        (1 : Matrix (Fin ρ.rank) (Fin ρ.rank) ℂ))
        (fun v => Matrix.kronecker (n v) (1 : Matrix (Fin ρ.rank) (Fin ρ.rank) ℂ))
