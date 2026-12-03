import OMAReductions.R_oeis_a033502_R1
import Mathlib

namespace HigherPowerExceptions

-- From 128 onwards doubling dominates one increment of this fifth-degree polynomial.
private theorem exponential (j : ℕ) :
    252 * 64^5 * (128+j)^5 < 2^(128+j) := by
  induction j with
  | zero => decide +kernel
  | succ j ih =>
    have growth : (128+j+1)^5 ≤ 2*(128+j)^5 := by
      nlinarith only [Nat.zero_le j, Nat.zero_le (j^2), Nat.zero_le (j^3),
        Nat.zero_le (j^4), Nat.zero_le (j^5)]
    rw [Nat.add_succ, pow_succ (2:ℕ)]
    calc
      252 * 64^5 * (128+j+1)^5 ≤ 252 * 64^5 * (2*(128+j)^5) := Nat.mul_le_mul_left _ growth
      _ = (252 * 64^5 * (128+j)^5)*2 := by ring
      _ < 2^(128+j)*2 := Nat.mul_lt_mul_of_pos_right ih (by decide)

private theorem cutoff {T : ℕ} (ht : 4096 ≤ T) : 252*T^5 < 2^(T/32) := by
  have h := exponential (T/32-128)
  rw [show 128+(T/32-128)=T/32 by omega] at h
  have hle : T ≤ 64*(T/32) := by omega
  calc
    252*T^5 ≤ 252*(64*(T/32))^5 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hle _)
    _ = 252*64^5*(T/32)^5 := by ring
    _ < 2^(T/32) := h

private def rectangle (T : ℕ) := Finset.range (4*T) ×ˢ Finset.range (T/32)
private def projected (T d : ℕ) := (rectangle T).image (fun v => v.1^v.2/d)

private theorem image_size (T d : ℕ) : (projected T d).card ≤ 4*T*(T/32) := by
  exact Finset.card_image_le.trans (by simp [rectangle])

theorem solution : OMA.R_oeis_a033502_R1.H2 := by
  classical
  refine ⟨4096,fun T ht => ?_⟩
  let X := (Finset.range (T^5)).filter fun n => ∃ p e : ℕ, 2 ≤ p ∧ 5 ≤ e ∧
    (p^e = 6*(14*n+13)+1 ∨ p^e = 12*(14*n+13)+1 ∨ p^e = 18*(14*n+13)+1)
  change 2*X.card ≤ T^2
  have cover : X ⊆ projected T 84 ∪ projected T 168 ∪ projected T 252 := by
    intro n hn
    obtain ⟨hn, p,e,hp,he,hs⟩ := Finset.mem_filter.mp hn
    have hn' := Finset.mem_range.mp hn
    have hval : p^e ≤ 252*T^5 := by rcases hs with h|h|h <;> omega
    have hexp : e < T/32 := by
      by_contra! h
      have h₁ := Nat.pow_le_pow_right (by decide : 0 < 2) h
      have h₂ := Nat.pow_le_pow_left hp e
      have := cutoff ht
      omega
    have hbase : p < 4*T := by
      by_contra! h
      have h₁ := Nat.pow_le_pow_left h 5
      have h₂ := Nat.pow_le_pow_right (by omega : 0<p) he
      rw [mul_pow] at h₁
      have hT : 0 < T^5 := pow_pos (by omega) _
      norm_num at h₁
      omega
    have hpair : (p,e) ∈ rectangle T := Finset.mem_product.mpr
      ⟨Finset.mem_range.mpr hbase,Finset.mem_range.mpr hexp⟩
    have lift (d : ℕ) (hd : p^e/d=n) : n ∈ projected T d :=
      Finset.mem_image.mpr ⟨(p,e),hpair,hd⟩
    simp only [Finset.mem_union]
    rcases hs with h|h|h
    · exact Or.inl (Or.inl (lift 84 (by omega)))
    · exact Or.inl (Or.inr (lift 168 (by omega)))
    · exact Or.inr (lift 252 (by omega))
  have hX := Finset.card_le_card cover
  have h₁ := Finset.card_union_le (projected T 84) (projected T 168)
  have h₂ := Finset.card_union_le (projected T 84 ∪ projected T 168) (projected T 252)
  have hsum : X.card ≤ 3*(4*T*(T/32)) := by
    have ha := image_size T 84
    have hb := image_size T 168
    have hc := image_size T 252
    omega
  have hprod := Nat.mul_le_mul_left T (Nat.mul_div_le T 32)
  nlinarith only [hsum,hprod,Nat.zero_le (T*(T/32))]

end HigherPowerExceptions
theorem OMA.solution : OMA.R_oeis_a033502_R1.H2 := HigherPowerExceptions.solution
