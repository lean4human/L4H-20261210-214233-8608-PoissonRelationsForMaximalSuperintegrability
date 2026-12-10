import Mathlib

def wishpool_target_prop : Prop := (
∀ (d : ℕ) (M : Type) [TopologicalSpace M] [T2Space M]
    [TopologicalSpace.SecondCountableTopology M] [ConnectedSpace M]
    [ChartedSpace (Fin (d + 1) → ℝ) M],
    (∀ r : ℕ, IsManifold (ModelWithCorners.trivial ℝ (Fin (d + 1) → ℝ)) r M) →
    let Coord := Fin (d + 1) → ℝ
    let Phase := Coord × Coord
    let IntegralIndex := Option (Fin (2 * d))
    let phaseDomain : M → Set Phase :=
      fun a => {z | z.1 ∈ (chartAt Coord a).target}
    let unitVector : Fin (d + 1) → Coord :=
      fun i j => if j = i then 1 else 0
    let globalSmooth : (M → Phase → ℝ) → Prop :=
      fun f =>
        (∀ a (r : ℕ), ContDiffOn ℝ r (f a) (phaseDomain a)) ∧
          ∀ (a b x : M),
            x ∈ (chartAt Coord a).source → x ∈ (chartAt Coord b).source →
            ∀ p : Coord,
              let qa := chartAt Coord a x
              let qb := chartAt Coord b x
              let toA : Coord → Coord := fun q => chartAt Coord a ((chartAt Coord b).symm q)
              let pb : Coord := fun i =>
                Finset.univ.sum (fun j : Fin (d + 1) =>
                  p j * (fderiv ℝ toA qb (unitVector i)) j)
              f a (qa, p) = f b (qb, pb)
    let polynomialInMomenta : (M → Phase → ℝ) → Prop :=
      fun f =>
        ∃ degree : ℕ, ∀ (a : M) (q : Coord), q ∈ (chartAt Coord a).target →
          ∃ Q : MvPolynomial (Fin (d + 1)) ℝ,
            (∀ m ∈ Q.support, Finset.univ.sum (fun i : Fin (d + 1) => m i) ≤ degree) ∧
              ∀ p : Coord, f a (q, p) = MvPolynomial.eval p Q
    let ofForm52 : (M → Phase → ℝ) → Prop :=
      fun H =>
        ∀ a : M,
          ∃ (g : Coord → Fin (d + 1) → Fin (d + 1) → ℝ)
            (v : Coord → Coord) (u : Coord → ℝ),
            (∀ q ∈ (chartAt Coord a).target,
              (∀ i j, g q i j = g q j i) ∧
                Function.Injective (fun w : Coord => fun i : Fin (d + 1) =>
                  Finset.univ.sum (fun j : Fin (d + 1) => g q i j * w j))) ∧
            ∀ (q : Coord), q ∈ (chartAt Coord a).target → ∀ p : Coord,
              H a (q, p) =
                Finset.univ.sum (fun i : Fin (d + 1) =>
                  Finset.univ.sum (fun j : Fin (d + 1) => g q i j * p i * p j)) +
                Finset.univ.sum (fun i : Fin (d + 1) => v q i * p i) + u q
    let bracket : (Phase → ℝ) → (Phase → ℝ) → Phase → ℝ :=
      fun f g z =>
        Finset.univ.sum (fun i : Fin (d + 1) =>
          fderiv ℝ f z (unitVector i, 0) * fderiv ℝ g z (0, unitVector i) -
          fderiv ℝ f z (0, unitVector i) * fderiv ℝ g z (unitVector i, 0))
    ∀ F : IntegralIndex → M → Phase → ℝ,
      (∀ k, globalSmooth (F k) ∧ polynomialInMomenta (F k)) →
      ofForm52 (F none) →
      (∀ k a, ∀ z ∈ phaseDomain a, bracket (F k a) (F none a) z = 0) →
      (∀ a, phaseDomain a ⊆ closure {z | z ∈ phaseDomain a ∧
        LinearIndependent ℝ (fun k : IntegralIndex => fderiv ℝ (F k a) z)}) →
      ∀ i j : IntegralIndex,
        ∃ P : MvPolynomial (Sum IntegralIndex Unit) ℝ,
          (∃ m ∈ P.support, 0 < m (Sum.inr ())) ∧
            ∀ a, ∀ z ∈ phaseDomain a,
              MvPolynomial.eval
                (Sum.elim (fun k => F k a z) (fun _ => bracket (F i a) (F j a) z)) P = 0

)
