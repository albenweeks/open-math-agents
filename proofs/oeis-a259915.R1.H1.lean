import OMAReductions.R_oeis_a259915_R1
import Mathlib
open ArithmeticFunction
namespace SquareWitness

-- A pair (p,e) represents the prime power p^(e+1).
private def value : List (ℕ × ℕ) → ℕ
  | [] => 1
  | (p,e)::s => p^(e+1)*value s
private def phi : List (ℕ × ℕ) → ℕ
  | [] => 1
  | (p,e)::s => (p^e*(p-1))*phi s
private def divisorSum : List (ℕ × ℕ) → ℕ
  | [] => 1
  | (p,e)::s => (∑ j ∈ Finset.range (e+2), p^j)*divisorSum s
private def valid : List (ℕ × ℕ) → Bool
  | [] => true
  | (p,e)::s => decide p.Prime && decide ((p^(e+1)).Coprime (value s)) && valid s

private theorem formulas (s : List (ℕ × ℕ)) (h : valid s = true) :
    (value s).totient = phi s ∧ sigma 1 (value s) = divisorSum s := by
  induction s with
  | nil => simp [value,phi,divisorSum]
  | cons t s ih =>
    obtain ⟨p,e⟩ := t
    simp only [valid,Bool.and_eq_true,decide_eq_true_eq] at h
    obtain ⟨⟨hp,hc⟩,hs⟩ := h
    obtain ⟨h₁,h₂⟩ := ih hs
    change (p^(e+1)*value s).totient = _ ∧ sigma 1 (p^(e+1)*value s) = _
    rw [Nat.totient_mul hc,Nat.totient_prime_pow_succ hp,h₁,
      isMultiplicative_sigma.map_mul_of_coprime hc,sigma_one_apply_prime_pow hp,h₂]
    exact ⟨rfl,rfl⟩

private structure Row where
  factors : List (ℕ × ℕ)
  productFactors : List (ℕ × ℕ)
  totientRoot : ℕ
  divisorSumRoot : ℕ
private def row (n : ℕ) : Row := (if n<71 then (if n<36 then (if n<18 then (if n<9 then (if n<5 then (if n<3 then (if n<2 then ⟨[],[],1,1⟩ else ⟨[(5,0),(17,0)],[(2,0),(5,0),(17,0)],8,18⟩) else (if n<4 then ⟨[],[(3,0)],1,2⟩ else ⟨[(3,0),(7,0),(13,0)],[(2,1),(3,0),(7,0),(13,0)],12,56⟩)) else (if n<7 then (if n<6 then ⟨[(2,0),(17,0)],[(2,0),(5,0),(17,0)],4,18⟩ else ⟨[(5,0),(17,0)],[(2,0),(3,0),(5,0),(17,0)],8,36⟩) else (if n<8 then ⟨[(2,0),(5,0)],[(2,0),(5,0),(7,0)],2,12⟩ else ⟨[(2,1),(7,0),(13,0)],[(2,4),(7,0),(13,0)],12,84⟩))) else (if n<13 then (if n<11 then (if n<10 then ⟨[(2,0),(5,2)],[(2,0),(3,1),(5,2)],10,78⟩ else ⟨[(17,0)],[(2,0),(5,0),(17,0)],4,18⟩) else (if n<12 then ⟨[(2,0)],[(2,0),(11,0)],1,6⟩ else ⟨[(3,1),(13,0),(19,0)],[(2,1),(3,2),(13,0),(19,0)],36,280⟩)) else (if n<15 then (if n<14 then ⟨[(2,1),(3,0),(17,0)],[(2,1),(3,0),(13,0),(17,0)],8,84⟩ else ⟨[(5,0)],[(2,0),(5,0),(7,0)],2,12⟩) else (if n<16 then ⟨[(2,0),(17,0)],[(2,0),(3,0),(5,0),(17,0)],4,36⟩ else (if n<17 then ⟨[(2,0),(3,0),(7,0),(13,0)],[(2,4),(3,0),(7,0),(13,0)],12,168⟩ else ⟨[(2,0),(5,0)],[(2,0),(5,0),(17,0)],2,18⟩))))) else (if n<27 then (if n<22 then (if n<20 then (if n<19 then ⟨[(2,1),(3,0),(5,0)],[(2,2),(3,2),(5,0)],4,60⟩ else ⟨[(2,2),(5,0),(17,0)],[(2,2),(5,0),(17,0),(19,0)],16,180⟩) else (if n<21 then ⟨[(2,1),(3,0),(5,0)],[(2,3),(3,0),(5,1)],4,62⟩ else ⟨[(2,0),(5,0)],[(2,0),(3,0),(5,0),(7,0)],2,24⟩)) else (if n<24 then (if n<23 then ⟨[],[(2,0),(11,0)],1,6⟩ else ⟨[(5,0)],[(5,0),(23,0)],2,12⟩) else (if n<25 then ⟨[(2,1),(7,0),(13,0)],[(2,4),(3,0),(7,0),(13,0)],12,168⟩ else (if n<26 then ⟨[(2,3),(3,0)],[(2,3),(3,0),(5,1)],4,62⟩ else ⟨[(2,0),(17,0)],[(2,1),(13,0),(17,0)],4,42⟩)))) else (if n<31 then (if n<29 then (if n<28 then ⟨[(2,2),(5,0)],[(2,2),(3,2),(5,0)],4,60⟩ else ⟨[(11,0),(41,0)],[(2,1),(7,0),(11,0),(41,0)],20,168⟩) else (if n<30 then ⟨[(2,2),(17,0)],[(2,2),(17,0),(29,0)],8,90⟩ else ⟨[(17,0)],[(2,0),(3,0),(5,0),(17,0)],4,36⟩)) else (if n<33 then (if n<32 then ⟨[(2,0),(5,0)],[(2,0),(5,0),(31,0)],2,24⟩ else ⟨[(3,0),(7,0),(13,0)],[(2,4),(3,0),(7,0),(13,0)],12,168⟩) else (if n<34 then ⟨[(2,0)],[(2,0),(3,0),(11,0)],1,12⟩ else (if n<35 then ⟨[(5,0)],[(2,0),(5,0),(17,0)],2,18⟩ else ⟨[(2,0)],[(2,0),(5,0),(7,0)],1,12⟩)))))) else (if n<53 then (if n<44 then (if n<40 then (if n<38 then (if n<37 then ⟨[(7,0),(727,0)],[(2,1),(3,1),(7,0),(727,0)],66,728⟩ else ⟨[(2,0),(5,0),(7,0),(151,0)],[(2,0),(5,0),(7,0),(37,0),(151,0)],60,912⟩) else (if n<39 then ⟨[(2,1),(3,0),(5,0),(17,0)],[(2,2),(3,0),(5,0),(17,0),(19,0)],16,360⟩ else ⟨[(11,0),(41,0)],[(3,0),(11,0),(13,0),(41,0)],20,168⟩)) else (if n<42 then (if n<41 then ⟨[(2,0),(5,0)],[(2,3),(5,1)],2,31⟩ else ⟨[(2,1),(3,0),(5,0)],[(2,1),(3,0),(5,0),(41,0)],4,84⟩) else (if n<43 then ⟨[(5,0)],[(2,0),(3,0),(5,0),(7,0)],2,24⟩ else ⟨[(2,0),(5,0),(197,0)],[(2,0),(5,0),(43,0),(197,0)],28,396⟩))) else (if n<48 then (if n<46 then (if n<45 then ⟨[(2,0),(3,0),(19,0)],[(2,2),(3,0),(11,0),(19,0)],6,120⟩ else ⟨[(2,0),(3,0),(19,0)],[(2,0),(3,2),(5,0),(19,0)],6,120⟩) else (if n<47 then ⟨[(17,0)],[(2,0),(17,0),(23,0)],4,36⟩ else ⟨[(2,0)],[(2,0),(47,0)],1,12⟩)) else (if n<50 then (if n<49 then ⟨[(2,0),(3,1),(13,0),(19,0)],[(2,4),(3,2),(13,0),(19,0)],36,840⟩ else ⟨[(5,0),(37,0)],[(5,0),(7,1),(37,0)],12,114⟩) else (if n<51 then ⟨[(2,2)],[(2,3),(5,1)],2,31⟩ else (if n<52 then ⟨[(2,0),(5,0)],[(2,0),(3,0),(5,0),(17,0)],2,36⟩ else ⟨[(17,0)],[(2,1),(13,0),(17,0)],4,42⟩))))) else (if n<62 then (if n<57 then (if n<55 then (if n<54 then ⟨[(5,0)],[(5,0),(53,0)],2,18⟩ else ⟨[(2,0),(3,0),(7,0),(13,0)],[(2,1),(3,3),(7,0),(13,0)],12,308⟩) else (if n<56 then ⟨[(17,0)],[(5,0),(11,0),(17,0)],4,36⟩ else ⟨[(3,0),(5,0),(19,0)],[(2,2),(3,0),(5,0),(7,0),(19,0)],12,240⟩)) else (if n<59 then (if n<58 then ⟨[(3,1),(7,0)],[(3,2),(7,0),(19,0)],6,80⟩ else ⟨[(2,1),(3,0),(17,0)],[(2,2),(3,0),(17,0),(29,0)],8,180⟩) else (if n<60 then ⟨[(2,2)],[(2,2),(59,0)],2,30⟩ else (if n<61 then ⟨[(2,1),(3,2),(5,0)],[(2,3),(3,3),(5,1)],12,341⟩ else ⟨[(2,3),(3,0),(17,0)],[(2,3),(3,0),(17,0),(61,0)],16,372⟩)))) else (if n<66 then (if n<64 then (if n<63 then ⟨[(5,0)],[(2,0),(5,0),(31,0)],2,24⟩ else ⟨[(3,0),(19,0)],[(3,2),(7,0),(19,0)],6,80⟩) else (if n<65 then ⟨[(2,4),(3,4),(19,0)],[(2,10),(3,4),(19,0)],216,5460⟩ else ⟨[(11,0),(251,0)],[(5,0),(11,0),(13,0),(251,0)],50,504⟩)) else (if n<68 then (if n<67 then ⟨[],[(2,0),(3,0),(11,0)],1,12⟩ else ⟨[(5,0),(101,0)],[(5,0),(67,0),(101,0)],20,204⟩) else (if n<69 then ⟨[(11,0),(41,0)],[(2,1),(11,0),(17,0),(41,0)],20,252⟩ else (if n<70 then ⟨[(5,0)],[(3,0),(5,0),(23,0)],2,24⟩ else ⟨[],[(2,0),(5,0),(7,0)],1,12⟩))))))) else (if n<106 then (if n<88 then (if n<79 then (if n<75 then (if n<73 then (if n<72 then ⟨[(2,0),(5,0)],[(2,0),(5,0),(71,0)],2,36⟩ else ⟨[(2,3),(3,0),(101,0)],[(2,6),(3,2),(101,0)],40,1020⟩) else (if n<74 then ⟨[(5,0),(23,0),(2663,0)],[(5,0),(23,0),(73,0),(2663,0)],484,5328⟩ else ⟨[(5,0),(7,0),(151,0)],[(2,0),(5,0),(7,0),(37,0),(151,0)],60,912⟩)) else (if n<77 then (if n<76 then ⟨[(2,3),(3,2)],[(2,3),(3,3),(5,1)],12,341⟩ else ⟨[(2,0),(5,0),(17,0)],[(2,2),(5,0),(17,0),(19,0)],8,180⟩) else (if n<78 then ⟨[(5,0)],[(5,0),(7,0),(11,0)],2,24⟩ else ⟨[(2,0),(17,0)],[(2,1),(3,0),(13,0),(17,0)],4,84⟩))) else (if n<83 then (if n<81 then (if n<80 then ⟨[(3,0),(19,0)],[(3,0),(19,0),(79,0)],6,80⟩ else ⟨[(5,0)],[(2,3),(5,1)],2,31⟩) else (if n<82 then ⟨[],[(3,3)],1,11⟩ else ⟨[(2,0),(5,0)],[(2,1),(5,0),(41,0)],2,42⟩)) else (if n<85 then (if n<84 then ⟨[(2,0),(3,0),(7,0),(13,0)],[(2,0),(3,0),(7,0),(13,0),(83,0)],12,336⟩ else ⟨[(11,0),(41,0)],[(2,1),(3,0),(7,0),(11,0),(41,0)],20,336⟩) else (if n<86 then ⟨[(2,0)],[(2,0),(5,0),(17,0)],1,18⟩ else (if n<87 then ⟨[(5,0),(197,0)],[(2,0),(5,0),(43,0),(197,0)],28,396⟩ else ⟨[(2,2),(17,0)],[(2,2),(3,0),(17,0),(29,0)],8,180⟩))))) else (if n<97 then (if n<92 then (if n<90 then (if n<89 then ⟨[(3,0),(19,0)],[(2,2),(3,0),(11,0),(19,0)],6,120⟩ else ⟨[(2,2),(5,0)],[(2,2),(5,0),(89,0)],4,90⟩) else (if n<91 then ⟨[(2,1),(3,0)],[(2,2),(3,2),(5,0)],2,60⟩ else ⟨[(2,1),(3,0)],[(2,1),(3,0),(7,0),(13,0)],2,56⟩)) else (if n<94 then (if n<93 then ⟨[(3,0),(5,0),(7,0),(13,0)],[(2,1),(3,0),(5,0),(7,0),(13,0),(23,0)],24,672⟩ else ⟨[(2,0),(5,0)],[(2,0),(3,0),(5,0),(31,0)],2,48⟩) else (if n<95 then ⟨[],[(2,0),(47,0)],1,12⟩ else (if n<96 then ⟨[(2,2),(17,0)],[(2,2),(5,0),(17,0),(19,0)],8,180⟩ else ⟨[(3,1),(13,0),(19,0)],[(2,4),(3,2),(13,0),(19,0)],36,840⟩)))) else (if n<101 then (if n<99 then (if n<98 then ⟨[(2,0),(5,0)],[(2,0),(5,0),(97,0)],2,42⟩ else ⟨[(17,0),(37,0)],[(2,0),(7,1),(17,0),(37,0)],24,342⟩) else (if n<100 then ⟨[(5,2)],[(3,1),(5,2),(11,0)],10,156⟩ else ⟨[(2,1),(3,0)],[(2,3),(3,0),(5,1)],2,62⟩)) else (if n<103 then (if n<102 then ⟨[(2,0),(31,0),(271,0)],[(2,0),(31,0),(101,0),(271,0)],90,1632⟩ else ⟨[(5,0)],[(2,0),(3,0),(5,0),(17,0)],2,36⟩) else (if n<104 then ⟨[(3,1),(7,0)],[(3,1),(7,0),(103,0)],6,104⟩ else (if n<105 then ⟨[(2,1),(3,0),(17,0)],[(2,4),(3,0),(13,0),(17,0)],8,252⟩ else ⟨[(2,0)],[(2,0),(3,0),(5,0),(7,0)],1,24⟩)))))) else (if n<123 then (if n<114 then (if n<110 then (if n<108 then (if n<107 then ⟨[(17,0)],[(2,0),(17,0),(53,0)],4,54⟩ else ⟨[(2,0)],[(2,0),(107,0)],1,18⟩) else (if n<109 then ⟨[(2,0),(5,0)],[(2,2),(3,2),(5,0)],2,60⟩ else ⟨[(3,0),(19,0),(197,0)],[(3,0),(19,0),(109,0),(197,0)],84,1320⟩)) else (if n<112 then (if n<111 then ⟨[(2,0),(3,0),(7,0),(13,0),(17,0)],[(2,1),(3,0),(5,0),(7,0),(11,0),(13,0),(17,0)],48,2016⟩ else ⟨[(2,0),(5,0),(7,0),(151,0)],[(2,0),(3,0),(5,0),(7,0),(37,0),(151,0)],60,1824⟩) else (if n<113 then ⟨[(2,0),(11,0),(41,0)],[(2,4),(7,0),(11,0),(41,0)],20,504⟩ else ⟨[(2,0),(37,0)],[(2,0),(37,0),(113,0)],6,114⟩))) else (if n<118 then (if n<116 then (if n<115 then ⟨[(2,1),(3,0),(5,2)],[(2,2),(3,1),(5,2),(19,0)],20,780⟩ else ⟨[],[(5,0),(23,0)],1,12⟩) else (if n<117 then ⟨[(2,0),(17,0)],[(2,2),(17,0),(29,0)],4,90⟩ else ⟨[(2,4),(3,0),(19,0)],[(2,4),(3,2),(13,0),(19,0)],24,840⟩)) else (if n<120 then (if n<119 then ⟨[(2,1),(3,0)],[(2,2),(3,0),(59,0)],2,60⟩ else ⟨[],[(7,0),(17,0)],1,12⟩) else (if n<121 then ⟨[(2,0),(5,0)],[(2,3),(3,0),(5,1)],2,62⟩ else (if n<122 then ⟨[(3,0),(13,0),(151,0)],[(3,0),(11,1),(13,0),(151,0)],60,1064⟩ else ⟨[(2,2),(17,0)],[(2,3),(17,0),(61,0)],8,186⟩))))) else (if n<132 then (if n<127 then (if n<125 then (if n<124 then ⟨[(2,4),(5,0)],[(2,4),(3,0),(5,0),(41,0)],8,252⟩ else ⟨[(11,0),(41,0)],[(2,1),(11,0),(31,0),(41,0)],20,336⟩) else (if n<126 then ⟨[(2,0),(3,1),(7,0),(17,0)],[(2,0),(3,1),(5,2),(7,0),(17,0)],24,936⟩ else ⟨[(2,1),(3,0),(5,0),(17,0)],[(2,2),(3,2),(5,0),(7,0),(17,0)],16,720⟩)) else (if n<129 then (if n<128 then ⟨[(2,0),(5,0)],[(2,0),(5,0),(127,0)],2,48⟩ else ⟨[(3,0),(17,0),(19,0),(101,0)],[(2,6),(3,0),(17,0),(19,0),(101,0)],240,6120⟩) else (if n<130 then ⟨[(2,0),(5,0),(197,0)],[(2,0),(3,0),(5,0),(43,0),(197,0)],28,792⟩ else (if n<131 then ⟨[(5,1),(181,0)],[(2,0),(5,2),(13,0),(181,0)],60,1092⟩ else ⟨[(5,0),(197,0)],[(5,0),(131,0),(197,0)],28,396⟩)))) else (if n<136 then (if n<134 then (if n<133 then ⟨[(2,0),(3,1),(7,0)],[(2,2),(3,2),(7,0),(11,0)],6,240⟩ else ⟨[(2,2),(5,0)],[(2,2),(5,0),(7,0),(19,0)],4,120⟩) else (if n<135 then ⟨[(17,0),(101,0)],[(2,0),(17,0),(67,0),(101,0)],40,612⟩ else ⟨[(2,2)],[(2,2),(3,2),(5,0)],2,60⟩)) else (if n<138 then (if n<137 then ⟨[(3,0),(5,0),(19,0)],[(2,2),(3,0),(5,0),(17,0),(19,0)],12,360⟩ else ⟨[(2,0),(31,0),(1471,0)],[(2,0),(31,0),(137,0),(1471,0)],210,4416⟩) else (if n<139 then ⟨[(17,0)],[(2,0),(3,0),(17,0),(23,0)],4,72⟩ else (if n<140 then ⟨[(2,1),(19,0)],[(2,1),(19,0),(139,0)],6,140⟩ else ⟨[(2,0),(3,0),(19,0)],[(2,2),(3,0),(5,0),(7,0),(19,0)],6,240⟩))))))))

private abbrev Check (n : ℕ) := let w := row n
  valid w.factors = true ∧ valid w.productFactors = true ∧ 0 < value w.factors ∧
  value w.productFactors = value w.factors*n ∧ phi w.factors=w.totientRoot*w.totientRoot ∧
  divisorSum w.productFactors=w.divisorSumRoot*w.divisorSumRoot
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

private theorem part1 : Span 1 6 := fun lo hi => within (b := 1) (k := 5) (by decide +kernel) lo hi
private theorem part6 : Span 6 11 := fun lo hi => within (b := 6) (k := 5) (by decide +kernel) lo hi
private theorem part11 : Span 11 16 := fun lo hi => within (b := 11) (k := 5) (by decide +kernel) lo hi
private theorem part16 : Span 16 21 := fun lo hi => within (b := 16) (k := 5) (by decide +kernel) lo hi
private theorem part21 : Span 21 26 := fun lo hi => within (b := 21) (k := 5) (by decide +kernel) lo hi
private theorem part26 : Span 26 31 := fun lo hi => within (b := 26) (k := 5) (by decide +kernel) lo hi
private theorem part31 : Span 31 36 := fun lo hi => within (b := 31) (k := 5) (by decide +kernel) lo hi
private theorem part36 : Span 36 41 := fun lo hi => within (b := 36) (k := 5) (by decide +kernel) lo hi
private theorem part41 : Span 41 46 := fun lo hi => within (b := 41) (k := 5) (by decide +kernel) lo hi
private theorem part46 : Span 46 51 := fun lo hi => within (b := 46) (k := 5) (by decide +kernel) lo hi
private theorem part51 : Span 51 56 := fun lo hi => within (b := 51) (k := 5) (by decide +kernel) lo hi
private theorem part56 : Span 56 61 := fun lo hi => within (b := 56) (k := 5) (by decide +kernel) lo hi
private theorem part61 : Span 61 66 := fun lo hi => within (b := 61) (k := 5) (by decide +kernel) lo hi
private theorem part66 : Span 66 71 := fun lo hi => within (b := 66) (k := 5) (by decide +kernel) lo hi
private theorem part71 : Span 71 76 := fun lo hi => within (b := 71) (k := 5) (by decide +kernel) lo hi
private theorem part76 : Span 76 81 := fun lo hi => within (b := 76) (k := 5) (by decide +kernel) lo hi
private theorem part81 : Span 81 86 := fun lo hi => within (b := 81) (k := 5) (by decide +kernel) lo hi
private theorem part86 : Span 86 91 := fun lo hi => within (b := 86) (k := 5) (by decide +kernel) lo hi
private theorem part91 : Span 91 96 := fun lo hi => within (b := 91) (k := 5) (by decide +kernel) lo hi
private theorem part96 : Span 96 101 := fun lo hi => within (b := 96) (k := 5) (by decide +kernel) lo hi
private theorem part101 : Span 101 106 := fun lo hi => within (b := 101) (k := 5) (by decide +kernel) lo hi
private theorem part106 : Span 106 111 := fun lo hi => within (b := 106) (k := 5) (by decide +kernel) lo hi
private theorem part111 : Span 111 116 := fun lo hi => within (b := 111) (k := 5) (by decide +kernel) lo hi
private theorem part116 : Span 116 121 := fun lo hi => within (b := 116) (k := 5) (by decide +kernel) lo hi
private theorem part121 : Span 121 126 := fun lo hi => within (b := 121) (k := 5) (by decide +kernel) lo hi
private theorem part126 : Span 126 131 := fun lo hi => within (b := 126) (k := 5) (by decide +kernel) lo hi
private theorem part131 : Span 131 136 := fun lo hi => within (b := 131) (k := 5) (by decide +kernel) lo hi
private theorem part136 : Span 136 141 := fun lo hi => within (b := 136) (k := 5) (by decide +kernel) lo hi
private theorem total : Span 1 141 := (combine ((combine ((combine ((combine (@part1) ((combine (@part6) (@part11))))) ((combine ((combine (@part16) (@part21))) ((combine (@part26) (@part31))))))) ((combine ((combine (@part36) ((combine (@part41) (@part46))))) ((combine ((combine (@part51) (@part56))) ((combine (@part61) (@part66))))))))) ((combine ((combine ((combine (@part71) ((combine (@part76) (@part81))))) ((combine ((combine (@part86) (@part91))) ((combine (@part96) (@part101))))))) ((combine ((combine (@part106) ((combine (@part111) (@part116))))) ((combine ((combine (@part121) (@part126))) ((combine (@part131) (@part136))))))))))

theorem solution : OMA.R_oeis_a259915_R1.H1 := by
  intro n hn ht
  obtain ⟨h₁,h₂,hpos,he,hφ,hσ⟩ := total hn (by omega)
  obtain ⟨hf,_⟩ := formulas _ h₁
  obtain ⟨_,hg⟩ := formulas _ h₂
  refine ⟨value (row n).factors,hpos,⟨(row n).totientRoot,hf.trans hφ⟩,
    (row n).divisorSumRoot,?_⟩
  rw [← he]
  exact hg.trans hσ
end SquareWitness
theorem OMA.solution : OMA.R_oeis_a259915_R1.H1 := SquareWitness.solution
