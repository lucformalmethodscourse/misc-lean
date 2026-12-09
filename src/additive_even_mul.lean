import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic

def AdditiveEven {R : Type} [Add R] (a : R) : Prop := ∃ k, a = k + k

example {R : Type} [Distrib R] (m n : R): (h : AdditiveEven n) -> AdditiveEven (m * n) := by
    intro hn
    obtain ⟨k, hk⟩ := hn
    use m * k
    rw [hk]
    rw [left_distrib]
