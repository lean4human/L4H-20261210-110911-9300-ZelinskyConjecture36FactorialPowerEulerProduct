import Mathlib

open scoped BigOperators Topology

def wishpool_target_prop : Prop :=
  Filter.Tendsto
    (fun n : ℕ =>
      ∏ p ∈ (n.factorial ^ n + 1).primeFactors, (p : ℝ) / ((p : ℝ) - 1))
    Filter.atTop (𝓝 (1 : ℝ))
