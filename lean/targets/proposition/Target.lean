import Mathlib

open scoped BigOperators

/-- Position at time t, computed by summing the signed coordinate steps before t. -/
private def walkVertex {d n : ℕ} (word : Fin n → Fin d × Bool)
    (t : Fin (n + 1)) (j : Fin d) : ℤ :=
  ∑ i : Fin n,
    if i.val < t.val ∧ (word i).1 = j then
      if (word i).2 then (1 : ℤ) else -1
    else 0

/-- The admissible words have distinct positions at every time from zero to n. -/
private noncomputable def selfAvoidingWords (d n : ℕ) :
    Finset (Fin n → Fin d × Bool) := by
  classical
  exact Finset.univ.filter fun word => Function.Injective (walkVertex word)

private noncomputable def endpointDistance {d n : ℕ}
    (word : Fin n → Fin d × Bool) : ℝ :=
  Real.sqrt (∑ j : Fin d, (↑(walkVertex word (Fin.last n) j) : ℝ) ^ 2)

/-- The uniform mean over walks. A straight walk makes the denominator positive for d > 0. -/
private noncomputable def expectedEndpointDistance (d n : ℕ) : ℝ :=
  let walks := selfAvoidingWords d n
  (∑ word ∈ walks, endpointDistance word) / (walks.card : ℝ)

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 3 ≤ d →
    ∃ C : ℝ, 0 < C ∧
      ∃ N : ℕ, 0 < N ∧ ∀ n : ℕ, N ≤ n →
        expectedEndpointDistance d n < C * Real.sqrt (n : ℝ)
