import OMAReductions.R_oeis_a238504_R1
import Mathlib
open OMA.S_oeis_a238504
namespace CountBlocks
private def tallyData : ℕ := 0x388ee227884e1ef872e1b3867e18785ce163854e143847e10783de0df833e0c382ce097824e077818e057814e037806dfff7f7dfcb7ebdf9f7e2df737d6df437cadf1b7c1defb7b8decb7acde9b7a2de6b797de4f78dde23781ddf3778ddbf76add9775fdd77757dd5374fdd33744dcf3737dcc772cdcaf725dc8371cdc5370ddc1f702dbfb6f8dbcb6efdb9b6e3db7b6d7db536cedb1f6c3dafb6b8dacf6acda9b69eda5f691da33687d9ff67ad9d7671d9ab665d97b659d953651d937646d90763bd8db631d8ab625d87f61ad85360ed823604d7f75fcd7df5efd7a75e1d7735d5d74b5ccd70b5bcd6db5b0d6af5a6d683599d65b590d62f584d60357cd5df571d5b3568d597561d56f555d53f54ad51353fd4e7533d4b7526d48351bd45f512d433506d40b4fed3e34f3d3b74ead38f4ded3674d3d33f4c8d3074bbd2df4b2d2b74a6d28349bd25348cd21f483d1ff47bd1db471d1ab466d18745cd157451d12f447d10743cd0df431d0b3426d08f41fd067415d04340cd01b400cfef3f2cfb73e9cf9b3ddcf6f3d5cf4b3cfcf2b3c4cefb3baced73b1ce9f3a5ce8339cce67393ce33388ce0737ccddf371cdab365cd77357cd4b34dcd27345ccf7337ccc732bcca7324cc7b318cc4b30bcc132fecbef2f3cbbb2e8cb8b2dbcb5f2d3cb372c8cb0f2becae32b2cab32a9ca8b29cca5728dca2f287ca0727ec9ef274c9bf26bc9a3261c967254c93b247c90b23dc8df232c8af227c88721cc863213c83f20ac8131ffc7eb1f2c7bb1e9c78b1dcc7671d2c73b1c7c70f1bcc6df1b3c6af1a4c673194c63b188c60f17ec5e7176c5c316cc5a3161c56b151c53b145c50313ac4d312dc4ab124c47b119c44f10fc42f105c4070fec3e70f5c3b70e8c3870dbc35b0d0c32b0c8c30f0bec2e30b2c2bb0aac29709fc267092c23b089c20b07ec1db073c1b7067c183058c15704dc127043c0fb036c0cf02dc0a7026c07f01ac05300ec027003c002ff9bfcefefbfa2fe2bf7efdbbf52fcfbf3afc8bf0efc0bedefb3beb6fa6be82f9abe4ef8ebe2af83bdfef7abdd6f71bdaef68bd8ef5dbd56f4ebd26f43bcfaf39bccef2fbc9af20bc6af17bc4af0bbc1af01bbe6ef2bbaeee6bb82edbbb5eed3bb3eecabb0eebfbadaeafbaa2ea3ba7ee9aba56e8dba26e84ba02e7cb9dae73b9c2e69b992e5eb96ae53b93ae49b916e3db8eae35b8b6e28b886e1fb866e12b82ae05b802dfcb7dadf2b7b2de5b786ddab75add1b736dc9b6fedb8b6d6db1b6aeda4b68ad98b652d8eb61ed85b5fad79b5dad6fb5a6d63b57ad58b546d49b516d40b4ead37b4c6d2db49ed22b46ad16b446d0eb422d01b3eecf6b3c6cebb396cdfb36acd1b32acc6b312cc1b2f2cb5b2baca8b28ac9bb24ec8fb22ac87b20ac7bb1cac6bb19ac5eb15ec52b136c4ab112c40b0eec35b0c6c2ab096c1fb06ac12b032c06affabf9afcebf1afb6be8af8abddaf66bd1af3abc9af0abbcaee2bb0aeb2ba6ae92b9dae5eb94ae36b88ae16b7fade6b74adb6b66ad7ab59ad56b4fad2eb46acfeb3aacceb2facaeb24ac76b17ac4ab0dac1eb04ac06afaabd2aefabaeae5ab82ad9ab5aad1ab3aac3aaeaab2aabaaa7aa8aa9daa6aa95aa3aa88aa12a7ea9e2a74a9bea6ba98ea5ea95ea50a93aa48a912a40a8eea34a8bea2aa892a1da866a14a836a09a816a00a7f29f8a7ca9eea7ae9e1a7629d1a72a9c2a6fe9baa6de9b2a6b29a8a6929a1a66a994a62e986a5fe97ca5da973a5aa963a57e959a55294da51e945a4fe93ba4d692fa4aa926a476917a44e90da42e903a3ea8f4a3be8eda39e8e1a37e8dca3568d3a3328c3a2fe8bba2de8b0a2a68a3a276897a24a88ea21a881a1f6874a1ae867a18285ca162854a136848a10e83ea0e6830a0ae826a07e81ba05280fa0228049ffa7fc9fe27f59fc27eb9f9a7e29f727d69f427cc9f167bf9ede7af9eb27a79e8a79c9e5278c9e167819dfa7799dca76c9daa7659d7e7599d5a74e9d2e7429cf67359cc672d9caa7259c7e71a9c4e70b9c126ff9be26f39bc26ea9b966e09b6a6d49b366c49b026ba9ade6b29ab66a59a8a69e9a5e6929a3e68a9a2267f99f267799ca66d99aa665997e658994e64d992664498f663698c6628988661c9856611982a60597fe5f997ca5ec979a5e0976e5d597365c8970a5bf96e65b496be5aa969a59e966a5929636589960e57e95ea57595c656c959255e9562554952e548950e53d94ea53494ba526948651b944a50d942250193f24f793ce4ec93924df936a4d5934a4cf93264c392f64b792ca4af92aa4a2927a498924648d922a48391fe47c91d246f91ae4639176457914e44f911e44390f643790ca42c90aa424907a417904e40c90164008fee3f68fba3e88f923dc8f563d08f263c38efe3ba8eca3ac8ea63a38e6a3978e4238a8e0e37f8dea3758dc23698d8235c8d5e3538d4634d8d1e33f8cea3358cb63288c8a31b8c5e3128c363058bfa2f78bbe2e98b9a2e08b562d08b2a2c38afa2b98ad62ad8aaa2a38a7e29b8a5e2918a2e28589fe27a89d626c89962628976257894624e892624388fe23888ce22c88a622488722178842208880a1fc87d61f087b21e5877e1d787461cb871e1c186f21b686be1a8868e19d864e18f8622184860617c85e217385be16b85a2164857e159854e14f852a14284ea13384ae126848a11c845a110842a10584020f983d60f283b20e783920dd83620d3832a0c482f60b782c20ab82a20a38276099825208e821a08181f207781c606e8196061816a055813e04b811a04180ea03580ca02b808e01e805e013802e0068001ffb7fddff17fb5fe87f91fdd7f61fd47f2dfc67f05fb87ed9fb17eadfa77e85f9f7e59f917e39f867e01f797dd5f707dadf627d71f597d45f497d11f3f7ce9f327cb1f267c89f1d7c5df107c35f067c09efa7bcdeeb7ba1ee07b6ded27b31ec77b09ebe7ae5eb37ab1ea47a81e9d7a55e907a19e8279f5e7779c1e6c79a1e617969e55793de487911e3f78f1e3578b9e2a7899e207865e127839e0b7815e0177e5df577bddea7795de1776ddd37735dc676f5db776c9dab7691d9e7665d95763dd8a7611d7e75e5d7475c1d6b7589d5d7561d547535d4a750dd3f74ddd3274bdd297491d1c745dd0d7429d0573f5cf873c5ceb739dce17381cd87341ccb730dcc172e5cb372b9ca87289c9d7255c8f7225c8471fdc7971d5c7171a5c637171c577145c4b7119c427101c3b70d5c2f7099c207075c167035c097015bfe6ff1bf66fc1be96f91bdd6f61bd06f25bc26ef9bb76ecdbaf6ea9ba26e6db926e29b876e01b7c6dd1b6c6d95b616d75b576d49b4b6d19b406cedb356cbdb276c81b1a6c51b0f6c21b026bf9afa6be1af66bb5ae56b81add6b55ad06b2dac56b0daba6ad9aaf6aa5aa46a85a986a49a8f6a31a876a05a7c69dda7369ada656979a57694da4e6919a4068dda3268b9a27687da1a6851a0e6821a0267f99f667c99ec67959e067699d567499ce67299c366f99b666cd9ac669d99f666198e662998465f997965d596e659595f656d955653d94a651994164e193564c192c64a19226479918644d90d642990663fd8f963c18e963858db63558cc63118c062f18b862c98ac62998a06271896624988b621587e61e987761c186d61a186061698526139849611984060e183260a98236079818604d810602980760057fd5fd17f15fa97e45f6d7d85f497ce5f257c35efd7b95ec97ac5e997a25e7d79a5e5178c5e1d7825df17735dad7695d8575b5d5174b5d1973d5cf17375cc572c5c997225c717145c3970c5c0d6fd5bd56f05bad6e65b7d6d85b416cb5b196c15af56b65ac56aa5a9169c5a596915a2168359ed67559bd669598d65a595164f592964458fd63858cd62f589d61e5865612582560558015fb57dd5f057b15e557815d957515ce57255c556fd5ba56d15ac569559c565d5905635588560957f55e557155ad565558155a554554d552554254f953854c952c549151f5461512543150854014fb53d54ee53ad4e553814db53514cf53294c352f94b852c54ab529949f5265491522148151f947751c146d519d460516d454513d44c511d44250e943750c542a50954205065411502940450013f94fc93ec4f993e14f6d3d34f393c94f113bb4ed53ae4ea13a54e793964e4138a4e1537e4dd93714db13664d8535c4d593524d2d3464d0133b4cc932c4c9931d4c693134c313064c0d2fa4bd12f14bb92e84b892db4b552cf4b252c24af12b74ac52ac4a9529f4a652944a4528a4a1127f49e527349b926a498d25c49592524929246490d23c48d523048a5223486d217483520a481520347ed1f447b51e747791d847511cd47251c346f11b746c91ab46a51a3467919a465918f462518345f117745b5167458915e454d14c451914144dd13344b51274479117444510b441d0fd43dd0f143b10e643890da43490cc43190c042e90b342b10a7429109c425d090422d087421107e41dd07141ad0654181057414504c411504140e903640bd028408d01c405100d40250023ff0ff73fc0fe83f80fdb3f68fd43f40fc63f04fb93ed8fb23ea8fa63e80f9b3e60f913e28f813de8f763db8f693d8cf5e3d64f523d30f443cfcf363cbcf2a3c88f1c3c54f113c28f043bfcef93bd0eeb3b98ee03b64ed33b44ecc3b10ec03ae0eb43ab0ea73a88e9a3a50e903a2ce8439fce7939c8e6c3990e5e3964e523924e4438f0e3a38d4e2f38a4e23386ce173838e0637fcdf937c8dea37a0de1376cdd43730dc53700db836ccdaf36a0da1366cd943624d8335f8d7735c0d68358cd5f356cd56353cd493510d3c34e4d3434b4d253474d163440d0a3414cfd33dccf233a8ce5337ccd83350ccf3328cc332f4cb332bccaa3298c9e3268c95323cc883210c7f31d8c7131acc64316cc573144c4d3118c4030e8c3430a8c203068c14303cc083010bfe2fe0bf32fb4be52f80bd72f38bc82f10bbd2ee0bb12eb4ba82e8cb9f2e60b912e28b842df4b782db8b662d88b5d2d60b502d28b432cf0b362cc4b2a2c8cb1d2c58b102c28b022becafa2bc0aeb2b90add2b5cad12b2cac52afcab92ad0aaf2aa4aa52a7ca9a2a4ca8d2a2ca8429f8a7429b0a672978a572940a4b290ca3a28d0a3028b0a252880a192850a0b280c9fd27d89f227a89e327709d527409cb27109bd26e49b226ac9a226709972640989260897d25d096d259895d255c954253494524fc93824c492a249891e24609132438908240c8fa23d08ee23a08df23688d123288c322f88b722c48ae229889d225088e222088021e887521bc86a21948622170855214484d211883e20e083120a8822206881420388051ffc7fa1fc87ed1fa07e01f647d21f287c21efc7b71ec47aa1e8c79c1e5c7921e347841dfc7781dc876c1d947611d687551d307461d047381cd072c1c9871c1c587101c247021be86f11bac6e41b746d91b486cb1b146ba1ad06ad1a906a01a586911a2c6871a0067b19d867019a46611970653192c645190063818c862c18986211860613182c60417f05f617bc5ea17845da17445ca170c5bd16d05af16985a01668592163458115f457715c456d159455e1564552153054514f853814c452a148c51e145c50f142450313f04f713c04e613844da13444cd13184bf12e04af12a44a01270495122c48511f047611b84671184459115044c111443c10cc42c10904211064414102c4040ff83f50fbc3ea0f843db0f583cd0f1c3be0ed03ad0ea43a10e703940e383890e003790dc43690d8c3590d5034b0d183420ce03300c9c3210c643110c303070bf02f50bb82e30b782d70b382c40b002b90ac82ad0a9029b0a4428b0a1827f09dc26f099c25f0960252093024208f423408b4225086c214083420607f81f607ac1e207781d407341c406f41b706bc1a80684199064418605f417705bc1680578156053414604f813504ac125046c116043410503ec0f203a40de03640cf03180be02d40ac028809a024408701f807301a4061015804c010803600ac01f0048000
private def tally (n : ℕ) := (tallyData >>> (14*n)) % 16384
private def witnessData : ℕ := 0x50505050505050505050505050505070707070707070b0b0b0b0b1f1f293b3b653d0202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020505050505050503030303030303030303030303030303030311111111110d0d0d1313131313131d1d1d1db50b0b0b1313138343616135433d1d3d110b0b0b0b0b0b1d1d131f1f593535111111291d1d1d171717171725251f1313130d0d050505050505050505050d0d0d252529834f49491f47111111110303030303030303030303030303030303030303030303030303030303030303030303030307070717111717050505051111111d291d1d1d1d11111102020202020202020202020202020202020202020202020202020202020225251f1d0303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030303171717171d1d3b352929290505050505050505050505050505050505050707070202020202020202020202020202020202020505050b0b0b0b0b0b0b0b0b110303030303030303032f35171717170d0d1d0505050505050505050505051f1f1f1f13130707070707070303030303030303030303031d1f13131313594f29131313130d0d0d0d0d0d0d0d0d1d1d1d4f253b0707070d0d0d0d0d0d0d0d0d0d0d35673b2f131703030303030303030303030303030303030303030303030202020202020202020202020202020202020202020202020202020202020b0b0b1117170707070707070707070707070b0b0b258967493b1313070707050505050505050505050505050505050505050d2b07070707070707070b0303030303030303030303030303031d11020202020202020202020202020202020202020202020505050505052f89532929350707070707070707070703030303030303030307074325291d2b050505059d3b1f1135590202020202020b0b0d0d0d0505050505050707070707070707070707070b0b0b0b0b0b1117131d351f05050505050505050505050303030303030303030303030303031d1d1d0d0d0d0d0d0d11111113250d0d0d1f1717070707610b0202020202020202020202020547030303030303030303030325251d3b07070707070202020202020202020202020202020202020202020202020202020202021313130707070707110b0b05050505050505050b1313131307070711110d0b0303030303030d050505050505111d0d0d03030303030303030303030302020202020202020707071d2b13130d0d171d0505050b17171302020202020202020202030d0b11070707070711030303030202020202020202020202020303000000
private def witness (n : ℕ) := (witnessData >>> (8*n)) % 256
-- Each composite up to 157500 has a prime divisor at most 397.
private def modulus : ℕ := 59667938474323557926610970384107539796305717355014061670120366929881205532187367293878763402540062687069192396177530529433679744512785143511161505144900493481243179036448000
private theorem cover : ∀ j : Fin 398, 2 ≤ j.val → modulus % j.val = 0 := by decide +kernel
private theorem dividesFact : modulus ∣ Nat.factorial 397 := by decide +kernel
private theorem wheelDvd : 30030 ∣ modulus := by decide +kernel

private def isPrime (n : ℕ) : Bool :=
  if n ≤ 397 ∨ 157500 < n then decide n.Prime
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
      have hl : n.minFac < 398 := by
        by_contra! hh
        have := Nat.mul_self_le_mul_self hh
        nlinarith [show n ≤ 157500 by omega]
      have hd := Nat.dvd_of_mod_eq_zero (cover ⟨_,hl⟩ hp.two_le)
      have hx := Nat.dvd_gcd (Nat.minFac_dvd n) hd
      rw [hc] at hx
      exact hp.ne_one (Nat.dvd_one.mp hx)
    · intro hp
      have hc := Nat.Coprime.of_dvd_right dividesFact (hp.coprime_factorial_of_lt (by omega))
      exact ⟨Nat.Coprime.of_dvd_right wheelDvd hc,hc⟩

private def window (s : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => window s k + if isPrime (s+k) then 1 else 0

private theorem window_spec (s k : ℕ) :
    Nat.count Nat.Prime s + window s k = Nat.count Nat.Prime (s+k) := by
  induction k with
  | zero => simp [window]
  | succ k ih =>
    rw [window, ← Nat.add_assoc, ih, Nat.add_succ, Nat.count_succ]
    simp only [isPrime_iff]

private def pc (n : ℕ) := tally ((n+1)/64) + window (64*((n+1)/64)) ((n+1)%64)

private abbrev Check (j : ℕ) :=
  (j < 2460 → tally (j+1) = tally j + window (64*j) 64) ∧
  (2 < j → j ≤ 1000 → let p := witness j; let v := (p-1)*j
                      isPrime p = true ∧ p ≤ j ∧ v ≤ 157500 ∧ pc v ≤ 157500 ∧
                      isPrime (pc (pc v)) = true)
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

private theorem span0 : Span 0 8 := fun lo hi => within (b := 0) (k := 8) (by decide +kernel) lo hi
private theorem span8 : Span 8 16 := fun lo hi => within (b := 8) (k := 8) (by decide +kernel) lo hi
private theorem span16 : Span 16 24 := fun lo hi => within (b := 16) (k := 8) (by decide +kernel) lo hi
private theorem span24 : Span 24 32 := fun lo hi => within (b := 24) (k := 8) (by decide +kernel) lo hi
private theorem span32 : Span 32 40 := fun lo hi => within (b := 32) (k := 8) (by decide +kernel) lo hi
private theorem span40 : Span 40 48 := fun lo hi => within (b := 40) (k := 8) (by decide +kernel) lo hi
private theorem span48 : Span 48 56 := fun lo hi => within (b := 48) (k := 8) (by decide +kernel) lo hi
private theorem span56 : Span 56 64 := fun lo hi => within (b := 56) (k := 8) (by decide +kernel) lo hi
private theorem span64 : Span 64 72 := fun lo hi => within (b := 64) (k := 8) (by decide +kernel) lo hi
private theorem span72 : Span 72 80 := fun lo hi => within (b := 72) (k := 8) (by decide +kernel) lo hi
private theorem span80 : Span 80 88 := fun lo hi => within (b := 80) (k := 8) (by decide +kernel) lo hi
private theorem span88 : Span 88 96 := fun lo hi => within (b := 88) (k := 8) (by decide +kernel) lo hi
private theorem span96 : Span 96 104 := fun lo hi => within (b := 96) (k := 8) (by decide +kernel) lo hi
private theorem span104 : Span 104 112 := fun lo hi => within (b := 104) (k := 8) (by decide +kernel) lo hi
private theorem span112 : Span 112 120 := fun lo hi => within (b := 112) (k := 8) (by decide +kernel) lo hi
private theorem span120 : Span 120 128 := fun lo hi => within (b := 120) (k := 8) (by decide +kernel) lo hi
private theorem span128 : Span 128 136 := fun lo hi => within (b := 128) (k := 8) (by decide +kernel) lo hi
private theorem span136 : Span 136 144 := fun lo hi => within (b := 136) (k := 8) (by decide +kernel) lo hi
private theorem span144 : Span 144 152 := fun lo hi => within (b := 144) (k := 8) (by decide +kernel) lo hi
private theorem span152 : Span 152 160 := fun lo hi => within (b := 152) (k := 8) (by decide +kernel) lo hi
private theorem span160 : Span 160 168 := fun lo hi => within (b := 160) (k := 8) (by decide +kernel) lo hi
private theorem span168 : Span 168 176 := fun lo hi => within (b := 168) (k := 8) (by decide +kernel) lo hi
private theorem span176 : Span 176 184 := fun lo hi => within (b := 176) (k := 8) (by decide +kernel) lo hi
private theorem span184 : Span 184 192 := fun lo hi => within (b := 184) (k := 8) (by decide +kernel) lo hi
private theorem span192 : Span 192 200 := fun lo hi => within (b := 192) (k := 8) (by decide +kernel) lo hi
private theorem span200 : Span 200 208 := fun lo hi => within (b := 200) (k := 8) (by decide +kernel) lo hi
private theorem span208 : Span 208 216 := fun lo hi => within (b := 208) (k := 8) (by decide +kernel) lo hi
private theorem span216 : Span 216 224 := fun lo hi => within (b := 216) (k := 8) (by decide +kernel) lo hi
private theorem span224 : Span 224 232 := fun lo hi => within (b := 224) (k := 8) (by decide +kernel) lo hi
private theorem span232 : Span 232 240 := fun lo hi => within (b := 232) (k := 8) (by decide +kernel) lo hi
private theorem span240 : Span 240 248 := fun lo hi => within (b := 240) (k := 8) (by decide +kernel) lo hi
private theorem span248 : Span 248 256 := fun lo hi => within (b := 248) (k := 8) (by decide +kernel) lo hi
private theorem span256 : Span 256 264 := fun lo hi => within (b := 256) (k := 8) (by decide +kernel) lo hi
private theorem span264 : Span 264 272 := fun lo hi => within (b := 264) (k := 8) (by decide +kernel) lo hi
private theorem span272 : Span 272 280 := fun lo hi => within (b := 272) (k := 8) (by decide +kernel) lo hi
private theorem span280 : Span 280 288 := fun lo hi => within (b := 280) (k := 8) (by decide +kernel) lo hi
private theorem span288 : Span 288 296 := fun lo hi => within (b := 288) (k := 8) (by decide +kernel) lo hi
private theorem span296 : Span 296 304 := fun lo hi => within (b := 296) (k := 8) (by decide +kernel) lo hi
private theorem span304 : Span 304 312 := fun lo hi => within (b := 304) (k := 8) (by decide +kernel) lo hi
private theorem span312 : Span 312 320 := fun lo hi => within (b := 312) (k := 8) (by decide +kernel) lo hi
private theorem span320 : Span 320 328 := fun lo hi => within (b := 320) (k := 8) (by decide +kernel) lo hi
private theorem span328 : Span 328 336 := fun lo hi => within (b := 328) (k := 8) (by decide +kernel) lo hi
private theorem span336 : Span 336 344 := fun lo hi => within (b := 336) (k := 8) (by decide +kernel) lo hi
private theorem span344 : Span 344 352 := fun lo hi => within (b := 344) (k := 8) (by decide +kernel) lo hi
private theorem span352 : Span 352 360 := fun lo hi => within (b := 352) (k := 8) (by decide +kernel) lo hi
private theorem span360 : Span 360 368 := fun lo hi => within (b := 360) (k := 8) (by decide +kernel) lo hi
private theorem span368 : Span 368 376 := fun lo hi => within (b := 368) (k := 8) (by decide +kernel) lo hi
private theorem span376 : Span 376 384 := fun lo hi => within (b := 376) (k := 8) (by decide +kernel) lo hi
private theorem span384 : Span 384 392 := fun lo hi => within (b := 384) (k := 8) (by decide +kernel) lo hi
private theorem span392 : Span 392 400 := fun lo hi => within (b := 392) (k := 8) (by decide +kernel) lo hi
private theorem span400 : Span 400 408 := fun lo hi => within (b := 400) (k := 8) (by decide +kernel) lo hi
private theorem span408 : Span 408 416 := fun lo hi => within (b := 408) (k := 8) (by decide +kernel) lo hi
private theorem span416 : Span 416 424 := fun lo hi => within (b := 416) (k := 8) (by decide +kernel) lo hi
private theorem span424 : Span 424 432 := fun lo hi => within (b := 424) (k := 8) (by decide +kernel) lo hi
private theorem span432 : Span 432 440 := fun lo hi => within (b := 432) (k := 8) (by decide +kernel) lo hi
private theorem span440 : Span 440 448 := fun lo hi => within (b := 440) (k := 8) (by decide +kernel) lo hi
private theorem span448 : Span 448 456 := fun lo hi => within (b := 448) (k := 8) (by decide +kernel) lo hi
private theorem span456 : Span 456 464 := fun lo hi => within (b := 456) (k := 8) (by decide +kernel) lo hi
private theorem span464 : Span 464 472 := fun lo hi => within (b := 464) (k := 8) (by decide +kernel) lo hi
private theorem span472 : Span 472 480 := fun lo hi => within (b := 472) (k := 8) (by decide +kernel) lo hi
private theorem span480 : Span 480 488 := fun lo hi => within (b := 480) (k := 8) (by decide +kernel) lo hi
private theorem span488 : Span 488 496 := fun lo hi => within (b := 488) (k := 8) (by decide +kernel) lo hi
private theorem span496 : Span 496 504 := fun lo hi => within (b := 496) (k := 8) (by decide +kernel) lo hi
private theorem span504 : Span 504 512 := fun lo hi => within (b := 504) (k := 8) (by decide +kernel) lo hi
private theorem span512 : Span 512 520 := fun lo hi => within (b := 512) (k := 8) (by decide +kernel) lo hi
private theorem span520 : Span 520 528 := fun lo hi => within (b := 520) (k := 8) (by decide +kernel) lo hi
private theorem span528 : Span 528 536 := fun lo hi => within (b := 528) (k := 8) (by decide +kernel) lo hi
private theorem span536 : Span 536 544 := fun lo hi => within (b := 536) (k := 8) (by decide +kernel) lo hi
private theorem span544 : Span 544 552 := fun lo hi => within (b := 544) (k := 8) (by decide +kernel) lo hi
private theorem span552 : Span 552 560 := fun lo hi => within (b := 552) (k := 8) (by decide +kernel) lo hi
private theorem span560 : Span 560 568 := fun lo hi => within (b := 560) (k := 8) (by decide +kernel) lo hi
private theorem span568 : Span 568 576 := fun lo hi => within (b := 568) (k := 8) (by decide +kernel) lo hi
private theorem span576 : Span 576 584 := fun lo hi => within (b := 576) (k := 8) (by decide +kernel) lo hi
private theorem span584 : Span 584 592 := fun lo hi => within (b := 584) (k := 8) (by decide +kernel) lo hi
private theorem span592 : Span 592 600 := fun lo hi => within (b := 592) (k := 8) (by decide +kernel) lo hi
private theorem span600 : Span 600 608 := fun lo hi => within (b := 600) (k := 8) (by decide +kernel) lo hi
private theorem span608 : Span 608 616 := fun lo hi => within (b := 608) (k := 8) (by decide +kernel) lo hi
private theorem span616 : Span 616 624 := fun lo hi => within (b := 616) (k := 8) (by decide +kernel) lo hi
private theorem span624 : Span 624 632 := fun lo hi => within (b := 624) (k := 8) (by decide +kernel) lo hi
private theorem span632 : Span 632 640 := fun lo hi => within (b := 632) (k := 8) (by decide +kernel) lo hi
private theorem span640 : Span 640 648 := fun lo hi => within (b := 640) (k := 8) (by decide +kernel) lo hi
private theorem span648 : Span 648 656 := fun lo hi => within (b := 648) (k := 8) (by decide +kernel) lo hi
private theorem span656 : Span 656 664 := fun lo hi => within (b := 656) (k := 8) (by decide +kernel) lo hi
private theorem span664 : Span 664 672 := fun lo hi => within (b := 664) (k := 8) (by decide +kernel) lo hi
private theorem span672 : Span 672 680 := fun lo hi => within (b := 672) (k := 8) (by decide +kernel) lo hi
private theorem span680 : Span 680 688 := fun lo hi => within (b := 680) (k := 8) (by decide +kernel) lo hi
private theorem span688 : Span 688 696 := fun lo hi => within (b := 688) (k := 8) (by decide +kernel) lo hi
private theorem span696 : Span 696 704 := fun lo hi => within (b := 696) (k := 8) (by decide +kernel) lo hi
private theorem span704 : Span 704 712 := fun lo hi => within (b := 704) (k := 8) (by decide +kernel) lo hi
private theorem span712 : Span 712 720 := fun lo hi => within (b := 712) (k := 8) (by decide +kernel) lo hi
private theorem span720 : Span 720 728 := fun lo hi => within (b := 720) (k := 8) (by decide +kernel) lo hi
private theorem span728 : Span 728 736 := fun lo hi => within (b := 728) (k := 8) (by decide +kernel) lo hi
private theorem span736 : Span 736 744 := fun lo hi => within (b := 736) (k := 8) (by decide +kernel) lo hi
private theorem span744 : Span 744 752 := fun lo hi => within (b := 744) (k := 8) (by decide +kernel) lo hi
private theorem span752 : Span 752 760 := fun lo hi => within (b := 752) (k := 8) (by decide +kernel) lo hi
private theorem span760 : Span 760 768 := fun lo hi => within (b := 760) (k := 8) (by decide +kernel) lo hi
private theorem span768 : Span 768 776 := fun lo hi => within (b := 768) (k := 8) (by decide +kernel) lo hi
private theorem span776 : Span 776 784 := fun lo hi => within (b := 776) (k := 8) (by decide +kernel) lo hi
private theorem span784 : Span 784 792 := fun lo hi => within (b := 784) (k := 8) (by decide +kernel) lo hi
private theorem span792 : Span 792 800 := fun lo hi => within (b := 792) (k := 8) (by decide +kernel) lo hi
private theorem span800 : Span 800 808 := fun lo hi => within (b := 800) (k := 8) (by decide +kernel) lo hi
private theorem span808 : Span 808 816 := fun lo hi => within (b := 808) (k := 8) (by decide +kernel) lo hi
private theorem span816 : Span 816 824 := fun lo hi => within (b := 816) (k := 8) (by decide +kernel) lo hi
private theorem span824 : Span 824 832 := fun lo hi => within (b := 824) (k := 8) (by decide +kernel) lo hi
private theorem span832 : Span 832 840 := fun lo hi => within (b := 832) (k := 8) (by decide +kernel) lo hi
private theorem span840 : Span 840 848 := fun lo hi => within (b := 840) (k := 8) (by decide +kernel) lo hi
private theorem span848 : Span 848 856 := fun lo hi => within (b := 848) (k := 8) (by decide +kernel) lo hi
private theorem span856 : Span 856 864 := fun lo hi => within (b := 856) (k := 8) (by decide +kernel) lo hi
private theorem span864 : Span 864 872 := fun lo hi => within (b := 864) (k := 8) (by decide +kernel) lo hi
private theorem span872 : Span 872 880 := fun lo hi => within (b := 872) (k := 8) (by decide +kernel) lo hi
private theorem span880 : Span 880 888 := fun lo hi => within (b := 880) (k := 8) (by decide +kernel) lo hi
private theorem span888 : Span 888 896 := fun lo hi => within (b := 888) (k := 8) (by decide +kernel) lo hi
private theorem span896 : Span 896 904 := fun lo hi => within (b := 896) (k := 8) (by decide +kernel) lo hi
private theorem span904 : Span 904 912 := fun lo hi => within (b := 904) (k := 8) (by decide +kernel) lo hi
private theorem span912 : Span 912 920 := fun lo hi => within (b := 912) (k := 8) (by decide +kernel) lo hi
private theorem span920 : Span 920 928 := fun lo hi => within (b := 920) (k := 8) (by decide +kernel) lo hi
private theorem span928 : Span 928 936 := fun lo hi => within (b := 928) (k := 8) (by decide +kernel) lo hi
private theorem span936 : Span 936 944 := fun lo hi => within (b := 936) (k := 8) (by decide +kernel) lo hi
private theorem span944 : Span 944 952 := fun lo hi => within (b := 944) (k := 8) (by decide +kernel) lo hi
private theorem span952 : Span 952 960 := fun lo hi => within (b := 952) (k := 8) (by decide +kernel) lo hi
private theorem span960 : Span 960 968 := fun lo hi => within (b := 960) (k := 8) (by decide +kernel) lo hi
private theorem span968 : Span 968 976 := fun lo hi => within (b := 968) (k := 8) (by decide +kernel) lo hi
private theorem span976 : Span 976 984 := fun lo hi => within (b := 976) (k := 8) (by decide +kernel) lo hi
private theorem span984 : Span 984 992 := fun lo hi => within (b := 984) (k := 8) (by decide +kernel) lo hi
private theorem span992 : Span 992 1000 := fun lo hi => within (b := 992) (k := 8) (by decide +kernel) lo hi
private theorem span1000 : Span 1000 1008 := fun lo hi => within (b := 1000) (k := 8) (by decide +kernel) lo hi
private theorem span1008 : Span 1008 1016 := fun lo hi => within (b := 1008) (k := 8) (by decide +kernel) lo hi
private theorem span1016 : Span 1016 1024 := fun lo hi => within (b := 1016) (k := 8) (by decide +kernel) lo hi
private theorem span1024 : Span 1024 1032 := fun lo hi => within (b := 1024) (k := 8) (by decide +kernel) lo hi
private theorem span1032 : Span 1032 1040 := fun lo hi => within (b := 1032) (k := 8) (by decide +kernel) lo hi
private theorem span1040 : Span 1040 1048 := fun lo hi => within (b := 1040) (k := 8) (by decide +kernel) lo hi
private theorem span1048 : Span 1048 1056 := fun lo hi => within (b := 1048) (k := 8) (by decide +kernel) lo hi
private theorem span1056 : Span 1056 1064 := fun lo hi => within (b := 1056) (k := 8) (by decide +kernel) lo hi
private theorem span1064 : Span 1064 1072 := fun lo hi => within (b := 1064) (k := 8) (by decide +kernel) lo hi
private theorem span1072 : Span 1072 1080 := fun lo hi => within (b := 1072) (k := 8) (by decide +kernel) lo hi
private theorem span1080 : Span 1080 1088 := fun lo hi => within (b := 1080) (k := 8) (by decide +kernel) lo hi
private theorem span1088 : Span 1088 1096 := fun lo hi => within (b := 1088) (k := 8) (by decide +kernel) lo hi
private theorem span1096 : Span 1096 1104 := fun lo hi => within (b := 1096) (k := 8) (by decide +kernel) lo hi
private theorem span1104 : Span 1104 1112 := fun lo hi => within (b := 1104) (k := 8) (by decide +kernel) lo hi
private theorem span1112 : Span 1112 1120 := fun lo hi => within (b := 1112) (k := 8) (by decide +kernel) lo hi
private theorem span1120 : Span 1120 1128 := fun lo hi => within (b := 1120) (k := 8) (by decide +kernel) lo hi
private theorem span1128 : Span 1128 1136 := fun lo hi => within (b := 1128) (k := 8) (by decide +kernel) lo hi
private theorem span1136 : Span 1136 1144 := fun lo hi => within (b := 1136) (k := 8) (by decide +kernel) lo hi
private theorem span1144 : Span 1144 1152 := fun lo hi => within (b := 1144) (k := 8) (by decide +kernel) lo hi
private theorem span1152 : Span 1152 1160 := fun lo hi => within (b := 1152) (k := 8) (by decide +kernel) lo hi
private theorem span1160 : Span 1160 1168 := fun lo hi => within (b := 1160) (k := 8) (by decide +kernel) lo hi
private theorem span1168 : Span 1168 1176 := fun lo hi => within (b := 1168) (k := 8) (by decide +kernel) lo hi
private theorem span1176 : Span 1176 1184 := fun lo hi => within (b := 1176) (k := 8) (by decide +kernel) lo hi
private theorem span1184 : Span 1184 1192 := fun lo hi => within (b := 1184) (k := 8) (by decide +kernel) lo hi
private theorem span1192 : Span 1192 1200 := fun lo hi => within (b := 1192) (k := 8) (by decide +kernel) lo hi
private theorem span1200 : Span 1200 1208 := fun lo hi => within (b := 1200) (k := 8) (by decide +kernel) lo hi
private theorem span1208 : Span 1208 1216 := fun lo hi => within (b := 1208) (k := 8) (by decide +kernel) lo hi
private theorem span1216 : Span 1216 1224 := fun lo hi => within (b := 1216) (k := 8) (by decide +kernel) lo hi
private theorem span1224 : Span 1224 1232 := fun lo hi => within (b := 1224) (k := 8) (by decide +kernel) lo hi
private theorem span1232 : Span 1232 1240 := fun lo hi => within (b := 1232) (k := 8) (by decide +kernel) lo hi
private theorem span1240 : Span 1240 1248 := fun lo hi => within (b := 1240) (k := 8) (by decide +kernel) lo hi
private theorem span1248 : Span 1248 1256 := fun lo hi => within (b := 1248) (k := 8) (by decide +kernel) lo hi
private theorem span1256 : Span 1256 1264 := fun lo hi => within (b := 1256) (k := 8) (by decide +kernel) lo hi
private theorem span1264 : Span 1264 1272 := fun lo hi => within (b := 1264) (k := 8) (by decide +kernel) lo hi
private theorem span1272 : Span 1272 1280 := fun lo hi => within (b := 1272) (k := 8) (by decide +kernel) lo hi
private theorem span1280 : Span 1280 1288 := fun lo hi => within (b := 1280) (k := 8) (by decide +kernel) lo hi
private theorem span1288 : Span 1288 1296 := fun lo hi => within (b := 1288) (k := 8) (by decide +kernel) lo hi
private theorem span1296 : Span 1296 1304 := fun lo hi => within (b := 1296) (k := 8) (by decide +kernel) lo hi
private theorem span1304 : Span 1304 1312 := fun lo hi => within (b := 1304) (k := 8) (by decide +kernel) lo hi
private theorem span1312 : Span 1312 1320 := fun lo hi => within (b := 1312) (k := 8) (by decide +kernel) lo hi
private theorem span1320 : Span 1320 1328 := fun lo hi => within (b := 1320) (k := 8) (by decide +kernel) lo hi
private theorem span1328 : Span 1328 1336 := fun lo hi => within (b := 1328) (k := 8) (by decide +kernel) lo hi
private theorem span1336 : Span 1336 1344 := fun lo hi => within (b := 1336) (k := 8) (by decide +kernel) lo hi
private theorem span1344 : Span 1344 1352 := fun lo hi => within (b := 1344) (k := 8) (by decide +kernel) lo hi
private theorem span1352 : Span 1352 1360 := fun lo hi => within (b := 1352) (k := 8) (by decide +kernel) lo hi
private theorem span1360 : Span 1360 1368 := fun lo hi => within (b := 1360) (k := 8) (by decide +kernel) lo hi
private theorem span1368 : Span 1368 1376 := fun lo hi => within (b := 1368) (k := 8) (by decide +kernel) lo hi
private theorem span1376 : Span 1376 1384 := fun lo hi => within (b := 1376) (k := 8) (by decide +kernel) lo hi
private theorem span1384 : Span 1384 1392 := fun lo hi => within (b := 1384) (k := 8) (by decide +kernel) lo hi
private theorem span1392 : Span 1392 1400 := fun lo hi => within (b := 1392) (k := 8) (by decide +kernel) lo hi
private theorem span1400 : Span 1400 1408 := fun lo hi => within (b := 1400) (k := 8) (by decide +kernel) lo hi
private theorem span1408 : Span 1408 1416 := fun lo hi => within (b := 1408) (k := 8) (by decide +kernel) lo hi
private theorem span1416 : Span 1416 1424 := fun lo hi => within (b := 1416) (k := 8) (by decide +kernel) lo hi
private theorem span1424 : Span 1424 1432 := fun lo hi => within (b := 1424) (k := 8) (by decide +kernel) lo hi
private theorem span1432 : Span 1432 1440 := fun lo hi => within (b := 1432) (k := 8) (by decide +kernel) lo hi
private theorem span1440 : Span 1440 1448 := fun lo hi => within (b := 1440) (k := 8) (by decide +kernel) lo hi
private theorem span1448 : Span 1448 1456 := fun lo hi => within (b := 1448) (k := 8) (by decide +kernel) lo hi
private theorem span1456 : Span 1456 1464 := fun lo hi => within (b := 1456) (k := 8) (by decide +kernel) lo hi
private theorem span1464 : Span 1464 1472 := fun lo hi => within (b := 1464) (k := 8) (by decide +kernel) lo hi
private theorem span1472 : Span 1472 1480 := fun lo hi => within (b := 1472) (k := 8) (by decide +kernel) lo hi
private theorem span1480 : Span 1480 1488 := fun lo hi => within (b := 1480) (k := 8) (by decide +kernel) lo hi
private theorem span1488 : Span 1488 1496 := fun lo hi => within (b := 1488) (k := 8) (by decide +kernel) lo hi
private theorem span1496 : Span 1496 1504 := fun lo hi => within (b := 1496) (k := 8) (by decide +kernel) lo hi
private theorem span1504 : Span 1504 1512 := fun lo hi => within (b := 1504) (k := 8) (by decide +kernel) lo hi
private theorem span1512 : Span 1512 1520 := fun lo hi => within (b := 1512) (k := 8) (by decide +kernel) lo hi
private theorem span1520 : Span 1520 1528 := fun lo hi => within (b := 1520) (k := 8) (by decide +kernel) lo hi
private theorem span1528 : Span 1528 1536 := fun lo hi => within (b := 1528) (k := 8) (by decide +kernel) lo hi
private theorem span1536 : Span 1536 1544 := fun lo hi => within (b := 1536) (k := 8) (by decide +kernel) lo hi
private theorem span1544 : Span 1544 1552 := fun lo hi => within (b := 1544) (k := 8) (by decide +kernel) lo hi
private theorem span1552 : Span 1552 1560 := fun lo hi => within (b := 1552) (k := 8) (by decide +kernel) lo hi
private theorem span1560 : Span 1560 1568 := fun lo hi => within (b := 1560) (k := 8) (by decide +kernel) lo hi
private theorem span1568 : Span 1568 1576 := fun lo hi => within (b := 1568) (k := 8) (by decide +kernel) lo hi
private theorem span1576 : Span 1576 1584 := fun lo hi => within (b := 1576) (k := 8) (by decide +kernel) lo hi
private theorem span1584 : Span 1584 1592 := fun lo hi => within (b := 1584) (k := 8) (by decide +kernel) lo hi
private theorem span1592 : Span 1592 1600 := fun lo hi => within (b := 1592) (k := 8) (by decide +kernel) lo hi
private theorem span1600 : Span 1600 1608 := fun lo hi => within (b := 1600) (k := 8) (by decide +kernel) lo hi
private theorem span1608 : Span 1608 1616 := fun lo hi => within (b := 1608) (k := 8) (by decide +kernel) lo hi
private theorem span1616 : Span 1616 1624 := fun lo hi => within (b := 1616) (k := 8) (by decide +kernel) lo hi
private theorem span1624 : Span 1624 1632 := fun lo hi => within (b := 1624) (k := 8) (by decide +kernel) lo hi
private theorem span1632 : Span 1632 1640 := fun lo hi => within (b := 1632) (k := 8) (by decide +kernel) lo hi
private theorem span1640 : Span 1640 1648 := fun lo hi => within (b := 1640) (k := 8) (by decide +kernel) lo hi
private theorem span1648 : Span 1648 1656 := fun lo hi => within (b := 1648) (k := 8) (by decide +kernel) lo hi
private theorem span1656 : Span 1656 1664 := fun lo hi => within (b := 1656) (k := 8) (by decide +kernel) lo hi
private theorem span1664 : Span 1664 1672 := fun lo hi => within (b := 1664) (k := 8) (by decide +kernel) lo hi
private theorem span1672 : Span 1672 1680 := fun lo hi => within (b := 1672) (k := 8) (by decide +kernel) lo hi
private theorem span1680 : Span 1680 1688 := fun lo hi => within (b := 1680) (k := 8) (by decide +kernel) lo hi
private theorem span1688 : Span 1688 1696 := fun lo hi => within (b := 1688) (k := 8) (by decide +kernel) lo hi
private theorem span1696 : Span 1696 1704 := fun lo hi => within (b := 1696) (k := 8) (by decide +kernel) lo hi
private theorem span1704 : Span 1704 1712 := fun lo hi => within (b := 1704) (k := 8) (by decide +kernel) lo hi
private theorem span1712 : Span 1712 1720 := fun lo hi => within (b := 1712) (k := 8) (by decide +kernel) lo hi
private theorem span1720 : Span 1720 1728 := fun lo hi => within (b := 1720) (k := 8) (by decide +kernel) lo hi
private theorem span1728 : Span 1728 1736 := fun lo hi => within (b := 1728) (k := 8) (by decide +kernel) lo hi
private theorem span1736 : Span 1736 1744 := fun lo hi => within (b := 1736) (k := 8) (by decide +kernel) lo hi
private theorem span1744 : Span 1744 1752 := fun lo hi => within (b := 1744) (k := 8) (by decide +kernel) lo hi
private theorem span1752 : Span 1752 1760 := fun lo hi => within (b := 1752) (k := 8) (by decide +kernel) lo hi
private theorem span1760 : Span 1760 1768 := fun lo hi => within (b := 1760) (k := 8) (by decide +kernel) lo hi
private theorem span1768 : Span 1768 1776 := fun lo hi => within (b := 1768) (k := 8) (by decide +kernel) lo hi
private theorem span1776 : Span 1776 1784 := fun lo hi => within (b := 1776) (k := 8) (by decide +kernel) lo hi
private theorem span1784 : Span 1784 1792 := fun lo hi => within (b := 1784) (k := 8) (by decide +kernel) lo hi
private theorem span1792 : Span 1792 1800 := fun lo hi => within (b := 1792) (k := 8) (by decide +kernel) lo hi
private theorem span1800 : Span 1800 1808 := fun lo hi => within (b := 1800) (k := 8) (by decide +kernel) lo hi
private theorem span1808 : Span 1808 1816 := fun lo hi => within (b := 1808) (k := 8) (by decide +kernel) lo hi
private theorem span1816 : Span 1816 1824 := fun lo hi => within (b := 1816) (k := 8) (by decide +kernel) lo hi
private theorem span1824 : Span 1824 1832 := fun lo hi => within (b := 1824) (k := 8) (by decide +kernel) lo hi
private theorem span1832 : Span 1832 1840 := fun lo hi => within (b := 1832) (k := 8) (by decide +kernel) lo hi
private theorem span1840 : Span 1840 1848 := fun lo hi => within (b := 1840) (k := 8) (by decide +kernel) lo hi
private theorem span1848 : Span 1848 1856 := fun lo hi => within (b := 1848) (k := 8) (by decide +kernel) lo hi
private theorem span1856 : Span 1856 1864 := fun lo hi => within (b := 1856) (k := 8) (by decide +kernel) lo hi
private theorem span1864 : Span 1864 1872 := fun lo hi => within (b := 1864) (k := 8) (by decide +kernel) lo hi
private theorem span1872 : Span 1872 1880 := fun lo hi => within (b := 1872) (k := 8) (by decide +kernel) lo hi
private theorem span1880 : Span 1880 1888 := fun lo hi => within (b := 1880) (k := 8) (by decide +kernel) lo hi
private theorem span1888 : Span 1888 1896 := fun lo hi => within (b := 1888) (k := 8) (by decide +kernel) lo hi
private theorem span1896 : Span 1896 1904 := fun lo hi => within (b := 1896) (k := 8) (by decide +kernel) lo hi
private theorem span1904 : Span 1904 1912 := fun lo hi => within (b := 1904) (k := 8) (by decide +kernel) lo hi
private theorem span1912 : Span 1912 1920 := fun lo hi => within (b := 1912) (k := 8) (by decide +kernel) lo hi
private theorem span1920 : Span 1920 1928 := fun lo hi => within (b := 1920) (k := 8) (by decide +kernel) lo hi
private theorem span1928 : Span 1928 1936 := fun lo hi => within (b := 1928) (k := 8) (by decide +kernel) lo hi
private theorem span1936 : Span 1936 1944 := fun lo hi => within (b := 1936) (k := 8) (by decide +kernel) lo hi
private theorem span1944 : Span 1944 1952 := fun lo hi => within (b := 1944) (k := 8) (by decide +kernel) lo hi
private theorem span1952 : Span 1952 1960 := fun lo hi => within (b := 1952) (k := 8) (by decide +kernel) lo hi
private theorem span1960 : Span 1960 1968 := fun lo hi => within (b := 1960) (k := 8) (by decide +kernel) lo hi
private theorem span1968 : Span 1968 1976 := fun lo hi => within (b := 1968) (k := 8) (by decide +kernel) lo hi
private theorem span1976 : Span 1976 1984 := fun lo hi => within (b := 1976) (k := 8) (by decide +kernel) lo hi
private theorem span1984 : Span 1984 1992 := fun lo hi => within (b := 1984) (k := 8) (by decide +kernel) lo hi
private theorem span1992 : Span 1992 2000 := fun lo hi => within (b := 1992) (k := 8) (by decide +kernel) lo hi
private theorem span2000 : Span 2000 2008 := fun lo hi => within (b := 2000) (k := 8) (by decide +kernel) lo hi
private theorem span2008 : Span 2008 2016 := fun lo hi => within (b := 2008) (k := 8) (by decide +kernel) lo hi
private theorem span2016 : Span 2016 2024 := fun lo hi => within (b := 2016) (k := 8) (by decide +kernel) lo hi
private theorem span2024 : Span 2024 2032 := fun lo hi => within (b := 2024) (k := 8) (by decide +kernel) lo hi
private theorem span2032 : Span 2032 2040 := fun lo hi => within (b := 2032) (k := 8) (by decide +kernel) lo hi
private theorem span2040 : Span 2040 2048 := fun lo hi => within (b := 2040) (k := 8) (by decide +kernel) lo hi
private theorem span2048 : Span 2048 2056 := fun lo hi => within (b := 2048) (k := 8) (by decide +kernel) lo hi
private theorem span2056 : Span 2056 2064 := fun lo hi => within (b := 2056) (k := 8) (by decide +kernel) lo hi
private theorem span2064 : Span 2064 2072 := fun lo hi => within (b := 2064) (k := 8) (by decide +kernel) lo hi
private theorem span2072 : Span 2072 2080 := fun lo hi => within (b := 2072) (k := 8) (by decide +kernel) lo hi
private theorem span2080 : Span 2080 2088 := fun lo hi => within (b := 2080) (k := 8) (by decide +kernel) lo hi
private theorem span2088 : Span 2088 2096 := fun lo hi => within (b := 2088) (k := 8) (by decide +kernel) lo hi
private theorem span2096 : Span 2096 2104 := fun lo hi => within (b := 2096) (k := 8) (by decide +kernel) lo hi
private theorem span2104 : Span 2104 2112 := fun lo hi => within (b := 2104) (k := 8) (by decide +kernel) lo hi
private theorem span2112 : Span 2112 2120 := fun lo hi => within (b := 2112) (k := 8) (by decide +kernel) lo hi
private theorem span2120 : Span 2120 2128 := fun lo hi => within (b := 2120) (k := 8) (by decide +kernel) lo hi
private theorem span2128 : Span 2128 2136 := fun lo hi => within (b := 2128) (k := 8) (by decide +kernel) lo hi
private theorem span2136 : Span 2136 2144 := fun lo hi => within (b := 2136) (k := 8) (by decide +kernel) lo hi
private theorem span2144 : Span 2144 2152 := fun lo hi => within (b := 2144) (k := 8) (by decide +kernel) lo hi
private theorem span2152 : Span 2152 2160 := fun lo hi => within (b := 2152) (k := 8) (by decide +kernel) lo hi
private theorem span2160 : Span 2160 2168 := fun lo hi => within (b := 2160) (k := 8) (by decide +kernel) lo hi
private theorem span2168 : Span 2168 2176 := fun lo hi => within (b := 2168) (k := 8) (by decide +kernel) lo hi
private theorem span2176 : Span 2176 2184 := fun lo hi => within (b := 2176) (k := 8) (by decide +kernel) lo hi
private theorem span2184 : Span 2184 2192 := fun lo hi => within (b := 2184) (k := 8) (by decide +kernel) lo hi
private theorem span2192 : Span 2192 2200 := fun lo hi => within (b := 2192) (k := 8) (by decide +kernel) lo hi
private theorem span2200 : Span 2200 2208 := fun lo hi => within (b := 2200) (k := 8) (by decide +kernel) lo hi
private theorem span2208 : Span 2208 2216 := fun lo hi => within (b := 2208) (k := 8) (by decide +kernel) lo hi
private theorem span2216 : Span 2216 2224 := fun lo hi => within (b := 2216) (k := 8) (by decide +kernel) lo hi
private theorem span2224 : Span 2224 2232 := fun lo hi => within (b := 2224) (k := 8) (by decide +kernel) lo hi
private theorem span2232 : Span 2232 2240 := fun lo hi => within (b := 2232) (k := 8) (by decide +kernel) lo hi
private theorem span2240 : Span 2240 2248 := fun lo hi => within (b := 2240) (k := 8) (by decide +kernel) lo hi
private theorem span2248 : Span 2248 2256 := fun lo hi => within (b := 2248) (k := 8) (by decide +kernel) lo hi
private theorem span2256 : Span 2256 2264 := fun lo hi => within (b := 2256) (k := 8) (by decide +kernel) lo hi
private theorem span2264 : Span 2264 2272 := fun lo hi => within (b := 2264) (k := 8) (by decide +kernel) lo hi
private theorem span2272 : Span 2272 2280 := fun lo hi => within (b := 2272) (k := 8) (by decide +kernel) lo hi
private theorem span2280 : Span 2280 2288 := fun lo hi => within (b := 2280) (k := 8) (by decide +kernel) lo hi
private theorem span2288 : Span 2288 2296 := fun lo hi => within (b := 2288) (k := 8) (by decide +kernel) lo hi
private theorem span2296 : Span 2296 2304 := fun lo hi => within (b := 2296) (k := 8) (by decide +kernel) lo hi
private theorem span2304 : Span 2304 2312 := fun lo hi => within (b := 2304) (k := 8) (by decide +kernel) lo hi
private theorem span2312 : Span 2312 2320 := fun lo hi => within (b := 2312) (k := 8) (by decide +kernel) lo hi
private theorem span2320 : Span 2320 2328 := fun lo hi => within (b := 2320) (k := 8) (by decide +kernel) lo hi
private theorem span2328 : Span 2328 2336 := fun lo hi => within (b := 2328) (k := 8) (by decide +kernel) lo hi
private theorem span2336 : Span 2336 2344 := fun lo hi => within (b := 2336) (k := 8) (by decide +kernel) lo hi
private theorem span2344 : Span 2344 2352 := fun lo hi => within (b := 2344) (k := 8) (by decide +kernel) lo hi
private theorem span2352 : Span 2352 2360 := fun lo hi => within (b := 2352) (k := 8) (by decide +kernel) lo hi
private theorem span2360 : Span 2360 2368 := fun lo hi => within (b := 2360) (k := 8) (by decide +kernel) lo hi
private theorem span2368 : Span 2368 2376 := fun lo hi => within (b := 2368) (k := 8) (by decide +kernel) lo hi
private theorem span2376 : Span 2376 2384 := fun lo hi => within (b := 2376) (k := 8) (by decide +kernel) lo hi
private theorem span2384 : Span 2384 2392 := fun lo hi => within (b := 2384) (k := 8) (by decide +kernel) lo hi
private theorem span2392 : Span 2392 2400 := fun lo hi => within (b := 2392) (k := 8) (by decide +kernel) lo hi
private theorem span2400 : Span 2400 2408 := fun lo hi => within (b := 2400) (k := 8) (by decide +kernel) lo hi
private theorem span2408 : Span 2408 2416 := fun lo hi => within (b := 2408) (k := 8) (by decide +kernel) lo hi
private theorem span2416 : Span 2416 2424 := fun lo hi => within (b := 2416) (k := 8) (by decide +kernel) lo hi
private theorem span2424 : Span 2424 2432 := fun lo hi => within (b := 2424) (k := 8) (by decide +kernel) lo hi
private theorem span2432 : Span 2432 2440 := fun lo hi => within (b := 2432) (k := 8) (by decide +kernel) lo hi
private theorem span2440 : Span 2440 2448 := fun lo hi => within (b := 2440) (k := 8) (by decide +kernel) lo hi
private theorem span2448 : Span 2448 2456 := fun lo hi => within (b := 2448) (k := 8) (by decide +kernel) lo hi
private theorem span2456 : Span 2456 2461 := fun lo hi => within (b := 2456) (k := 5) (by decide +kernel) lo hi
private theorem total : Span 0 2461 := (combine ((combine ((combine ((combine ((combine ((combine ((combine ((combine (@span0) (@span8))) ((combine (@span16) (@span24))))) ((combine ((combine (@span32) (@span40))) ((combine (@span48) ((combine (@span56) (@span64))))))))) ((combine ((combine ((combine (@span72) (@span80))) ((combine (@span88) ((combine (@span96) (@span104))))))) ((combine ((combine (@span112) (@span120))) ((combine (@span128) ((combine (@span136) (@span144))))))))))) ((combine ((combine ((combine ((combine (@span152) (@span160))) ((combine (@span168) (@span176))))) ((combine ((combine (@span184) (@span192))) ((combine (@span200) ((combine (@span208) (@span216))))))))) ((combine ((combine ((combine (@span224) (@span232))) ((combine (@span240) ((combine (@span248) (@span256))))))) ((combine ((combine (@span264) (@span272))) ((combine (@span280) ((combine (@span288) (@span296))))))))))))) ((combine ((combine ((combine ((combine ((combine (@span304) (@span312))) ((combine (@span320) (@span328))))) ((combine ((combine (@span336) (@span344))) ((combine (@span352) ((combine (@span360) (@span368))))))))) ((combine ((combine ((combine (@span376) (@span384))) ((combine (@span392) ((combine (@span400) (@span408))))))) ((combine ((combine (@span416) (@span424))) ((combine (@span432) ((combine (@span440) (@span448))))))))))) ((combine ((combine ((combine ((combine (@span456) (@span464))) ((combine (@span472) ((combine (@span480) (@span488))))))) ((combine ((combine (@span496) (@span504))) ((combine (@span512) ((combine (@span520) (@span528))))))))) ((combine ((combine ((combine (@span536) (@span544))) ((combine (@span552) ((combine (@span560) (@span568))))))) ((combine ((combine (@span576) (@span584))) ((combine (@span592) ((combine (@span600) (@span608))))))))))))))) ((combine ((combine ((combine ((combine ((combine ((combine (@span616) (@span624))) ((combine (@span632) (@span640))))) ((combine ((combine (@span648) (@span656))) ((combine (@span664) ((combine (@span672) (@span680))))))))) ((combine ((combine ((combine (@span688) (@span696))) ((combine (@span704) ((combine (@span712) (@span720))))))) ((combine ((combine (@span728) (@span736))) ((combine (@span744) ((combine (@span752) (@span760))))))))))) ((combine ((combine ((combine ((combine (@span768) (@span776))) ((combine (@span784) (@span792))))) ((combine ((combine (@span800) (@span808))) ((combine (@span816) ((combine (@span824) (@span832))))))))) ((combine ((combine ((combine (@span840) (@span848))) ((combine (@span856) ((combine (@span864) (@span872))))))) ((combine ((combine (@span880) (@span888))) ((combine (@span896) ((combine (@span904) (@span912))))))))))))) ((combine ((combine ((combine ((combine ((combine (@span920) (@span928))) ((combine (@span936) (@span944))))) ((combine ((combine (@span952) (@span960))) ((combine (@span968) ((combine (@span976) (@span984))))))))) ((combine ((combine ((combine (@span992) (@span1000))) ((combine (@span1008) ((combine (@span1016) (@span1024))))))) ((combine ((combine (@span1032) (@span1040))) ((combine (@span1048) ((combine (@span1056) (@span1064))))))))))) ((combine ((combine ((combine ((combine (@span1072) (@span1080))) ((combine (@span1088) ((combine (@span1096) (@span1104))))))) ((combine ((combine (@span1112) (@span1120))) ((combine (@span1128) ((combine (@span1136) (@span1144))))))))) ((combine ((combine ((combine (@span1152) (@span1160))) ((combine (@span1168) ((combine (@span1176) (@span1184))))))) ((combine ((combine (@span1192) (@span1200))) ((combine (@span1208) ((combine (@span1216) (@span1224))))))))))))))))) ((combine ((combine ((combine ((combine ((combine ((combine ((combine (@span1232) (@span1240))) ((combine (@span1248) (@span1256))))) ((combine ((combine (@span1264) (@span1272))) ((combine (@span1280) ((combine (@span1288) (@span1296))))))))) ((combine ((combine ((combine (@span1304) (@span1312))) ((combine (@span1320) ((combine (@span1328) (@span1336))))))) ((combine ((combine (@span1344) (@span1352))) ((combine (@span1360) ((combine (@span1368) (@span1376))))))))))) ((combine ((combine ((combine ((combine (@span1384) (@span1392))) ((combine (@span1400) (@span1408))))) ((combine ((combine (@span1416) (@span1424))) ((combine (@span1432) ((combine (@span1440) (@span1448))))))))) ((combine ((combine ((combine (@span1456) (@span1464))) ((combine (@span1472) ((combine (@span1480) (@span1488))))))) ((combine ((combine (@span1496) (@span1504))) ((combine (@span1512) ((combine (@span1520) (@span1528))))))))))))) ((combine ((combine ((combine ((combine ((combine (@span1536) (@span1544))) ((combine (@span1552) (@span1560))))) ((combine ((combine (@span1568) (@span1576))) ((combine (@span1584) ((combine (@span1592) (@span1600))))))))) ((combine ((combine ((combine (@span1608) (@span1616))) ((combine (@span1624) ((combine (@span1632) (@span1640))))))) ((combine ((combine (@span1648) (@span1656))) ((combine (@span1664) ((combine (@span1672) (@span1680))))))))))) ((combine ((combine ((combine ((combine (@span1688) (@span1696))) ((combine (@span1704) ((combine (@span1712) (@span1720))))))) ((combine ((combine (@span1728) (@span1736))) ((combine (@span1744) ((combine (@span1752) (@span1760))))))))) ((combine ((combine ((combine (@span1768) (@span1776))) ((combine (@span1784) ((combine (@span1792) (@span1800))))))) ((combine ((combine (@span1808) (@span1816))) ((combine (@span1824) ((combine (@span1832) (@span1840))))))))))))))) ((combine ((combine ((combine ((combine ((combine ((combine (@span1848) (@span1856))) ((combine (@span1864) (@span1872))))) ((combine ((combine (@span1880) (@span1888))) ((combine (@span1896) ((combine (@span1904) (@span1912))))))))) ((combine ((combine ((combine (@span1920) (@span1928))) ((combine (@span1936) ((combine (@span1944) (@span1952))))))) ((combine ((combine (@span1960) (@span1968))) ((combine (@span1976) ((combine (@span1984) (@span1992))))))))))) ((combine ((combine ((combine ((combine (@span2000) (@span2008))) ((combine (@span2016) (@span2024))))) ((combine ((combine (@span2032) (@span2040))) ((combine (@span2048) ((combine (@span2056) (@span2064))))))))) ((combine ((combine ((combine (@span2072) (@span2080))) ((combine (@span2088) ((combine (@span2096) (@span2104))))))) ((combine ((combine (@span2112) (@span2120))) ((combine (@span2128) ((combine (@span2136) (@span2144))))))))))))) ((combine ((combine ((combine ((combine ((combine (@span2152) (@span2160))) ((combine (@span2168) (@span2176))))) ((combine ((combine (@span2184) (@span2192))) ((combine (@span2200) ((combine (@span2208) (@span2216))))))))) ((combine ((combine ((combine (@span2224) (@span2232))) ((combine (@span2240) ((combine (@span2248) (@span2256))))))) ((combine ((combine (@span2264) (@span2272))) ((combine (@span2280) ((combine (@span2288) (@span2296))))))))))) ((combine ((combine ((combine ((combine (@span2304) (@span2312))) ((combine (@span2320) ((combine (@span2328) (@span2336))))))) ((combine ((combine (@span2344) (@span2352))) ((combine (@span2360) ((combine (@span2368) (@span2376))))))))) ((combine ((combine ((combine (@span2384) (@span2392))) ((combine (@span2400) ((combine (@span2408) (@span2416))))))) ((combine ((combine (@span2424) (@span2432))) ((combine (@span2440) ((combine (@span2448) (@span2456))))))))))))))))))
private theorem tally_correct (j : ℕ) (hj : j ≤ 2460) : tally j = Nat.count Nat.Prime (64*j) := by
  induction j with
  | zero => decide +kernel
  | succ j ih =>
    have h := (total (Nat.zero_le j) (by omega)).1 (by omega)
    rw [h,ih (by omega), Nat.mul_succ, window_spec]

private theorem pc_correct (n : ℕ) (hn : n ≤ 157500) : pc n = n.primeCounting := by
  unfold pc
  rw [tally_correct _ (by omega),window_spec]
  change Nat.count Nat.Prime _ = Nat.count Nat.Prime (n+1)
  congr 1
  omega

theorem solution : OMA.R_oeis_a238504_R1.H1 := by
  intro n hn ht
  let p := witness n
  let v := (p-1)*n
  obtain ⟨hp,hle,hv,hinner,hprime⟩ := (total (Nat.zero_le n) (by omega)).2 hn ht
  have hw : P n p := by
    refine ⟨(isPrime_iff _).mp hp, hle, ?_⟩
    change v.primeCounting.primeCounting.Prime
    rw [← pc_correct v hv, ← pc_correct (pc v) hinner]
    exact (isPrime_iff _).mp hprime
  have hf : {p : ℕ | P n p}.Finite := by
    apply (Finset.range (n+1)).finite_toSet.subset
    intro q hq
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le hq.2.1)
  exact (Set.ncard_pos hf).2 ⟨p,hw⟩

end CountBlocks
theorem OMA.solution : OMA.R_oeis_a238504_R1.H1 := CountBlocks.solution
