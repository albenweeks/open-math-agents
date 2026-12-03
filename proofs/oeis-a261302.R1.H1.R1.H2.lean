import OMAReductions.R_oeis_a261302_R1_H1_R1

-- Step oeis-a261302.R1.H1.R1.H2: hypothesis H2 of reduction oeis-a261302.R1.H1.R1
-- Credit: @albenweeks
-- H2 := ∀ n : ℕ, 1 ≤ n → 0 < a n →     2 * a (n + 1) + (2 * (n + 1) + 1) =       2 * a n + (2 * n + 1) - 2 * (Nat.gcd (a n) (2 * n + 1) - 1)

theorem OMA.solution : OMA.R_oeis_a261302_R1_H1_R1.H2 :=
  OMA.R_oeis_a261302_R1.candidate_step

