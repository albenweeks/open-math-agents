import OMAReductions.R_oeis_a062854_R1_H2_R1
import Mathlib
open Real
namespace FinitePrimeMask

-- In block j there are 2^j set bits, separated by d positions.
def marks (d : ℕ) : ℕ → ℕ
  | 0 => 1
  | j+1 => let a := marks d j; a ||| (a <<< (d*2^j))

theorem marks_iff {d : ℕ} (hd : 0 < d) (j k : ℕ) :
    (marks d j).testBit k = true ↔ k < d*2^j ∧ d ∣ k := by
  induction j generalizing k with
  | zero =>
    simp only [marks,Nat.testBit_one_eq_true_iff_self_eq_zero,pow_zero,mul_one]
    constructor
    · rintro rfl
      exact ⟨hd,dvd_zero _⟩
    · rintro ⟨hlt,hdiv⟩
      by_contra hn
      exact (Nat.not_le_of_lt hlt) (Nat.le_of_dvd (by omega) hdiv)
  | succ j ih =>
    let m := d*2^j
    have hm : d ∣ m := dvd_mul_right _ _
    have htwo : d*2^(j+1) = m+m := by dsimp [m]; ring
    simp only [marks,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftLeft,htwo]
    by_cases hk : k < m
    · have hk' : k < d*2^j := hk
      have hk2 : k < m+m := by omega
      simp [hk'.not_ge,ih,hk',hk2]
    · have hl : m ≤ k := by omega
      have he := Nat.dvd_sub_iff_left hl hm
      simp [show d*2^j ≤ k from hl, ih, show ¬ k < d*2^j from hk]
      change k-m < m ∧ d ∣ k-m ↔ k < m+m ∧ d ∣ k
      rw [he]
      omega

private abbrev width : ℕ := 8192
private def level (d : ℕ) := (width / d + 2).log2 + 1
private theorem enough (d : ℕ) (hd : 0 < d) : width + d ≤ d*2^(level d) := by
  have h := (Nat.lt_log2_self (n := width/d+2))
  have hm := Nat.mul_le_mul_left d (Nat.le_of_lt h)
  have := Nat.mod_lt width hd
  have := Nat.mod_add_div width d
  unfold level
  nlinarith

private def blocked (s : ℕ) : List ℕ → ℕ
  | [] => 0
  | d::ds => ((marks d (level d)) >>> (s%d)) ||| blocked s ds

private theorem blocked_iff (s k : ℕ) (hk : k < width) (ds : List ℕ)
    (hd : ∀ d ∈ ds, 0 < d) :
    (blocked s ds).testBit k = true ↔ ∃ d ∈ ds, d ∣ s+k := by
  induction ds with
  | nil => simp [blocked]
  | cons d ds ih =>
    have hd' := hd d (by simp)
    have hsmall := Nat.mod_lt s hd'
    have he := enough d hd'
    have heq : d ∣ s%d + k ↔ d ∣ s+k := by simp [Nat.dvd_iff_mod_eq_zero,Nat.add_mod]
    simp only [blocked,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftRight,
      marks_iff hd',show s%d+k < d*2^(level d) by omega,true_and,heq,
      ih (fun e h => hd e (by simp [h])),List.mem_cons]
    aesop

private def modulus : ℕ := 144403552893600
private theorem cover : ∀ j : Fin 33, 2 ≤ j.val → modulus % j.val = 0 := by decide +kernel
private theorem dividesFact : modulus ∣ Nat.factorial 32 := by decide +kernel
private theorem wheelDvd : 30030 ∣ modulus := by decide +kernel

private def isPrime (n : ℕ) : Bool :=
  if n ≤ 32 ∨ 1009 < n then decide n.Prime
  else decide (n.gcd 30030 = 1) && decide (n.gcd modulus = 1)

private theorem isPrime_iff (n : ℕ) : isPrime n = true ↔ n.Prime := by
  unfold isPrime
  split
  · simp
  · rename_i h
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    constructor
    · rintro ⟨_,hc⟩
      by_contra hn
      have hs := Nat.minFac_sq_le_self (by omega : 0 < n) hn
      have hp := Nat.minFac_prime (by omega : n ≠ 1)
      have hl : n.minFac < 33 := by
        by_contra! hh
        have := Nat.mul_self_le_mul_self hh
        nlinarith [show n ≤ 1009 by omega]
      have hd := Nat.dvd_of_mod_eq_zero (cover ⟨_,hl⟩ hp.two_le)
      have hx := Nat.dvd_gcd (Nat.minFac_dvd n) hd
      rw [hc] at hx
      exact hp.ne_one (Nat.dvd_one.mp hx)
    · intro hp
      have hc := Nat.Coprime.of_dvd_right dividesFact (hp.coprime_factorial_of_lt (by omega))
      exact ⟨Nat.Coprime.of_dvd_right wheelDvd hc,hc⟩

private def primes : List ℕ := (List.range 1009).filter isPrime
private theorem mem_primes (p : ℕ) : p ∈ primes ↔ p < 1009 ∧ p.Prime := by simp [primes,isPrime_iff]

private def bits (s : ℕ) := (2^width-1) ^^^ blocked s primes
private theorem bits_correct (s k : ℕ) (hs : 1009 ≤ s+k) (hk : k < width)
    (ht : s+k ≤ 1018080) : (bits s).testBit k = true ↔ (s+k).Prime := by
  have he := blocked_iff s k hk primes (fun d hd => ((mem_primes _).mp hd).2.pos)
  have hb : (blocked s primes).testBit k = true ↔ ¬(s+k).Prime := by
    rw [he]
    constructor
    · rintro ⟨d,hd,hdiv⟩ hp
      obtain ⟨hl,hp'⟩ := (mem_primes _).mp hd
      rcases (Nat.dvd_prime hp).mp hdiv with h | h
      · exact hp'.ne_one h
      · omega
    · intro hn
      let q := (s+k).minFac
      have hp := Nat.minFac_prime (show s+k ≠ 1 by omega)
      have hq : q < 1009 := by
        by_contra! hh
        have h1 := Nat.mul_self_le_mul_self hh
        have h2 := Nat.minFac_sq_le_self (show 0 < s+k by omega) hn
        change q^2 ≤ s+k at h2
        nlinarith
      exact ⟨q,(mem_primes q).mpr ⟨hq,hp⟩,Nat.minFac_dvd _⟩
  simp only [bits,Nat.testBit_xor,Nat.testBit_two_pow_sub_one,decide_eq_true hk]
  cases hbit : (blocked s primes).testBit k <;> simp_all



private def laneMask : ℕ → ℕ
  | 0 => 0
  | n+1 => 1 + 65536 * laneMask n

private def laneCount (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => x%2 + laneCount (x >>> 16) n

private theorem lane_le (x n : ℕ) : laneCount x n ≤ n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [laneCount]
    have := ih (x >>> 16)
    omega

private theorem lane_step (x n : ℕ) :
    x &&& laneMask (n+1) = x%2 + 65536*((x >>> 16) &&& laneMask n) := by
  let a := x &&& laneMask (n+1)
  have he : laneMask (n+1) = 1 + 65536*laneMask n := rfl
  have lo : a % 65536 = x%2 := by
    change (x &&& laneMask (n+1)) % (2^16) = _
    rw [Nat.and_mod_two_pow, he]
    change (x%65536 &&& ((1+65536*laneMask n)%65536)) = _
    rw [show (1+65536*laneMask n)%65536=1 by omega,Nat.and_one_is_mod]
    omega
  have hi : a / 65536 = (x >>> 16) &&& laneMask n := by
    have eq : a / 65536 = a >>> 16 := by rw [Nat.shiftRight_eq_div_pow]
    rw [eq]
    dsimp only [a]
    rw [Nat.shiftRight_and_distrib,he]
    have hm : (1+65536*laneMask n) >>> 16 = laneMask n := by
      rw [Nat.shiftRight_eq_div_pow]
      change (1+65536*laneMask n) / 65536 = _
      omega
    rw [hm]
  have h := Nat.mod_add_div a 65536
  rw [lo,hi] at h
  exact h.symm

private theorem lane_correct (x n : ℕ) (hn : n < 65535) :
    (x &&& laneMask n)%65535 = laneCount x n := by
  induction n generalizing x with
  | zero => simp [laneMask,laneCount]
  | succ n ih =>
    have h := ih (x >>> 16) (by omega)
    have hle := lane_le (x >>> 16) n
    rw [lane_step,laneCount]
    omega

private def smallCount (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => smallCount x n + ((x >>> n)%2)

private theorem small_spec (x n : ℕ) :
    smallCount x n = Nat.count (fun j => x.testBit j = true) n := by
  induction n with
  | zero => simp [smallCount]
  | succ n ih =>
    rw [smallCount,ih,Nat.count_succ]
    by_cases h : (x >>> n)%2 = 1
    · simp [Nat.testBit,h]
    · have he : (x >>> n)%2 = 0 := by omega
      simp [Nat.testBit,he]

private theorem lane_sum (x n : ℕ) :
    (∑ r ∈ Finset.range 16, laneCount (x >>> r) n) =
      Nat.count (fun j => x.testBit j = true) (16*n) := by
  induction n generalizing x with
  | zero => simp [laneCount]
  | succ n ih =>
    have hlo (m : ℕ) : (∑ r ∈ Finset.range m, (x >>> r)%2) = smallCount x m := by
      induction m with
      | zero => simp [smallCount]
      | succ m hm => rw [Finset.sum_range_succ,smallCount,hm]
    have sh (r : ℕ) : (x >>> r) >>> 16 = (x >>> 16) >>> r := by
      rw [← Nat.shiftRight_add,← Nat.shiftRight_add,Nat.add_comm]
    simp only [laneCount,Finset.sum_add_distrib,sh,hlo,ih,small_spec]
    rw [show 16*(n+1) = 16+16*n by ring, Nat.count_add]
    simp [Nat.testBit_shiftRight]

private theorem mask_geom (n : ℕ) : 65535*laneMask n+1 = 2^(16*n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.mul_succ,pow_add,← ih,laneMask]; ring
private theorem mask_formula (n : ℕ) : (2^(16*n)-1)/65535 = laneMask n := by
  have h := mask_geom n
  omega

private def fastCount (x k : ℕ) :=
  (∑ r ∈ Finset.range 16, ((x >>> r) &&& ((2^(16*(k/16))-1)/65535))%65535) +
    smallCount (x >>> (16*(k/16))) (k%16)

private theorem count_spec (x k : ℕ) (hk : k ≤ width) :
    fastCount x k = Nat.count (fun i => x.testBit i = true) k := by
  have hn : k/16 < 65535 := by change k ≤ 8192 at hk; omega
  simp only [fastCount,mask_formula,lane_correct _ _ hn,lane_sum,small_spec]
  conv_rhs => rw [← Nat.div_add_mod k 16, Nat.count_add]
  simp only [Nat.testBit_shiftRight]



private theorem blocked_append (s : ℕ) (xs ys : List ℕ) :
  blocked s (xs++ys) = blocked s xs ||| blocked s ys := by
  induction xs with
  | nil => simp [blocked]
  | cons d xs ih => simp only [List.cons_append,blocked,ih,Nat.or_assoc]
private def g0Ds : List ℕ := [2,3,5,7,11,13,17,19]
private def g0 (s : ℕ) : ℕ := (((((1 <<< 16384)-1)/0x3) >>> (s%2)) ||| (((((1 <<< 12288)-1)/0x7) >>> (s%3)) ||| (((((1 <<< 10240)-1)/0x1f) >>> (s%5)) ||| (((((1 <<< 14336)-1)/0x7f) >>> (s%7)) ||| (((((1 <<< 11264)-1)/0x7ff) >>> (s%11)) ||| (((((1 <<< 13312)-1)/0x1fff) >>> (s%13)) ||| (((((1 <<< 8704)-1)/0x1ffff) >>> (s%17)) ||| (((((1 <<< 9728)-1)/0x7ffff) >>> (s%19)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g0Eq (s : ℕ) : g0 s = blocked s g0Ds := by rfl
private def g8Ds : List ℕ := [23,29,31,37,41,43,47,53]
private def g8 (s : ℕ) : ℕ := (((((1 <<< 11776)-1)/0x7fffff) >>> (s%23)) ||| (((((1 <<< 14848)-1)/0x1fffffff) >>> (s%29)) ||| (((((1 <<< 15872)-1)/0x7fffffff) >>> (s%31)) ||| (((((1 <<< 9472)-1)/0x1fffffffff) >>> (s%37)) ||| (((((1 <<< 10496)-1)/0x1ffffffffff) >>> (s%41)) ||| (((((1 <<< 11008)-1)/0x7ffffffffff) >>> (s%43)) ||| (((((1 <<< 12032)-1)/0x7fffffffffff) >>> (s%47)) ||| (((((1 <<< 13568)-1)/0x1fffffffffffff) >>> (s%53)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g8Eq (s : ℕ) : g8 s = blocked s g8Ds := by rfl
private def g16Ds : List ℕ := [59,61,67,71,73,79,83,89]
private def g16 (s : ℕ) : ℕ := (((((1 <<< 15104)-1)/0x7ffffffffffffff) >>> (s%59)) ||| (((((1 <<< 15616)-1)/0x1fffffffffffffff) >>> (s%61)) ||| (((((1 <<< 8576)-1)/0x7ffffffffffffffff) >>> (s%67)) ||| (((((1 <<< 9088)-1)/0x7fffffffffffffffff) >>> (s%71)) ||| (((((1 <<< 9344)-1)/0x1ffffffffffffffffff) >>> (s%73)) ||| (((((1 <<< 10112)-1)/0x7fffffffffffffffffff) >>> (s%79)) ||| (((((1 <<< 10624)-1)/0x7ffffffffffffffffffff) >>> (s%83)) ||| (((((1 <<< 11392)-1)/0x1ffffffffffffffffffffff) >>> (s%89)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g16Eq (s : ℕ) : g16 s = blocked s g16Ds := by rfl
private def g24Ds : List ℕ := [97,101,103,107,109,113,127,131]
private def g24 (s : ℕ) : ℕ := (((((1 <<< 12416)-1)/0x1ffffffffffffffffffffffff) >>> (s%97)) ||| (((((1 <<< 12928)-1)/0x1fffffffffffffffffffffffff) >>> (s%101)) ||| (((((1 <<< 13184)-1)/0x7fffffffffffffffffffffffff) >>> (s%103)) ||| (((((1 <<< 13696)-1)/0x7ffffffffffffffffffffffffff) >>> (s%107)) ||| (((((1 <<< 13952)-1)/0x1fffffffffffffffffffffffffff) >>> (s%109)) ||| (((((1 <<< 14464)-1)/0x1ffffffffffffffffffffffffffff) >>> (s%113)) ||| (((((1 <<< 16256)-1)/0x7fffffffffffffffffffffffffffffff) >>> (s%127)) ||| (((((1 <<< 16768)-1)/0x7ffffffffffffffffffffffffffffffff) >>> (s%131)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g24Eq (s : ℕ) : g24 s = blocked s g24Ds := by rfl
private def g32Ds : List ℕ := [137,139,149,151,157,163,167,173]
private def g32 (s : ℕ) : ℕ := (((((1 <<< 8768)-1)/0x1ffffffffffffffffffffffffffffffffff) >>> (s%137)) ||| (((((1 <<< 8896)-1)/0x7ffffffffffffffffffffffffffffffffff) >>> (s%139)) ||| (((((1 <<< 9536)-1)/0x1fffffffffffffffffffffffffffffffffffff) >>> (s%149)) ||| (((((1 <<< 9664)-1)/0x7fffffffffffffffffffffffffffffffffffff) >>> (s%151)) ||| (((((1 <<< 10048)-1)/0x1fffffffffffffffffffffffffffffffffffffff) >>> (s%157)) ||| (((((1 <<< 10432)-1)/0x7ffffffffffffffffffffffffffffffffffffffff) >>> (s%163)) ||| (((((1 <<< 10688)-1)/0x7fffffffffffffffffffffffffffffffffffffffff) >>> (s%167)) ||| (((((1 <<< 11072)-1)/0x1fffffffffffffffffffffffffffffffffffffffffff) >>> (s%173)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g32Eq (s : ℕ) : g32 s = blocked s g32Ds := by rfl
private def g40Ds : List ℕ := [179,181,191,193,197,199,211,223]
private def g40 (s : ℕ) : ℕ := (((((1 <<< 11456)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffff) >>> (s%179)) ||| (((((1 <<< 11584)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffff) >>> (s%181)) ||| (((((1 <<< 12224)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%191)) ||| (((((1 <<< 12352)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%193)) ||| (((((1 <<< 12608)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%197)) ||| (((((1 <<< 12736)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%199)) ||| (((((1 <<< 13504)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%211)) ||| (((((1 <<< 14272)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%223)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g40Eq (s : ℕ) : g40 s = blocked s g40Ds := by rfl
private def g48Ds : List ℕ := [227,229,233,239,241,251,257,263]
private def g48 (s : ℕ) : ℕ := (((((1 <<< 14528)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%227)) ||| (((((1 <<< 14656)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%229)) ||| (((((1 <<< 14912)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%233)) ||| (((((1 <<< 15296)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%239)) ||| (((((1 <<< 15424)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%241)) ||| (((((1 <<< 16064)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%251)) ||| (((((1 <<< 16448)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%257)) ||| (((((1 <<< 16832)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%263)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g48Eq (s : ℕ) : g48 s = blocked s g48Ds := by rfl
private def g56Ds : List ℕ := [269,271,277,281,283,293,307,311]
private def g56 (s : ℕ) : ℕ := (((((1 <<< 17216)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%269)) ||| (((((1 <<< 17344)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%271)) ||| (((((1 <<< 8864)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%277)) ||| (((((1 <<< 8992)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%281)) ||| (((((1 <<< 9056)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%283)) ||| (((((1 <<< 9376)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%293)) ||| (((((1 <<< 9824)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%307)) ||| (((((1 <<< 9952)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%311)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g56Eq (s : ℕ) : g56 s = blocked s g56Ds := by rfl
private def g64Ds : List ℕ := [313,317,331,337,347,349,353,359]
private def g64 (s : ℕ) : ℕ := (((((1 <<< 10016)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%313)) ||| (((((1 <<< 10144)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%317)) ||| (((((1 <<< 10592)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%331)) ||| (((((1 <<< 10784)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%337)) ||| (((((1 <<< 11104)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%347)) ||| (((((1 <<< 11168)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%349)) ||| (((((1 <<< 11296)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%353)) ||| (((((1 <<< 11488)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%359)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g64Eq (s : ℕ) : g64 s = blocked s g64Ds := by rfl
private def g72Ds : List ℕ := [367,373,379,383,389,397,401,409]
private def g72 (s : ℕ) : ℕ := (((((1 <<< 11744)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%367)) ||| (((((1 <<< 11936)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%373)) ||| (((((1 <<< 12128)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%379)) ||| (((((1 <<< 12256)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%383)) ||| (((((1 <<< 12448)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%389)) ||| (((((1 <<< 12704)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%397)) ||| (((((1 <<< 12832)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%401)) ||| (((((1 <<< 13088)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%409)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g72Eq (s : ℕ) : g72 s = blocked s g72Ds := by rfl
private def g80Ds : List ℕ := [419,421,431,433,439,443,449,457]
private def g80 (s : ℕ) : ℕ := (((((1 <<< 13408)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%419)) ||| (((((1 <<< 13472)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%421)) ||| (((((1 <<< 13792)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%431)) ||| (((((1 <<< 13856)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%433)) ||| (((((1 <<< 14048)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%439)) ||| (((((1 <<< 14176)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%443)) ||| (((((1 <<< 14368)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%449)) ||| (((((1 <<< 14624)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%457)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g80Eq (s : ℕ) : g80 s = blocked s g80Ds := by rfl
private def g88Ds : List ℕ := [461,463,467,479,487,491,499,503]
private def g88 (s : ℕ) : ℕ := (((((1 <<< 14752)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%461)) ||| (((((1 <<< 14816)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%463)) ||| (((((1 <<< 14944)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%467)) ||| (((((1 <<< 15328)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%479)) ||| (((((1 <<< 15584)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%487)) ||| (((((1 <<< 15712)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%491)) ||| (((((1 <<< 15968)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%499)) ||| (((((1 <<< 16096)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%503)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g88Eq (s : ℕ) : g88 s = blocked s g88Ds := by rfl
private def g96Ds : List ℕ := [509,521,523,541,547,557,563,569]
private def g96 (s : ℕ) : ℕ := (((((1 <<< 16288)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%509)) ||| (((((1 <<< 16672)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%521)) ||| (((((1 <<< 16736)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%523)) ||| (((((1 <<< 17312)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%541)) ||| (((((1 <<< 17504)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%547)) ||| (((((1 <<< 17824)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%557)) ||| (((((1 <<< 18016)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%563)) ||| (((((1 <<< 18208)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%569)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g96Eq (s : ℕ) : g96 s = blocked s g96Ds := by rfl
private def g104Ds : List ℕ := [571,577,587,593,599,601,607,613]
private def g104 (s : ℕ) : ℕ := (((((1 <<< 18272)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%571)) ||| (((((1 <<< 18464)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%577)) ||| (((((1 <<< 9392)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%587)) ||| (((((1 <<< 9488)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%593)) ||| (((((1 <<< 9584)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%599)) ||| (((((1 <<< 9616)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%601)) ||| (((((1 <<< 9712)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%607)) ||| (((((1 <<< 9808)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%613)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g104Eq (s : ℕ) : g104 s = blocked s g104Ds := by rfl
private def g112Ds : List ℕ := [617,619,631,641,643,647,653,659]
private def g112 (s : ℕ) : ℕ := (((((1 <<< 9872)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%617)) ||| (((((1 <<< 9904)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%619)) ||| (((((1 <<< 10096)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%631)) ||| (((((1 <<< 10256)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%641)) ||| (((((1 <<< 10288)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%643)) ||| (((((1 <<< 10352)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%647)) ||| (((((1 <<< 10448)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%653)) ||| (((((1 <<< 10544)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%659)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g112Eq (s : ℕ) : g112 s = blocked s g112Ds := by rfl
private def g120Ds : List ℕ := [661,673,677,683,691,701,709,719]
private def g120 (s : ℕ) : ℕ := (((((1 <<< 10576)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%661)) ||| (((((1 <<< 10768)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%673)) ||| (((((1 <<< 10832)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%677)) ||| (((((1 <<< 10928)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%683)) ||| (((((1 <<< 11056)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%691)) ||| (((((1 <<< 11216)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%701)) ||| (((((1 <<< 11344)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%709)) ||| (((((1 <<< 11504)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%719)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g120Eq (s : ℕ) : g120 s = blocked s g120Ds := by rfl
private def g128Ds : List ℕ := [727,733,739,743,751,757,761,769]
private def g128 (s : ℕ) : ℕ := (((((1 <<< 11632)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%727)) ||| (((((1 <<< 11728)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%733)) ||| (((((1 <<< 11824)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%739)) ||| (((((1 <<< 11888)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%743)) ||| (((((1 <<< 12016)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%751)) ||| (((((1 <<< 12112)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%757)) ||| (((((1 <<< 12176)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%761)) ||| (((((1 <<< 12304)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%769)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g128Eq (s : ℕ) : g128 s = blocked s g128Ds := by rfl
private def g136Ds : List ℕ := [773,787,797,809,811,821,823,827]
private def g136 (s : ℕ) : ℕ := (((((1 <<< 12368)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%773)) ||| (((((1 <<< 12592)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%787)) ||| (((((1 <<< 12752)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%797)) ||| (((((1 <<< 12944)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%809)) ||| (((((1 <<< 12976)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%811)) ||| (((((1 <<< 13136)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%821)) ||| (((((1 <<< 13168)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%823)) ||| (((((1 <<< 13232)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%827)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g136Eq (s : ℕ) : g136 s = blocked s g136Ds := by rfl
private def g144Ds : List ℕ := [829,839,853,857,859,863,877,881]
private def g144 (s : ℕ) : ℕ := (((((1 <<< 13264)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%829)) ||| (((((1 <<< 13424)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%839)) ||| (((((1 <<< 13648)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%853)) ||| (((((1 <<< 13712)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%857)) ||| (((((1 <<< 13744)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%859)) ||| (((((1 <<< 13808)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%863)) ||| (((((1 <<< 14032)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%877)) ||| (((((1 <<< 14096)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%881)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g144Eq (s : ℕ) : g144 s = blocked s g144Ds := by rfl
private def g152Ds : List ℕ := [883,887,907,911,919,929,937,941]
private def g152 (s : ℕ) : ℕ := (((((1 <<< 14128)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%883)) ||| (((((1 <<< 14192)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%887)) ||| (((((1 <<< 14512)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%907)) ||| (((((1 <<< 14576)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%911)) ||| (((((1 <<< 14704)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%919)) ||| (((((1 <<< 14864)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%929)) ||| (((((1 <<< 14992)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%937)) ||| (((((1 <<< 15056)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%941)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g152Eq (s : ℕ) : g152 s = blocked s g152Ds := by rfl
private def g160Ds : List ℕ := [947,953,967,971,977,983,991,997]
private def g160 (s : ℕ) : ℕ := (((((1 <<< 15152)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%947)) ||| (((((1 <<< 15248)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%953)) ||| (((((1 <<< 15472)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%967)) ||| (((((1 <<< 15536)-1)/0x7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%971)) ||| (((((1 <<< 15632)-1)/0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%977)) ||| (((((1 <<< 15728)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%983)) ||| (((((1 <<< 15856)-1)/0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%991)) ||| (((((1 <<< 15952)-1)/0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >>> (s%997)) ||| 0))))))))
set_option maxRecDepth 12000 in
private theorem g160Eq (s : ℕ) : g160 s = blocked s g160Ds := by rfl
private def dsRaw : List ℕ := (g0Ds ++ (g8Ds ++ (g16Ds ++ (g24Ds ++ (g32Ds ++ (g40Ds ++ (g48Ds ++ (g56Ds ++ (g64Ds ++ (g72Ds ++ (g80Ds ++ (g88Ds ++ (g96Ds ++ (g104Ds ++ (g112Ds ++ (g120Ds ++ (g128Ds ++ (g136Ds ++ (g144Ds ++ (g152Ds ++ (g160Ds ++ [])))))))))))))))))))))
set_option maxRecDepth 10000 in
private theorem ds_eq : dsRaw = primes := by decide +kernel
private def packed (s : ℕ) := (g0 s ||| (g8 s ||| (g16 s ||| (g24 s ||| (g32 s ||| (g40 s ||| (g48 s ||| (g56 s ||| (g64 s ||| (g72 s ||| (g80 s ||| (g88 s ||| (g96 s ||| (g104 s ||| (g112 s ||| (g120 s ||| (g128 s ||| (g136 s ||| (g144 s ||| (g152 s ||| (g160 s ||| 0)))))))))))))))))))))
private theorem pack_eq (s : ℕ) : packed s = blocked s primes := by
  rw [← ds_eq]
  simp only [packed,dsRaw,blocked_append,blocked,g0Eq,g8Eq,g16Eq,g24Eq,g32Eq,g40Eq,g48Eq,g56Eq,g64Eq,g72Eq,g80Eq,g88Eq,g96Eq,g104Eq,g112Eq,g120Eq,g128Eq,g136Eq,g144Eq,g152Eq,g160Eq]
private def computed (b : ℕ) := (2^width-1) ^^^ (packed (width*b) % (2^width))
private theorem computed_correct (b k : ℕ) (hb : 1009 ≤ width*b+k) (hk : k < width) (ht : width*b+k ≤ 1018080) :
    (computed b).testBit k = true ↔ (width*b+k).Prime := by
  have h := bits_correct (width*b) k hb hk ht
  simpa only [computed,bits,pack_eq,Nat.testBit_xor,Nat.testBit_mod_two_pow,
    decide_eq_true hk,Bool.true_and] using h
private def word (k : ℕ) : ℕ := (if k < 6 then (if k < 3 then (if k < 1 then 0x800808820008000008208020228200200820008000020a00020000000800a00220808008200008a20800200200208200000220000000a20020008820008808820220000208800020008800a08220028028220208200808028220000a08000200020800020000020000a00028020028020008000000208820200828800208020000808000028200208000008020020008800808200220808208828028000000208808000800a08200020228800008028028000a00000220008020a00a00820028200020000800808000220a08028800020200000008020220000a00000820000020200820828200820208208028008020a08200800020220808a00000200800808028020200200a00820800208820200008800008200000020008008800008200028028220a08800820208200808800000020a20000208020220800200a28828000800000008020220820000008828008a00008a08000020a20800a20808208200000008800200800208200028200200000228800020020200808800208000000820828008220000808008000a00a08820800228020808228008020800200208020000000800220028228800000808000220a00008008008200820a08a00020000820808000820028000008a20800200a00008208820000a00200208000200820200a00800000020208028028200a00a00a08020000020000a20008228000800828008200020a00000828208a00200000800008800a08a08800020220008028800200a00008220008028200000820808020220800228008000820808220800200a00800a00828228020800808000028a20200020000208000a00028028008800a08820828000000800a28000020220208008820028800000200028020000208800820020220008808028000000a08220008008020208200808000220808220008000a20a00200800220200a00828808228820808a00800200220200028008000020a08808020000800000220808008220008208008220a20800208828200000a00220820228000808a00020208800000800020200a20a00028008028a00208020008028020808a20808200000a00028000208200200a28820008000808008020028820000820820200a00200a20000028820000200828228220008808808220800808008008228a00800828808228800200800020208200000000828008a20a08a00008020020a08220020208200808028000020820208228800020a00a00828028220020808208800208220200808800008a20008a20008028a00a00200800220220808820808020200808220028208a00800a20828208020a08200820000a00208808808008a20208828028020220208820808228020800228800200a20a08208028228800800a28028208820a00a08800228a20208828828208a20a08a28ac else (if k < 2 then 0x20020a00200820008000200000020800220000a08200000228800000000028008000808208800228a20000020000008200800028008000020008820820028220000800000000820208208800208200200a28800000000008808820028a00200800820000a00200808020008000800220000208200808800800200200808220028020000a00820808028020a08800020208020000820800200200200a08020008200808220020200000800220000000800200208808020800000208808028000808008820200020008808808208220808220008000800200220008228200000028000000a20a08220008000800200800020028020808808820028000200000820008a00008020020000000a08000020008020000220008220800000000800008a00800208000220000a00a00000008800000028020208a00008a20008000200a00000808020200008a08000020a00a00228828020000200020808200020800200800200020008020008008020208208020000220800a00020008000000a08800220020800000808020200200a00000008820808808800008200208820000000800208220000028a00008820808200200008a08808220000000020020020a00200808020000820008800020200820200008008208220000828020020820200020828008020808208808200020800220020220200800a20000008800208000020020220208028028008000808200000000a20208000008228220000028000020a20000008800008200a00820028208800208200800008800000828820208200208a00000000800800a00028020220000200000200220000220808000000a00000808000820a08008800008820008008008200800200028000020220800800808200220808800000200020000228028020000800a20000208800a00a00800008000008020808200020200a00000020800a08000828208020800000008020200800020008220800a00008800008820800808800208220200000808000000a00020028008020008a20000228000000808000020020008228020200a00200028808208800008008000200220208808028200000808828008028200000a00000028000000020800020200a08000820008800800a08008220020808008820028000208820028000020200a00020020800a08820020008000000008808200200800208008208a00000a28028200820800208000020a20008808000200a20000200028008200208800820200220800220800020800800000808020a00200028828000000a08008020220800000020800008a00200a08028008800008800020208220800820808220220208000820028800200a00020200800008a00820200200000000820008800a08800000028020208020000020020800228800220800008228028020000 else 0x800008800208020200800020220000008800028208000800828008000020200200000000200000008808020800008200028020000800220020228820808208020020800208800820200220800200000020020a00820808220020000028808200200200020820208a00000800000028020a08000000228800208820020008a20200a08000020020000020008008000800200008000000a00200008208200800228008020000800000800020a20200020808000800800200008008200808a20028028220808020000200a00008200020008200000208028200000000208800008820200008028008220200a08008020000808a00028200000000028800020a00800008020000a00200020820200000200208020028000208000000008800808a28008008000200000000220000800a20800220800a00028008208800800a08800200820800200020000820200008000200200808808028000220008800800208020800a00800200200008020020028000000228028028020208a00000020a20008828820008000000020008008220808a00000008200008a20000000820200000800008200800028808020820208800020008200200000828000000808a28020000a00008800808020200008a00808200020200000000028000200028008228800800a00800200200008000028008000800820000000800a08020020028000008a00000000a00800008808220000200a20820208800000200800020200200028008000200008220020028800208220820020000808008800020a00800228008200a00200200808200000a00000820200a00000820020200020008828008008020200a00820000200000000000020820008208008200a00800000820020820a08200820228a20008008828200000000020008020200200020808020020800828800000a00008200028000200000000828220000800208000220200000820008008000000a28008000000200800008000000008220800200020208008008200200800808020000020000200000208800000020028000a20008020020000220808820800200220000808800200200200028820028000200228000220820800808020020000208028828000020200200028028a00000020000028220800a00008020a00a08008020000800800a00800008000a08000020028020200020800000a00200a00000008800200a00028220000800800008020020a08208800020800800a00020228820000808020208220000828000000020000808000028800a08000808000020008200808200020000020820228200800020828000800008208820000a00208808000000800a08008000008000008800820020000008828000200220a000280080088000000208202080002008000002082200000288002082208000000)) else (if k < 4 then 0x20000000a20800208000000020800200200a08000808220a00000228000008820800800800000a00208028020000220a08820020008a00208a00000000220800220000200800a08020008000a00000a00008020820208a08000028000208008020200820000000000008000808020008028000000200008200000a00008020028a00000800800008820208000800008200008020800008a00800228000020220200000000000000000228808000020000220828008000000208808228020808800000220a20000828808000a00000008028020800800820008200000008208000020220800008000200200a00828028020020208000020200820000000800208820200208020020820800000000200020000a20008020020200228000028000200008800000800a00000800008200008820800200000a00820020000800808200820020200000a20008220820a00008008008000200028000020800000800800008220000000028208800800220008000800200000028200200008200000000800a08000020220000800800820228000000208800000200008020000200820208008028028800008000808208000808200800020000808008020028200800820800208020a08000020000020008800000208a20200000008000200200020820020200000808808000820000220800220000800828000020800808200800020a20208008828008820800828008028220000220008200020008000808220000a08020800000000a00000008028020208a00000000000200808020000a00008008000000800a00a00820020020800008808000220008000820208a00000a00020200800000008800008820208828008208800a08a20000000220a00020000208000800208000000a00000008028028000200000828000020200208800028020000000820000020200000008000a20800820028000000800208008000000008000800028800800220828000800800208000208200000828800008200008028028000a00200820020200200008200008000020a08228028208a00200000820208000000208000200220000800000200220200800008020020808200808208000800200808000220200220000008a00a00200800020800208208020200200000828808000800000020020020220008a00020020000808828008200800200020800028200000800028200000808800820200020008020008208020008820020020a00208a00020000220008000000000000a08220808000800a00008000208020208800020028a00000000020208820200800000020800a08020800008220800200800200020000228000200000200a08800200800008a0080002002000080882000020020082002000880020002000002002080820800800000080800800020000 else (if k < 5 then 0x200820800000820008800800228200208820020008000808808008000000200a20000000000000a00800020020808200008000800a00800808208800800800000228800000000800000220808000000000000208200000200220800020000220020208028000028800800820800000800000a08000220000208808000200020200000020008820208200828028200000808008020200200020808020800000808808000000808800800000200208008020000200a08800000000200808800008020020008028808000a00008220020200000000008028228020200808020000a20000820008208820200800000008a00008800000200020800820000200a20008008000208200800820020000800808000800028020208028808200020a00028008020000a08020000028220008000000000200000000028228000800000000200020800008000228220008800820200200000a08008000220208200800220000000820000000800200020808000000800228800008820800000000008020200808020208000800028008000a00000000800000020000828000000820208020008008000a00828820028020200208820220800008000820000800200200008020a20000a00020228000000220000200800008200028020200800800008000820000200800000220200800028200820000820000008800a08820028008020800200800200200200028828008200200800020220020808208000200820200000808008800808808020028800000220008228020800020000000000208020000200a00000820808200020208008020020020200008800000200800208000028020008020820000020000228808200820208008000200800800a00008020800800a08000020a20000008008208000a00000000000020800000000000020008228000220000008228820028000800000020028020008800820200200008020008008820800008028008020800000820000200000008008220200200208808020a00200828000008800000000020000a00200800008200020008208000028a00000800800000200008a00808020200008020808208000a00008000208800a08000000020820000828028008800a00200008020200008000020028200800200808200a20008020828200000800228000000800800a00820028800000000000000220000828008000020000000820000220808008000220000808208000028000a00208000228020a00800020200800000800000008220208a20028028220208000800220200008020808020220000000800220800800200008228800a00208020028000000000800000800808808028000200a00000008208000808028000220020208020008208800a00200028200020a00000800020000008828000000a20208808 else 0x8000a20208000020020020008228008020800a00020000208000000000800020800a00a00800000a20200800828008220800028000000000000a20020028000008808000220000808000028208800000208828200800200200000228020008008000200220000028008000200800800808000200000220808000820000008028020000800820000020000208200000000220208008808200020808000020020020008200008028020800a00000000a20000228028000200000a20008020800200808020020800008020820208220800000008000200800a00800028200008028008000020208220808020000800200020008000200000020028820208808000208000000a08020000020000220000000020000020008000200200200820200000a00a08800000000a00208800008800008008828000800208820008000200a00020808020000008008808020020800208828000000800800020000000a00200800028200000828020000020200800008008a00800020820200000008828000200200a00000820000000200808008220800000000000208000208020020208a20000000008008820800200000008020800220808000200800020008028000200220020200800008208020000000000820800200800200200020000a20200a00800220200008800800200000000208028000200000a08828000000008200020200000000020800008800808820008008020200020808008000808800008020020200228000200200200008028008800000208820200a20000000808000800208228008008220808000000220000000200000020a00800208000000000000020028228820200000020008a00200808008000000a08808020028000800820020028220000208800220a00808020000200000a00000800200000000000020228a20000820000000220800008000020200a00020800228020800a20000000a00000200008008200000208020008000808a08000000000000008028200000808008020000020008000820020020000808000200020008020000008800a00200008200800200800820200820208000028000000008820028020200000220800208000808200808020a20208200800020a00000008000020020a00200000200000200808800208a20808220000028820800820008020020808000808200a00000200008008a00200220828020020000808000000200208028020000800008a20008000a00200a20820008000808220808000800a08000000220200000208028000020200800000008200200808820008220a08220008000000208800028208000800800800200800000028008028200000208020200000000800020020820008028820200a00208a00020020a008002200000002200002088080008208000200002002))) else (if k < 9 then (if k < 7 then 0xa00000020008800a00808020000a00008028008200800208808008008020200220008008220000000008220800008208020020a00a00228000200020008000820228000008820800008020800028020008200808800000220000800a08000020000008028808020a00200a20800200820800200020200820200800000200000800800000028800200a00000028020000808800020000808020028208200000020028000000208200800008000200028820000a20200008000020820208a20808208000008000000200220800208020208a00000828028020800200800000008200200008020008000200200028000000800800020200000808a28000200000800000008020800200a20820000000808000800008020208000008200220a00000020020200008820008020200000a00800000220200008000220000000800808208000800000820220000000820800008000a08200020000a20008800828000220008a20000020000208200028220a00000208820008000808808000208020200008000000020000020020008800800820020000200808000008020020000028020208000000808008008820000a08820000220200008008200000808220008000000800a00008200200000220008220820a00228000020000a00000800008800000800000200220000808820000220000820000008800200800028028000000828000000220200028020028000200220020228020200008800000020008800020208820800200008000a00208800028000020000220800000800200200800208200a00208000208000000808800020000008808820200a00200208020020000000220000200000000008808020a00000000020200200a00000808220020008000020020a20008020800008200008000020028020800000820020000800228000020200200020808200000a00820008028020008200800028000200000028200000808820008008020800020808200220008008008000220808000828200200200a08828208000008000020028a00200000800008800008200028020020008a20000020020800228000020000000008028008800800000020220000a00208000020800200028000208020200820020000000200220800200200008000800000800800008800008000000828820000000a08800800200820000000028000200008208000008820008800020220200800008800200a00000008820008000000200008208000a08808020208020200028800200a00000828000000020008a00828000000800208000200800808008820028800000200828008000800200020028800000820800200820000000008028020a08000008000220008808000220020a00028000028800000828000008020000a00020200000008008828200020a0020 else (if k < 8 then 0x28000020000800000028020008820800200200800220000008800200020800028020000800000200800008828800008200208808028020000808020000228000808200000020000800200828000200800a08000220000000208000200a00008000800000020200020008008a00000020820220200800a00800200000000020008020800000028008200000008800020200000000020808000a00008808000000020808200000028000800228000000800200008020008800000220008208020000200000020000200020820000000008220028000800208820020200200008200808020820a00008808028000200208828028020000800020208200000820800208800008800028020020a00200820208020800228008000220000000820000000800a00008000000200008800200820000820808000000a00000000028a00a00000008028200008200000220200800000808000200800020020200800808000020008800000820008208020008208020000800200820000008220008220808000000008200020000800000008800008800808a00000200000000020008208200a00008000000a20a00800008000200800220808000020808008828008200200020800020000000808020000820000820000000200000208000020820008000820208020808208800220800008000028208800000808800208800a08000020000020208000028000820008828000000020808000020200000808008000000000200028020020200000808000000020808008800008200000000020200820008a20028028000200800000000200800020008200a20000220808000800200800028028020808208820020000000000008008200200220000000020208000800200020008020000200820800200000220000800a08000000820200000000028200200820800008a00a08200000000220200220008000200800208000020200000000808000800000020000020020800808000208800208000808200000a08808000028220800000020008220000800000220020000028800208a00000a00808208020200a08020200000000000020200800008820028028020008000808020200008820800200820208028000020a00a00208008008800008200020228220200000000000000800000000028000808200020208000800820808000220000008000200a00000820800020820000008000000220000028028008020808028008028800000200020220000000008000000820a00208808220000a00028800020000a00800000208220208008800200000800220000008800008200028000200000820808020000208028820200000800208808220020200800800220220000000020208000800a00000028000008020800008020000000800200020208020800028 else 0x8200200820028200000808200000228020208008020208000208200000000820800820000200220000000808020a00800008800020800800200008000820000000000020200000000020208200000008008000a00008a00008220020000220008220020808008820220800a00800000000820000200000008800000820808008200200828020028800008220000000020000808800200000008220020028200000008020000000008800800200220000020800008020a00028000028a00800000000228200000800000020a00a00220000208800800800008208800808000820200020200800828008200208200020028000200200020000200000828808200000808000800200000000220000020800a00200800000800008828000200820200828008028000008820828228020000020800000a20200220000020000800008820208800200800000020200200800008000800800a08028020020a00200028200200800a00800220a00008000000200800200020000020020200000800008820000800828008000208028000020020200000820028200000a08008020800000020028200000800000820220020200008000020220208000828000a20008200028000a20800800008008200800800008020a20800000008000200a00008008000020000a00800228200200000008008a00000a00000020020800200020200000008000000200000000200008000000000a28020208820000808800000a00208808000000220000220000000000008a00808200200008228000000800a08000808020000000020820000000a00808020200000008000800008020208a08028000800000000028200000800208800020820200028008008800200800008200000800200020008000008808020008200a08220000028820000000008020000800008000020000800000028000200000800808228000000008020008200000028008008000800820020000800000020808008220008828800000200808000800200800200800820020820008a08020200800200800008000000800008008008200200a00808008020808008008220220000020800228200a00808000020000208800000008000200028020008000800a28000028200200220028020200008000008200220208020020000800000220008028800808800000020820008028020000200200208000000800a00820020200220008000000200800200200020208000a00020020220800200808000008820200008000200800008220028008820000000020200000800000008000200000008008220200000200000028800208008800008220200000000200a00008208000028200000800020008000808a08800020000200200020000000a00a20828008020000208800220020200800828000820808a)) else (if k < 11 then (if k < 10 then 0x800028000800200020808000020000800000220200200200800008a00200208800028020200808000000000208828800208020200000000000820000800020020200000028008220800800000808200a00000000008200800008a00020200820000008008000220008208000028a00808a20020020000008020000220820a00200000000800200028008020800208a00020028020000020020008a20a00208000028200808800000008020000200800200000a00028000028000200000800008000208000820020020200000808200800800828020028000800220800228200000008800000020800008008000200000a00808208000008800000008a00200020820008a00208228020000020200200000000000000a28800020020000028820220200200800028020020800000000200200000008000208800800a20008008020200220008020200008820008000200a00000020208200000828808200000808000800000800008808000000000200a00000000200200800020228020000220008000800208208828000000000200020208020800000000220800008000800200820a00020028000020a00200808008000000a00800000200000000800008200000208820000820000800020220000008028008208820000a00020000200000800008020200800200808000820200008000220000000820000008800200800000200220008020020008800808828008028200000800820000220800008800220820a08000820220000a00a08000008000800a00000000820200808808000820000008008028a00208a00000200200800008800200220000000020200200200000820020820008008000000a00208000008208000008028000008020a00800020000220800220000200020000200008208000a00008000008820000800020000a20000808800208200808000020000a00008000808028000008020000000800208000028220800800020800000000008a00800020800008808028000000000808000000a20a08800800000220800020000000800200020000200200000220820208000008008020028800208800008200200200a08000000820800220028208200808000008000000000208000008a00a00200800208020208000800020020200020008008820a00020020028200200020000020000008800000000220200228000000000000800020220800008208800220220008008820000020000808028008000a00a20808008000000020000000800a00200800208200800008820028000200008000220200000828000000a20008220000000820800220808000020000008008020a2020020082802080080000002820002080000880000822000080000020020080880000000802000820080802800000880000000080080020800000 else 0x8000200028808200000808a08820020820008800008000820200a08000008000200820028020020008800808200000000000000020200a00a20000208000808a08000008a00000020828200200800200008020800800220008208200808000000020020008020000220200000208800220800200000000200020008820820008800a00208020000220208220000020000800200008000820008020820200800000a28828220000800000820020200000000020008a20808000000028000a00000000008000008020008200000a08000000008800800200008000000000a00820000200200000028000220008008000000020200000000020020000020008020000000200008008a00800220028000800800208000008220200020000200000808220000008000808800028000220808808000020a00a08020000028800000a20828000820a00008020200000008020820008800008000008000020008220008200220000228000000a00800000828000000a00020028008800008008000020220000028000200200200808008028800000000000020220808200000200000008008800200800200808000220020000000000028000000800808200200000828000020200800200820200200008020008020200a00228020000800800228800020820208800000020220008808020000820800228000000820200000000028020800808000000000000028000020800200000000208820a00a00000200200000008000200020808008000028200008800828008220000208000020000808220000008000200028808028000800000020020a00000028000200820000000008008820208020028200000000800800200200208028820000200200200820020000800a00820008000000820000000000a00a00000008000a00020800000200800208008200220800020008220000a00000000020000000808000200a00208800020008820208208020008200a00200000028000000a20808000000008000808020a00800808028000800008208820000000200000828208000000208000008800200000008200200808008000220020008020000200000800220020000020000a00020020000008020028000220200208008000a20000200000000020000208008020820808200828020800000200028000000800800000228020008028828008800000200000000020000200020220020808800800000800208200020000800000800000200800a08000000008020000028008208200008a00000028a00000800000000020800020008220200800008828020000a00000808208800a08200000000200000020800200200a00800000008200000800820000220808a00800220800808020028020000000000000208000800a08020228800000028800200820a00) else (if k < 12 then 0xa00000020020800000820208000000800000000800208000020000200000200820000020a00000800208200008008808000000008808028028a00200020000028020800000000020000800000800200000a00000000228000008a08020228000008008028000000008820020020800000200828228000000000800000a00008000008000200800020000008020a00a08000008020008000020200000000800020008a20200820008200000800008800200000000208800008a00000a00808020820200a08000000820000008820000800000000020028200000220000008020000220808020220808008008000200000200000200020a08000000220200208800000200a00800800028008020200200000000020000800008200800000220020028000800a00800020820800008020220020000000008200a00a08020000008020808220820000000000008000220220008200020020200200808800008000008808820000a00200820020200800200000008008020800000808208220000828008200800a00200000200800800008820228800808000000008200208820000000200a00020000008800200020000028220008808000220220800000800008800200020800000000a00000020200820008020028008a00a00020000000820008000828208200000a00008000000a08008820028000800020020200000200800820000000200028000000220a00800008000820200020000028020008808800020220008028020228000800008000008000a00000800000a00000800008000a00008000000000020200000820000200008a20000020800008228828000800000000808008000008208000000020208800800008a00008228028020000000800808020000800828000200820208200008208000000000020208000000a08020008200000820000008a20200008020020200a00800820200020008200808200a00a00200828008800000020020028020800000000008800200800828000000800820028008a20208220800200020800200000020000808220828000800200a20000200800000808800000820000008020200000208200000028220808800020020000000020800000220008028820000200800220000200000808008000200000000808020000000808228000000200200020008200000008a20000200800800220820228000000008000020820808000000220820200000008200800008828028028200000a00028000000000020008020020200208000008000800208820008000008000820200a00008020800000000200008000020820000a00008008200800a00008000800000000800228800800800020220000000a00000008a20000828008200000000020000020200808000808008020008a088002008002000008200 else 0x8000000028020208020800208000208820200008028008820800a20020000800000a20800028200008000000020a00208000800000000000028008200020008208800200800200020808000800808000000020020000000000028200800020800000200808020800220000000820820000000008200020228020208808000008000200200000008220200820828000220808800000000020208028008028000800800000208000008200000008020000008000000020808800008008000800820800200020800008008020000a00008800000a00200820028000800208208820200a20000808008000800000220008000200a08200800200000800828008000000000200008200a00200000800008800a00200820000000008828000008000008820020028000008820800028000000820800200200208228028028800800000008200800200000800000a20000028020008000200000000000800008800820020020808000008200000808220820220000200008000000800800208000000a00200828800000020200020008008000a00000000000020800200000000820800000020000800000828808028000208000000008200008000800200000a00028000000220800800020020000800220000020a00000000000000200000a20800208800000008800208000008808808200800008a00020000200800220000028020000000808000020200200028200000000828020220020008a08020000200200800020008a00000a08028000800808820028008020008200008020220000008008220800000a20000008020200008000028220008800020200200008020020008000808800020200200000228800200a00208200800020000200808008000820008800820200800000020828208000000000020028820008020028020200000a28800020200008008000008200200800820000020008208800208000000000000208000208008028008000200000820200000008820000220000200000020220000800000008028020008a08020200800200800800000020808028008000a20008020000200020800808800000020000020800220800200028000020000208000000020020208000008000800a00008020000000208000820000220800800008220820200020800008200000020028228000200800820000800008008800000220808808000028800000200800020000000808000020220800208800028000000200000020020000a08020200800000008020200000200a28008020800208800000200200008220008200200008020808028000a00a20800228000200200000028200000820000000020a00228000020000208000028008200000200000200a00008020008008000800820808200800200808800028020200000800008a2000))))
private def tallyData : ℕ := 0x9e9e4df885df4971c598e5ad93bb4300db82a9476c1010000
private def tally (n : ℕ) := (tallyData >>> (14*n)) % 16384
private abbrev Block (b : ℕ) := (0 < b → word b = computed b) ∧
  (b=0 → word b >>> 1009 = computed b >>> 1009) ∧ tally (b+1) = tally b + fastCount (word b) width
private def pc (n : ℕ) := tally ((n+1)/width) + fastCount (word ((n+1)/width)) ((n+1)%width)
private abbrev Check (b : ℕ) := (b ≤ 12 → Block b) ∧ True
private def run (n : ℕ) : ℕ → Bool
  | 0 => true
  | k+1 => decide (Check (n+k)) && run n k


private theorem within {b n k : ℕ} (h : run b k = true) (lo : b ≤ n) (hi : n < b+k) : Check n := by
  induction k with
  | zero => omega
  | succ k ih =>
    simp only [run, Bool.and_eq_true, decide_eq_true_eq] at h
    by_cases he : n = b+k
    · simpa only [he] using h.1
    · exact ih h.2 (by omega)
private abbrev Span (a b : ℕ) := ∀ {n}, a ≤ n → n < b → Check n
private theorem combine {a b c : ℕ} (l : Span a b) (r : Span b c) : Span a c := by
  intro n lo hi
  by_cases h : n < b
  · exact l lo h
  · exact r (by omega) hi

private theorem check0 : Span 0 4 := fun lo hi => within (b := 0) (k := 4) (by decide +kernel) lo hi
private theorem check4 : Span 4 8 := fun lo hi => within (b := 4) (k := 4) (by decide +kernel) lo hi
private theorem check8 : Span 8 12 := fun lo hi => within (b := 8) (k := 4) (by decide +kernel) lo hi
private theorem check12 : Span 12 13 := fun lo hi => within (b := 12) (k := 1) (by decide +kernel) lo hi
private theorem total : Span 0 13 := (combine ((combine (@check0) (@check4))) ((combine (@check8) (@check12))))
private theorem zeroWord : ∀ k : Fin 1009, (word 0).testBit k.val = true ↔ k.val.Prime := by
  have h : ∀ k : Fin 1009, (word 0).testBit k.val = isPrime k.val := by decide +kernel
  intro k; rw [h,isPrime_iff]
private theorem word_correct (b k : ℕ) (hb : b ≤ 12) (hk : k < width) :
    (word b).testBit k = true ↔ (width*b+k).Prime := by
  by_cases hz : b=0
  · subst b
    by_cases small : k<1009
    · simpa using zeroWord ⟨k,small⟩
    · have h := ((total (Nat.zero_le 0) (by decide)).1 (by decide)).2.1 rfl
      have he := congrArg (fun x : ℕ => x.testBit (k-1009)) h
      simp only [Nat.testBit_shiftRight,show 1009+(k-1009)=k by omega] at he
      rw [he]
      exact computed_correct 0 k (by simpa using (Nat.le_of_not_gt small)) hk (by change 8192*0+k ≤ 1018080; change k<8192 at hk; omega)
  · rw [((total (Nat.zero_le b) (by omega)).1 hb).1 (by omega)]
    exact computed_correct b k (by change 1009 ≤ 8192*b+k; omega) hk (by change 8192*b+k ≤ 1018080; change k<8192 at hk; omega)

private theorem piece (b k : ℕ) (hb : b ≤ 12) (hk : k ≤ width) :
    Nat.count Nat.Prime (width*b) + fastCount (word b) k = Nat.count Nat.Prime (width*b+k) := by
  rw [count_spec _ _ hk]
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.count_succ, ← Nat.add_assoc, ih (by omega),Nat.add_succ,Nat.count_succ]
    simp only [word_correct b k hb (by omega)]

private theorem tally_correct (b : ℕ) (hb : b ≤ 12) : tally b = Nat.count Nat.Prime (width*b) := by
  induction b with
  | zero => decide +kernel
  | succ b ih =>
    rw [((total (Nat.zero_le b) (by omega)).1 (by omega)).2.2,ih (by omega),Nat.mul_succ,piece b width (by omega) (by rfl)]

private theorem pc_correct (n : ℕ) (hn : n ≤ 100000) : pc n = n.primeCounting := by
  unfold pc
  have hb : (n+1)/width ≤ 12 := by change (n+1)/8192 ≤ 12; omega
  rw [tally_correct _ hb,piece _ _ hb (Nat.le_of_lt (Nat.mod_lt _ (by decide))),Nat.div_add_mod]
  rfl



private abbrev Segment (a u : ℕ) := ∀ {n : ℕ}, a ≤ n → n < u →
  (n:ℝ)/(Real.log (n:ℝ)-1) ≤ n.primeCounting

private abbrev Cert (a b c j L : ℕ) := 4 ≤ a ∧ a ≤ 100000 ∧ 0 < L ∧ pc a = c ∧
  2^j ≤ a^L ∧ L*(b+c)*1000000 ≤ c*j*693147

-- A power comparison bounds log(a) from below. The upper endpoint and pi(a)
-- suffice for every integer in the segment by monotonicity of log and pi.
private theorem segment {a b c j L : ℕ} (certificate : Cert a b c j L) : Segment a (b+1) := by
  intro n hlo hup
  obtain ⟨ha,hcap,hL,hc,hpow,hmul⟩ := certificate
  have htwo : (693147:ℝ)/1000000 ≤ Real.log 2 := by linarith [Real.log_two_gt_d9]
  have hpow' : (2:ℝ)^j ≤ (a:ℝ)^L := by exact_mod_cast hpow
  have hl := Real.log_le_log (by positivity : 0 < (2:ℝ)^j) hpow'
  rw [Real.log_pow,Real.log_pow] at hl
  have hj := mul_le_mul_of_nonneg_left htwo (show 0 ≤ (j:ℝ) by positivity)
  have han : (a:ℝ) ≤ n := by exact_mod_cast hlo
  have hlog := Real.log_le_log (by positivity : 0 < (a:ℝ)) han
  have hprod := mul_le_mul_of_nonneg_left hlog (show 0 ≤ (L:ℝ) by positivity)
  have hcoeff : (j:ℝ)*693147 ≤ (L:ℝ)*Real.log (n:ℝ)*1000000 := by linarith
  have htimes := mul_le_mul_of_nonneg_left hcoeff (show 0 ≤ (c:ℝ) by positivity)
  have hmul' : (L:ℝ)*((b:ℝ)+c)*1000000 ≤ (c:ℝ)*j*693147 := by exact_mod_cast hmul
  have hscaled : (L:ℝ)*((b:ℝ)+c) ≤ (L:ℝ)*((c:ℝ)*Real.log (n:ℝ)) := by nlinarith only [hmul',htimes]
  have hb := (mul_le_mul_iff_right₀ (show 0 < (L:ℝ) by exact_mod_cast hL)).mp hscaled
  have h4 : (4:ℝ) ≤ n := by exact_mod_cast (ha.trans hlo)
  have h4log := Real.log_le_log (by norm_num : 0 < (4:ℝ)) h4
  rw [show (4:ℝ) = 2^2 by norm_num,Real.log_pow] at h4log
  norm_num at h4log
  have hden : 0 < Real.log (n:ℝ)-1 := by linarith only [h4log,htwo]
  have hc' : c ≤ n.primeCounting := by
    rw [← hc,pc_correct _ hcap]
    exact Nat.monotone_primeCounting hlo
  apply (div_le_iff₀ hden).mpr
  calc
    (n:ℝ) ≤ (b:ℝ) := by exact_mod_cast (show n ≤ b by omega)
    _ ≤ (c:ℝ)*(Real.log (n:ℝ)-1) := by linarith
    _ ≤ n.primeCounting*(Real.log (n:ℝ)-1) :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast hc') hden.le

private theorem joinSeg {a b c : ℕ} (l : Segment a b) (r : Segment b c) : Segment a c := by
  intro n lo hi
  by_cases h : n < b
  · exact l lo h
  · exact r (by omega) hi
private theorem row5393 : Segment 5393 5396 := segment (a := 5393) (b := 5395) (c := 711) (j := 1586) (L := 128) (by decide +kernel)
private theorem row5396 : Segment 5396 5399 := segment (a := 5396) (b := 5398) (c := 711) (j := 6347) (L := 512) (by decide +kernel)
private theorem row5399 : Segment 5399 5407 := segment (a := 5399) (b := 5406) (c := 712) (j := 1587) (L := 128) (by decide +kernel)
private theorem row5407 : Segment 5407 5415 := segment (a := 5407) (b := 5414) (c := 713) (j := 1587) (L := 128) (by decide +kernel)
private theorem row5415 : Segment 5415 5423 := segment (a := 5415) (b := 5422) (c := 714) (j := 1587) (L := 128) (by decide +kernel)
private theorem row5423 : Segment 5423 5438 := segment (a := 5423) (b := 5437) (c := 716) (j := 1587) (L := 128) (by decide +kernel)
private theorem row5438 : Segment 5438 5457 := segment (a := 5438) (b := 5456) (c := 718) (j := 1588) (L := 128) (by decide +kernel)
private theorem row5457 : Segment 5457 5480 := segment (a := 5457) (b := 5479) (c := 721) (j := 1588) (L := 128) (by decide +kernel)
private theorem row5480 : Segment 5480 5506 := segment (a := 5480) (b := 5505) (c := 724) (j := 1589) (L := 128) (by decide +kernel)
private theorem row5506 : Segment 5506 5533 := segment (a := 5506) (b := 5532) (c := 727) (j := 1590) (L := 128) (by decide +kernel)
private theorem row5533 : Segment 5533 5575 := segment (a := 5533) (b := 5574) (c := 732) (j := 1591) (L := 128) (by decide +kernel)
private theorem row5575 : Segment 5575 5610 := segment (a := 5575) (b := 5609) (c := 736) (j := 1592) (L := 128) (by decide +kernel)
private theorem row5610 : Segment 5610 5633 := segment (a := 5610) (b := 5632) (c := 738) (j := 1594) (L := 128) (by decide +kernel)
private theorem row5633 : Segment 5633 5640 := segment (a := 5633) (b := 5639) (c := 739) (j := 1594) (L := 128) (by decide +kernel)
private theorem row5640 : Segment 5640 5652 := segment (a := 5640) (b := 5651) (c := 740) (j := 1595) (L := 128) (by decide +kernel)
private theorem row5652 : Segment 5652 5675 := segment (a := 5652) (b := 5674) (c := 743) (j := 1595) (L := 128) (by decide +kernel)
private theorem row5675 : Segment 5675 5710 := segment (a := 5675) (b := 5709) (c := 747) (j := 1596) (L := 128) (by decide +kernel)
private theorem row5710 : Segment 5710 5744 := segment (a := 5710) (b := 5743) (c := 751) (j := 1597) (L := 128) (by decide +kernel)
private theorem row5744 : Segment 5744 5787 := segment (a := 5744) (b := 5786) (c := 756) (j := 1598) (L := 128) (by decide +kernel)
private theorem row5787 : Segment 5787 5814 := segment (a := 5787) (b := 5813) (c := 759) (j := 1599) (L := 128) (by decide +kernel)
private theorem row5814 : Segment 5814 5848 := segment (a := 5814) (b := 5847) (c := 763) (j := 1600) (L := 128) (by decide +kernel)
private theorem row5848 : Segment 5848 5883 := segment (a := 5848) (b := 5882) (c := 767) (j := 1601) (L := 128) (by decide +kernel)
private theorem row5883 : Segment 5883 5949 := segment (a := 5883) (b := 5948) (c := 775) (j := 1602) (L := 128) (by decide +kernel)
private theorem row5949 : Segment 5949 5996 := segment (a := 5949) (b := 5995) (c := 780) (j := 1604) (L := 128) (by decide +kernel)
private theorem row5996 : Segment 5996 6027 := segment (a := 5996) (b := 6026) (c := 783) (j := 1606) (L := 128) (by decide +kernel)
private theorem row6027 : Segment 6027 6047 := segment (a := 6027) (b := 6046) (c := 785) (j := 1607) (L := 128) (by decide +kernel)
private theorem row6047 : Segment 6047 6078 := segment (a := 6047) (b := 6077) (c := 789) (j := 1607) (L := 128) (by decide +kernel)
private theorem row6078 : Segment 6078 6105 := segment (a := 6078) (b := 6104) (c := 792) (j := 1608) (L := 128) (by decide +kernel)
private theorem row6105 : Segment 6105 6140 := segment (a := 6105) (b := 6139) (c := 796) (j := 1609) (L := 128) (by decide +kernel)
private theorem row6140 : Segment 6140 6175 := segment (a := 6140) (b := 6174) (c := 800) (j := 1610) (L := 128) (by decide +kernel)
private theorem row6175 : Segment 6175 6211 := segment (a := 6175) (b := 6210) (c := 804) (j := 1611) (L := 128) (by decide +kernel)
private theorem row6211 : Segment 6211 6246 := segment (a := 6211) (b := 6245) (c := 808) (j := 1612) (L := 128) (by decide +kernel)
private theorem row6246 : Segment 6246 6273 := segment (a := 6246) (b := 6272) (c := 811) (j := 1613) (L := 128) (by decide +kernel)
private theorem row6273 : Segment 6273 6316 := segment (a := 6273) (b := 6315) (c := 816) (j := 1614) (L := 128) (by decide +kernel)
private theorem row6316 : Segment 6316 6360 := segment (a := 6316) (b := 6359) (c := 821) (j := 1615) (L := 128) (by decide +kernel)
private theorem row6360 : Segment 6360 6423 := segment (a := 6360) (b := 6422) (c := 828) (j := 1617) (L := 128) (by decide +kernel)
private theorem row6423 : Segment 6423 6486 := segment (a := 6423) (b := 6485) (c := 835) (j := 1619) (L := 128) (by decide +kernel)
private theorem row6486 : Segment 6486 6537 := segment (a := 6486) (b := 6536) (c := 841) (j := 1620) (L := 128) (by decide +kernel)
private theorem row6537 : Segment 6537 6570 := segment (a := 6537) (b := 6569) (c := 844) (j := 1622) (L := 128) (by decide +kernel)
private theorem row6570 : Segment 6570 6613 := segment (a := 6570) (b := 6612) (c := 849) (j := 1623) (L := 128) (by decide +kernel)
private theorem row6613 : Segment 6613 6657 := segment (a := 6613) (b := 6656) (c := 854) (j := 1624) (L := 128) (by decide +kernel)
private theorem row6657 : Segment 6657 6685 := segment (a := 6657) (b := 6684) (c := 857) (j := 1625) (L := 128) (by decide +kernel)
private theorem row6685 : Segment 6685 6721 := segment (a := 6685) (b := 6720) (c := 861) (j := 1626) (L := 128) (by decide +kernel)
private theorem row6721 : Segment 6721 6772 := segment (a := 6721) (b := 6771) (c := 867) (j := 1627) (L := 128) (by decide +kernel)
private theorem row6772 : Segment 6772 6808 := segment (a := 6772) (b := 6807) (c := 871) (j := 1628) (L := 128) (by decide +kernel)
private theorem row6808 : Segment 6808 6852 := segment (a := 6808) (b := 6851) (c := 876) (j := 1629) (L := 128) (by decide +kernel)
private theorem row6852 : Segment 6852 6901 := segment (a := 6852) (b := 6900) (c := 881) (j := 1631) (L := 128) (by decide +kernel)
private theorem row6901 : Segment 6901 6952 := segment (a := 6901) (b := 6951) (c := 887) (j := 1632) (L := 128) (by decide +kernel)
private theorem row6952 : Segment 6952 6996 := segment (a := 6952) (b := 6995) (c := 892) (j := 1633) (L := 128) (by decide +kernel)
private theorem row6996 : Segment 6996 7056 := segment (a := 6996) (b := 7055) (c := 899) (j := 1634) (L := 128) (by decide +kernel)
private theorem row7056 : Segment 7056 7121 := segment (a := 7056) (b := 7120) (c := 906) (j := 1636) (L := 128) (by decide +kernel)
private theorem row7121 : Segment 7121 7178 := segment (a := 7121) (b := 7177) (c := 912) (j := 1638) (L := 128) (by decide +kernel)
private theorem row7178 : Segment 7178 7222 := segment (a := 7178) (b := 7221) (c := 917) (j := 1639) (L := 128) (by decide +kernel)
private theorem row7222 : Segment 7222 7275 := segment (a := 7222) (b := 7274) (c := 923) (j := 1640) (L := 128) (by decide +kernel)
private theorem row7275 : Segment 7275 7324 := segment (a := 7275) (b := 7323) (c := 928) (j := 1642) (L := 128) (by decide +kernel)
private theorem row7324 : Segment 7324 7369 := segment (a := 7324) (b := 7368) (c := 933) (j := 1643) (L := 128) (by decide +kernel)
private theorem row7369 : Segment 7369 7413 := segment (a := 7369) (b := 7412) (c := 938) (j := 1644) (L := 128) (by decide +kernel)
private theorem row7413 : Segment 7413 7434 := segment (a := 7413) (b := 7433) (c := 940) (j := 1645) (L := 128) (by decide +kernel)
private theorem row7434 : Segment 7434 7455 := segment (a := 7434) (b := 7454) (c := 942) (j := 1646) (L := 128) (by decide +kernel)
private theorem row7455 : Segment 7455 7463 := segment (a := 7455) (b := 7462) (c := 943) (j := 1646) (L := 128) (by decide +kernel)
private theorem row7463 : Segment 7463 7479 := segment (a := 7463) (b := 7478) (c := 945) (j := 1646) (L := 128) (by decide +kernel)
private theorem row7479 : Segment 7479 7492 := segment (a := 7479) (b := 7491) (c := 946) (j := 1647) (L := 128) (by decide +kernel)
private theorem row7492 : Segment 7492 7515 := segment (a := 7492) (b := 7514) (c := 949) (j := 1647) (L := 128) (by decide +kernel)
private theorem row7515 : Segment 7515 7536 := segment (a := 7515) (b := 7535) (c := 951) (j := 1648) (L := 128) (by decide +kernel)
private theorem row7536 : Segment 7536 7560 := segment (a := 7536) (b := 7559) (c := 954) (j := 1648) (L := 128) (by decide +kernel)
private theorem row7560 : Segment 7560 7605 := segment (a := 7560) (b := 7604) (c := 959) (j := 1649) (L := 128) (by decide +kernel)
private theorem row7605 : Segment 7605 7666 := segment (a := 7605) (b := 7665) (c := 966) (j := 1650) (L := 128) (by decide +kernel)
private theorem row7666 : Segment 7666 7711 := segment (a := 7666) (b := 7710) (c := 971) (j := 1651) (L := 128) (by decide +kernel)
private theorem row7711 : Segment 7711 7772 := segment (a := 7711) (b := 7771) (c := 978) (j := 1652) (L := 128) (by decide +kernel)
private theorem row7772 : Segment 7772 7838 := segment (a := 7772) (b := 7837) (c := 985) (j := 1654) (L := 128) (by decide +kernel)
private theorem row7838 : Segment 7838 7883 := segment (a := 7838) (b := 7882) (c := 990) (j := 1655) (L := 128) (by decide +kernel)
private theorem row7883 : Segment 7883 7944 := segment (a := 7883) (b := 7943) (c := 997) (j := 1656) (L := 128) (by decide +kernel)
private theorem row7944 : Segment 7944 8003 := segment (a := 7944) (b := 8002) (c := 1003) (j := 1658) (L := 128) (by decide +kernel)
private theorem row8003 : Segment 8003 8040 := segment (a := 8003) (b := 8039) (c := 1007) (j := 1659) (L := 128) (by decide +kernel)
private theorem row8040 : Segment 8040 8078 := segment (a := 8040) (b := 8077) (c := 1011) (j := 1660) (L := 128) (by decide +kernel)
private theorem row8078 : Segment 8078 8107 := segment (a := 8078) (b := 8106) (c := 1014) (j := 1661) (L := 128) (by decide +kernel)
private theorem row8107 : Segment 8107 8153 := segment (a := 8107) (b := 8152) (c := 1019) (j := 1662) (L := 128) (by decide +kernel)
private theorem row8153 : Segment 8153 8190 := segment (a := 8153) (b := 8189) (c := 1023) (j := 1663) (L := 128) (by decide +kernel)
private theorem row8190 : Segment 8190 8222 := segment (a := 8190) (b := 8221) (c := 1027) (j := 1663) (L := 128) (by decide +kernel)
private theorem row8222 : Segment 8222 8260 := segment (a := 8222) (b := 8259) (c := 1031) (j := 1664) (L := 128) (by decide +kernel)
private theorem row8260 : Segment 8260 8297 := segment (a := 8260) (b := 8296) (c := 1035) (j := 1665) (L := 128) (by decide +kernel)
private theorem row8297 : Segment 8297 8359 := segment (a := 8297) (b := 8358) (c := 1042) (j := 1666) (L := 128) (by decide +kernel)
private theorem row8359 : Segment 8359 8397 := segment (a := 8359) (b := 8396) (c := 1046) (j := 1667) (L := 128) (by decide +kernel)
private theorem row8397 : Segment 8397 8443 := segment (a := 8397) (b := 8442) (c := 1051) (j := 1668) (L := 128) (by decide +kernel)
private theorem row8443 : Segment 8443 8489 := segment (a := 8443) (b := 8488) (c := 1056) (j := 1669) (L := 128) (by decide +kernel)
private theorem row8489 : Segment 8489 8518 := segment (a := 8489) (b := 8517) (c := 1059) (j := 1670) (L := 128) (by decide +kernel)
private theorem row8518 : Segment 8518 8540 := segment (a := 8518) (b := 8539) (c := 1061) (j := 1671) (L := 128) (by decide +kernel)
private theorem row8540 : Segment 8540 8572 := segment (a := 8540) (b := 8571) (c := 1065) (j := 1671) (L := 128) (by decide +kernel)
private theorem row8572 : Segment 8572 8594 := segment (a := 8572) (b := 8593) (c := 1067) (j := 1672) (L := 128) (by decide +kernel)
private theorem row8594 : Segment 8594 8610 := segment (a := 8594) (b := 8609) (c := 1069) (j := 1672) (L := 128) (by decide +kernel)
private theorem row8610 : Segment 8610 8640 := segment (a := 8610) (b := 8639) (c := 1072) (j := 1673) (L := 128) (by decide +kernel)
private theorem row8640 : Segment 8640 8665 := segment (a := 8640) (b := 8664) (c := 1075) (j := 1673) (L := 128) (by decide +kernel)
private theorem row8665 : Segment 8665 8695 := segment (a := 8665) (b := 8694) (c := 1078) (j := 1674) (L := 128) (by decide +kernel)
private theorem row8695 : Segment 8695 8741 := segment (a := 8695) (b := 8740) (c := 1083) (j := 1675) (L := 128) (by decide +kernel)
private theorem row8741 : Segment 8741 8797 := segment (a := 8741) (b := 8796) (c := 1090) (j := 1675) (L := 128) (by decide +kernel)
private theorem row8797 : Segment 8797 8850 := segment (a := 8797) (b := 8849) (c := 1095) (j := 1677) (L := 128) (by decide +kernel)
private theorem row8850 : Segment 8850 8920 := segment (a := 8850) (b := 8919) (c := 1103) (j := 1678) (L := 128) (by decide +kernel)
private theorem row8920 : Segment 8920 8967 := segment (a := 8920) (b := 8966) (c := 1108) (j := 1679) (L := 128) (by decide +kernel)
private theorem row8967 : Segment 8967 9021 := segment (a := 8967) (b := 9020) (c := 1114) (j := 1680) (L := 128) (by decide +kernel)
private theorem row9021 : Segment 9021 9084 := segment (a := 9021) (b := 9083) (c := 1121) (j := 1681) (L := 128) (by decide +kernel)
private theorem row9084 : Segment 9084 9145 := segment (a := 9084) (b := 9144) (c := 1127) (j := 1683) (L := 128) (by decide +kernel)
private theorem row9145 : Segment 9145 9200 := segment (a := 9145) (b := 9199) (c := 1133) (j := 1684) (L := 128) (by decide +kernel)
private theorem row9200 : Segment 9200 9263 := segment (a := 9200) (b := 9262) (c := 1140) (j := 1685) (L := 128) (by decide +kernel)
private theorem row9263 : Segment 9263 9326 := segment (a := 9263) (b := 9325) (c := 1147) (j := 1686) (L := 128) (by decide +kernel)
private theorem row9326 : Segment 9326 9389 := segment (a := 9326) (b := 9388) (c := 1154) (j := 1687) (L := 128) (by decide +kernel)
private theorem row9389 : Segment 9389 9450 := segment (a := 9389) (b := 9449) (c := 1160) (j := 1689) (L := 128) (by decide +kernel)
private theorem row9450 : Segment 9450 9538 := segment (a := 9450) (b := 9537) (c := 1170) (j := 1690) (L := 128) (by decide +kernel)
private theorem row9538 : Segment 9538 9632 := segment (a := 9538) (b := 9631) (c := 1180) (j := 1692) (L := 128) (by decide +kernel)
private theorem row9632 : Segment 9632 9720 := segment (a := 9632) (b := 9719) (c := 1190) (j := 1693) (L := 128) (by decide +kernel)
private theorem row9720 : Segment 9720 9799 := segment (a := 9720) (b := 9798) (c := 1198) (j := 1695) (L := 128) (by decide +kernel)
private theorem row9799 : Segment 9799 9894 := segment (a := 9799) (b := 9893) (c := 1208) (j := 1697) (L := 128) (by decide +kernel)
private theorem row9894 : Segment 9894 9998 := segment (a := 9894) (b := 9997) (c := 1220) (j := 1698) (L := 128) (by decide +kernel)
private theorem row9998 : Segment 9998 10086 := segment (a := 9998) (b := 10085) (c := 1229) (j := 1700) (L := 128) (by decide +kernel)
private theorem row10086 : Segment 10086 10165 := segment (a := 10086) (b := 10164) (c := 1237) (j := 1702) (L := 128) (by decide +kernel)
private theorem row10165 : Segment 10165 10262 := segment (a := 10165) (b := 10261) (c := 1248) (j := 1703) (L := 128) (by decide +kernel)
private theorem row10262 : Segment 10262 10358 := segment (a := 10262) (b := 10357) (c := 1258) (j := 1705) (L := 128) (by decide +kernel)
private theorem row10358 : Segment 10358 10478 := segment (a := 10358) (b := 10477) (c := 1271) (j := 1707) (L := 128) (by decide +kernel)
private theorem row10478 : Segment 10478 10583 := segment (a := 10478) (b := 10582) (c := 1282) (j := 1709) (L := 128) (by decide +kernel)
private theorem row10583 : Segment 10583 10663 := segment (a := 10583) (b := 10662) (c := 1290) (j := 1711) (L := 128) (by decide +kernel)
private theorem row10663 : Segment 10663 10761 := segment (a := 10663) (b := 10760) (c := 1301) (j := 1712) (L := 128) (by decide +kernel)
private theorem row10761 : Segment 10761 10858 := segment (a := 10761) (b := 10857) (c := 1311) (j := 1714) (L := 128) (by decide +kernel)
private theorem row10858 : Segment 10858 10938 := segment (a := 10858) (b := 10937) (c := 1319) (j := 1716) (L := 128) (by decide +kernel)
private theorem row10938 : Segment 10938 11020 := segment (a := 10938) (b := 11019) (c := 1328) (j := 1717) (L := 128) (by decide +kernel)
private theorem row11020 : Segment 11020 11094 := segment (a := 11020) (b := 11093) (c := 1336) (j := 1718) (L := 128) (by decide +kernel)
private theorem row11094 : Segment 11094 11176 := segment (a := 11094) (b := 11175) (c := 1345) (j := 1719) (L := 128) (by decide +kernel)
private theorem row11176 : Segment 11176 11265 := segment (a := 11176) (b := 11264) (c := 1354) (j := 1721) (L := 128) (by decide +kernel)
private theorem row11265 : Segment 11265 11339 := segment (a := 11265) (b := 11338) (c := 1362) (j := 1722) (L := 128) (by decide +kernel)
private theorem row11339 : Segment 11339 11421 := segment (a := 11339) (b := 11420) (c := 1370) (j := 1724) (L := 128) (by decide +kernel)
private theorem row11421 : Segment 11421 11486 := segment (a := 11421) (b := 11485) (c := 1377) (j := 1725) (L := 128) (by decide +kernel)
private theorem row11486 : Segment 11486 11552 := segment (a := 11486) (b := 11551) (c := 1384) (j := 1726) (L := 128) (by decide +kernel)
private theorem row11552 : Segment 11552 11627 := segment (a := 11552) (b := 11626) (c := 1392) (j := 1727) (L := 128) (by decide +kernel)
private theorem row11627 : Segment 11627 11684 := segment (a := 11627) (b := 11683) (c := 1398) (j := 1728) (L := 128) (by decide +kernel)
private theorem row11684 : Segment 11684 11725 := segment (a := 11684) (b := 11724) (c := 1402) (j := 1729) (L := 128) (by decide +kernel)
private theorem row11725 : Segment 11725 11775 := segment (a := 11725) (b := 11774) (c := 1407) (j := 1730) (L := 128) (by decide +kernel)
private theorem row11775 : Segment 11775 11799 := segment (a := 11775) (b := 11798) (c := 1409) (j := 1731) (L := 128) (by decide +kernel)
private theorem row11799 : Segment 11799 11833 := segment (a := 11799) (b := 11832) (c := 1413) (j := 1731) (L := 128) (by decide +kernel)
private theorem row11833 : Segment 11833 11891 := segment (a := 11833) (b := 11890) (c := 1420) (j := 1731) (L := 128) (by decide +kernel)
private theorem row11891 : Segment 11891 11932 := segment (a := 11891) (b := 11931) (c := 1424) (j := 1732) (L := 128) (by decide +kernel)
private theorem row11932 : Segment 11932 11982 := segment (a := 11932) (b := 11981) (c := 1429) (j := 1733) (L := 128) (by decide +kernel)
private theorem row11982 : Segment 11982 12057 := segment (a := 11982) (b := 12056) (c := 1437) (j := 1734) (L := 128) (by decide +kernel)
private theorem row12057 : Segment 12057 12123 := segment (a := 12057) (b := 12122) (c := 1444) (j := 1735) (L := 128) (by decide +kernel)
private theorem row12123 : Segment 12123 12198 := segment (a := 12123) (b := 12197) (c := 1452) (j := 1736) (L := 128) (by decide +kernel)
private theorem row12198 : Segment 12198 12257 := segment (a := 12198) (b := 12256) (c := 1458) (j := 1737) (L := 128) (by decide +kernel)
private theorem row12257 : Segment 12257 12324 := segment (a := 12257) (b := 12323) (c := 1465) (j := 1738) (L := 128) (by decide +kernel)
private theorem row12324 : Segment 12324 12390 := segment (a := 12324) (b := 12389) (c := 1472) (j := 1739) (L := 128) (by decide +kernel)
private theorem row12390 : Segment 12390 12449 := segment (a := 12390) (b := 12448) (c := 1478) (j := 1740) (L := 128) (by decide +kernel)
private theorem row12449 : Segment 12449 12516 := segment (a := 12449) (b := 12515) (c := 1485) (j := 1741) (L := 128) (by decide +kernel)
private theorem row12516 : Segment 12516 12600 := segment (a := 12516) (b := 12599) (c := 1494) (j := 1742) (L := 128) (by decide +kernel)
private theorem row12600 : Segment 12600 12692 := segment (a := 12600) (b := 12691) (c := 1504) (j := 1743) (L := 128) (by decide +kernel)
private theorem row12692 : Segment 12692 12793 := segment (a := 12692) (b := 12792) (c := 1515) (j := 1744) (L := 128) (by decide +kernel)
private theorem row12793 : Segment 12793 12894 := segment (a := 12793) (b := 12893) (c := 1525) (j := 1746) (L := 128) (by decide +kernel)
private theorem row12894 : Segment 12894 12979 := segment (a := 12894) (b := 12978) (c := 1534) (j := 1747) (L := 128) (by decide +kernel)
private theorem row12979 : Segment 12979 13089 := segment (a := 12979) (b := 13088) (c := 1546) (j := 1748) (L := 128) (by decide +kernel)
private theorem row13089 : Segment 13089 13190 := segment (a := 13089) (b := 13189) (c := 1556) (j := 1750) (L := 128) (by decide +kernel)
private theorem row13190 : Segment 13190 13317 := segment (a := 13190) (b := 13316) (c := 1570) (j := 1751) (L := 128) (by decide +kernel)
private theorem row13317 : Segment 13317 13428 := segment (a := 13317) (b := 13427) (c := 1581) (j := 1753) (L := 128) (by decide +kernel)
private theorem row13428 : Segment 13428 13538 := segment (a := 13428) (b := 13537) (c := 1592) (j := 1755) (L := 128) (by decide +kernel)
private theorem row13538 : Segment 13538 13641 := segment (a := 13538) (b := 13640) (c := 1603) (j := 1756) (L := 128) (by decide +kernel)
private theorem row13641 : Segment 13641 13735 := segment (a := 13641) (b := 13734) (c := 1612) (j := 1758) (L := 128) (by decide +kernel)
private theorem row13735 : Segment 13735 13854 := segment (a := 13735) (b := 13853) (c := 1625) (j := 1759) (L := 128) (by decide +kernel)
private theorem row13854 : Segment 13854 13966 := segment (a := 13854) (b := 13965) (c := 1636) (j := 1761) (L := 128) (by decide +kernel)
private theorem row13966 : Segment 13966 14086 := segment (a := 13966) (b := 14085) (c := 1649) (j := 1762) (L := 128) (by decide +kernel)
private theorem row14086 : Segment 14086 14206 := segment (a := 14086) (b := 14205) (c := 1661) (j := 1764) (L := 128) (by decide +kernel)
private theorem row14206 : Segment 14206 14292 := segment (a := 14206) (b := 14291) (c := 1670) (j := 1765) (L := 128) (by decide +kernel)
private theorem row14292 : Segment 14292 14353 := segment (a := 14292) (b := 14352) (c := 1676) (j := 1766) (L := 128) (by decide +kernel)
private theorem row14353 : Segment 14353 14422 := segment (a := 14353) (b := 14421) (c := 1683) (j := 1767) (L := 128) (by decide +kernel)
private theorem row14422 : Segment 14422 14491 := segment (a := 14422) (b := 14490) (c := 1690) (j := 1768) (L := 128) (by decide +kernel)
private theorem row14491 : Segment 14491 14569 := segment (a := 14491) (b := 14568) (c := 1698) (j := 1769) (L := 128) (by decide +kernel)
private theorem row14569 : Segment 14569 14664 := segment (a := 14569) (b := 14663) (c := 1708) (j := 1770) (L := 128) (by decide +kernel)
private theorem row14664 : Segment 14664 14750 := segment (a := 14664) (b := 14749) (c := 1717) (j := 1771) (L := 128) (by decide +kernel)
private theorem row14750 : Segment 14750 14845 := segment (a := 14750) (b := 14844) (c := 1727) (j := 1772) (L := 128) (by decide +kernel)
private theorem row14845 : Segment 14845 14958 := segment (a := 14845) (b := 14957) (c := 1739) (j := 1773) (L := 128) (by decide +kernel)
private theorem row14958 : Segment 14958 15089 := segment (a := 14958) (b := 15088) (c := 1752) (j := 1775) (L := 128) (by decide +kernel)
private theorem row15089 : Segment 15089 15184 := segment (a := 15089) (b := 15183) (c := 1762) (j := 1776) (L := 128) (by decide +kernel)
private theorem row15184 : Segment 15184 15280 := segment (a := 15184) (b := 15279) (c := 1772) (j := 1777) (L := 128) (by decide +kernel)
private theorem row15280 : Segment 15280 15403 := segment (a := 15280) (b := 15402) (c := 1784) (j := 1779) (L := 128) (by decide +kernel)
private theorem row15403 : Segment 15403 15551 := segment (a := 15403) (b := 15550) (c := 1800) (j := 1780) (L := 128) (by decide +kernel)
private theorem row15551 : Segment 15551 15691 := segment (a := 15551) (b := 15690) (c := 1814) (j := 1782) (L := 128) (by decide +kernel)
private theorem row15691 : Segment 15691 15858 := segment (a := 15691) (b := 15857) (c := 1831) (j := 1784) (L := 128) (by decide +kernel)
private theorem row15858 : Segment 15858 16007 := segment (a := 15858) (b := 16006) (c := 1847) (j := 1785) (L := 128) (by decide +kernel)
private theorem row16007 : Segment 16007 16174 := segment (a := 16007) (b := 16173) (c := 1864) (j := 1787) (L := 128) (by decide +kernel)
private theorem row16174 : Segment 16174 16325 := segment (a := 16174) (b := 16324) (c := 1879) (j := 1789) (L := 128) (by decide +kernel)
private theorem row16325 : Segment 16325 16467 := segment (a := 16325) (b := 16466) (c := 1893) (j := 1791) (L := 128) (by decide +kernel)
private theorem row16467 : Segment 16467 16608 := segment (a := 16467) (b := 16607) (c := 1908) (j := 1792) (L := 128) (by decide +kernel)
private theorem row16608 : Segment 16608 16742 := segment (a := 16608) (b := 16741) (c := 1921) (j := 1794) (L := 128) (by decide +kernel)
private theorem row16742 : Segment 16742 16874 := segment (a := 16742) (b := 16873) (c := 1935) (j := 1795) (L := 128) (by decide +kernel)
private theorem row16874 : Segment 16874 16983 := segment (a := 16874) (b := 16982) (c := 1945) (j := 1797) (L := 128) (by decide +kernel)
private theorem row16983 : Segment 16983 17107 := segment (a := 16983) (b := 17106) (c := 1958) (j := 1798) (L := 128) (by decide +kernel)
private theorem row17107 : Segment 17107 17240 := segment (a := 17107) (b := 17239) (c := 1972) (j := 1799) (L := 128) (by decide +kernel)
private theorem row17240 : Segment 17240 17375 := segment (a := 17240) (b := 17374) (c := 1985) (j := 1801) (L := 128) (by decide +kernel)
private theorem row17375 : Segment 17375 17482 := segment (a := 17375) (b := 17481) (c := 1996) (j := 1802) (L := 128) (by decide +kernel)
private theorem row17482 : Segment 17482 17615 := segment (a := 17482) (b := 17614) (c := 2010) (j := 1803) (L := 128) (by decide +kernel)
private theorem row17615 : Segment 17615 17769 := segment (a := 17615) (b := 17768) (c := 2025) (j := 1805) (L := 128) (by decide +kernel)
private theorem row17769 : Segment 17769 17903 := segment (a := 17769) (b := 17902) (c := 2039) (j := 1806) (L := 128) (by decide +kernel)
private theorem row17903 : Segment 17903 18030 := segment (a := 17903) (b := 18029) (c := 2051) (j := 1808) (L := 128) (by decide +kernel)
private theorem row18030 : Segment 18030 18164 := segment (a := 18030) (b := 18163) (c := 2065) (j := 1809) (L := 128) (by decide +kernel)
private theorem row18164 : Segment 18164 18328 := segment (a := 18164) (b := 18327) (c := 2081) (j := 1811) (L := 128) (by decide +kernel)
private theorem row18328 : Segment 18328 18506 := segment (a := 18328) (b := 18505) (c := 2100) (j := 1812) (L := 128) (by decide +kernel)
private theorem row18506 : Segment 18506 18697 := segment (a := 18506) (b := 18696) (c := 2119) (j := 1814) (L := 128) (by decide +kernel)
private theorem row18697 : Segment 18697 18852 := segment (a := 18697) (b := 18851) (c := 2134) (j := 1816) (L := 128) (by decide +kernel)
private theorem row18852 : Segment 18852 18979 := segment (a := 18852) (b := 18978) (c := 2147) (j := 1817) (L := 128) (by decide +kernel)
private theorem row18979 : Segment 18979 19099 := segment (a := 18979) (b := 19098) (c := 2158) (j := 1819) (L := 128) (by decide +kernel)
private theorem row19099 : Segment 19099 19208 := segment (a := 19099) (b := 19207) (c := 2169) (j := 1820) (L := 128) (by decide +kernel)
private theorem row19208 : Segment 19208 19291 := segment (a := 19208) (b := 19290) (c := 2177) (j := 1821) (L := 128) (by decide +kernel)
private theorem row19291 : Segment 19291 19392 := segment (a := 19291) (b := 19391) (c := 2187) (j := 1822) (L := 128) (by decide +kernel)
private theorem row19392 : Segment 19392 19483 := segment (a := 19392) (b := 19482) (c := 2196) (j := 1823) (L := 128) (by decide +kernel)
private theorem row19483 : Segment 19483 19616 := segment (a := 19483) (b := 19615) (c := 2211) (j := 1823) (L := 128) (by decide +kernel)
private theorem row19616 : Segment 19616 19765 := segment (a := 19616) (b := 19764) (c := 2225) (j := 1825) (L := 128) (by decide +kernel)
private theorem row19765 : Segment 19765 19892 := segment (a := 19765) (b := 19891) (c := 2238) (j := 1826) (L := 128) (by decide +kernel)
private theorem row19892 : Segment 19892 20011 := segment (a := 19892) (b := 20010) (c := 2250) (j := 1827) (L := 128) (by decide +kernel)
private theorem row20011 : Segment 20011 20139 := segment (a := 20011) (b := 20138) (c := 2263) (j := 1828) (L := 128) (by decide +kernel)
private theorem row20139 : Segment 20139 20288 := segment (a := 20139) (b := 20287) (c := 2277) (j := 1830) (L := 128) (by decide +kernel)
private theorem row20288 : Segment 20288 20434 := segment (a := 20288) (b := 20433) (c := 2292) (j := 1831) (L := 128) (by decide +kernel)
private theorem row20434 : Segment 20434 20589 := segment (a := 20434) (b := 20588) (c := 2308) (j := 1832) (L := 128) (by decide +kernel)
private theorem row20589 : Segment 20589 20731 := segment (a := 20589) (b := 20730) (c := 2321) (j := 1834) (L := 128) (by decide +kernel)
private theorem row20731 : Segment 20731 20859 := segment (a := 20731) (b := 20858) (c := 2334) (j := 1835) (L := 128) (by decide +kernel)
private theorem row20859 : Segment 20859 20979 := segment (a := 20859) (b := 20978) (c := 2346) (j := 1836) (L := 128) (by decide +kernel)
private theorem row20979 : Segment 20979 21099 := segment (a := 20979) (b := 21098) (c := 2358) (j := 1837) (L := 128) (by decide +kernel)
private theorem row21099 : Segment 21099 21228 := segment (a := 21099) (b := 21227) (c := 2371) (j := 1838) (L := 128) (by decide +kernel)
private theorem row21228 : Segment 21228 21385 := segment (a := 21228) (b := 21384) (c := 2387) (j := 1839) (L := 128) (by decide +kernel)
private theorem row21385 : Segment 21385 21527 := segment (a := 21385) (b := 21526) (c := 2400) (j := 1841) (L := 128) (by decide +kernel)
private theorem row21527 : Segment 21527 21684 := segment (a := 21527) (b := 21683) (c := 2416) (j := 1842) (L := 128) (by decide +kernel)
private theorem row21684 : Segment 21684 21858 := segment (a := 21684) (b := 21857) (c := 2434) (j := 1843) (L := 128) (by decide +kernel)
private theorem row21858 : Segment 21858 22038 := segment (a := 21858) (b := 22037) (c := 2451) (j := 1845) (L := 128) (by decide +kernel)
private theorem row22038 : Segment 22038 22213 := segment (a := 22038) (b := 22212) (c := 2469) (j := 1846) (L := 128) (by decide +kernel)
private theorem row22213 : Segment 22213 22420 := segment (a := 22213) (b := 22419) (c := 2489) (j := 1848) (L := 128) (by decide +kernel)
private theorem row22420 : Segment 22420 22604 := segment (a := 22420) (b := 22603) (c := 2508) (j := 1849) (L := 128) (by decide +kernel)
private theorem row22604 : Segment 22604 22776 := segment (a := 22604) (b := 22775) (c := 2524) (j := 1851) (L := 128) (by decide +kernel)
private theorem row22776 : Segment 22776 22970 := segment (a := 22776) (b := 22969) (c := 2544) (j := 1852) (L := 128) (by decide +kernel)
private theorem row22970 : Segment 22970 23160 := segment (a := 22970) (b := 23159) (c := 2562) (j := 1854) (L := 128) (by decide +kernel)
private theorem row23160 : Segment 23160 23373 := segment (a := 23160) (b := 23372) (c := 2584) (j := 1855) (L := 128) (by decide +kernel)
private theorem row23373 : Segment 23373 23601 := segment (a := 23373) (b := 23600) (c := 2606) (j := 1857) (L := 128) (by decide +kernel)
private theorem row23601 : Segment 23601 23801 := segment (a := 23601) (b := 23800) (c := 2625) (j := 1859) (L := 128) (by decide +kernel)
private theorem row23801 : Segment 23801 24015 := segment (a := 23801) (b := 24014) (c := 2647) (j := 1860) (L := 128) (by decide +kernel)
private theorem row24015 : Segment 24015 24252 := segment (a := 24015) (b := 24251) (c := 2670) (j := 1862) (L := 128) (by decide +kernel)
private theorem row24252 : Segment 24252 24545 := segment (a := 24252) (b := 24544) (c := 2699) (j := 1864) (L := 128) (by decide +kernel)
private theorem row24545 : Segment 24545 24784 := segment (a := 24545) (b := 24783) (c := 2722) (j := 1866) (L := 128) (by decide +kernel)
private theorem row24784 : Segment 24784 24986 := segment (a := 24784) (b := 24985) (c := 2741) (j := 1868) (L := 128) (by decide +kernel)
private theorem row24986 : Segment 24986 25184 := segment (a := 24986) (b := 25183) (c := 2761) (j := 1869) (L := 128) (by decide +kernel)
private theorem row25184 : Segment 25184 25387 := segment (a := 25184) (b := 25386) (c := 2780) (j := 1871) (L := 128) (by decide +kernel)
private theorem row25387 : Segment 25387 25576 := segment (a := 25387) (b := 25575) (c := 2799) (j := 1872) (L := 128) (by decide +kernel)
private theorem row25576 : Segment 25576 25743 := segment (a := 25576) (b := 25742) (c := 2814) (j := 1874) (L := 128) (by decide +kernel)
private theorem row25743 : Segment 25743 25942 := segment (a := 25743) (b := 25941) (c := 2834) (j := 1875) (L := 128) (by decide +kernel)
private theorem row25942 : Segment 25942 26140 := segment (a := 25942) (b := 26139) (c := 2854) (j := 1876) (L := 128) (by decide +kernel)
private theorem row26140 : Segment 26140 26336 := segment (a := 26140) (b := 26335) (c := 2872) (j := 1878) (L := 128) (by decide +kernel)
private theorem row26336 : Segment 26336 26544 := segment (a := 26336) (b := 26543) (c := 2893) (j := 1879) (L := 128) (by decide +kernel)
private theorem row26544 : Segment 26544 26759 := segment (a := 26544) (b := 26758) (c := 2913) (j := 1881) (L := 128) (by decide +kernel)
private theorem row26759 : Segment 26759 26996 := segment (a := 26759) (b := 26995) (c := 2937) (j := 1882) (L := 128) (by decide +kernel)
private theorem row26996 : Segment 26996 27248 := segment (a := 26996) (b := 27247) (c := 2961) (j := 1884) (L := 128) (by decide +kernel)
private theorem row27248 : Segment 27248 27458 := segment (a := 27248) (b := 27457) (c := 2982) (j := 1885) (L := 128) (by decide +kernel)
private theorem row27458 : Segment 27458 27665 := segment (a := 27458) (b := 27664) (c := 3001) (j := 1887) (L := 128) (by decide +kernel)
private theorem row27665 : Segment 27665 27829 := segment (a := 27665) (b := 27828) (c := 3017) (j := 1888) (L := 128) (by decide +kernel)
private theorem row27829 : Segment 27829 28058 := segment (a := 27829) (b := 28057) (c := 3040) (j := 1889) (L := 128) (by decide +kernel)
private theorem row28058 : Segment 28058 28285 := segment (a := 28058) (b := 28284) (c := 3061) (j := 1891) (L := 128) (by decide +kernel)
private theorem row28285 : Segment 28285 28477 := segment (a := 28285) (b := 28476) (c := 3080) (j := 1892) (L := 128) (by decide +kernel)
private theorem row28477 : Segment 28477 28677 := segment (a := 28477) (b := 28676) (c := 3098) (j := 1894) (L := 128) (by decide +kernel)
private theorem row28677 : Segment 28677 28934 := segment (a := 28677) (b := 28933) (c := 3124) (j := 1895) (L := 128) (by decide +kernel)
private theorem row28934 : Segment 28934 29209 := segment (a := 28934) (b := 29208) (c := 3150) (j := 1897) (L := 128) (by decide +kernel)
private theorem row29209 : Segment 29209 29468 := segment (a := 29209) (b := 29467) (c := 3176) (j := 1898) (L := 128) (by decide +kernel)
private theorem row29468 : Segment 29468 29734 := segment (a := 29468) (b := 29733) (c := 3201) (j := 1900) (L := 128) (by decide +kernel)
private theorem row29734 : Segment 29734 29974 := segment (a := 29734) (b := 29973) (c := 3223) (j := 1902) (L := 128) (by decide +kernel)
private theorem row29974 : Segment 29974 30177 := segment (a := 29974) (b := 30176) (c := 3243) (j := 1903) (L := 128) (by decide +kernel)
private theorem row30177 : Segment 30177 30381 := segment (a := 30177) (b := 30380) (c := 3263) (j := 1904) (L := 128) (by decide +kernel)
private theorem row30381 : Segment 30381 30593 := segment (a := 30381) (b := 30592) (c := 3282) (j := 1906) (L := 128) (by decide +kernel)
private theorem row30593 : Segment 30593 30798 := segment (a := 30593) (b := 30797) (c := 3302) (j := 1907) (L := 128) (by decide +kernel)
private theorem row30798 : Segment 30798 30974 := segment (a := 30798) (b := 30973) (c := 3319) (j := 1908) (L := 128) (by decide +kernel)
private theorem row30974 : Segment 30974 31170 := segment (a := 30974) (b := 31169) (c := 3338) (j := 1909) (L := 128) (by decide +kernel)
private theorem row31170 : Segment 31170 31365 := segment (a := 31170) (b := 31364) (c := 3357) (j := 1910) (L := 128) (by decide +kernel)
private theorem row31365 : Segment 31365 31598 := segment (a := 31365) (b := 31597) (c := 3380) (j := 1911) (L := 128) (by decide +kernel)
private theorem row31598 : Segment 31598 31813 := segment (a := 31598) (b := 31812) (c := 3399) (j := 1913) (L := 128) (by decide +kernel)
private theorem row31813 : Segment 31813 32018 := segment (a := 31813) (b := 32017) (c := 3419) (j := 1914) (L := 128) (by decide +kernel)
private theorem row32018 : Segment 32018 32178 := segment (a := 32018) (b := 32177) (c := 3434) (j := 1915) (L := 128) (by decide +kernel)
private theorem row32178 : Segment 32178 32356 := segment (a := 32178) (b := 32355) (c := 3451) (j := 1916) (L := 128) (by decide +kernel)
private theorem row32356 : Segment 32356 32552 := segment (a := 32356) (b := 32551) (c := 3470) (j := 1917) (L := 128) (by decide +kernel)
private theorem row32552 : Segment 32552 32778 := segment (a := 32552) (b := 32777) (c := 3492) (j := 1918) (L := 128) (by decide +kernel)
private theorem row32778 : Segment 32778 33013 := segment (a := 32778) (b := 33012) (c := 3513) (j := 1920) (L := 128) (by decide +kernel)
private theorem row33013 : Segment 33013 33276 := segment (a := 33013) (b := 33275) (c := 3539) (j := 1921) (L := 128) (by decide +kernel)
private theorem row33276 : Segment 33276 33512 := segment (a := 33276) (b := 33511) (c := 3562) (j := 1922) (L := 128) (by decide +kernel)
private theorem row33512 : Segment 33512 33786 := segment (a := 33512) (b := 33785) (c := 3587) (j := 1924) (L := 128) (by decide +kernel)
private theorem row33786 : Segment 33786 34098 := segment (a := 33786) (b := 34097) (c := 3618) (j := 1925) (L := 128) (by decide +kernel)
private theorem row34098 : Segment 34098 34382 := segment (a := 34098) (b := 34381) (c := 3644) (j := 1927) (L := 128) (by decide +kernel)
private theorem row34382 : Segment 34382 34694 := segment (a := 34382) (b := 34693) (c := 3675) (j := 1928) (L := 128) (by decide +kernel)
private theorem row34694 : Segment 34694 35027 := segment (a := 34694) (b := 35026) (c := 3706) (j := 1930) (L := 128) (by decide +kernel)
private theorem row35027 : Segment 35027 35332 := segment (a := 35027) (b := 35331) (c := 3734) (j := 1932) (L := 128) (by decide +kernel)
private theorem row35332 : Segment 35332 35637 := segment (a := 35332) (b := 35636) (c := 3764) (j := 1933) (L := 128) (by decide +kernel)
private theorem row35637 : Segment 35637 35952 := segment (a := 35637) (b := 35951) (c := 3793) (j := 1935) (L := 128) (by decide +kernel)
private theorem row35952 : Segment 35952 36231 := segment (a := 35952) (b := 36230) (c := 3818) (j := 1937) (L := 128) (by decide +kernel)
private theorem row36231 : Segment 36231 36508 := segment (a := 36231) (b := 36507) (c := 3845) (j := 1938) (L := 128) (by decide +kernel)
private theorem row36508 : Segment 36508 36766 := segment (a := 36508) (b := 36765) (c := 3870) (j := 1939) (L := 128) (by decide +kernel)
private theorem row36766 : Segment 36766 37065 := segment (a := 36766) (b := 37064) (c := 3897) (j := 1941) (L := 128) (by decide +kernel)
private theorem row37065 : Segment 37065 37409 := segment (a := 37065) (b := 37408) (c := 3931) (j := 1942) (L := 128) (by decide +kernel)
private theorem row37409 : Segment 37409 37738 := segment (a := 37409) (b := 37737) (c := 3961) (j := 1944) (L := 128) (by decide +kernel)
private theorem row37738 : Segment 37738 38095 := segment (a := 37738) (b := 38094) (c := 3994) (j := 1946) (L := 128) (by decide +kernel)
private theorem row38095 : Segment 38095 38394 := segment (a := 38095) (b := 38393) (c := 4023) (j := 1947) (L := 128) (by decide +kernel)
private theorem row38394 : Segment 38394 38714 := segment (a := 38394) (b := 38713) (c := 4052) (j := 1949) (L := 128) (by decide +kernel)
private theorem row38714 : Segment 38714 39004 := segment (a := 38714) (b := 39003) (c := 4080) (j := 1950) (L := 128) (by decide +kernel)
private theorem row39004 : Segment 39004 39307 := segment (a := 39004) (b := 39306) (c := 4107) (j := 1952) (L := 128) (by decide +kernel)
private theorem row39307 : Segment 39307 39616 := segment (a := 39307) (b := 39615) (c := 4137) (j := 1953) (L := 128) (by decide +kernel)
private theorem row39616 : Segment 39616 39929 := segment (a := 39616) (b := 39928) (c := 4165) (j := 1955) (L := 128) (by decide +kernel)
private theorem row39929 : Segment 39929 40259 := segment (a := 39929) (b := 40258) (c := 4197) (j := 1956) (L := 128) (by decide +kernel)
private theorem row40259 : Segment 40259 40602 := segment (a := 40259) (b := 40601) (c := 4228) (j := 1958) (L := 128) (by decide +kernel)
private theorem row40602 : Segment 40602 40894 := segment (a := 40602) (b := 40893) (c := 4256) (j := 1959) (L := 128) (by decide +kernel)
private theorem row40894 : Segment 40894 41167 := segment (a := 40894) (b := 41166) (c := 4282) (j := 1960) (L := 128) (by decide +kernel)
private theorem row41167 : Segment 41167 41454 := segment (a := 41167) (b := 41453) (c := 4307) (j := 1962) (L := 128) (by decide +kernel)
private theorem row41454 : Segment 41454 41756 := segment (a := 41454) (b := 41755) (c := 4336) (j := 1963) (L := 128) (by decide +kernel)
private theorem row41756 : Segment 41756 42059 := segment (a := 41756) (b := 42058) (c := 4365) (j := 1964) (L := 128) (by decide +kernel)
private theorem row42059 : Segment 42059 42415 := segment (a := 42059) (b := 42414) (c := 4397) (j := 1966) (L := 128) (by decide +kernel)
private theorem row42415 : Segment 42415 42806 := segment (a := 42415) (b := 42805) (c := 4435) (j := 1967) (L := 128) (by decide +kernel)
private theorem row42806 : Segment 42806 43250 := segment (a := 42806) (b := 43249) (c := 4476) (j := 1969) (L := 128) (by decide +kernel)
private theorem row43250 : Segment 43250 43666 := segment (a := 43250) (b := 43665) (c := 4514) (j := 1971) (L := 128) (by decide +kernel)
private theorem row43666 : Segment 43666 44064 := segment (a := 43666) (b := 44063) (c := 4550) (j := 1973) (L := 128) (by decide +kernel)
private theorem row44064 : Segment 44064 44437 := segment (a := 44064) (b := 44436) (c := 4586) (j := 1974) (L := 128) (by decide +kernel)
private theorem row44437 : Segment 44437 44807 := segment (a := 44437) (b := 44806) (c := 4619) (j := 1976) (L := 128) (by decide +kernel)
private theorem row44807 : Segment 44807 45191 := segment (a := 44807) (b := 45190) (c := 4656) (j := 1977) (L := 128) (by decide +kernel)
private theorem row45191 : Segment 45191 45582 := segment (a := 45191) (b := 45581) (c := 4691) (j := 1979) (L := 128) (by decide +kernel)
private theorem row45582 : Segment 45582 45928 := segment (a := 45582) (b := 45927) (c := 4724) (j := 1980) (L := 128) (by decide +kernel)
private theorem row45928 : Segment 45928 46271 := segment (a := 45928) (b := 46270) (c := 4754) (j := 1982) (L := 128) (by decide +kernel)
private theorem row46271 : Segment 46271 46599 := segment (a := 46271) (b := 46598) (c := 4785) (j := 1983) (L := 128) (by decide +kernel)
private theorem row46599 : Segment 46599 46943 := segment (a := 46599) (b := 46942) (c := 4815) (j := 1985) (L := 128) (by decide +kernel)
private theorem row46943 : Segment 46943 47291 := segment (a := 46943) (b := 47290) (c := 4848) (j := 1986) (L := 128) (by decide +kernel)
private theorem row47291 : Segment 47291 47581 := segment (a := 47291) (b := 47580) (c := 4875) (j := 1987) (L := 128) (by decide +kernel)
private theorem row47581 : Segment 47581 47900 := segment (a := 47581) (b := 47899) (c := 4905) (j := 1988) (L := 128) (by decide +kernel)
private theorem row47900 : Segment 47900 48246 := segment (a := 47900) (b := 48245) (c := 4935) (j := 1990) (L := 128) (by decide +kernel)
private theorem row48246 : Segment 48246 48567 := segment (a := 48246) (b := 48566) (c := 4965) (j := 1991) (L := 128) (by decide +kernel)
private theorem row48567 : Segment 48567 48897 := segment (a := 48567) (b := 48896) (c := 4996) (j := 1992) (L := 128) (by decide +kernel)
private theorem row48897 : Segment 48897 49247 := segment (a := 48897) (b := 49246) (c := 5029) (j := 1993) (L := 128) (by decide +kernel)
private theorem row49247 : Segment 49247 49615 := segment (a := 49247) (b := 49614) (c := 5061) (j := 1995) (L := 128) (by decide +kernel)
private theorem row49615 : Segment 49615 49986 := segment (a := 49615) (b := 49985) (c := 5096) (j := 1996) (L := 128) (by decide +kernel)
private theorem row49986 : Segment 49986 50347 := segment (a := 49986) (b := 50346) (c := 5130) (j := 1997) (L := 128) (by decide +kernel)
private theorem row50347 : Segment 50347 50766 := segment (a := 50347) (b := 50765) (c := 5167) (j := 1999) (L := 128) (by decide +kernel)
private theorem row50766 : Segment 50766 51119 := segment (a := 50766) (b := 51118) (c := 5200) (j := 2000) (L := 128) (by decide +kernel)
private theorem row51119 : Segment 51119 51470 := segment (a := 51119) (b := 51469) (c := 5230) (j := 2002) (L := 128) (by decide +kernel)
private theorem row51470 : Segment 51470 51853 := segment (a := 51470) (b := 51852) (c := 5266) (j := 2003) (L := 128) (by decide +kernel)
private theorem row51853 : Segment 51853 52266 := segment (a := 51853) (b := 52265) (c := 5305) (j := 2004) (L := 128) (by decide +kernel)
private theorem row52266 : Segment 52266 52698 := segment (a := 52266) (b := 52697) (c := 5343) (j := 2006) (L := 128) (by decide +kernel)
private theorem row52698 : Segment 52698 53082 := segment (a := 52698) (b := 53081) (c := 5379) (j := 2007) (L := 128) (by decide +kernel)
private theorem row53082 : Segment 53082 53486 := segment (a := 53082) (b := 53485) (c := 5414) (j := 2009) (L := 128) (by decide +kernel)
private theorem row53486 : Segment 53486 53891 := segment (a := 53486) (b := 53890) (c := 5452) (j := 2010) (L := 128) (by decide +kernel)
private theorem row53891 : Segment 53891 54297 := segment (a := 53891) (b := 54296) (c := 5490) (j := 2011) (L := 128) (by decide +kernel)
private theorem row54297 : Segment 54297 54683 := segment (a := 54297) (b := 54682) (c := 5523) (j := 2013) (L := 128) (by decide +kernel)
private theorem row54683 : Segment 54683 55129 := segment (a := 54683) (b := 55128) (c := 5565) (j := 2014) (L := 128) (by decide +kernel)
private theorem row55129 : Segment 55129 55566 := segment (a := 55129) (b := 55565) (c := 5603) (j := 2016) (L := 128) (by decide +kernel)
private theorem row55566 : Segment 55566 55934 := segment (a := 55566) (b := 55933) (c := 5637) (j := 2017) (L := 128) (by decide +kernel)
private theorem row55934 : Segment 55934 56381 := segment (a := 55934) (b := 56380) (c := 5679) (j := 2018) (L := 128) (by decide +kernel)
private theorem row56381 : Segment 56381 56800 := segment (a := 56381) (b := 56799) (c := 5715) (j := 2020) (L := 128) (by decide +kernel)
private theorem row56800 : Segment 56800 57259 := segment (a := 56800) (b := 57258) (c := 5758) (j := 2021) (L := 128) (by decide +kernel)
private theorem row57259 : Segment 57259 57809 := segment (a := 57259) (b := 57808) (c := 5807) (j := 2023) (L := 128) (by decide +kernel)
private theorem row57809 : Segment 57809 58348 := segment (a := 57809) (b := 58347) (c := 5858) (j := 2024) (L := 128) (by decide +kernel)
private theorem row58348 : Segment 58348 58891 := segment (a := 58348) (b := 58890) (c := 5906) (j := 2026) (L := 128) (by decide +kernel)
private theorem row58891 : Segment 58891 59394 := segment (a := 58891) (b := 59393) (c := 5950) (j := 2028) (L := 128) (by decide +kernel)
private theorem row59394 : Segment 59394 59965 := segment (a := 59394) (b := 59964) (c := 6004) (j := 2029) (L := 128) (by decide +kernel)
private theorem row59965 : Segment 59965 60530 := segment (a := 59965) (b := 60529) (c := 6054) (j := 2031) (L := 128) (by decide +kernel)
private theorem row60530 : Segment 60530 61086 := segment (a := 60530) (b := 61085) (c := 6103) (j := 2033) (L := 128) (by decide +kernel)
private theorem row61086 : Segment 61086 61643 := segment (a := 61086) (b := 61642) (c := 6152) (j := 2035) (L := 128) (by decide +kernel)
private theorem row61643 : Segment 61643 62178 := segment (a := 61643) (b := 62177) (c := 6202) (j := 2036) (L := 128) (by decide +kernel)
private theorem row62178 : Segment 62178 62717 := segment (a := 62178) (b := 62716) (c := 6249) (j := 2038) (L := 128) (by decide +kernel)
private theorem row62717 : Segment 62717 63202 := segment (a := 62717) (b := 63201) (c := 6294) (j := 2039) (L := 128) (by decide +kernel)
private theorem row63202 : Segment 63202 63683 := segment (a := 63202) (b := 63682) (c := 6335) (j := 2041) (L := 128) (by decide +kernel)
private theorem row63683 : Segment 63683 64210 := segment (a := 63683) (b := 64209) (c := 6384) (j := 2042) (L := 128) (by decide +kernel)
private theorem row64210 : Segment 64210 64742 := segment (a := 64210) (b := 64741) (c := 6430) (j := 2044) (L := 128) (by decide +kernel)
private theorem row64742 : Segment 64742 65200 := segment (a := 64742) (b := 65199) (c := 6472) (j := 2045) (L := 128) (by decide +kernel)
private theorem row65200 : Segment 65200 65704 := segment (a := 65200) (b := 65703) (c := 6515) (j := 2047) (L := 128) (by decide +kernel)
private theorem row65704 : Segment 65704 66223 := segment (a := 65704) (b := 66222) (c := 6563) (j := 2048) (L := 128) (by decide +kernel)
private theorem row66223 : Segment 66223 66723 := segment (a := 66223) (b := 66722) (c := 6609) (j := 2049) (L := 128) (by decide +kernel)
private theorem row66723 : Segment 66723 67209 := segment (a := 66723) (b := 67208) (c := 6650) (j := 2051) (L := 128) (by decide +kernel)
private theorem row67209 : Segment 67209 67700 := segment (a := 67209) (b := 67699) (c := 6695) (j := 2052) (L := 128) (by decide +kernel)
private theorem row67700 : Segment 67700 68212 := segment (a := 67700) (b := 68211) (c := 6742) (j := 2053) (L := 128) (by decide +kernel)
private theorem row68212 : Segment 68212 68761 := segment (a := 68212) (b := 68760) (c := 6789) (j := 2055) (L := 128) (by decide +kernel)
private theorem row68761 : Segment 68761 69254 := segment (a := 68761) (b := 69253) (c := 6834) (j := 2056) (L := 128) (by decide +kernel)
private theorem row69254 : Segment 69254 69764 := segment (a := 69254) (b := 69763) (c := 6877) (j := 2058) (L := 128) (by decide +kernel)
private theorem row69764 : Segment 69764 70197 := segment (a := 69764) (b := 70196) (c := 6916) (j := 2059) (L := 128) (by decide +kernel)
private theorem row70197 : Segment 70197 70641 := segment (a := 70197) (b := 70640) (c := 6956) (j := 2060) (L := 128) (by decide +kernel)
private theorem row70641 : Segment 70641 71116 := segment (a := 70641) (b := 71115) (c := 6999) (j := 2061) (L := 128) (by decide +kernel)
private theorem row71116 : Segment 71116 71608 := segment (a := 71116) (b := 71607) (c := 7040) (j := 2063) (L := 128) (by decide +kernel)
private theorem row71608 : Segment 71608 72166 := segment (a := 71608) (b := 72165) (c := 7091) (j := 2064) (L := 128) (by decide +kernel)
private theorem row72166 : Segment 72166 72723 := segment (a := 72166) (b := 72722) (c := 7142) (j := 2065) (L := 128) (by decide +kernel)
private theorem row72723 : Segment 72723 73310 := segment (a := 72723) (b := 73309) (c := 7192) (j := 2067) (L := 128) (by decide +kernel)
private theorem row73310 : Segment 73310 73849 := segment (a := 73310) (b := 73848) (c := 7241) (j := 2068) (L := 128) (by decide +kernel)
private theorem row73849 : Segment 73849 74417 := segment (a := 73849) (b := 74416) (c := 7289) (j := 2070) (L := 128) (by decide +kernel)
private theorem row74417 : Segment 74417 74988 := segment (a := 74417) (b := 74987) (c := 7341) (j := 2071) (L := 128) (by decide +kernel)
private theorem row74988 : Segment 74988 75559 := segment (a := 74988) (b := 75558) (c := 7393) (j := 2072) (L := 128) (by decide +kernel)
private theorem row75559 : Segment 75559 76161 := segment (a := 75559) (b := 76160) (c := 7444) (j := 2074) (L := 128) (by decide +kernel)
private theorem row76161 : Segment 76161 76754 := segment (a := 76161) (b := 76753) (c := 7498) (j := 2075) (L := 128) (by decide +kernel)
private theorem row76754 : Segment 76754 77327 := segment (a := 76754) (b := 77326) (c := 7546) (j := 2077) (L := 128) (by decide +kernel)
private theorem row77327 : Segment 77327 77891 := segment (a := 77327) (b := 77890) (c := 7597) (j := 2078) (L := 128) (by decide +kernel)
private theorem row77891 : Segment 77891 78507 := segment (a := 77891) (b := 78506) (c := 7653) (j := 2079) (L := 128) (by decide +kernel)
private theorem row78507 : Segment 78507 79093 := segment (a := 78507) (b := 79092) (c := 7702) (j := 2081) (L := 128) (by decide +kernel)
private theorem row79093 : Segment 79093 79638 := segment (a := 79093) (b := 79637) (c := 7751) (j := 2082) (L := 128) (by decide +kernel)
private theorem row79638 : Segment 79638 80214 := segment (a := 79638) (b := 80213) (c := 7803) (j := 2083) (L := 128) (by decide +kernel)
private theorem row80214 : Segment 80214 80824 := segment (a := 80214) (b := 80823) (c := 7854) (j := 2085) (L := 128) (by decide +kernel)
private theorem row80824 : Segment 80824 81453 := segment (a := 80824) (b := 81452) (c := 7911) (j := 2086) (L := 128) (by decide +kernel)
private theorem row81453 : Segment 81453 82126 := segment (a := 81453) (b := 82125) (c := 7968) (j := 2088) (L := 128) (by decide +kernel)
private theorem row82126 : Segment 82126 82788 := segment (a := 82126) (b := 82787) (c := 8028) (j := 2089) (L := 128) (by decide +kernel)
private theorem row82788 : Segment 82788 83526 := segment (a := 82788) (b := 83525) (c := 8091) (j := 2091) (L := 128) (by decide +kernel)
private theorem row83526 : Segment 83526 84199 := segment (a := 83526) (b := 84198) (c := 8152) (j := 2092) (L := 128) (by decide +kernel)
private theorem row84199 : Segment 84199 84867 := segment (a := 84199) (b := 84866) (c := 8208) (j := 2094) (L := 128) (by decide +kernel)
private theorem row84867 : Segment 84867 85522 := segment (a := 84867) (b := 85521) (c := 8267) (j := 2095) (L := 128) (by decide +kernel)
private theorem row85522 : Segment 85522 86191 := segment (a := 85522) (b := 86190) (c := 8323) (j := 2097) (L := 128) (by decide +kernel)
private theorem row86191 : Segment 86191 86816 := segment (a := 86191) (b := 86815) (c := 8379) (j := 2098) (L := 128) (by decide +kernel)
private theorem row86816 : Segment 86816 87442 := segment (a := 86816) (b := 87441) (c := 8435) (j := 2099) (L := 128) (by decide +kernel)
private theorem row87442 : Segment 87442 88084 := segment (a := 87442) (b := 88083) (c := 8488) (j := 2101) (L := 128) (by decide +kernel)
private theorem row88084 : Segment 88084 88773 := segment (a := 88084) (b := 88772) (c := 8550) (j := 2102) (L := 128) (by decide +kernel)
private theorem row88773 : Segment 88773 89344 := segment (a := 88773) (b := 89343) (c := 8596) (j := 2104) (L := 128) (by decide +kernel)
private theorem row89344 : Segment 89344 89962 := segment (a := 89344) (b := 89961) (c := 8651) (j := 2105) (L := 128) (by decide +kernel)
private theorem row89962 : Segment 89962 90613 := segment (a := 89962) (b := 90612) (c := 8709) (j := 2106) (L := 128) (by decide +kernel)
private theorem row90613 : Segment 90613 91284 := segment (a := 90613) (b := 91283) (c := 8769) (j := 2107) (L := 128) (by decide +kernel)
private theorem row91284 : Segment 91284 91984 := segment (a := 91284) (b := 91983) (c := 8827) (j := 2109) (L := 128) (by decide +kernel)
private theorem row91984 : Segment 91984 92647 := segment (a := 91984) (b := 92646) (c := 8886) (j := 2110) (L := 128) (by decide +kernel)
private theorem row92647 : Segment 92647 93342 := segment (a := 92647) (b := 93341) (c := 8948) (j := 2111) (L := 128) (by decide +kernel)
private theorem row93342 : Segment 93342 94159 := segment (a := 93342) (b := 94158) (c := 9017) (j := 2113) (L := 128) (by decide +kernel)
private theorem row94159 : Segment 94159 94908 := segment (a := 94159) (b := 94907) (c := 9084) (j := 2114) (L := 128) (by decide +kernel)
private theorem row94908 : Segment 94908 95707 := segment (a := 94908) (b := 95706) (c := 9151) (j := 2116) (L := 128) (by decide +kernel)
private theorem row95707 : Segment 95707 96510 := segment (a := 95707) (b := 96509) (c := 9223) (j := 2117) (L := 128) (by decide +kernel)
private theorem row96510 : Segment 96510 97364 := segment (a := 96510) (b := 97363) (c := 9295) (j := 2119) (L := 128) (by decide +kernel)
private theorem row97364 : Segment 97364 98157 := segment (a := 97364) (b := 98156) (c := 9361) (j := 2121) (L := 128) (by decide +kernel)
private theorem row98157 : Segment 98157 98921 := segment (a := 98157) (b := 98920) (c := 9429) (j := 2122) (L := 128) (by decide +kernel)
private theorem row98921 : Segment 98921 99727 := segment (a := 98921) (b := 99726) (c := 9496) (j := 2124) (L := 128) (by decide +kernel)
private theorem row99727 : Segment 99727 100001 := segment (a := 99727) (b := 100000) (c := 9569) (j := 2125) (L := 128) (by decide +kernel)
private theorem allRows : Segment 5393 100001 := (joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row5393) ((joinSeg (@row5396) (@row5399))))) ((joinSeg (@row5407) ((joinSeg (@row5415) (@row5423))))))) ((joinSeg ((joinSeg (@row5438) ((joinSeg (@row5457) (@row5480))))) ((joinSeg ((joinSeg (@row5506) (@row5533))) ((joinSeg (@row5575) (@row5610))))))))) ((joinSeg ((joinSeg ((joinSeg (@row5633) ((joinSeg (@row5640) (@row5652))))) ((joinSeg (@row5675) ((joinSeg (@row5710) (@row5744))))))) ((joinSeg ((joinSeg (@row5787) ((joinSeg (@row5814) (@row5848))))) ((joinSeg ((joinSeg (@row5883) (@row5949))) ((joinSeg (@row5996) (@row6027))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row6047) ((joinSeg (@row6078) (@row6105))))) ((joinSeg (@row6140) ((joinSeg (@row6175) (@row6211))))))) ((joinSeg ((joinSeg (@row6246) ((joinSeg (@row6273) (@row6316))))) ((joinSeg ((joinSeg (@row6360) (@row6423))) ((joinSeg (@row6486) (@row6537))))))))) ((joinSeg ((joinSeg ((joinSeg (@row6570) ((joinSeg (@row6613) (@row6657))))) ((joinSeg (@row6685) ((joinSeg (@row6721) (@row6772))))))) ((joinSeg ((joinSeg (@row6808) ((joinSeg (@row6852) (@row6901))))) ((joinSeg ((joinSeg (@row6952) (@row6996))) ((joinSeg (@row7056) (@row7121))))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row7178) ((joinSeg (@row7222) (@row7275))))) ((joinSeg (@row7324) ((joinSeg (@row7369) (@row7413))))))) ((joinSeg ((joinSeg (@row7434) ((joinSeg (@row7455) (@row7463))))) ((joinSeg ((joinSeg (@row7479) (@row7492))) ((joinSeg (@row7515) (@row7536))))))))) ((joinSeg ((joinSeg ((joinSeg (@row7560) ((joinSeg (@row7605) (@row7666))))) ((joinSeg (@row7711) ((joinSeg (@row7772) (@row7838))))))) ((joinSeg ((joinSeg (@row7883) ((joinSeg (@row7944) (@row8003))))) ((joinSeg ((joinSeg (@row8040) (@row8078))) ((joinSeg (@row8107) (@row8153))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row8190) ((joinSeg (@row8222) (@row8260))))) ((joinSeg (@row8297) ((joinSeg (@row8359) (@row8397))))))) ((joinSeg ((joinSeg (@row8443) ((joinSeg (@row8489) (@row8518))))) ((joinSeg ((joinSeg (@row8540) (@row8572))) ((joinSeg (@row8594) (@row8610))))))))) ((joinSeg ((joinSeg ((joinSeg (@row8640) ((joinSeg (@row8665) (@row8695))))) ((joinSeg (@row8741) ((joinSeg (@row8797) (@row8850))))))) ((joinSeg ((joinSeg (@row8920) ((joinSeg (@row8967) (@row9021))))) ((joinSeg ((joinSeg (@row9084) (@row9145))) ((joinSeg (@row9200) (@row9263))))))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row9326) ((joinSeg (@row9389) (@row9450))))) ((joinSeg (@row9538) ((joinSeg (@row9632) (@row9720))))))) ((joinSeg ((joinSeg (@row9799) ((joinSeg (@row9894) (@row9998))))) ((joinSeg ((joinSeg (@row10086) (@row10165))) ((joinSeg (@row10262) (@row10358))))))))) ((joinSeg ((joinSeg ((joinSeg (@row10478) ((joinSeg (@row10583) (@row10663))))) ((joinSeg (@row10761) ((joinSeg (@row10858) (@row10938))))))) ((joinSeg ((joinSeg (@row11020) ((joinSeg (@row11094) (@row11176))))) ((joinSeg ((joinSeg (@row11265) (@row11339))) ((joinSeg (@row11421) (@row11486))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row11552) ((joinSeg (@row11627) (@row11684))))) ((joinSeg (@row11725) ((joinSeg (@row11775) (@row11799))))))) ((joinSeg ((joinSeg (@row11833) ((joinSeg (@row11891) (@row11932))))) ((joinSeg ((joinSeg (@row11982) (@row12057))) ((joinSeg (@row12123) (@row12198))))))))) ((joinSeg ((joinSeg ((joinSeg (@row12257) ((joinSeg (@row12324) (@row12390))))) ((joinSeg (@row12449) ((joinSeg (@row12516) (@row12600))))))) ((joinSeg ((joinSeg (@row12692) ((joinSeg (@row12793) (@row12894))))) ((joinSeg ((joinSeg (@row12979) (@row13089))) ((joinSeg (@row13190) (@row13317))))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row13428) ((joinSeg (@row13538) (@row13641))))) ((joinSeg (@row13735) ((joinSeg (@row13854) (@row13966))))))) ((joinSeg ((joinSeg (@row14086) ((joinSeg (@row14206) (@row14292))))) ((joinSeg ((joinSeg (@row14353) (@row14422))) ((joinSeg (@row14491) (@row14569))))))))) ((joinSeg ((joinSeg ((joinSeg (@row14664) ((joinSeg (@row14750) (@row14845))))) ((joinSeg (@row14958) ((joinSeg (@row15089) (@row15184))))))) ((joinSeg ((joinSeg (@row15280) ((joinSeg (@row15403) (@row15551))))) ((joinSeg ((joinSeg (@row15691) (@row15858))) ((joinSeg (@row16007) (@row16174))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row16325) ((joinSeg (@row16467) (@row16608))))) ((joinSeg (@row16742) ((joinSeg (@row16874) (@row16983))))))) ((joinSeg ((joinSeg (@row17107) ((joinSeg (@row17240) (@row17375))))) ((joinSeg ((joinSeg (@row17482) (@row17615))) ((joinSeg (@row17769) (@row17903))))))))) ((joinSeg ((joinSeg ((joinSeg (@row18030) ((joinSeg (@row18164) (@row18328))))) ((joinSeg ((joinSeg (@row18506) (@row18697))) ((joinSeg (@row18852) (@row18979))))))) ((joinSeg ((joinSeg (@row19099) ((joinSeg (@row19208) (@row19291))))) ((joinSeg ((joinSeg (@row19392) (@row19483))) ((joinSeg (@row19616) (@row19765))))))))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row19892) ((joinSeg (@row20011) (@row20139))))) ((joinSeg (@row20288) ((joinSeg (@row20434) (@row20589))))))) ((joinSeg ((joinSeg (@row20731) ((joinSeg (@row20859) (@row20979))))) ((joinSeg ((joinSeg (@row21099) (@row21228))) ((joinSeg (@row21385) (@row21527))))))))) ((joinSeg ((joinSeg ((joinSeg (@row21684) ((joinSeg (@row21858) (@row22038))))) ((joinSeg (@row22213) ((joinSeg (@row22420) (@row22604))))))) ((joinSeg ((joinSeg (@row22776) ((joinSeg (@row22970) (@row23160))))) ((joinSeg ((joinSeg (@row23373) (@row23601))) ((joinSeg (@row23801) (@row24015))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row24252) ((joinSeg (@row24545) (@row24784))))) ((joinSeg (@row24986) ((joinSeg (@row25184) (@row25387))))))) ((joinSeg ((joinSeg (@row25576) ((joinSeg (@row25743) (@row25942))))) ((joinSeg ((joinSeg (@row26140) (@row26336))) ((joinSeg (@row26544) (@row26759))))))))) ((joinSeg ((joinSeg ((joinSeg (@row26996) ((joinSeg (@row27248) (@row27458))))) ((joinSeg (@row27665) ((joinSeg (@row27829) (@row28058))))))) ((joinSeg ((joinSeg (@row28285) ((joinSeg (@row28477) (@row28677))))) ((joinSeg ((joinSeg (@row28934) (@row29209))) ((joinSeg (@row29468) (@row29734))))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row29974) ((joinSeg (@row30177) (@row30381))))) ((joinSeg (@row30593) ((joinSeg (@row30798) (@row30974))))))) ((joinSeg ((joinSeg (@row31170) ((joinSeg (@row31365) (@row31598))))) ((joinSeg ((joinSeg (@row31813) (@row32018))) ((joinSeg (@row32178) (@row32356))))))))) ((joinSeg ((joinSeg ((joinSeg (@row32552) ((joinSeg (@row32778) (@row33013))))) ((joinSeg (@row33276) ((joinSeg (@row33512) (@row33786))))))) ((joinSeg ((joinSeg (@row34098) ((joinSeg (@row34382) (@row34694))))) ((joinSeg ((joinSeg (@row35027) (@row35332))) ((joinSeg (@row35637) (@row35952))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row36231) ((joinSeg (@row36508) (@row36766))))) ((joinSeg (@row37065) ((joinSeg (@row37409) (@row37738))))))) ((joinSeg ((joinSeg (@row38095) ((joinSeg (@row38394) (@row38714))))) ((joinSeg ((joinSeg (@row39004) (@row39307))) ((joinSeg (@row39616) (@row39929))))))))) ((joinSeg ((joinSeg ((joinSeg (@row40259) ((joinSeg (@row40602) (@row40894))))) ((joinSeg (@row41167) ((joinSeg (@row41454) (@row41756))))))) ((joinSeg ((joinSeg (@row42059) ((joinSeg (@row42415) (@row42806))))) ((joinSeg ((joinSeg (@row43250) (@row43666))) ((joinSeg (@row44064) (@row44437))))))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row44807) ((joinSeg (@row45191) (@row45582))))) ((joinSeg (@row45928) ((joinSeg (@row46271) (@row46599))))))) ((joinSeg ((joinSeg (@row46943) ((joinSeg (@row47291) (@row47581))))) ((joinSeg ((joinSeg (@row47900) (@row48246))) ((joinSeg (@row48567) (@row48897))))))))) ((joinSeg ((joinSeg ((joinSeg (@row49247) ((joinSeg (@row49615) (@row49986))))) ((joinSeg (@row50347) ((joinSeg (@row50766) (@row51119))))))) ((joinSeg ((joinSeg (@row51470) ((joinSeg (@row51853) (@row52266))))) ((joinSeg ((joinSeg (@row52698) (@row53082))) ((joinSeg (@row53486) (@row53891))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row54297) ((joinSeg (@row54683) (@row55129))))) ((joinSeg (@row55566) ((joinSeg (@row55934) (@row56381))))))) ((joinSeg ((joinSeg (@row56800) ((joinSeg (@row57259) (@row57809))))) ((joinSeg ((joinSeg (@row58348) (@row58891))) ((joinSeg (@row59394) (@row59965))))))))) ((joinSeg ((joinSeg ((joinSeg (@row60530) ((joinSeg (@row61086) (@row61643))))) ((joinSeg (@row62178) ((joinSeg (@row62717) (@row63202))))))) ((joinSeg ((joinSeg (@row63683) ((joinSeg (@row64210) (@row64742))))) ((joinSeg ((joinSeg (@row65200) (@row65704))) ((joinSeg (@row66223) (@row66723))))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row67209) ((joinSeg (@row67700) (@row68212))))) ((joinSeg (@row68761) ((joinSeg (@row69254) (@row69764))))))) ((joinSeg ((joinSeg (@row70197) ((joinSeg (@row70641) (@row71116))))) ((joinSeg ((joinSeg (@row71608) (@row72166))) ((joinSeg (@row72723) (@row73310))))))))) ((joinSeg ((joinSeg ((joinSeg (@row73849) ((joinSeg (@row74417) (@row74988))))) ((joinSeg (@row75559) ((joinSeg (@row76161) (@row76754))))))) ((joinSeg ((joinSeg (@row77327) ((joinSeg (@row77891) (@row78507))))) ((joinSeg ((joinSeg (@row79093) (@row79638))) ((joinSeg (@row80214) (@row80824))))))))))) ((joinSeg ((joinSeg ((joinSeg ((joinSeg (@row81453) ((joinSeg (@row82126) (@row82788))))) ((joinSeg (@row83526) ((joinSeg (@row84199) (@row84867))))))) ((joinSeg ((joinSeg (@row85522) ((joinSeg (@row86191) (@row86816))))) ((joinSeg ((joinSeg (@row87442) (@row88084))) ((joinSeg (@row88773) (@row89344))))))))) ((joinSeg ((joinSeg ((joinSeg (@row89962) ((joinSeg (@row90613) (@row91284))))) ((joinSeg ((joinSeg (@row91984) (@row92647))) ((joinSeg (@row93342) (@row94159))))))) ((joinSeg ((joinSeg (@row94908) ((joinSeg (@row95707) (@row96510))))) ((joinSeg ((joinSeg (@row97364) (@row98157))) ((joinSeg (@row98921) (@row99727))))))))))))))))))
theorem solution : OMA.R_oeis_a062854_R1_H2_R1.H1 := by
  intro n ht hn
  exact allRows hn (by omega)
end FinitePrimeMask
theorem OMA.solution : OMA.R_oeis_a062854_R1_H2_R1.H1 := FinitePrimeMask.solution
