import OMAReductions.R_oeis_a235644_R1
import Mathlib
open OMA.S_oeis_a235644

namespace TwinPairs500
-- This common multiple covers every possible least prime factor of a composite
-- up to 18 * 500^2.  Its divisibility certificate is checked once.
private def modulus : ℕ := 31927772418392712129988144851631460770520167622629712435473758526458809413632550903779656444273136043783214148978095863374594711859728830358201549855737759349793050911597060954421634316671165164611006698800934933707413819480941644716137049607344318952380084204742214936560143673531648645941072890115443842554432068164767721842647196097612901063848369637342401048676978022057008321621070404492825049105831615872400499827770347581835449918581772676198026770992719913072395799538040298396049301843259444253988048810338718914363067149219603647711407219581960298088279028238577678556878960391488218114407217269334400187132251544843379947037111307322550452486920597979763197135356180554909942047424161065440489170811066554655294253453496625482350124690613178345779125054741214976884673844672428909622707194305076917872959948269061711414702671417209963078156195905027771126491312325687392561468840209509217899788750395375360000
set_option maxRecDepth 8000 in
private theorem cover : ∀ q : Fin 2123, 2 ≤ q.val → modulus % q.val = 0 := by decide +kernel

private def primeTest (p : ℕ) : Bool :=
  if p ≤ 2122 then decide p.Prime else decide (p ≤ 4500000 ∧ Nat.gcd p modulus = 1)

private theorem primeTest_sound {p : ℕ} (h : primeTest p = true) : p.Prime := by
  unfold primeTest at h
  split at h
  · exact of_decide_eq_true h
  · obtain ⟨hb,hg⟩ := of_decide_eq_true h
    by_contra hn
    have hs := Nat.minFac_sq_le_self (by omega : 0 < p) hn
    have hm := Nat.minFac_prime (by omega : p ≠ 1)
    have hsmall : p.minFac < 2123 := by
      by_contra! hh
      have hh' := Nat.mul_self_le_mul_self hh
      nlinarith
    have hd := Nat.dvd_of_mod_eq_zero (cover ⟨p.minFac,hsmall⟩ hm.two_le)
    have hx := Nat.dvd_gcd (Nat.minFac_dvd p) hd
    rw [hg] at hx
    exact hm.ne_one (Nat.dvd_one.mp hx)

private def ok (n p : ℕ) : Bool :=
  let t := 6 * (3 * n^2)
  decide (p < t ∧ 2*p+2 ≤ t) && primeTest p && primeTest (p+2) &&
    primeTest (t-2-p) && primeTest (t-p)

private def block (n : ℕ) : List ℕ → Bool
  | [] => true
  | p :: ps => ok n p && block (n+1) ps

private theorem locate (ps : List ℕ) (b n : ℕ) (lo : b ≤ n) (hi : n < b+ps.length)
    (h : block b ps = true) : ∃ p, ok n p = true := by
  induction ps generalizing b with
  | nil => simp at hi; omega
  | cons p ps ih =>
    simp only [block, Bool.and_eq_true] at h
    simp only [List.length_cons] at hi
    by_cases he : b = n
    · exact ⟨p, he ▸ h.1⟩
    · exact ih (b+1) (by omega) (by omega) h.2

private def witnesses1 : List ℕ := [5, 11, 11, 5, 17, 5, 59, 59, 5, 11, 149, 41, 41, 59, 29, 59, 101, 179, 137, 71, 59, 281, 59, 227, 179]
private theorem part1 (n : ℕ) (h : 1 ≤ n) (h' : n < 26) : ∃ p, ok n p = true :=
  locate witnesses1 1 n h (by simpa only [show witnesses1.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses26 : List ℕ := [5, 881, 29, 269, 11, 5, 179, 59, 59, 11, 269, 269, 59, 137, 137, 857, 29, 101, 5, 107, 1619, 419, 59, 809, 227]
private theorem part26 (n : ℕ) (h : 26 ≤ n) (h' : n < 51) : ∃ p, ok n p = true :=
  locate witnesses26 26 n h (by simpa only [show witnesses26.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses51 : List ℕ := [137, 191, 11, 197, 29, 179, 29, 461, 1277, 17, 29, 41, 29, 857, 59, 269, 311, 11, 29, 197, 59, 29, 1481, 5, 41]
private theorem part51 (n : ℕ) (h : 51 ≤ n) (h' : n < 76) : ∃ p, ok n p = true :=
  locate witnesses51 51 n h (by simpa only [show witnesses51.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses76 : List ℕ := [1289, 59, 41, 269, 179, 107, 11, 269, 149, 419, 179, 521, 191, 419, 41, 197, 269, 101, 1277, 59, 179, 41, 431, 659, 101]
private theorem part76 (n : ℕ) (h : 76 ≤ n) (h' : n < 101) : ∃ p, ok n p = true :=
  locate witnesses76 76 n h (by simpa only [show witnesses76.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses101 : List ℕ := [107, 1451, 71, 5, 11, 419, 419, 1019, 569, 239, 59, 11, 71, 5, 11, 149, 269, 659, 617, 41, 17, 11, 311, 179, 59]
private theorem part101 (n : ℕ) (h : 101 ≤ n) (h' : n < 126) : ∃ p, ok n p = true :=
  locate witnesses101 101 n h (by simpa only [show witnesses101.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses126 : List ℕ := [59, 281, 599, 59, 821, 1949, 1049, 101, 617, 179, 1019, 1619, 419, 5, 59, 197, 521, 431, 17, 1277, 5, 29, 1289, 227, 17]
private theorem part126 (n : ℕ) (h : 126 ≤ n) (h' : n < 151) : ∃ p, ok n p = true :=
  locate witnesses126 126 n h (by simpa only [show witnesses126.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses151 : List ℕ := [5, 71, 239, 149, 59, 659, 521, 149, 137, 1151, 2267, 59, 71, 1229, 17, 179, 659, 11, 17, 179, 179, 59, 11, 5, 17]
private theorem part151 (n : ℕ) (h : 151 ≤ n) (h' : n < 176) : ∃ p, ok n p = true :=
  locate witnesses151 151 n h (by simpa only [show witnesses151.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses176 : List ℕ := [197, 419, 269, 1487, 29, 1049, 149, 659, 419, 1487, 107, 59, 461, 107, 29, 59, 11, 431, 137, 101, 599, 311, 179, 1319, 431]
private theorem part176 (n : ℕ) (h : 176 ≤ n) (h' : n < 201) : ∃ p, ok n p = true :=
  locate witnesses176 176 n h (by simpa only [show witnesses176.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses201 : List ℕ := [59, 41, 269, 5, 29, 227, 101, 239, 197, 11, 857, 311, 821, 137, 137, 197, 1619, 2141, 1319, 269, 149, 641, 71, 569, 17]
private theorem part201 (n : ℕ) (h : 201 ≤ n) (h' : n < 226) : ∃ p, ok n p = true :=
  locate witnesses201 201 n h (by simpa only [show witnesses201.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses226 : List ℕ := [17, 2711, 59, 137, 617, 1019, 101, 179, 1487, 227, 179, 59, 59, 419, 41, 149, 569, 11, 5, 179, 617, 269, 5639, 569, 3167]
private theorem part226 (n : ℕ) (h : 226 ≤ n) (h' : n < 251) : ∃ p, ok n p = true :=
  locate witnesses226 226 n h (by simpa only [show witnesses226.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses251 : List ℕ := [659, 101, 41, 1949, 311, 227, 41, 101, 17, 197, 179, 4721, 431, 59, 101, 197, 29, 239, 5, 11, 179, 461, 29, 197, 197]
private theorem part251 (n : ℕ) (h : 251 ≤ n) (h' : n < 276) : ∃ p, ok n p = true :=
  locate witnesses251 251 n h (by simpa only [show witnesses251.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses276 : List ℕ := [347, 11, 29, 197, 17, 5, 239, 11, 1319, 11, 419, 59, 3461, 5, 59, 179, 599, 41, 29, 239, 197, 809, 4931, 2969, 311]
private theorem part276 (n : ℕ) (h : 276 ≤ n) (h' : n < 301) : ∃ p, ok n p = true :=
  locate witnesses276 276 n h (by simpa only [show witnesses276.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses301 : List ℕ := [197, 311, 71, 107, 179, 5, 59, 29, 2267, 41, 857, 179, 11, 29, 197, 29, 311, 521, 17, 59, 2309, 29, 419, 179, 641]
private theorem part301 (n : ℕ) (h : 301 ≤ n) (h' : n < 326) : ∃ p, ok n p = true :=
  locate witnesses301 301 n h (by simpa only [show witnesses301.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses326 : List ℕ := [17, 71, 2729, 107, 881, 617, 101, 11, 137, 281, 17, 521, 311, 857, 347, 59, 281, 29, 197, 197, 347, 101, 1229, 2339, 1031]
private theorem part326 (n : ℕ) (h : 326 ≤ n) (h' : n < 351) : ∃ p, ok n p = true :=
  locate witnesses326 326 n h (by simpa only [show witnesses326.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses351 : List ℕ := [617, 881, 11, 137, 179, 17, 29, 311, 1049, 137, 2999, 11, 4721, 347, 101, 179, 311, 1019, 347, 2801, 227, 101, 311, 2237, 149]
private theorem part351 (n : ℕ) (h : 351 ≤ n) (h' : n < 376) : ∃ p, ok n p = true :=
  locate witnesses351 351 n h (by simpa only [show witnesses351.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses376 : List ℕ := [137, 71, 179, 29, 11, 17, 821, 431, 239, 101, 1049, 431, 191, 17, 311, 1697, 1049, 311, 5, 521, 857, 881, 101, 29, 197]
private theorem part376 (n : ℕ) (h : 376 ≤ n) (h' : n < 401) : ∃ p, ok n p = true :=
  locate witnesses376 376 n h (by simpa only [show witnesses376.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses401 : List ℕ := [347, 149, 149, 617, 71, 239, 281, 11, 5, 59, 659, 71, 311, 197, 1301, 137, 311, 71, 659, 101, 1277, 599, 59, 5, 617]
private theorem part401 (n : ℕ) (h : 401 ≤ n) (h' : n < 426) : ∃ p, ok n p = true :=
  locate witnesses401 401 n h (by simpa only [show witnesses401.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses426 : List ℕ := [197, 11, 521, 5, 1031, 569, 3359, 71, 17, 521, 59, 11, 11, 197, 227, 827, 881, 461, 227, 191, 227, 2129, 179, 419, 41]
private theorem part426 (n : ℕ) (h : 426 ≤ n) (h' : n < 451) : ∃ p, ok n p = true :=
  locate witnesses426 426 n h (by simpa only [show witnesses426.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses451 : List ℕ := [599, 2111, 41, 269, 29, 269, 29, 179, 5, 641, 197, 239, 59, 5, 179, 269, 881, 29, 269, 101, 659, 191, 599, 419, 227]
private theorem part451 (n : ℕ) (h : 451 ≤ n) (h' : n < 476) : ∃ p, ok n p = true :=
  locate witnesses451 451 n h (by simpa only [show witnesses451.length = 25 by rfl] using h') (by decide +kernel)

private def witnesses476 : List ℕ := [419, 521, 3389, 4517, 179, 179, 71, 179, 857, 179, 179, 431, 281, 17, 881, 269, 269, 1229, 149, 311, 1427, 311, 521, 419, 3119]
private theorem part476 (n : ℕ) (h : 476 ≤ n) (h' : n < 501) : ∃ p, ok n p = true :=
  locate witnesses476 476 n h (by simpa only [show witnesses476.length = 25 by rfl] using h') (by decide +kernel)

theorem solution : OMA.R_oeis_a235644_R1.H1 := by
  intro n hlo hhi
  have h : ∃ p, ok n p = true := by
    by_cases hu : n < 26
    · exact part1 n (by omega) hu
    by_cases hu : n < 51
    · exact part26 n (by omega) hu
    by_cases hu : n < 76
    · exact part51 n (by omega) hu
    by_cases hu : n < 101
    · exact part76 n (by omega) hu
    by_cases hu : n < 126
    · exact part101 n (by omega) hu
    by_cases hu : n < 151
    · exact part126 n (by omega) hu
    by_cases hu : n < 176
    · exact part151 n (by omega) hu
    by_cases hu : n < 201
    · exact part176 n (by omega) hu
    by_cases hu : n < 226
    · exact part201 n (by omega) hu
    by_cases hu : n < 251
    · exact part226 n (by omega) hu
    by_cases hu : n < 276
    · exact part251 n (by omega) hu
    by_cases hu : n < 301
    · exact part276 n (by omega) hu
    by_cases hu : n < 326
    · exact part301 n (by omega) hu
    by_cases hu : n < 351
    · exact part326 n (by omega) hu
    by_cases hu : n < 376
    · exact part351 n (by omega) hu
    by_cases hu : n < 401
    · exact part376 n (by omega) hu
    by_cases hu : n < 426
    · exact part401 n (by omega) hu
    by_cases hu : n < 451
    · exact part426 n (by omega) hu
    by_cases hu : n < 476
    · exact part451 n (by omega) hu
    exact part476 n (by omega) (by omega)

  obtain ⟨p,hp⟩ := h
  simp only [ok, Bool.and_eq_true, decide_eq_true_eq] at hp
  obtain ⟨⟨⟨⟨⟨hr,ho⟩,h₁⟩,h₂⟩,h₃⟩,h₄⟩ := hp
  apply Finset.card_pos.mpr
  exact ⟨p, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hr, ho, primeTest_sound h₁,
    primeTest_sound h₂, primeTest_sound h₃, primeTest_sound h₄⟩⟩

end TwinPairs500
theorem OMA.solution : OMA.R_oeis_a235644_R1.H1 := TwinPairs500.solution
