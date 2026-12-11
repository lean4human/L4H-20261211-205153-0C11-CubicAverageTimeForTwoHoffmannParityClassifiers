import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (bound : ℝ) (threshold : ℕ), 0 < bound ∧
    ∀ (n : ℕ) [NeZero n], Odd n → threshold ≤ n →
      ∀ useRightNeighbor : Bool,
        let step (x : Fin n → Bool) (i : Fin n) : Fin n → Bool :=
          let left := x (i - 1)
          let center := x i
          let right := x (i + 1)
          let farRight := x (i + 2)
          if (center == right) &&
              ((left != center) || (useRightNeighbor && (right != farRight))) then
            fun j => if j = i ∨ j = i + 1 then !x j else x j
          else x
        let live (x : Fin n → Bool) : ℚ :=
          if ∀ i : Fin n, x i = x 0 then 0 else 1
        let survival : ℕ → (Fin n → Bool) → ℚ :=
          Nat.rec (motive := fun _ => (Fin n → Bool) → ℚ) live
            (fun _ previous x =>
              (Finset.sum Finset.univ (fun i : Fin n => previous (step x i))) / (n : ℚ))
        let mean : ENNReal :=
          tsum (fun t : ℕ =>
            ENNReal.ofReal
              ((Finset.sum Finset.univ (fun x : Fin n → Bool => (survival t x : ℝ))) /
                (2 : ℝ) ^ n))
        mean ≤ ENNReal.ofReal (bound * (n : ℝ) ^ 3)
