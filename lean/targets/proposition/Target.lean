import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n m r : ℕ), 4 ≤ n → 4 ≤ m → 1 ≤ r →
    ∀ (M : Fin n → Fin m → ℝ) (u : Fin n → Fin r → ℝ) (v : Fin m → Fin r → ℝ),
      (∀ x : Fin n, Finset.sum Finset.univ (fun i : Fin r => (u x i) ^ 2) = 1) →
      (∀ y : Fin m, Finset.sum Finset.univ (fun i : Fin r => (v y i) ^ 2) = 1) →
      let sign : Bool → ℝ := fun b => if b = true then 1 else -1
      let classicalBound : ℝ :=
        sSup (Set.range (fun signs : (Fin n → Bool) × (Fin m → Bool) =>
          Finset.sum Finset.univ (fun x : Fin n =>
            Finset.sum Finset.univ (fun y : Fin m =>
              M x y * sign (signs.1 x) * sign (signs.2 y)))))
      let entry : Fin r → Fin r → ℝ := fun i j =>
        Finset.sum Finset.univ (fun x : Fin n =>
          Finset.sum Finset.univ (fun y : Fin m => M x y * u x i * v y j))
      Real.sqrt (Finset.sum Finset.univ (fun i : Fin r =>
        Finset.sum Finset.univ (fun j : Fin r => (entry i j) ^ 2))) ≤ classicalBound
