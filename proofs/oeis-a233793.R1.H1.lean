import OMAReductions.R_oeis_a233793_R1
import Mathlib
namespace OddDivisorSums
private def choiceIndexData : ℕ := 0x470c46080e1024cb520a3234c228404520470806411c20081a6190e31182038403190c210400308410006100402080090802028c4508081008c101c20184071102011820081662966558c8818881008200040f50c86188c100c20388810086100405080862886100c420800100020104001916712c202990f49506190c510c20388810086100408080a104b052d46419043080201040018c470802001c6418c4608020018203160322c62204020800102c2020c420800101020124207040c080c1024b25190e190641442008087308610444508086189810302050403190e21040070406308c101caf48c83188610040008163214c25840b308810086103044080470802021c6230406080c5418ab190a3134202840408041000c310c2038401040642a44408047080c61242018c861082001c4208003080202840d080831898100400188a10102010c2030401001c610c20189610142021982384091894100c20309e102d26698e5191061402020c8230401011c21040018401000202a52b19106110201282050c83208610040208007190e61242031c46080c311c20184031142020402080090802000c92309e102c6428c48081a10102011820190a3120207840430841000c54246418c43080200040508087308610304208006192231302018403080207840518c8a1082001d0248411188c10182038c895086100c45080810086103042080061202091cc549ca3220e22040238403080c21040030841000610284208006108200384208003081225840b319a3215224040b18c83108200040430c43080c100400190a712c2028c4408041000c311c204840323462204020800c3146428c4408041000610282008009288e1024cd190a91202082464190470802021c4208006080200182008163235c220402304010126610c201884100020238c218406108200286470c43080e1004043a043080c210400304072bc6428c4b081a10102010c2070881008610041608083188c100400314490806428c45083210102010c20184010142021ca218407108200184b080861082000c4408041000c100400188a102c2069844080460812558c6418841000200040238403215c22841030c87189210182018c861082000c6430841000c21040019046080202184208003080205840408041000c6418a5190a71582020c4208001000e558c8548881008c100402504060806410c20081e10106210400081a633d43218e238403190e210400308a1058c321862184060802068c4508161020c22040250401010641242008043080c210400618a63946321c4208003081810040439449081c610c2030881008e10242018406110201282060c83208610040408043080c100404314490806320c42080010082001922184071142020c82304010086101c420800311020104000804308061004000810101020130200800611420228e27040320a210040238403190e21040031447080cc28c8818881008200382008043080e25840b191061142041cba48c8320861004040804a081c310c2038401010e31182030406080c310c20184010082000410080891886100c200804100121018e518c861082000c821840104820204023040100064698440804c0802000c88508810086103020081064ac644244508103214c22040218403108200040208003190c21040049843080621040008007188e100c20388a1010c510c203084100062404040804308020004040804c08181018c818c8a1082000c6438841000e321c6230406080c1018a2184031082000400082010113011c20190a6110201182031443080e2b04041884100020b840f191e31142040405080810086101842080074086100c4208001020e558c6418841000204040f48c863086100c4408041000c1004003040101064118200804a0802010c2018401034202a44408046080c511c2030c4308061004000800913c2028c44080410002010c201840100020219021840c1142028c85388810092102820304062ace52a4cb190a3110201040018c430802000402080060802001864314430812228405188810082000c2050401014c220402a04060806101c4408043080c21040039563214622840508081008e100c20184010002080c85188810082001842080031102010400308410018100405188a1010201442018406080202246230403080c1004021840c11020118200820a1906310c20080010106310c2008001010c610c20188410002001c4208006388610184508083208c100402184010102010c20081010102010c2048881008610184408043080c1004043084100061018200800612c2020c420800101020104004840308062204020800c0806100c45081610146322842080071886103020080460802011c2018c43080200040218403080201040038841000c220402304010086100c20080a10102010c20604010006228416080831886100400080872886100c4208001008200182030403080c21040018401000202984b080831082000400308410006100c20080810082001842080060802020c62184010002000402184030802010400080410006100c20080010082000c20080010002000000
private def choiceIndex (n : ℕ) := (choiceIndexData >>> (5*n)) % 32
private def argumentData : ℕ := 0x200400801003000f21b9320484900c8144240400790c8188288480800c8188240400480800901001001001
private def argument (n : ℕ) := (argumentData >>> (11*n)) % 2048
private def divSumData : ℕ := 0x200400801003ffdd1ae57824cd999d12d664c7f8851b22ac3c8c30fe1741c85b07e09c0f80d01e01c01801
private def divSum (n : ℕ) := (divSumData >>> (11*n)) % 2048
-- All divisor sums needed by the certificate occur in these 32 slots.
set_option maxRecDepth 12000 in
set_option maxHeartbeats 2000000 in
private theorem sums (j : Fin 32) : ArithmeticFunction.sigma 1 (argument j) = divSum j := by
  fin_cases j <;> decide +kernel
-- Below 78^2 primality above 78 is equivalent to coprimality with 78!.
private def modulus : ℕ := 11324281178206297831457521158732046228731749579488251990048962825668835325234200766245086213177344000000000000000000
private theorem modulus_eq : Nat.factorial 78 = modulus := by decide +kernel
private theorem prime_iff_gcd {n : ℕ} (hlo : 78 < n) (hhi : n < 6084) :
    n.Prime ↔ n.gcd modulus = 1 := by
  constructor
  · intro hp
    rw [← modulus_eq]
    exact hp.coprime_factorial_of_lt hlo
  · intro hg
    by_contra hn
    have hs := Nat.minFac_sq_le_self (by omega : 0 < n) hn
    have hm := Nat.minFac_prime (by omega : n ≠ 1)
    have hl : n.minFac ≤ 78 := by
      by_contra! hh
      have := Nat.mul_self_le_mul_self hh
      nlinarith
    have hd := Nat.dvd_factorial hm.pos hl
    rw [modulus_eq] at hd
    have hx := Nat.dvd_gcd (Nat.minFac_dvd n) hd
    rw [hg] at hx
    exact hm.ne_one (Nat.dvd_one.mp hx)

private def fastPrime (n : ℕ) : Decidable n.Prime :=
  if h : 78 < n ∧ n < 6084 then decidable_of_iff (n.gcd modulus = 1) (prime_iff_gcd h.1 h.2).symm
  else inferInstance
section
local instance (priority := high) (n : ℕ) : Decidable n.Prime := fastPrime n

private abbrev Check (n : ℕ) := 1 < n → let j := choiceIndex n; let p := 2*n-divSum j
  0 < argument j ∧ divSum j ≤ 2*n ∧ p.Prime ∧ p ≠ 2

private def run (n : ℕ) : ℕ → Bool
  | 0 => true
  | k+1 => decide (Check (n+k)) && run n k

end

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

private theorem span0 : Span 0 64 := fun hl hu => within (b := 0) (k := 64) (by decide +kernel) hl hu
private theorem span64 : Span 64 128 := fun hl hu => within (b := 64) (k := 64) (by decide +kernel) hl hu
private theorem span128 : Span 128 192 := fun hl hu => within (b := 128) (k := 64) (by decide +kernel) hl hu
private theorem span192 : Span 192 256 := fun hl hu => within (b := 192) (k := 64) (by decide +kernel) hl hu
private theorem span256 : Span 256 320 := fun hl hu => within (b := 256) (k := 64) (by decide +kernel) hl hu
private theorem span320 : Span 320 384 := fun hl hu => within (b := 320) (k := 64) (by decide +kernel) hl hu
private theorem span384 : Span 384 448 := fun hl hu => within (b := 384) (k := 64) (by decide +kernel) hl hu
private theorem span448 : Span 448 512 := fun hl hu => within (b := 448) (k := 64) (by decide +kernel) hl hu
private theorem span512 : Span 512 576 := fun hl hu => within (b := 512) (k := 64) (by decide +kernel) hl hu
private theorem span576 : Span 576 640 := fun hl hu => within (b := 576) (k := 64) (by decide +kernel) hl hu
private theorem span640 : Span 640 704 := fun hl hu => within (b := 640) (k := 64) (by decide +kernel) hl hu
private theorem span704 : Span 704 768 := fun hl hu => within (b := 704) (k := 64) (by decide +kernel) hl hu
private theorem span768 : Span 768 832 := fun hl hu => within (b := 768) (k := 64) (by decide +kernel) hl hu
private theorem span832 : Span 832 896 := fun hl hu => within (b := 832) (k := 64) (by decide +kernel) hl hu
private theorem span896 : Span 896 960 := fun hl hu => within (b := 896) (k := 64) (by decide +kernel) hl hu
private theorem span960 : Span 960 1024 := fun hl hu => within (b := 960) (k := 64) (by decide +kernel) hl hu
private theorem span1024 : Span 1024 1088 := fun hl hu => within (b := 1024) (k := 64) (by decide +kernel) hl hu
private theorem span1088 : Span 1088 1152 := fun hl hu => within (b := 1088) (k := 64) (by decide +kernel) hl hu
private theorem span1152 : Span 1152 1216 := fun hl hu => within (b := 1152) (k := 64) (by decide +kernel) hl hu
private theorem span1216 : Span 1216 1280 := fun hl hu => within (b := 1216) (k := 64) (by decide +kernel) hl hu
private theorem span1280 : Span 1280 1344 := fun hl hu => within (b := 1280) (k := 64) (by decide +kernel) hl hu
private theorem span1344 : Span 1344 1408 := fun hl hu => within (b := 1344) (k := 64) (by decide +kernel) hl hu
private theorem span1408 : Span 1408 1472 := fun hl hu => within (b := 1408) (k := 64) (by decide +kernel) hl hu
private theorem span1472 : Span 1472 1536 := fun hl hu => within (b := 1472) (k := 64) (by decide +kernel) hl hu
private theorem span1536 : Span 1536 1600 := fun hl hu => within (b := 1536) (k := 64) (by decide +kernel) hl hu
private theorem span1600 : Span 1600 1664 := fun hl hu => within (b := 1600) (k := 64) (by decide +kernel) hl hu
private theorem span1664 : Span 1664 1728 := fun hl hu => within (b := 1664) (k := 64) (by decide +kernel) hl hu
private theorem span1728 : Span 1728 1792 := fun hl hu => within (b := 1728) (k := 64) (by decide +kernel) hl hu
private theorem span1792 : Span 1792 1856 := fun hl hu => within (b := 1792) (k := 64) (by decide +kernel) hl hu
private theorem span1856 : Span 1856 1920 := fun hl hu => within (b := 1856) (k := 64) (by decide +kernel) hl hu
private theorem span1920 : Span 1920 1984 := fun hl hu => within (b := 1920) (k := 64) (by decide +kernel) hl hu
private theorem span1984 : Span 1984 2048 := fun hl hu => within (b := 1984) (k := 64) (by decide +kernel) hl hu
private theorem span2048 : Span 2048 2112 := fun hl hu => within (b := 2048) (k := 64) (by decide +kernel) hl hu
private theorem span2112 : Span 2112 2176 := fun hl hu => within (b := 2112) (k := 64) (by decide +kernel) hl hu
private theorem span2176 : Span 2176 2240 := fun hl hu => within (b := 2176) (k := 64) (by decide +kernel) hl hu
private theorem span2240 : Span 2240 2304 := fun hl hu => within (b := 2240) (k := 64) (by decide +kernel) hl hu
private theorem span2304 : Span 2304 2368 := fun hl hu => within (b := 2304) (k := 64) (by decide +kernel) hl hu
private theorem span2368 : Span 2368 2432 := fun hl hu => within (b := 2368) (k := 64) (by decide +kernel) hl hu
private theorem span2432 : Span 2432 2496 := fun hl hu => within (b := 2432) (k := 64) (by decide +kernel) hl hu
private theorem span2496 : Span 2496 2560 := fun hl hu => within (b := 2496) (k := 64) (by decide +kernel) hl hu
private theorem span2560 : Span 2560 2624 := fun hl hu => within (b := 2560) (k := 64) (by decide +kernel) hl hu
private theorem span2624 : Span 2624 2688 := fun hl hu => within (b := 2624) (k := 64) (by decide +kernel) hl hu
private theorem span2688 : Span 2688 2752 := fun hl hu => within (b := 2688) (k := 64) (by decide +kernel) hl hu
private theorem span2752 : Span 2752 2816 := fun hl hu => within (b := 2752) (k := 64) (by decide +kernel) hl hu
private theorem span2816 : Span 2816 2880 := fun hl hu => within (b := 2816) (k := 64) (by decide +kernel) hl hu
private theorem span2880 : Span 2880 2944 := fun hl hu => within (b := 2880) (k := 64) (by decide +kernel) hl hu
private theorem span2944 : Span 2944 3001 := fun hl hu => within (b := 2944) (k := 57) (by decide +kernel) hl hu
private theorem total : Span 0 3001 := (combine ((combine ((combine ((combine ((combine (@span0) (@span64))) ((combine (@span128) ((combine (@span192) (@span256))))))) ((combine ((combine (@span320) ((combine (@span384) (@span448))))) ((combine (@span512) ((combine (@span576) (@span640))))))))) ((combine ((combine ((combine (@span704) ((combine (@span768) (@span832))))) ((combine (@span896) ((combine (@span960) (@span1024))))))) ((combine ((combine (@span1088) ((combine (@span1152) (@span1216))))) ((combine (@span1280) ((combine (@span1344) (@span1408))))))))))) ((combine ((combine ((combine ((combine (@span1472) ((combine (@span1536) (@span1600))))) ((combine (@span1664) ((combine (@span1728) (@span1792))))))) ((combine ((combine (@span1856) ((combine (@span1920) (@span1984))))) ((combine (@span2048) ((combine (@span2112) (@span2176))))))))) ((combine ((combine ((combine (@span2240) ((combine (@span2304) (@span2368))))) ((combine (@span2432) ((combine (@span2496) (@span2560))))))) ((combine ((combine (@span2624) ((combine (@span2688) (@span2752))))) ((combine (@span2816) ((combine (@span2880) (@span2944))))))))))))
theorem solution : OMA.R_oeis_a233793_R1.H1 := by
  intro n hn ht
  let j := choiceIndex n
  have hj : j < 32 := Nat.mod_lt _ (by decide)
  obtain ⟨ha,hv,hp,hne⟩ := total (Nat.zero_le n) (by omega) hn
  refine ⟨2*n-divSum j,argument j,hp,hne,ha,?_⟩
  have he := sums ⟨j,hj⟩
  change ArithmeticFunction.sigma 1 (argument j) = divSum j at he
  rw [he]
  exact Nat.sub_add_cancel hv
end OddDivisorSums
theorem OMA.solution : OMA.R_oeis_a233793_R1.H1 := OddDivisorSums.solution
