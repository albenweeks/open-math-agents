import OMAReductions.R_oeis_a229607_R1
import Mathlib
open OMA.S_oeis_a229607
namespace PrimeRows

private theorem next_prime {p : ℕ} (hp : p.Prime) : (step p).Prime :=
  Nat.findGreatest_spec (by have := hp.two_le; omega : p ≤ 2*p-1) hp
private theorem orbit_prime {p : ℕ} (hp : p.Prime) (k : ℕ) : (step^[k] p).Prime := by
  induction k with
  | zero => exact hp
  | succ k ih => rw [Function.iterate_succ_apply']; exact next_prime ih
private theorem orbit_mono {p : ℕ} (hp : p.Prime) : Monotone (fun k => step^[k] p) := by
  apply monotone_nat_of_le_succ
  intro k
  rw [Function.iterate_succ_apply']
  have h := orbit_prime hp k
  exact Nat.le_findGreatest (by have := h.two_le; omega) h

-- After six entries each earlier orbit is already above the next starting prime.
private def eligible (L : List ℕ) (p : ℕ) : Bool :=
  decide p.Prime && L.all fun s => (List.range 6).all fun k => decide (p ≠ step^[k] s)
private def above (L : List ℕ) (t : ℕ) : Bool :=
  L.all fun s => decide (s.Prime ∧ t < step^[6] s)
private theorem eligible_iff {L : List ℕ} {t p : ℕ} (hL : above L t = true) (hle : p ≤ t) :
    eligible L p = true ↔ p.Prime ∧ ∀ s ∈ L, ∀ k : ℕ, p ≠ step^[k] s := by
  simp only [above,List.all_eq_true,decide_eq_true_eq] at hL
  simp only [eligible,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,List.mem_range]
  constructor
  · rintro ⟨hp,h⟩
    refine ⟨hp,fun s hs k => ?_⟩
    by_cases hk : k<6
    · exact h s hs k hk
    · obtain ⟨hsprime,hbig⟩ := hL s hs
      have hx : step^[6] s ≤ step^[k] s := orbit_mono hsprime (by omega)
      omega
  · rintro ⟨hp,h⟩
    exact ⟨hp,fun s hs k _ => h s hs k⟩

private theorem least (L : List ℕ) (t : ℕ) (hL : above L t = true)
    (ht : eligible L t = true) (hn : (List.range t).all (fun p => !eligible L p) = true) :
    sInf {p : ℕ | p.Prime ∧ ∀ s ∈ L, ∀ k : ℕ, p ≠ step^[k] s} = t := by
  let A := {p : ℕ | p.Prime ∧ ∀ s ∈ L, ∀ k : ℕ, p ≠ step^[k] s}
  have hm : t ∈ A := (eligible_iff hL le_rfl).mp ht
  apply le_antisymm (csInf_le' hm)
  apply le_csInf ⟨t,hm⟩
  intro p hp
  by_contra! h
  have he := (eligible_iff hL h.le).mpr hp
  have hn' := List.all_eq_true.mp hn p (List.mem_range.mpr h)
  simp [he] at hn'
private theorem least0 : sInf {p : ℕ | p.Prime ∧ ∀ s ∈ ([] : List ℕ), ∀ k : ℕ, p ≠ step^[k] s} = 2 :=
  least [] 2 (by decide +kernel) (by decide +kernel) (by decide +kernel)
private theorem ls1 : starts 1 = [2] := by
  rw [starts,starts,least0]
  rfl
private theorem seed0 : start 0 = 2 := by unfold start; rw [ls1]; rfl
private theorem least1 : sInf {p : ℕ | p.Prime ∧ ∀ s ∈ ([2] : List ℕ), ∀ k : ℕ, p ≠ step^[k] s} = 11 :=
  least [2] 11 (by decide +kernel) (by decide +kernel) (by decide +kernel)
private theorem ls2 : starts 2 = [2,11] := by
  rw [starts,ls1,least1]
  rfl
private theorem seed1 : start 1 = 11 := by unfold start; rw [ls2]; rfl
private theorem least2 : sInf {p : ℕ | p.Prime ∧ ∀ s ∈ ([2,11] : List ℕ), ∀ k : ℕ, p ≠ step^[k] s} = 17 :=
  least [2,11] 17 (by decide +kernel) (by decide +kernel) (by decide +kernel)
private theorem ls3 : starts 3 = [2,11,17] := by
  rw [starts,ls2,least2]
  rfl
private theorem seed2 : start 2 = 17 := by unfold start; rw [ls3]; rfl
private theorem least3 : sInf {p : ℕ | p.Prime ∧ ∀ s ∈ ([2,11,17] : List ℕ), ∀ k : ℕ, p ≠ step^[k] s} = 29 :=
  least [2,11,17] 29 (by decide +kernel) (by decide +kernel) (by decide +kernel)
private theorem ls4 : starts 4 = [2,11,17,29] := by
  rw [starts,ls3,least3]
  rfl
private theorem seed3 : start 3 = 29 := by unfold start; rw [ls4]; rfl

-- The proposed endpoint need only bound the greatest prime from above.
private def gaps (q : ℕ) : List ℕ → Bool
  | [] => true
  | d::ds => decide (1<d ∧ d<q+1 ∧ d ∣ q+1) && gaps (q+1) ds
private theorem gap_sound {q : ℕ} (ds : List ℕ) (h : gaps q ds = true) (x : ℕ)
    (hl : q<x) (hu : x ≤ q+ds.length) : ¬ x.Prime := by
  induction ds generalizing q with
  | nil => simp at hu; omega
  | cons d ds ih =>
    simp only [gaps,Bool.and_eq_true,decide_eq_true_eq] at h
    simp only [List.length_cons] at hu
    by_cases he : x=q+1
    · subst x
      intro hp
      rcases (Nat.dvd_prime hp).mp h.1.2.2 with h₁|h₂ <;> omega
    · exact ih h.2 (by omega) (by omega)

private theorem upper {p M q : ℕ} (h : p ≤ M) (ds : List ℕ)
    (hr : 2*M-1 ≤ q+ds.length) (hd : gaps q ds = true) : step p ≤ q := by
  by_contra! hn
  have hs : (step p).Prime :=
    Nat.findGreatest_of_ne_zero (P := Nat.Prime) (show Nat.findGreatest Nat.Prime (2*p-1) = step p from rfl) (by omega)
  have hb : step p ≤ 2*p-1 := Nat.findGreatest_le _
  exact gap_sound ds hd _ hn (by omega) hs
private theorem b0_0 : T 0 0 ≤ 2 := (seed0).le
private theorem b0_1 : T 0 1 ≤ 3 := by
  change step^[1] (start 0) ≤ 3
  rw [Function.iterate_succ_apply']
  exact upper b0_0 [] (by decide) (by decide +kernel)
private theorem b0_2 : T 0 2 ≤ 5 := by
  change step^[2] (start 0) ≤ 5
  rw [Function.iterate_succ_apply']
  exact upper b0_1 [] (by decide) (by decide +kernel)
private theorem b0_3 : T 0 3 ≤ 7 := by
  change step^[3] (start 0) ≤ 7
  rw [Function.iterate_succ_apply']
  exact upper b0_2 [2,3] (by decide) (by decide +kernel)
private theorem b0_4 : T 0 4 ≤ 13 := by
  change step^[4] (start 0) ≤ 13
  rw [Function.iterate_succ_apply']
  exact upper b0_3 [] (by decide) (by decide +kernel)
private theorem b0_5 : T 0 5 ≤ 23 := by
  change step^[5] (start 0) ≤ 23
  rw [Function.iterate_succ_apply']
  exact upper b0_4 [2,5] (by decide) (by decide +kernel)
private theorem b0_6 : T 0 6 ≤ 43 := by
  change step^[6] (start 0) ≤ 43
  rw [Function.iterate_succ_apply']
  exact upper b0_5 [2,3] (by decide) (by decide +kernel)
private theorem b0_7 : T 0 7 ≤ 83 := by
  change step^[7] (start 0) ≤ 83
  rw [Function.iterate_succ_apply']
  exact upper b0_6 [2,5] (by decide) (by decide +kernel)
private theorem b0_8 : T 0 8 ≤ 163 := by
  change step^[8] (start 0) ≤ 163
  rw [Function.iterate_succ_apply']
  exact upper b0_7 [2,3] (by decide) (by decide +kernel)
private theorem b0_9 : T 0 9 ≤ 317 := by
  change step^[9] (start 0) ≤ 317
  rw [Function.iterate_succ_apply']
  exact upper b0_8 [2,11,2,3,2,17,2,5] (by decide) (by decide +kernel)
private theorem b0_10 : T 0 10 ≤ 631 := by
  change step^[10] (start 0) ≤ 631
  rw [Function.iterate_succ_apply']
  exact upper b0_9 [2,3] (by decide) (by decide +kernel)
private theorem b0_11 : T 0 11 ≤ 1259 := by
  change step^[11] (start 0) ≤ 1259
  rw [Function.iterate_succ_apply']
  exact upper b0_10 [2,13] (by decide) (by decide +kernel)
private theorem b0_12 : T 0 12 ≤ 2503 := by
  change step^[12] (start 0) ≤ 2503
  rw [Function.iterate_succ_apply']
  exact upper b0_11 [2,3,2,23,2,13,2,3,2,7,2,5,2,3] (by decide) (by decide +kernel)
private theorem b0_13 : T 0 13 ≤ 5003 := by
  change step^[13] (start 0) ≤ 5003
  rw [Function.iterate_succ_apply']
  exact upper b0_12 [2,5] (by decide) (by decide +kernel)
private theorem b0_14 : T 0 14 ≤ 9973 := by
  change step^[14] (start 0) ≤ 9973
  rw [Function.iterate_succ_apply']
  exact upper b0_13 [2,3,2,11,2,17,2,3,2,67,2,5,2,3,2,7,2,97,2,3,2,5,2,13,2,3,2,73,2,7,2,3] (by decide) (by decide +kernel)
private theorem b0_15 : T 0 15 ≤ 19937 := by
  change step^[15] (start 0) ≤ 19937
  rw [Function.iterate_succ_apply']
  exact upper b0_14 [2,127,2,3,2,7,2,5] (by decide) (by decide +kernel)
private theorem b0_16 : T 0 16 ≤ 39869 := by
  change step^[16] (start 0) ≤ 39869
  rw [Function.iterate_succ_apply']
  exact upper b0_15 [2,13,2,3] (by decide) (by decide +kernel)
private theorem b0_17 : T 0 17 ≤ 79699 := by
  change step^[17] (start 0) ≤ 79699
  rw [Function.iterate_succ_apply']
  exact upper b0_16 [2,3,2,13,2,5,2,3,2,7,2,79,2,3,2,5,2,11,2,3,2,29,2,7,2,3,2,61,2,13,2,3,2,71,2,5,2,3] (by decide) (by decide +kernel)
private theorem b0_18 : T 0 18 ≤ 159389 := by
  change step^[18] (start 0) ≤ 159389
  rw [Function.iterate_succ_apply']
  exact upper b0_17 [2,19,2,3,2,5,2,7] (by decide) (by decide +kernel)
private theorem b0_19 : T 0 19 ≤ 318751 := by
  change step^[19] (start 0) ≤ 318751
  rw [Function.iterate_succ_apply']
  exact upper b0_18 [2,3,2,5,2,23,2,3,2,151,2,19,2,3,2,17,2,11,2,3,2,7,2,5,2,3] (by decide) (by decide +kernel)
private theorem b0_20 : T 0 20 ≤ 637499 := by
  change step^[20] (start 0) ≤ 637499
  rw [Function.iterate_succ_apply']
  exact upper b0_19 [2,769] (by decide) (by decide +kernel)
private theorem b0_21 : T 0 21 ≤ 1274989 := by
  change step^[21] (start 0) ≤ 1274989
  rw [Function.iterate_succ_apply']
  exact upper b0_20 [2,3,2,43,2,5,2,3] (by decide) (by decide +kernel)
private theorem b0_22 : T 0 22 ≤ 2549951 := by
  change step^[22] (start 0) ≤ 2549951
  rw [Function.iterate_succ_apply']
  exact upper b0_21 [2,7,2,3,2,1307,2,401,2,3,2,13,2,5,2,3,2,1093,2,19,2,3,2,5,2,359] (by decide) (by decide +kernel)
private theorem b0_23 : T 0 23 ≤ 5099893 := by
  change step^[23] (start 0) ≤ 5099893
  rw [Function.iterate_succ_apply']
  exact upper b0_22 [2,3,2,11,2,7,2,3] (by decide) (by decide +kernel)
private theorem b0_24 : T 0 24 ≤ 10199767 := by
  change step^[24] (start 0) ≤ 10199767
  rw [Function.iterate_succ_apply']
  exact upper b0_23 [2,3,2,2887,2,571,2,3,2,7,2,17,2,3,2,11,2,5] (by decide) (by decide +kernel)
private theorem b1_0 : T 1 0 ≤ 11 := (seed1).le
private theorem b1_1 : T 1 1 ≤ 19 := by
  change step^[1] (start 1) ≤ 19
  rw [Function.iterate_succ_apply']
  exact upper b1_0 [2,3] (by decide) (by decide +kernel)
private theorem b1_2 : T 1 2 ≤ 37 := by
  change step^[2] (start 1) ≤ 37
  rw [Function.iterate_succ_apply']
  exact upper b1_1 [] (by decide) (by decide +kernel)
private theorem b1_3 : T 1 3 ≤ 73 := by
  change step^[3] (start 1) ≤ 73
  rw [Function.iterate_succ_apply']
  exact upper b1_2 [] (by decide) (by decide +kernel)
private theorem b1_4 : T 1 4 ≤ 139 := by
  change step^[4] (start 1) ≤ 139
  rw [Function.iterate_succ_apply']
  exact upper b1_3 [2,3,2,11,2,5] (by decide) (by decide +kernel)
private theorem b1_5 : T 1 5 ≤ 277 := by
  change step^[5] (start 1) ≤ 277
  rw [Function.iterate_succ_apply']
  exact upper b1_4 [] (by decide) (by decide +kernel)
private theorem b1_6 : T 1 6 ≤ 547 := by
  change step^[6] (start 1) ≤ 547
  rw [Function.iterate_succ_apply']
  exact upper b1_5 [2,3,2,19,2,7] (by decide) (by decide +kernel)
private theorem b1_7 : T 1 7 ≤ 1093 := by
  change step^[7] (start 1) ≤ 1093
  rw [Function.iterate_succ_apply']
  exact upper b1_6 [] (by decide) (by decide +kernel)
private theorem b1_8 : T 1 8 ≤ 2179 := by
  change step^[8] (start 1) ≤ 2179
  rw [Function.iterate_succ_apply']
  exact upper b1_7 [2,3,2,37,2,5] (by decide) (by decide +kernel)
private theorem b1_9 : T 1 9 ≤ 4357 := by
  change step^[9] (start 1) ≤ 4357
  rw [Function.iterate_succ_apply']
  exact upper b1_8 [] (by decide) (by decide +kernel)
private theorem b1_10 : T 1 10 ≤ 8713 := by
  change step^[10] (start 1) ≤ 8713
  rw [Function.iterate_succ_apply']
  exact upper b1_9 [] (by decide) (by decide +kernel)
private theorem b1_11 : T 1 11 ≤ 17419 := by
  change step^[11] (start 1) ≤ 17419
  rw [Function.iterate_succ_apply']
  exact upper b1_10 [2,3,2,7,2,5] (by decide) (by decide +kernel)
private theorem b1_12 : T 1 12 ≤ 34819 := by
  change step^[12] (start 1) ≤ 34819
  rw [Function.iterate_succ_apply']
  exact upper b1_11 [2,3,2,97,2,5,2,3,2,29,2,61,2,3,2,5,2,11] (by decide) (by decide +kernel)
private theorem b1_13 : T 1 13 ≤ 69623 := by
  change step^[13] (start 1) ≤ 69623
  rw [Function.iterate_succ_apply']
  exact upper b1_12 [2,5,2,3,2,7,2,179,2,3,2,5,2,83] (by decide) (by decide +kernel)
private theorem b1_14 : T 1 14 ≤ 139241 := by
  change step^[14] (start 1) ≤ 139241
  rw [Function.iterate_succ_apply']
  exact upper b1_13 [2,13,2,3] (by decide) (by decide +kernel)
private theorem b1_15 : T 1 15 ≤ 278479 := by
  change step^[15] (start 1) ≤ 278479
  rw [Function.iterate_succ_apply']
  exact upper b1_14 [2,3] (by decide) (by decide +kernel)
private theorem b1_16 : T 1 16 ≤ 556957 := by
  change step^[16] (start 1) ≤ 556957
  rw [Function.iterate_succ_apply']
  exact upper b1_15 [] (by decide) (by decide +kernel)
private theorem b1_17 : T 1 17 ≤ 1113899 := by
  change step^[17] (start 1) ≤ 1113899
  rw [Function.iterate_succ_apply']
  exact upper b1_16 [2,53,2,3,2,5,2,73,2,3,2,1021,2,19] (by decide) (by decide +kernel)
private theorem b1_18 : T 1 18 ≤ 2227789 := by
  change step^[18] (start 1) ≤ 2227789
  rw [Function.iterate_succ_apply']
  exact upper b1_17 [2,3,2,769,2,5,2,3] (by decide) (by decide +kernel)
private theorem b1_19 : T 1 19 ≤ 4455569 := by
  change step^[19] (start 1) ≤ 4455569
  rw [Function.iterate_succ_apply']
  exact upper b1_18 [2,499,2,3,2,5,2,7] (by decide) (by decide +kernel)
private theorem b1_20 : T 1 20 ≤ 8911103 := by
  change step^[20] (start 1) ≤ 8911103
  rw [Function.iterate_succ_apply']
  exact upper b1_19 [2,5,2,3,2,569,2,11,2,3,2,5,2,37,2,3,2,79,2,13,2,3,2,367,2,83,2,3,2,7,2,5,2,3] (by decide) (by decide +kernel)
private theorem b1_21 : T 1 21 ≤ 17822183 := by
  change step^[21] (start 1) ≤ 17822183
  rw [Function.iterate_succ_apply']
  exact upper b1_20 [2,5,2,3,2,7,2,241,2,3,2,5,2,37,2,3,2,67,2,7,2,3] (by decide) (by decide +kernel)
private theorem b1_22 : T 1 22 ≤ 35644363 := by
  change step^[22] (start 1) ≤ 35644363
  rw [Function.iterate_succ_apply']
  exact upper b1_21 [2,3] (by decide) (by decide +kernel)
private theorem b1_23 : T 1 23 ≤ 71288717 := by
  change step^[23] (start 1) ≤ 71288717
  rw [Function.iterate_succ_apply']
  exact upper b1_22 [2,179,2,3,2,11,2,5] (by decide) (by decide +kernel)
private theorem b1_24 : T 1 24 ≤ 142577423 := by
  change step^[24] (start 1) ≤ 142577423
  rw [Function.iterate_succ_apply']
  exact upper b1_23 [2,5,2,3,2,7537,2,173,2,3] (by decide) (by decide +kernel)
private theorem b1_25 : T 1 25 ≤ 285154817 := by
  change step^[25] (start 1) ≤ 285154817
  rw [Function.iterate_succ_apply']
  exact upper b1_24 [2,37,2,3,2,5987,2,5,2,3,2,1409,2,13,2,3,2,5,2,11,2,3,2,12109,2,89,2,3] (by decide) (by decide +kernel)
private theorem b2_0 : T 2 0 ≤ 17 := (seed2).le
private theorem b2_1 : T 2 1 ≤ 31 := by
  change step^[1] (start 2) ≤ 31
  rw [Function.iterate_succ_apply']
  exact upper b2_0 [2,3] (by decide) (by decide +kernel)
private theorem b2_2 : T 2 2 ≤ 61 := by
  change step^[2] (start 2) ≤ 61
  rw [Function.iterate_succ_apply']
  exact upper b2_1 [] (by decide) (by decide +kernel)
private theorem b2_3 : T 2 3 ≤ 113 := by
  change step^[3] (start 2) ≤ 113
  rw [Function.iterate_succ_apply']
  exact upper b2_2 [2,5,2,3,2,7,2,11] (by decide) (by decide +kernel)
private theorem b2_4 : T 2 4 ≤ 223 := by
  change step^[4] (start 2) ≤ 223
  rw [Function.iterate_succ_apply']
  exact upper b2_3 [2,3] (by decide) (by decide +kernel)
private theorem b2_5 : T 2 5 ≤ 443 := by
  change step^[5] (start 2) ≤ 443
  rw [Function.iterate_succ_apply']
  exact upper b2_4 [2,5] (by decide) (by decide +kernel)
private theorem b2_6 : T 2 6 ≤ 883 := by
  change step^[6] (start 2) ≤ 883
  rw [Function.iterate_succ_apply']
  exact upper b2_5 [2,3] (by decide) (by decide +kernel)
private theorem b2_7 : T 2 7 ≤ 1759 := by
  change step^[7] (start 2) ≤ 1759
  rw [Function.iterate_succ_apply']
  exact upper b2_6 [2,3,2,41,2,5] (by decide) (by decide +kernel)
private theorem b2_8 : T 2 8 ≤ 3517 := by
  change step^[8] (start 2) ≤ 3517
  rw [Function.iterate_succ_apply']
  exact upper b2_7 [] (by decide) (by decide +kernel)
private theorem b2_9 : T 2 9 ≤ 7027 := by
  change step^[9] (start 2) ≤ 7027
  rw [Function.iterate_succ_apply']
  exact upper b2_8 [2,3,2,79,2,13] (by decide) (by decide +kernel)
private theorem b2_10 : T 2 10 ≤ 14051 := by
  change step^[10] (start 2) ≤ 14051
  rw [Function.iterate_succ_apply']
  exact upper b2_9 [2,13] (by decide) (by decide +kernel)
private theorem b2_11 : T 2 11 ≤ 28099 := by
  change step^[11] (start 2) ≤ 28099
  rw [Function.iterate_succ_apply']
  exact upper b2_10 [2,3] (by decide) (by decide +kernel)
private theorem b2_12 : T 2 12 ≤ 56197 := by
  change step^[12] (start 2) ≤ 56197
  rw [Function.iterate_succ_apply']
  exact upper b2_11 [] (by decide) (by decide +kernel)
private theorem b2_13 : T 2 13 ≤ 112363 := by
  change step^[13] (start 2) ≤ 112363
  rw [Function.iterate_succ_apply']
  exact upper b2_12 [2,3,2,313,2,37,2,3,2,103,2,5,2,3,2,109,2,41,2,3,2,5,2,11,2,3,2,167,2,71] (by decide) (by decide +kernel)
private theorem b2_14 : T 2 14 ≤ 224717 := by
  change step^[14] (start 2) ≤ 224717
  rw [Function.iterate_succ_apply']
  exact upper b2_13 [2,11,2,3,2,17,2,5] (by decide) (by decide +kernel)
private theorem b2_15 : T 2 15 ≤ 449419 := by
  change step^[15] (start 2) ≤ 449419
  rw [Function.iterate_succ_apply']
  exact upper b2_14 [2,3,2,13,2,5,2,3,2,17,2,79,2,3] (by decide) (by decide +kernel)
private theorem b2_16 : T 2 16 ≤ 898823 := by
  change step^[16] (start 2) ≤ 898823
  rw [Function.iterate_succ_apply']
  exact upper b2_15 [2,5,2,3,2,43,2,251,2,3,2,5,2,907] (by decide) (by decide +kernel)
private theorem b2_17 : T 2 17 ≤ 1797641 := by
  change step^[17] (start 2) ≤ 1797641
  rw [Function.iterate_succ_apply']
  exact upper b2_16 [2,173,2,3] (by decide) (by decide +kernel)
private theorem b2_18 : T 2 18 ≤ 3595271 := by
  change step^[18] (start 2) ≤ 3595271
  rw [Function.iterate_succ_apply']
  exact upper b2_17 [2,11,2,3,2,7,2,17,2,3] (by decide) (by decide +kernel)
private theorem b2_19 : T 2 19 ≤ 7190537 := by
  change step^[19] (start 2) ≤ 7190537
  rw [Function.iterate_succ_apply']
  exact upper b2_18 [2,41,2,3] (by decide) (by decide +kernel)
private theorem b2_20 : T 2 20 ≤ 14381041 := by
  change step^[20] (start 2) ≤ 14381041
  rw [Function.iterate_succ_apply']
  exact upper b2_19 [2,3,2,5,2,223,2,3,2,1171,2,1627,2,3,2,1319,2,7,2,3,2,401,2,5,2,3,2,769,2,29,2,3] (by decide) (by decide +kernel)
private theorem b2_21 : T 2 21 ≤ 28762081 := by
  change step^[21] (start 2) ≤ 28762081
  rw [Function.iterate_succ_apply']
  exact upper b2_20 [] (by decide) (by decide +kernel)
private theorem b2_22 : T 2 22 ≤ 57524111 := by
  change step^[22] (start 2) ≤ 57524111
  rw [Function.iterate_succ_apply']
  exact upper b2_21 [2,229,2,3,2,7,2,113,2,3,2,67,2,5,2,3,2,13,2,7,2,3,2,5,2,11,2,3,2,17,2,4049,2,3,2,1933,2,263,2,3,2,19,2,5,2,3,2,7,2,103] (by decide) (by decide +kernel)
private theorem b2_23 : T 2 23 ≤ 115048217 := by
  change step^[23] (start 2) ≤ 115048217
  rw [Function.iterate_succ_apply']
  exact upper b2_22 [2,11,2,3] (by decide) (by decide +kernel)
private theorem b2_24 : T 2 24 ≤ 230096423 := by
  change step^[24] (start 2) ≤ 230096423
  rw [Function.iterate_succ_apply']
  exact upper b2_23 [2,5,2,3,2,1109,2,181,2,3] (by decide) (by decide +kernel)
private theorem b3_0 : T 3 0 ≤ 29 := (seed3).le
private theorem b3_1 : T 3 1 ≤ 53 := by
  change step^[1] (start 3) ≤ 53
  rw [Function.iterate_succ_apply']
  exact upper b3_0 [2,5,2,3] (by decide) (by decide +kernel)
private theorem b3_2 : T 3 2 ≤ 103 := by
  change step^[2] (start 3) ≤ 103
  rw [Function.iterate_succ_apply']
  exact upper b3_1 [2,3] (by decide) (by decide +kernel)
private theorem b3_3 : T 3 3 ≤ 199 := by
  change step^[3] (start 3) ≤ 199
  rw [Function.iterate_succ_apply']
  exact upper b3_2 [2,3,2,7,2,5] (by decide) (by decide +kernel)
private theorem b3_4 : T 3 4 ≤ 397 := by
  change step^[4] (start 3) ≤ 397
  rw [Function.iterate_succ_apply']
  exact upper b3_3 [] (by decide) (by decide +kernel)
private theorem b3_5 : T 3 5 ≤ 787 := by
  change step^[5] (start 3) ≤ 787
  rw [Function.iterate_succ_apply']
  exact upper b3_4 [2,3,2,7,2,13] (by decide) (by decide +kernel)
private theorem b3_6 : T 3 6 ≤ 1571 := by
  change step^[6] (start 3) ≤ 1571
  rw [Function.iterate_succ_apply']
  exact upper b3_5 [2,11] (by decide) (by decide +kernel)
private theorem b3_7 : T 3 7 ≤ 3137 := by
  change step^[7] (start 3) ≤ 3137
  rw [Function.iterate_succ_apply']
  exact upper b3_6 [2,43,2,3] (by decide) (by decide +kernel)
private theorem b3_8 : T 3 8 ≤ 6271 := by
  change step^[8] (start 3) ≤ 6271
  rw [Function.iterate_succ_apply']
  exact upper b3_7 [2,3] (by decide) (by decide +kernel)
private theorem b3_9 : T 3 9 ≤ 12541 := by
  change step^[9] (start 3) ≤ 12541
  rw [Function.iterate_succ_apply']
  exact upper b3_8 [] (by decide) (by decide +kernel)
private theorem b3_10 : T 3 10 ≤ 25073 := by
  change step^[10] (start 3) ≤ 25073
  rw [Function.iterate_succ_apply']
  exact upper b3_9 [2,5,2,3,2,31,2,7] (by decide) (by decide +kernel)
private theorem b3_11 : T 3 11 ≤ 50131 := by
  change step^[11] (start 3) ≤ 50131
  rw [Function.iterate_succ_apply']
  exact upper b3_10 [2,3,2,5,2,181,2,3,2,7,2,41,2,3] (by decide) (by decide +kernel)
private theorem b3_12 : T 3 12 ≤ 100237 := by
  change step^[12] (start 3) ≤ 100237
  rw [Function.iterate_succ_apply']
  exact upper b3_11 [2,3,2,59,2,11,2,3,2,7,2,17,2,3,2,29,2,5,2,3,2,107,2,7] (by decide) (by decide +kernel)
private theorem b3_13 : T 3 13 ≤ 200467 := by
  change step^[13] (start 3) ≤ 200467
  rw [Function.iterate_succ_apply']
  exact upper b3_12 [2,3,2,307,2,7] (by decide) (by decide +kernel)
private theorem b3_14 : T 3 14 ≤ 400931 := by
  change step^[14] (start 3) ≤ 400931
  rw [Function.iterate_succ_apply']
  exact upper b3_13 [2,13] (by decide) (by decide +kernel)
private theorem b3_15 : T 3 15 ≤ 801859 := by
  change step^[15] (start 3) ≤ 801859
  rw [Function.iterate_succ_apply']
  exact upper b3_14 [2,3] (by decide) (by decide +kernel)
private theorem b3_16 : T 3 16 ≤ 1603711 := by
  change step^[16] (start 3) ≤ 1603711
  rw [Function.iterate_succ_apply']
  exact upper b3_15 [2,3,2,5,2,109] (by decide) (by decide +kernel)
private theorem b3_17 : T 3 17 ≤ 3207397 := by
  change step^[17] (start 3) ≤ 3207397
  rw [Function.iterate_succ_apply']
  exact upper b3_16 [2,3,2,53,2,1061,2,3,2,7,2,19,2,3,2,11,2,5,2,3,2,23,2,7] (by decide) (by decide +kernel)
private theorem b3_18 : T 3 18 ≤ 6414787 := by
  change step^[18] (start 3) ≤ 6414787
  rw [Function.iterate_succ_apply']
  exact upper b3_17 [2,3,2,1999,2,7] (by decide) (by decide +kernel)
private theorem b3_19 : T 3 19 ≤ 12829573 := by
  change step^[19] (start 3) ≤ 12829573
  rw [Function.iterate_succ_apply']
  exact upper b3_18 [] (by decide) (by decide +kernel)
private theorem b3_20 : T 3 20 ≤ 25659107 := by
  change step^[20] (start 3) ≤ 25659107
  rw [Function.iterate_succ_apply']
  exact upper b3_19 [2,7,2,3,2,29,2,5,2,3,2,97,2,79,2,3,2,5,2,13,2,3,2,191,2,47,2,3,2,7,2,11,2,3,2,1571,2,5] (by decide) (by decide +kernel)
private theorem b3_21 : T 3 21 ≤ 51318209 := by
  change step^[21] (start 3) ≤ 51318209
  rw [Function.iterate_succ_apply']
  exact upper b3_20 [2,7,2,3] (by decide) (by decide +kernel)
private theorem b3_22 : T 3 22 ≤ 102636403 := by
  change step^[22] (start 3) ≤ 102636403
  rw [Function.iterate_succ_apply']
  exact upper b3_21 [2,3,2,41,2,37,2,3,2,11,2,5,2,3] (by decide) (by decide +kernel)
private theorem b3_23 : T 3 23 ≤ 205272803 := by
  change step^[23] (start 3) ≤ 205272803
  rw [Function.iterate_succ_apply']
  exact upper b3_22 [2,5] (by decide) (by decide +kernel)
private theorem b3_24 : T 3 24 ≤ 410545549 := by
  change step^[24] (start 3) ≤ 410545549
  rw [Function.iterate_succ_apply']
  exact upper b3_23 [2,3,2,11,2,5,2,3,2,19,2,23,2,3,2,5,2,4273,2,3,2,137,2,13831,2,3,2,13,2,53,2,3,2,7,2,5,2,3,2,331,2,1489,2,3,2,5,2,7,2,3,2,1013,2,13,2,3] (by decide) (by decide +kernel)
theorem solution : OMA.R_oeis_a229607_R1.H2 := by
  intro i
  fin_cases i
  · change (T 0 36 : ℝ) / 2^37 < 0.303977
    have h := OMA.R_oeis_a229607_R1.ratio_antitone 0 (show 24 ≤ 36 by decide)
    have h' : (T 0 24 : ℝ) ≤ 10199767 := by exact_mod_cast b0_24
    exact lt_of_le_of_lt h (lt_of_le_of_lt (div_le_div_of_nonneg_right h' (by positivity : 0 ≤ (2:ℝ)^25)) (by norm_num))
  · change (T 1 36 : ℝ) / 2^37 < 4.249138
    have h := OMA.R_oeis_a229607_R1.ratio_antitone 1 (show 25 ≤ 36 by decide)
    have h' : (T 1 25 : ℝ) ≤ 285154817 := by exact_mod_cast b1_25
    exact lt_of_le_of_lt h (lt_of_le_of_lt (div_le_div_of_nonneg_right h' (by positivity : 0 ≤ (2:ℝ)^26)) (by norm_num))
  · change (T 2 36 : ℝ) / 2^37 < 6.857408
    have h := OMA.R_oeis_a229607_R1.ratio_antitone 2 (show 24 ≤ 36 by decide)
    have h' : (T 2 24 : ℝ) ≤ 230096423 := by exact_mod_cast b2_24
    exact lt_of_le_of_lt h (lt_of_le_of_lt (div_le_div_of_nonneg_right h' (by positivity : 0 ≤ (2:ℝ)^25)) (by norm_num))
  · change (T 3 36 : ℝ) / 2^37 < 12.235211
    have h := OMA.R_oeis_a229607_R1.ratio_antitone 3 (show 24 ≤ 36 by decide)
    have h' : (T 3 24 : ℝ) ≤ 410545549 := by exact_mod_cast b3_24
    exact lt_of_le_of_lt h (lt_of_le_of_lt (div_le_div_of_nonneg_right h' (by positivity : 0 ≤ (2:ℝ)^25)) (by norm_num))
end PrimeRows
theorem OMA.solution : OMA.R_oeis_a229607_R1.H2 := PrimeRows.solution
