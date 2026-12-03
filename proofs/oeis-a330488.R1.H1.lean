import OMAReductions.R_oeis_a330488_R1

private abbrev Avoids (p q : ℕ) :=
  0 < q ∧ ¬ p ∣ q ∧ ¬ p ∣ (18*q-1) ∧ ¬ p ∣ (18*q+1) ∧ ¬ p ∣ (37*q+8)

-- At q = 1 the four values are 1, 17, 19, and 45.
-- The small primes dividing one of these values are covered by q = 2 or 4.
private theorem small : ∀ p : Fin 46, p.val.Prime →
    Avoids p.val 1 ∨ Avoids p.val 2 ∨ Avoids p.val 4 := by decide +kernel

theorem OMA.solution : OMA.R_oeis_a330488_R1.H1 := by
  intro p hp
  by_cases h : p < 46
  · rcases small ⟨p,h⟩ hp with h₁ | h₂ | h₄
    · exact ⟨1,h₁⟩
    · exact ⟨2,h₂⟩
    · exact ⟨4,h₄⟩
  · refine ⟨1, by decide, ?_, ?_, ?_, ?_⟩ <;>
      apply Nat.not_dvd_of_pos_of_lt <;> omega
