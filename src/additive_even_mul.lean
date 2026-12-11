import Mathlib.Algebra.Group.Even
import Mathlib.Tactic

example {R : Type} [Distrib R] (m n : R): (h : Even n) -> Even (m * n) := by
    intro hn
    obtain ⟨k, hk⟩ := hn
    use m * k
    rw [hk]
    rw [left_distrib]
