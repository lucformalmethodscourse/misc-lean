import Mathlib.Tactic

-- objective: prove this familiar conjecture with the weakest possible assumptions:
-- R is a (left-)distributive bimagma
example {R : Type} [Distrib R] (m n : R): Even n -> Even (m * n) := by
  -- assume premise
  intro hn
  -- unpack evenness of n by obtaining witness k
  obtain ⟨k, hk⟩ := hn
  -- unpack evenness in conclusion by providing witness
  use m * k
  -- use hk to eliminate n in goal
  rw [hk]
  -- prove equality in goal using distributive law
  rw [left_distrib]
