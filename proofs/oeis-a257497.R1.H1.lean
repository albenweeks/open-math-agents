import OMAReductions.R_oeis_a257497_R1
import Mathlib
open OMA.S_oeis_a257497
namespace Pentagonal
private def firstChunk (k : ℕ) : ℕ := (if k<12 then (if k<6 then (if k<3 then (if k<1 then 0x968e817b858b8f848a868c868c8b7e9379909997917f81908d8298848a82858b8d848a8b8a957c7f757f917b919a8082758e7c8e858b858b8f868c868c7f858b8d7880848a827c8e819a858b8f848a868c9283938f9083868c8281868c90858b8a8e81868c8b8d848a8b8a8e81868c8b81848a8b8f848a868c868c8b8a8b8c00 else (if k<2 then 0x83848a6380868c927e9281908d7d8f848a868c868c848a8b808e8192858b79848a768f908f868c868c7d8d9a7c848aa1947f837d8f9379868c82918e839a858b7c868c9c858b8d7d8f848a868c979192756c9182838e8f82858b8c93858b80868c927e92919083768f828f868c868c8b8a7d8f907c868c7f81718d7880848a82 else 0x83908f828f868c868c8b83848a7881868c8e96848a8b807681928d7b94848a938f789b868c97919f79907982998e817b858b94848a977c787c7f7e7d91907c956b82818e8d7b858b8a827c8e918e858b858b9d868c7f858b81a88d7898848a8e9695858b9893a4a18095a0927e93969083958f9281868c9083848a9281868c95)) else (if k<4 then 0x798e817b858b81848a7899848a827e8e9490858ba495817f8d9291848a9083828f8e81868c8b858b8a868c958d9283848a9083868c9281868c7b83848a7f8f868c868c7d83828f8e80868c8b817b8d7883848a9796868c7b8f9c7c868c7b947a81938d9a7c848a7f919581908d8298848a8e858b858b8a82838e8f92858b8c93 else (if k<5 then 0x8a927c9e817d8d9a8f848a868c7f9193919c9882808e7e8e858b858b83868c958d868c848a9c806e9992a07fa59e837d8f7675868c8e9d7b858b80937292ae6c9b9383788f90a7868c9a81908d768f848a868c7a81848a9c98848a7f7e9591909d7d7c82818e8d92858b8a9c837f8f9291868c9383828f8e9b868c8b77907e82 else 0x9b92858b8f9383868c8e9b868c8b858b83828f8e81868c8b7e848a909b95817a8d6e8d848a848a929b7ba4a883938f9ca2868c977e7d83908f9575868c628d9a83848a925d868c7f839f8f7880868c82968e966c858b8fab7c868c7b949396936b76a27f7e7a919096909882818e8d9e858b8a848a90a295a597817a8d788084))) else (if k<9 then (if k<7 then 0x8d9a74848a829b8e919e858b7982b88e9b97858b9690987877a3817a8d7b94848a93a4955d7fa27a919380909882988e81a1858b8f848a868c958d9583848a7880868c927e926690839f8f768f868c868c848a7877769b827e8e9b90858b7776817b8d7194848a9f79577c7f7e979190794f9982818e8d95858b8a5ea782808e else (if k<8 then 0x94937078809596927e719190837d8f8281868c93858b8aa380868c927e90989083978f7a8d868c848a848a95a276947a747d807898926d9e916c839a8f8279868c95858b83938f7380868c927ea69d90836e8f7d81868c7f94848a76a47880826d8e917d858b83828f8e72868c8b8093b5927c9e58a1839f8f907c868c7f81a6 else 0x83848a827c868c7d858b80956b92947f799383768f927c868c8e8390858b7c868c7f858b91848aaa7c82ae8e917b858b77827c8e9962858b7e54a082798e9978858b8d7196848a8eae78858b8d7b94848a936b95507fa47b916e809072827c8e819e858b8f848a868c7f817a8dab80848a82758e9663858b8f7d5d868c959d7a)) else (if k<10 then 0x9b868c7f966c9176a797b1827c8e9662858b7c9c5fa1947f7e7d9190a97f5f82818e8d71858b8a8e72a3858b8d548f848a868c9591717ea87782808e7592858b8d9e83848a789b868c7a7e9f749098b2997a817b8dad98848aab7295a06a7e9396908095989281978d9083848a9281868c9583848a7398868c7a7292819a8d7d else (if k<11 then 0x728e91aa858b7c82b18e9497858ba49a797f9965917b799e9482798e7278858b7e5791907c78d482818e8d7b858b8a7f9b82918ea57a858b998e9882858b81c0858b80848a9281958d7d83848a9580868c926993809383928f977e868c908f9098868c678d718d848a848a9c6b7f759791aaa59a8082a78e7c9a858b839f8f78 else 0x83b98f9083868c8e81868c8b858b8aa69ba396a19d7d68735d95507b5fa69d938076779253657e9a83908f765d868caf8d9a79848aaf77929873a2a883b68f577c868ca39495507a9da37c7f80769192a2cfa082838e8f67858b8c9aa082798e8073858bb16e7976839c8f977c868cb794739dab7c76757f9471919a99976d82)))) else (if k<18 then (if k<15 then (if k<13 then 0x4e76799781788d9777848a5e7c6e9b76946c797b947d747f5d95917f619a9182808ecb82858b817d858b8f848a868ca19b9e8082a98e7c6c858b837a8f5777868c82728e919e858b9882a78e9b95858b967d7c76809594929b7b649a837f8f9291868c9383828f8e80868c8b81908d9c83848a928d868c848a938f9280868c92 else (if k<14 then 0x838e8f78858b8c62969a837f8f7891868c7b9682798ea29e858bac7b7ec0a79072ab7c56819a8d9c6d848a629b7f819f8da398848a82b88ea2ad858b98ab7c95b8c7947d687d80956b92967191b783aa8f8275868c5b858b8f738f868c868ca89d9074789da1819c8d9e51848a76a4b26b7b559a7593779ab06e999e7ea67990 else 0x817b8dad8d848a848a785c957ead969070a3809381928d7b72848a938f9098868c6a81718d9061848a6081958d7b9d848a938078cd927e6c7e9083908f7881868c7b8d848a848a6f6452b07b7e7677906697699a81c08d6e77848a97a5ad817d8d765d848a7f559a917a80677c82988e9495858b8faf9d868c8e9192858bac82)) else (if k<16 then 0x7e9279907e9a83908f7a8d868c848a7d7c848a7f9492917d997883828f8e91868c8b83828f8e8f868c8b8c938f82b8868c82858b8d90858b8a7d81928d9568848a9c8f9c81868c9294848a78837f8f7f8d868c848a827c8eb88e858b858b6b78b582758e91a1858b9482a98e817b858b75848a9374a699827e8e7e90858b989c else (if k<17 then 0x917a858b7982988ea997858b8ddb98848a8e7c95858b947da49f80955192a2db9193836e8f8296868c71858b8f9ca9868ca18d9394848a9f6bc57e7f759091a3996a81828d8e72848a8bb078a278a0a1965e96637773756ca07b9b7b999374939960a59e7e7a7e907790987881a68d9a8d848a848a7b9b959b9379765c938097 else 0x8a787c82998e94a1858b80609d829b8e917f858b8f8277868c82858b9b90858b749381ab8d6274848ab4799098786d9781638d6e77848a737c95837b8fab9d868caba292727a919383908f826d868cad858b68848aa181928d7d69848a958f7355868c9a806f83928f977c868c9f8f6777868c97697f947b919aa9937c829b8e))) else (if k<21 then (if k<19 then 0x8f7fa2868c7b777d94827c8e9baf858b7e7b9182778e6d82858b8d9e858b8a868c82858b817d858b99848a76919a9b4d8082688e759c858b837a8f9c79868caba092756e9993837d8f6794868c9f94905c7f807b81928d9391848a8e8f82858b8c90858b7c93817b8d9a72848a9a709081978da181848a8279848a7f858b9184 else (if k<20 then 0x8c82968e7e9f858b7497999581a18d9396848aa17c927e9a949083768f7f81868c9591848a826d8e808e858b858b8da383848aa394868cc08d787c848a719195707aa082988e807b858b9d939882838e8f95858b8c90d076809581928d929d848a768f928f868c868c718f7d99868c95a59a79c0649a80979992949796718376 else 0x8c6c836e8f7d99868c95a29a757b967880939992969a967b836f8f906b868c7b81938d937c848a9c7ebb81908d907c848aa88d7a8d848a848a8e9978858b816c8d829d848a95858b777b96f080939b92a05ea07b83788f9072868c9e81628d9c79848a7b667b81938d9374848a9c7ea87e908090a492819c8d7f8d848a848a86)) else (if k<22 then 0x79848a8b8097ae927ca8a06e83678f9f5d868c7fa47d91b4a97fbd82918e7263858bb88ebc9c858b836c8faa5c868cadb852759a7463aca6996c5f9e74a879be6daba297a25b686c96a36d9f7c6f9ba8947b746fb5939b7fa97a919f7e9f9882538ea0a8858b8d7db8848a959b6a757da79c80959992647a755783738f929986 else (if k<23 then 0x747d79939b956d97649f7e9a809075927ca681c58d9f8f848a868c7fa07d91787095cb827c8eb19f858b9892757b5f7f83938f7db8868c827e8ea490858b807681928d4a70848aaf8f7d75868c959693799a5da180977e92c890779383b98fab8d868c848a906bab6d7f817a8d9394848a82538e7e7f858b917d796081828d8e else 0x908f9269868c7b8d938f848a868c868c487e908090809281928d488d848a848a868c868c9f5a67a4afa278a57a68b7969a985972b4a262777b)))))
private def first (n : ℕ) := (firstChunk (n/128) >>> (8*(n%128))) % 256
private def secondChunk (k : ℕ) : ℕ := (if k<12 then (if k<6 then (if k<3 then (if k<1 then 0x6d92919a8d9a83828f8e947b8593949f747f997a7e977e9e91909d8e81978d8e947d8584799c9b957597947b8076989272829b9a837b8f7d7982988e9b97817d919a989099929695969a8d937c928095947f7e7a9193807f8f92918e8d9383848f7f7c82858e949085848f908082858e9190859283828f8e8d8e858485868c00 else (if k<2 then 0x77938f637c90807b947f7793839a837f8f828d8e779085827993807a8d92687d83aa8395727a7c9a819e809ca7929ba3a27b797a91aa7792987a9b977e6e8f829d8e6da38195837a9478987f8076967f726c807d98927c959b86839a8f7d799c807f6d97757b966e8393818e8d9a8584839a9993a295a295946c91a379908092 else 0x946e839ca78e817f8590917d8fa6a2828d659d90859a99737c766da1779a839a7963a27f5f9a7e9fa7a37476a2977c978d9a9893709c72a15f9e949f949c776aa97f947f919f9184999275829b9e837a8f826b8e9871a27a9162779c7782997a9b7b9b9e997da76f757b667a747d997880a1989e7e978d7b807d8f9399958d7a)) else (if k<4 then 0x779098978d7f96938da3777d7c7a7c959b7d9493a778807b9b7f7e939167989298827e8e85908f8498928178b1957e7a8f7d80638f9594928d9e98768f9399929195b09a7e7677907278859279b7809c77928fa39bad837a7e9f99907c769b9e947a7ea3989098977e7a9162997d798e81958d929484a0938076807f7c86919a else (if k<5 then 0x7c7696a694aa836f6d95727fa595729f80a37992a2829b9283908f7da9738fa17c7a75a8946f98aaa2786d7a669f9178989fa782969ea49a967d776ea2955aad9d7b7e768093a9927ea1a07a839f9d90817b8d9a94938da3747d997672a1799ea5789d97809594a1748496638076a77b94979b7b7478997f7571859ea27a9473 else 0xa27f836c91aab3828f82758e857b77909893a7b69b7a859fa49098786d766d6a81a8777d807372957271ac63987d809f6692ae7a7262706e8076a99281b67271807d8fa1bd95a59e755e916ea9789992697175ad836e9d65997b9b65a29ea09cb06aa778a9717e7b749a77939b7381718d847e7d7993a997a96a689f7e6ea490))) else (if k<9 then (if k<7 then 0x9157a06f997f757b66ad7793999c4e786d7a7ea8a463776f9d6e7ca3966c9b7d989ca7a3c67ba96c7e7d7078709275ab7e628d90807d7992817b669774938f9f7476809e7c6c5f9a946e8373817b8d7f779391abb39cbc979671729a799ab59c7c9775ad9b93986099529897759e947d74ce70957c7f7c9e91848054b0927c7f else (if k<8 then 0x647d5ca6989e697f96aa747680af9b92a28e8daa83848faf9b7a7e59796377a39d73816c81528d7d989f7c6566b7a565a054a79a777f6ba896659b6e807da78ea77ba297777a79635d6798977c4fa45794b999767c7a8d95a09a919c68a1a27f6992969f7963bf957597a57b8571996f5c9772a1ba6a7ea8a77870766d9e94b6 else 0x70978f95968e9d5e94767c9c5f7b759a69aa9157997fa782919a94aa8f82998e819c8d9e96c5a463477f4e76946c967174939d7fa25b917b753ea7906b7fa97681977e6e7782986fb17381a1a49e967d799cc86a4997645e7e679893a79275c29b638d7d9990a2959bb6695e915779789892c1979bc0837398a3b89e7c7b749f)) else (if k<10 then 0xa2af5a9779b96b67a978bd7a757ba2c7949399a65c719b7b799f6493b095bd6f917a7e6e80847c92bc6c817b8354a093b07fa29e75659657649099a3b19c817b77a899938fa1c662a06c9663707877565f76969e9bc5a5939db94e7ba2569d7d779c7973ae767ea6777b809a8f939ba38d7a9d6c8f9f799080a86d7f79639178 else (if k<11 then 0xb8a1b062749a7978d476669a969f689f746a50af7c97746377939997509e7c7fa054949c779ce3a1947f96c09184989375a3757f616e9182a7906695a28e7ec58d90707d5d73966c969a779f8f6f5c7b9b7baca8799f6ba1cb76727a83b66b9a9d9c816081629454a77d795b6695a96cac4fb076996fb89275a6776e9467799c else 0x91c791675d828f82a08e8571988474b46dada96a699e58ab5ca3457a5a6aa55798aa746a50ceb1a69b7da0a3b89581626d6ca07a80cc6b97b8a36dbb793eba4f9d7d6b56a062c46c6b63706f98a3946c69daa79a707fb1b691869d48a45e706e806f7292bf4fa0639d9fbc73669aa454589fa75ba273a26a79b7b0639db4ae7f)))) else (if k<18 then (if k<15 then (if k<13 then 0xcb6e9d73a2a8647a706e96b998c26da17c65a4716b9aa493bd7aa2a1ba9e7e737c904092948e9d718d67777f729791b7a06e947668925faf9b7f94b991c07473987f647a796e99af9d7db178b162777a647877a19876967a5a9ab0be8093a77b6495747a7e7d799098958592967dcba380958f6a7c959471835ea4ab9b7fa07f else (if k<14 then 0x7ca1807694866848746fa973bd6c649e749f9d546b93b1afa997b56377cc4e93a9659b5277ad7e6f68909bc56d7a646c916e4eaa7597587a66c5987d6d5772a6ba43706eb57870aacb7fa0c5a4cc80be80926d8e66b78393835ea7a36b737e5b725ea5ab706ea7b2965bc462a0736dc0d476506a9d6ca4a3b556a7739b65a271 else 0x6d788159a493967d779fd4ad755e9b7b694f996e999cb8b7a07a83aba4785c785ab67e5e96a35c7d99b2a07b75715c934c73999e39a170b996737476506aa05e8d9a96af74939ba336c25f9a7973a793d47a5f599b4f7ec070907ca864bb947aa06eb8957c9cc86294dba4b4b092537f697183627060a98280a1a59575a858aa)) else (if k<16 then 0x757aa07a709c987d81a3a595819e8d9c797d80959b95969f9dcc807f8092949285c080938392727b8586837a9190bf8e9895818e799379848097757b7e9aae9083b47c6e80978d6c7990a59aa497811f916291cf999c7982bd7f949791936467c47fbc9c7eb69690999fac9c6ba68d7fa2939178b8566d6f967a729ecd90999f else (if k<17 then 0x94aa7e9c99906b7f507a81f368f56b82757664bb966c999aa7a6a2a8e17f6922a77880a66d92728e7e638390a4a35d7b81c5ae9fa4a3a4aba9d8756ca4717046746099a3a2a1a09e859ce8a6669ca9ad7054a44b74a1a2a669a8759e9d73a4a6a2b4ba719d9e6878b3766d9e965e819f9676777d726ca59a777b749c53639876 else 0xa59f74955f7f7ca8919e94b2b3926d7b72a183939163748e6d7a7e8e757b989a70a399b7755ba57d7eb99995b19e696a9b5e80afa492b1a3a56c967a94afd59380afae7f64717e60707d987a648e81628d90407d80a36495759a649f837680a8c892a59e79af9d67b178729e836394ab689c7c765f6c9b6c77aa61aa727f7559))) else (if k<21 then (if k<19 then 0x7c97bc789197a29e9693b37fa260917f799f80907492bd7a818e839f8f847c8e72ad948ea47a8d76777f98a358a872e6709aac9272715a95966c99cf70978059ae7ba2aa9d787c7399b47c957e5799783d76a778917f799a96828397727b7e8677937976b8a19b977e6ab5907e37a47f7c7a91a694908daba48e819e8d97947d else (if k<20 then 0x99b2647179717990a9a6ae7bb8a69d7aa47680a6987894a6617b969c7793b87f8d9a797b7ea36882759ea292817a7eab7c908f609b4f814f74b9707f9ba8947a696eac73707f987a9192a4a8777da97da7737e869d7dd2739d9c809ea07a7262836783a1a976759a83aaa59aa4979b76a9a175c54ec07c78a27a55b7796c989f else 0x75629da896766b9fa2786d65a4a87476a7785fa3a59e79ad7e67a993b87ba2c7799f7e9f7090a76c94567e7ba0af6d7f81af81ad756c7e8298906b9e9171a2aa967da48e7578755b709f991b999c6b76a5c7ac717e9a6d93a77a96a1965e7e739990b16cae979d7d776e6b9575677c65969e9476a776ae60817b839a8f9398a6)) else (if k<22 then 0xb5a8856e6b63b17aaead66b694b27c635cab9456b1a8a557b39550ab697169b680824c92bda1a55ea5b9a4abb876ae6058d6a26ca5afb3afbc605171a254c1c76b5b66786659ae6377c0a75bbda864ad77aaa5a3219fcbb6669e72c5a56eb090cb7a6962816c984b4c9f729c725ea26cb073b09c5fa858719dcc80b298547578 else (if k<23 then 0xb39ca7a35d76c19eb1b9b0575d6fa27ab85eb0c5836e79a672ab9b974c9ea49cd5bb2f65967a5a5480b2779cbca3d2719b6e91a34e6072957552ae7ab37899b99865961d619a83be5c78c67ba09e68da99aab8635f73557bd7aaa57879d1816096977ec068ab5d63c87b7c3e916c6b9a98a350abb19a7790a760215b9b956697 else 0xb280a3649281b7837d83938f95a5957e3ea45470a15f735abb8135836f8f6e8f6c9b7174b7c6b447b4c676a96cae57c6579d546d3eba56b571)))))
private def second (n : ℕ) := (secondChunk (n/128) >>> (8*(n%128))) % 256
private def modulus : ℕ := 19180528744528005598576202949542117157359093389512019006369227289584000
private theorem cover : ∀ j : Fin 166, 2 ≤ j.val → modulus % j.val = 0 := by decide +kernel
private theorem dividesFact : modulus ∣ Nat.factorial 165 := by decide +kernel
private theorem wheelDvd : 30030 ∣ modulus := by decide +kernel

private def isPrime (n : ℕ) : Bool :=
  if n ≤ 165 ∨ 27100 < n then decide n.Prime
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
      have hl : n.minFac < 166 := by
        by_contra! hh
        have := Nat.mul_self_le_mul_self hh
        nlinarith [show n ≤ 27100 by omega]
      have hd := Nat.dvd_of_mod_eq_zero (cover ⟨_,hl⟩ hp.two_le)
      have hx := Nat.dvd_gcd (Nat.minFac_dvd n) hd
      rw [hc] at hx
      exact hp.ne_one (Nat.dvd_one.mp hx)
    · intro hp
      have hc := Nat.Coprime.of_dvd_right dividesFact (hp.coprime_factorial_of_lt (by omega))
      exact ⟨Nat.Coprime.of_dvd_right wheelDvd hc,hc⟩


-- The quotient encodes the signed pentagonal index; the residue selects the twin-prime pair.
private def signed (c : ℕ) : ℤ := ((c/3 : ℕ) : ℤ)-45
private def point (n c : ℕ) : ℕ × ℤ :=
  let z := signed c
  ((↑n-z*(3*z-1)/2).toNat,z)
private abbrev Cert (n c : ℕ) := let (m,z) := point n c
  let base := 9*m+3*(c%3)
  isPrime (base-1) = true ∧ isPrime (base+1) = true ∧ z≠0 ∧ (m:ℤ)+z*(3*z-1)/2=n
private abbrev E : Finset ℕ := {1,54,84,87,109,174,252,344,1234,1439,2924}
private abbrev Check (n : ℕ) := Cert n (first n) ∧ Cert n (second n) ∧
  (point n (first n) ≠ point n (second n) ∨ n ∈ E)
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

private theorem part1 : Span 1 13 := fun lo hi => within (b := 1) (k := 12) (by decide +kernel) lo hi
private theorem part13 : Span 13 25 := fun lo hi => within (b := 13) (k := 12) (by decide +kernel) lo hi
private theorem part25 : Span 25 37 := fun lo hi => within (b := 25) (k := 12) (by decide +kernel) lo hi
private theorem part37 : Span 37 49 := fun lo hi => within (b := 37) (k := 12) (by decide +kernel) lo hi
private theorem part49 : Span 49 61 := fun lo hi => within (b := 49) (k := 12) (by decide +kernel) lo hi
private theorem part61 : Span 61 73 := fun lo hi => within (b := 61) (k := 12) (by decide +kernel) lo hi
private theorem part73 : Span 73 85 := fun lo hi => within (b := 73) (k := 12) (by decide +kernel) lo hi
private theorem part85 : Span 85 97 := fun lo hi => within (b := 85) (k := 12) (by decide +kernel) lo hi
private theorem part97 : Span 97 109 := fun lo hi => within (b := 97) (k := 12) (by decide +kernel) lo hi
private theorem part109 : Span 109 121 := fun lo hi => within (b := 109) (k := 12) (by decide +kernel) lo hi
private theorem part121 : Span 121 133 := fun lo hi => within (b := 121) (k := 12) (by decide +kernel) lo hi
private theorem part133 : Span 133 145 := fun lo hi => within (b := 133) (k := 12) (by decide +kernel) lo hi
private theorem part145 : Span 145 157 := fun lo hi => within (b := 145) (k := 12) (by decide +kernel) lo hi
private theorem part157 : Span 157 169 := fun lo hi => within (b := 157) (k := 12) (by decide +kernel) lo hi
private theorem part169 : Span 169 181 := fun lo hi => within (b := 169) (k := 12) (by decide +kernel) lo hi
private theorem part181 : Span 181 193 := fun lo hi => within (b := 181) (k := 12) (by decide +kernel) lo hi
private theorem part193 : Span 193 205 := fun lo hi => within (b := 193) (k := 12) (by decide +kernel) lo hi
private theorem part205 : Span 205 217 := fun lo hi => within (b := 205) (k := 12) (by decide +kernel) lo hi
private theorem part217 : Span 217 229 := fun lo hi => within (b := 217) (k := 12) (by decide +kernel) lo hi
private theorem part229 : Span 229 241 := fun lo hi => within (b := 229) (k := 12) (by decide +kernel) lo hi
private theorem part241 : Span 241 253 := fun lo hi => within (b := 241) (k := 12) (by decide +kernel) lo hi
private theorem part253 : Span 253 265 := fun lo hi => within (b := 253) (k := 12) (by decide +kernel) lo hi
private theorem part265 : Span 265 277 := fun lo hi => within (b := 265) (k := 12) (by decide +kernel) lo hi
private theorem part277 : Span 277 289 := fun lo hi => within (b := 277) (k := 12) (by decide +kernel) lo hi
private theorem part289 : Span 289 301 := fun lo hi => within (b := 289) (k := 12) (by decide +kernel) lo hi
private theorem part301 : Span 301 313 := fun lo hi => within (b := 301) (k := 12) (by decide +kernel) lo hi
private theorem part313 : Span 313 325 := fun lo hi => within (b := 313) (k := 12) (by decide +kernel) lo hi
private theorem part325 : Span 325 337 := fun lo hi => within (b := 325) (k := 12) (by decide +kernel) lo hi
private theorem part337 : Span 337 349 := fun lo hi => within (b := 337) (k := 12) (by decide +kernel) lo hi
private theorem part349 : Span 349 361 := fun lo hi => within (b := 349) (k := 12) (by decide +kernel) lo hi
private theorem part361 : Span 361 373 := fun lo hi => within (b := 361) (k := 12) (by decide +kernel) lo hi
private theorem part373 : Span 373 385 := fun lo hi => within (b := 373) (k := 12) (by decide +kernel) lo hi
private theorem part385 : Span 385 397 := fun lo hi => within (b := 385) (k := 12) (by decide +kernel) lo hi
private theorem part397 : Span 397 409 := fun lo hi => within (b := 397) (k := 12) (by decide +kernel) lo hi
private theorem part409 : Span 409 421 := fun lo hi => within (b := 409) (k := 12) (by decide +kernel) lo hi
private theorem part421 : Span 421 433 := fun lo hi => within (b := 421) (k := 12) (by decide +kernel) lo hi
private theorem part433 : Span 433 445 := fun lo hi => within (b := 433) (k := 12) (by decide +kernel) lo hi
private theorem part445 : Span 445 457 := fun lo hi => within (b := 445) (k := 12) (by decide +kernel) lo hi
private theorem part457 : Span 457 469 := fun lo hi => within (b := 457) (k := 12) (by decide +kernel) lo hi
private theorem part469 : Span 469 481 := fun lo hi => within (b := 469) (k := 12) (by decide +kernel) lo hi
private theorem part481 : Span 481 493 := fun lo hi => within (b := 481) (k := 12) (by decide +kernel) lo hi
private theorem part493 : Span 493 505 := fun lo hi => within (b := 493) (k := 12) (by decide +kernel) lo hi
private theorem part505 : Span 505 517 := fun lo hi => within (b := 505) (k := 12) (by decide +kernel) lo hi
private theorem part517 : Span 517 529 := fun lo hi => within (b := 517) (k := 12) (by decide +kernel) lo hi
private theorem part529 : Span 529 541 := fun lo hi => within (b := 529) (k := 12) (by decide +kernel) lo hi
private theorem part541 : Span 541 553 := fun lo hi => within (b := 541) (k := 12) (by decide +kernel) lo hi
private theorem part553 : Span 553 565 := fun lo hi => within (b := 553) (k := 12) (by decide +kernel) lo hi
private theorem part565 : Span 565 577 := fun lo hi => within (b := 565) (k := 12) (by decide +kernel) lo hi
private theorem part577 : Span 577 589 := fun lo hi => within (b := 577) (k := 12) (by decide +kernel) lo hi
private theorem part589 : Span 589 601 := fun lo hi => within (b := 589) (k := 12) (by decide +kernel) lo hi
private theorem part601 : Span 601 613 := fun lo hi => within (b := 601) (k := 12) (by decide +kernel) lo hi
private theorem part613 : Span 613 625 := fun lo hi => within (b := 613) (k := 12) (by decide +kernel) lo hi
private theorem part625 : Span 625 637 := fun lo hi => within (b := 625) (k := 12) (by decide +kernel) lo hi
private theorem part637 : Span 637 649 := fun lo hi => within (b := 637) (k := 12) (by decide +kernel) lo hi
private theorem part649 : Span 649 661 := fun lo hi => within (b := 649) (k := 12) (by decide +kernel) lo hi
private theorem part661 : Span 661 673 := fun lo hi => within (b := 661) (k := 12) (by decide +kernel) lo hi
private theorem part673 : Span 673 685 := fun lo hi => within (b := 673) (k := 12) (by decide +kernel) lo hi
private theorem part685 : Span 685 697 := fun lo hi => within (b := 685) (k := 12) (by decide +kernel) lo hi
private theorem part697 : Span 697 709 := fun lo hi => within (b := 697) (k := 12) (by decide +kernel) lo hi
private theorem part709 : Span 709 721 := fun lo hi => within (b := 709) (k := 12) (by decide +kernel) lo hi
private theorem part721 : Span 721 733 := fun lo hi => within (b := 721) (k := 12) (by decide +kernel) lo hi
private theorem part733 : Span 733 745 := fun lo hi => within (b := 733) (k := 12) (by decide +kernel) lo hi
private theorem part745 : Span 745 757 := fun lo hi => within (b := 745) (k := 12) (by decide +kernel) lo hi
private theorem part757 : Span 757 769 := fun lo hi => within (b := 757) (k := 12) (by decide +kernel) lo hi
private theorem part769 : Span 769 781 := fun lo hi => within (b := 769) (k := 12) (by decide +kernel) lo hi
private theorem part781 : Span 781 793 := fun lo hi => within (b := 781) (k := 12) (by decide +kernel) lo hi
private theorem part793 : Span 793 805 := fun lo hi => within (b := 793) (k := 12) (by decide +kernel) lo hi
private theorem part805 : Span 805 817 := fun lo hi => within (b := 805) (k := 12) (by decide +kernel) lo hi
private theorem part817 : Span 817 829 := fun lo hi => within (b := 817) (k := 12) (by decide +kernel) lo hi
private theorem part829 : Span 829 841 := fun lo hi => within (b := 829) (k := 12) (by decide +kernel) lo hi
private theorem part841 : Span 841 853 := fun lo hi => within (b := 841) (k := 12) (by decide +kernel) lo hi
private theorem part853 : Span 853 865 := fun lo hi => within (b := 853) (k := 12) (by decide +kernel) lo hi
private theorem part865 : Span 865 877 := fun lo hi => within (b := 865) (k := 12) (by decide +kernel) lo hi
private theorem part877 : Span 877 889 := fun lo hi => within (b := 877) (k := 12) (by decide +kernel) lo hi
private theorem part889 : Span 889 901 := fun lo hi => within (b := 889) (k := 12) (by decide +kernel) lo hi
private theorem part901 : Span 901 913 := fun lo hi => within (b := 901) (k := 12) (by decide +kernel) lo hi
private theorem part913 : Span 913 925 := fun lo hi => within (b := 913) (k := 12) (by decide +kernel) lo hi
private theorem part925 : Span 925 937 := fun lo hi => within (b := 925) (k := 12) (by decide +kernel) lo hi
private theorem part937 : Span 937 949 := fun lo hi => within (b := 937) (k := 12) (by decide +kernel) lo hi
private theorem part949 : Span 949 961 := fun lo hi => within (b := 949) (k := 12) (by decide +kernel) lo hi
private theorem part961 : Span 961 973 := fun lo hi => within (b := 961) (k := 12) (by decide +kernel) lo hi
private theorem part973 : Span 973 985 := fun lo hi => within (b := 973) (k := 12) (by decide +kernel) lo hi
private theorem part985 : Span 985 997 := fun lo hi => within (b := 985) (k := 12) (by decide +kernel) lo hi
private theorem part997 : Span 997 1009 := fun lo hi => within (b := 997) (k := 12) (by decide +kernel) lo hi
private theorem part1009 : Span 1009 1021 := fun lo hi => within (b := 1009) (k := 12) (by decide +kernel) lo hi
private theorem part1021 : Span 1021 1033 := fun lo hi => within (b := 1021) (k := 12) (by decide +kernel) lo hi
private theorem part1033 : Span 1033 1045 := fun lo hi => within (b := 1033) (k := 12) (by decide +kernel) lo hi
private theorem part1045 : Span 1045 1057 := fun lo hi => within (b := 1045) (k := 12) (by decide +kernel) lo hi
private theorem part1057 : Span 1057 1069 := fun lo hi => within (b := 1057) (k := 12) (by decide +kernel) lo hi
private theorem part1069 : Span 1069 1081 := fun lo hi => within (b := 1069) (k := 12) (by decide +kernel) lo hi
private theorem part1081 : Span 1081 1093 := fun lo hi => within (b := 1081) (k := 12) (by decide +kernel) lo hi
private theorem part1093 : Span 1093 1105 := fun lo hi => within (b := 1093) (k := 12) (by decide +kernel) lo hi
private theorem part1105 : Span 1105 1117 := fun lo hi => within (b := 1105) (k := 12) (by decide +kernel) lo hi
private theorem part1117 : Span 1117 1129 := fun lo hi => within (b := 1117) (k := 12) (by decide +kernel) lo hi
private theorem part1129 : Span 1129 1141 := fun lo hi => within (b := 1129) (k := 12) (by decide +kernel) lo hi
private theorem part1141 : Span 1141 1153 := fun lo hi => within (b := 1141) (k := 12) (by decide +kernel) lo hi
private theorem part1153 : Span 1153 1165 := fun lo hi => within (b := 1153) (k := 12) (by decide +kernel) lo hi
private theorem part1165 : Span 1165 1177 := fun lo hi => within (b := 1165) (k := 12) (by decide +kernel) lo hi
private theorem part1177 : Span 1177 1189 := fun lo hi => within (b := 1177) (k := 12) (by decide +kernel) lo hi
private theorem part1189 : Span 1189 1201 := fun lo hi => within (b := 1189) (k := 12) (by decide +kernel) lo hi
private theorem part1201 : Span 1201 1213 := fun lo hi => within (b := 1201) (k := 12) (by decide +kernel) lo hi
private theorem part1213 : Span 1213 1225 := fun lo hi => within (b := 1213) (k := 12) (by decide +kernel) lo hi
private theorem part1225 : Span 1225 1237 := fun lo hi => within (b := 1225) (k := 12) (by decide +kernel) lo hi
private theorem part1237 : Span 1237 1249 := fun lo hi => within (b := 1237) (k := 12) (by decide +kernel) lo hi
private theorem part1249 : Span 1249 1261 := fun lo hi => within (b := 1249) (k := 12) (by decide +kernel) lo hi
private theorem part1261 : Span 1261 1273 := fun lo hi => within (b := 1261) (k := 12) (by decide +kernel) lo hi
private theorem part1273 : Span 1273 1285 := fun lo hi => within (b := 1273) (k := 12) (by decide +kernel) lo hi
private theorem part1285 : Span 1285 1297 := fun lo hi => within (b := 1285) (k := 12) (by decide +kernel) lo hi
private theorem part1297 : Span 1297 1309 := fun lo hi => within (b := 1297) (k := 12) (by decide +kernel) lo hi
private theorem part1309 : Span 1309 1321 := fun lo hi => within (b := 1309) (k := 12) (by decide +kernel) lo hi
private theorem part1321 : Span 1321 1333 := fun lo hi => within (b := 1321) (k := 12) (by decide +kernel) lo hi
private theorem part1333 : Span 1333 1345 := fun lo hi => within (b := 1333) (k := 12) (by decide +kernel) lo hi
private theorem part1345 : Span 1345 1357 := fun lo hi => within (b := 1345) (k := 12) (by decide +kernel) lo hi
private theorem part1357 : Span 1357 1369 := fun lo hi => within (b := 1357) (k := 12) (by decide +kernel) lo hi
private theorem part1369 : Span 1369 1381 := fun lo hi => within (b := 1369) (k := 12) (by decide +kernel) lo hi
private theorem part1381 : Span 1381 1393 := fun lo hi => within (b := 1381) (k := 12) (by decide +kernel) lo hi
private theorem part1393 : Span 1393 1405 := fun lo hi => within (b := 1393) (k := 12) (by decide +kernel) lo hi
private theorem part1405 : Span 1405 1417 := fun lo hi => within (b := 1405) (k := 12) (by decide +kernel) lo hi
private theorem part1417 : Span 1417 1429 := fun lo hi => within (b := 1417) (k := 12) (by decide +kernel) lo hi
private theorem part1429 : Span 1429 1441 := fun lo hi => within (b := 1429) (k := 12) (by decide +kernel) lo hi
private theorem part1441 : Span 1441 1453 := fun lo hi => within (b := 1441) (k := 12) (by decide +kernel) lo hi
private theorem part1453 : Span 1453 1465 := fun lo hi => within (b := 1453) (k := 12) (by decide +kernel) lo hi
private theorem part1465 : Span 1465 1477 := fun lo hi => within (b := 1465) (k := 12) (by decide +kernel) lo hi
private theorem part1477 : Span 1477 1489 := fun lo hi => within (b := 1477) (k := 12) (by decide +kernel) lo hi
private theorem part1489 : Span 1489 1501 := fun lo hi => within (b := 1489) (k := 12) (by decide +kernel) lo hi
private theorem part1501 : Span 1501 1513 := fun lo hi => within (b := 1501) (k := 12) (by decide +kernel) lo hi
private theorem part1513 : Span 1513 1525 := fun lo hi => within (b := 1513) (k := 12) (by decide +kernel) lo hi
private theorem part1525 : Span 1525 1537 := fun lo hi => within (b := 1525) (k := 12) (by decide +kernel) lo hi
private theorem part1537 : Span 1537 1549 := fun lo hi => within (b := 1537) (k := 12) (by decide +kernel) lo hi
private theorem part1549 : Span 1549 1561 := fun lo hi => within (b := 1549) (k := 12) (by decide +kernel) lo hi
private theorem part1561 : Span 1561 1573 := fun lo hi => within (b := 1561) (k := 12) (by decide +kernel) lo hi
private theorem part1573 : Span 1573 1585 := fun lo hi => within (b := 1573) (k := 12) (by decide +kernel) lo hi
private theorem part1585 : Span 1585 1597 := fun lo hi => within (b := 1585) (k := 12) (by decide +kernel) lo hi
private theorem part1597 : Span 1597 1609 := fun lo hi => within (b := 1597) (k := 12) (by decide +kernel) lo hi
private theorem part1609 : Span 1609 1621 := fun lo hi => within (b := 1609) (k := 12) (by decide +kernel) lo hi
private theorem part1621 : Span 1621 1633 := fun lo hi => within (b := 1621) (k := 12) (by decide +kernel) lo hi
private theorem part1633 : Span 1633 1645 := fun lo hi => within (b := 1633) (k := 12) (by decide +kernel) lo hi
private theorem part1645 : Span 1645 1657 := fun lo hi => within (b := 1645) (k := 12) (by decide +kernel) lo hi
private theorem part1657 : Span 1657 1669 := fun lo hi => within (b := 1657) (k := 12) (by decide +kernel) lo hi
private theorem part1669 : Span 1669 1681 := fun lo hi => within (b := 1669) (k := 12) (by decide +kernel) lo hi
private theorem part1681 : Span 1681 1693 := fun lo hi => within (b := 1681) (k := 12) (by decide +kernel) lo hi
private theorem part1693 : Span 1693 1705 := fun lo hi => within (b := 1693) (k := 12) (by decide +kernel) lo hi
private theorem part1705 : Span 1705 1717 := fun lo hi => within (b := 1705) (k := 12) (by decide +kernel) lo hi
private theorem part1717 : Span 1717 1729 := fun lo hi => within (b := 1717) (k := 12) (by decide +kernel) lo hi
private theorem part1729 : Span 1729 1741 := fun lo hi => within (b := 1729) (k := 12) (by decide +kernel) lo hi
private theorem part1741 : Span 1741 1753 := fun lo hi => within (b := 1741) (k := 12) (by decide +kernel) lo hi
private theorem part1753 : Span 1753 1765 := fun lo hi => within (b := 1753) (k := 12) (by decide +kernel) lo hi
private theorem part1765 : Span 1765 1777 := fun lo hi => within (b := 1765) (k := 12) (by decide +kernel) lo hi
private theorem part1777 : Span 1777 1789 := fun lo hi => within (b := 1777) (k := 12) (by decide +kernel) lo hi
private theorem part1789 : Span 1789 1801 := fun lo hi => within (b := 1789) (k := 12) (by decide +kernel) lo hi
private theorem part1801 : Span 1801 1813 := fun lo hi => within (b := 1801) (k := 12) (by decide +kernel) lo hi
private theorem part1813 : Span 1813 1825 := fun lo hi => within (b := 1813) (k := 12) (by decide +kernel) lo hi
private theorem part1825 : Span 1825 1837 := fun lo hi => within (b := 1825) (k := 12) (by decide +kernel) lo hi
private theorem part1837 : Span 1837 1849 := fun lo hi => within (b := 1837) (k := 12) (by decide +kernel) lo hi
private theorem part1849 : Span 1849 1861 := fun lo hi => within (b := 1849) (k := 12) (by decide +kernel) lo hi
private theorem part1861 : Span 1861 1873 := fun lo hi => within (b := 1861) (k := 12) (by decide +kernel) lo hi
private theorem part1873 : Span 1873 1885 := fun lo hi => within (b := 1873) (k := 12) (by decide +kernel) lo hi
private theorem part1885 : Span 1885 1897 := fun lo hi => within (b := 1885) (k := 12) (by decide +kernel) lo hi
private theorem part1897 : Span 1897 1909 := fun lo hi => within (b := 1897) (k := 12) (by decide +kernel) lo hi
private theorem part1909 : Span 1909 1921 := fun lo hi => within (b := 1909) (k := 12) (by decide +kernel) lo hi
private theorem part1921 : Span 1921 1933 := fun lo hi => within (b := 1921) (k := 12) (by decide +kernel) lo hi
private theorem part1933 : Span 1933 1945 := fun lo hi => within (b := 1933) (k := 12) (by decide +kernel) lo hi
private theorem part1945 : Span 1945 1957 := fun lo hi => within (b := 1945) (k := 12) (by decide +kernel) lo hi
private theorem part1957 : Span 1957 1969 := fun lo hi => within (b := 1957) (k := 12) (by decide +kernel) lo hi
private theorem part1969 : Span 1969 1981 := fun lo hi => within (b := 1969) (k := 12) (by decide +kernel) lo hi
private theorem part1981 : Span 1981 1993 := fun lo hi => within (b := 1981) (k := 12) (by decide +kernel) lo hi
private theorem part1993 : Span 1993 2005 := fun lo hi => within (b := 1993) (k := 12) (by decide +kernel) lo hi
private theorem part2005 : Span 2005 2017 := fun lo hi => within (b := 2005) (k := 12) (by decide +kernel) lo hi
private theorem part2017 : Span 2017 2029 := fun lo hi => within (b := 2017) (k := 12) (by decide +kernel) lo hi
private theorem part2029 : Span 2029 2041 := fun lo hi => within (b := 2029) (k := 12) (by decide +kernel) lo hi
private theorem part2041 : Span 2041 2053 := fun lo hi => within (b := 2041) (k := 12) (by decide +kernel) lo hi
private theorem part2053 : Span 2053 2065 := fun lo hi => within (b := 2053) (k := 12) (by decide +kernel) lo hi
private theorem part2065 : Span 2065 2077 := fun lo hi => within (b := 2065) (k := 12) (by decide +kernel) lo hi
private theorem part2077 : Span 2077 2089 := fun lo hi => within (b := 2077) (k := 12) (by decide +kernel) lo hi
private theorem part2089 : Span 2089 2101 := fun lo hi => within (b := 2089) (k := 12) (by decide +kernel) lo hi
private theorem part2101 : Span 2101 2113 := fun lo hi => within (b := 2101) (k := 12) (by decide +kernel) lo hi
private theorem part2113 : Span 2113 2125 := fun lo hi => within (b := 2113) (k := 12) (by decide +kernel) lo hi
private theorem part2125 : Span 2125 2137 := fun lo hi => within (b := 2125) (k := 12) (by decide +kernel) lo hi
private theorem part2137 : Span 2137 2149 := fun lo hi => within (b := 2137) (k := 12) (by decide +kernel) lo hi
private theorem part2149 : Span 2149 2161 := fun lo hi => within (b := 2149) (k := 12) (by decide +kernel) lo hi
private theorem part2161 : Span 2161 2173 := fun lo hi => within (b := 2161) (k := 12) (by decide +kernel) lo hi
private theorem part2173 : Span 2173 2185 := fun lo hi => within (b := 2173) (k := 12) (by decide +kernel) lo hi
private theorem part2185 : Span 2185 2197 := fun lo hi => within (b := 2185) (k := 12) (by decide +kernel) lo hi
private theorem part2197 : Span 2197 2209 := fun lo hi => within (b := 2197) (k := 12) (by decide +kernel) lo hi
private theorem part2209 : Span 2209 2221 := fun lo hi => within (b := 2209) (k := 12) (by decide +kernel) lo hi
private theorem part2221 : Span 2221 2233 := fun lo hi => within (b := 2221) (k := 12) (by decide +kernel) lo hi
private theorem part2233 : Span 2233 2245 := fun lo hi => within (b := 2233) (k := 12) (by decide +kernel) lo hi
private theorem part2245 : Span 2245 2257 := fun lo hi => within (b := 2245) (k := 12) (by decide +kernel) lo hi
private theorem part2257 : Span 2257 2269 := fun lo hi => within (b := 2257) (k := 12) (by decide +kernel) lo hi
private theorem part2269 : Span 2269 2281 := fun lo hi => within (b := 2269) (k := 12) (by decide +kernel) lo hi
private theorem part2281 : Span 2281 2293 := fun lo hi => within (b := 2281) (k := 12) (by decide +kernel) lo hi
private theorem part2293 : Span 2293 2305 := fun lo hi => within (b := 2293) (k := 12) (by decide +kernel) lo hi
private theorem part2305 : Span 2305 2317 := fun lo hi => within (b := 2305) (k := 12) (by decide +kernel) lo hi
private theorem part2317 : Span 2317 2329 := fun lo hi => within (b := 2317) (k := 12) (by decide +kernel) lo hi
private theorem part2329 : Span 2329 2341 := fun lo hi => within (b := 2329) (k := 12) (by decide +kernel) lo hi
private theorem part2341 : Span 2341 2353 := fun lo hi => within (b := 2341) (k := 12) (by decide +kernel) lo hi
private theorem part2353 : Span 2353 2365 := fun lo hi => within (b := 2353) (k := 12) (by decide +kernel) lo hi
private theorem part2365 : Span 2365 2377 := fun lo hi => within (b := 2365) (k := 12) (by decide +kernel) lo hi
private theorem part2377 : Span 2377 2389 := fun lo hi => within (b := 2377) (k := 12) (by decide +kernel) lo hi
private theorem part2389 : Span 2389 2401 := fun lo hi => within (b := 2389) (k := 12) (by decide +kernel) lo hi
private theorem part2401 : Span 2401 2413 := fun lo hi => within (b := 2401) (k := 12) (by decide +kernel) lo hi
private theorem part2413 : Span 2413 2425 := fun lo hi => within (b := 2413) (k := 12) (by decide +kernel) lo hi
private theorem part2425 : Span 2425 2437 := fun lo hi => within (b := 2425) (k := 12) (by decide +kernel) lo hi
private theorem part2437 : Span 2437 2449 := fun lo hi => within (b := 2437) (k := 12) (by decide +kernel) lo hi
private theorem part2449 : Span 2449 2461 := fun lo hi => within (b := 2449) (k := 12) (by decide +kernel) lo hi
private theorem part2461 : Span 2461 2473 := fun lo hi => within (b := 2461) (k := 12) (by decide +kernel) lo hi
private theorem part2473 : Span 2473 2485 := fun lo hi => within (b := 2473) (k := 12) (by decide +kernel) lo hi
private theorem part2485 : Span 2485 2497 := fun lo hi => within (b := 2485) (k := 12) (by decide +kernel) lo hi
private theorem part2497 : Span 2497 2509 := fun lo hi => within (b := 2497) (k := 12) (by decide +kernel) lo hi
private theorem part2509 : Span 2509 2521 := fun lo hi => within (b := 2509) (k := 12) (by decide +kernel) lo hi
private theorem part2521 : Span 2521 2533 := fun lo hi => within (b := 2521) (k := 12) (by decide +kernel) lo hi
private theorem part2533 : Span 2533 2545 := fun lo hi => within (b := 2533) (k := 12) (by decide +kernel) lo hi
private theorem part2545 : Span 2545 2557 := fun lo hi => within (b := 2545) (k := 12) (by decide +kernel) lo hi
private theorem part2557 : Span 2557 2569 := fun lo hi => within (b := 2557) (k := 12) (by decide +kernel) lo hi
private theorem part2569 : Span 2569 2581 := fun lo hi => within (b := 2569) (k := 12) (by decide +kernel) lo hi
private theorem part2581 : Span 2581 2593 := fun lo hi => within (b := 2581) (k := 12) (by decide +kernel) lo hi
private theorem part2593 : Span 2593 2605 := fun lo hi => within (b := 2593) (k := 12) (by decide +kernel) lo hi
private theorem part2605 : Span 2605 2617 := fun lo hi => within (b := 2605) (k := 12) (by decide +kernel) lo hi
private theorem part2617 : Span 2617 2629 := fun lo hi => within (b := 2617) (k := 12) (by decide +kernel) lo hi
private theorem part2629 : Span 2629 2641 := fun lo hi => within (b := 2629) (k := 12) (by decide +kernel) lo hi
private theorem part2641 : Span 2641 2653 := fun lo hi => within (b := 2641) (k := 12) (by decide +kernel) lo hi
private theorem part2653 : Span 2653 2665 := fun lo hi => within (b := 2653) (k := 12) (by decide +kernel) lo hi
private theorem part2665 : Span 2665 2677 := fun lo hi => within (b := 2665) (k := 12) (by decide +kernel) lo hi
private theorem part2677 : Span 2677 2689 := fun lo hi => within (b := 2677) (k := 12) (by decide +kernel) lo hi
private theorem part2689 : Span 2689 2701 := fun lo hi => within (b := 2689) (k := 12) (by decide +kernel) lo hi
private theorem part2701 : Span 2701 2713 := fun lo hi => within (b := 2701) (k := 12) (by decide +kernel) lo hi
private theorem part2713 : Span 2713 2725 := fun lo hi => within (b := 2713) (k := 12) (by decide +kernel) lo hi
private theorem part2725 : Span 2725 2737 := fun lo hi => within (b := 2725) (k := 12) (by decide +kernel) lo hi
private theorem part2737 : Span 2737 2749 := fun lo hi => within (b := 2737) (k := 12) (by decide +kernel) lo hi
private theorem part2749 : Span 2749 2761 := fun lo hi => within (b := 2749) (k := 12) (by decide +kernel) lo hi
private theorem part2761 : Span 2761 2773 := fun lo hi => within (b := 2761) (k := 12) (by decide +kernel) lo hi
private theorem part2773 : Span 2773 2785 := fun lo hi => within (b := 2773) (k := 12) (by decide +kernel) lo hi
private theorem part2785 : Span 2785 2797 := fun lo hi => within (b := 2785) (k := 12) (by decide +kernel) lo hi
private theorem part2797 : Span 2797 2809 := fun lo hi => within (b := 2797) (k := 12) (by decide +kernel) lo hi
private theorem part2809 : Span 2809 2821 := fun lo hi => within (b := 2809) (k := 12) (by decide +kernel) lo hi
private theorem part2821 : Span 2821 2833 := fun lo hi => within (b := 2821) (k := 12) (by decide +kernel) lo hi
private theorem part2833 : Span 2833 2845 := fun lo hi => within (b := 2833) (k := 12) (by decide +kernel) lo hi
private theorem part2845 : Span 2845 2857 := fun lo hi => within (b := 2845) (k := 12) (by decide +kernel) lo hi
private theorem part2857 : Span 2857 2869 := fun lo hi => within (b := 2857) (k := 12) (by decide +kernel) lo hi
private theorem part2869 : Span 2869 2881 := fun lo hi => within (b := 2869) (k := 12) (by decide +kernel) lo hi
private theorem part2881 : Span 2881 2893 := fun lo hi => within (b := 2881) (k := 12) (by decide +kernel) lo hi
private theorem part2893 : Span 2893 2905 := fun lo hi => within (b := 2893) (k := 12) (by decide +kernel) lo hi
private theorem part2905 : Span 2905 2917 := fun lo hi => within (b := 2905) (k := 12) (by decide +kernel) lo hi
private theorem part2917 : Span 2917 2929 := fun lo hi => within (b := 2917) (k := 12) (by decide +kernel) lo hi
private theorem part2929 : Span 2929 2941 := fun lo hi => within (b := 2929) (k := 12) (by decide +kernel) lo hi
private theorem part2941 : Span 2941 2953 := fun lo hi => within (b := 2941) (k := 12) (by decide +kernel) lo hi
private theorem part2953 : Span 2953 2965 := fun lo hi => within (b := 2953) (k := 12) (by decide +kernel) lo hi
private theorem part2965 : Span 2965 2977 := fun lo hi => within (b := 2965) (k := 12) (by decide +kernel) lo hi
private theorem part2977 : Span 2977 2989 := fun lo hi => within (b := 2977) (k := 12) (by decide +kernel) lo hi
private theorem part2989 : Span 2989 3001 := fun lo hi => within (b := 2989) (k := 12) (by decide +kernel) lo hi
private theorem total : Span 1 3001 := (combine ((combine ((combine ((combine ((combine ((combine ((combine (@part1) ((combine (@part13) (@part25))))) ((combine ((combine (@part37) (@part49))) ((combine (@part61) (@part73))))))) ((combine ((combine ((combine (@part85) (@part97))) ((combine (@part109) (@part121))))) ((combine ((combine (@part133) (@part145))) ((combine (@part157) (@part169))))))))) ((combine ((combine ((combine ((combine (@part181) (@part193))) ((combine (@part205) (@part217))))) ((combine ((combine (@part229) (@part241))) ((combine (@part253) (@part265))))))) ((combine ((combine ((combine (@part277) (@part289))) ((combine (@part301) (@part313))))) ((combine ((combine (@part325) (@part337))) ((combine (@part349) (@part361))))))))))) ((combine ((combine ((combine ((combine (@part373) ((combine (@part385) (@part397))))) ((combine ((combine (@part409) (@part421))) ((combine (@part433) (@part445))))))) ((combine ((combine ((combine (@part457) (@part469))) ((combine (@part481) (@part493))))) ((combine ((combine (@part505) (@part517))) ((combine (@part529) (@part541))))))))) ((combine ((combine ((combine ((combine (@part553) (@part565))) ((combine (@part577) (@part589))))) ((combine ((combine (@part601) (@part613))) ((combine (@part625) (@part637))))))) ((combine ((combine ((combine (@part649) (@part661))) ((combine (@part673) (@part685))))) ((combine ((combine (@part697) (@part709))) ((combine (@part721) (@part733))))))))))))) ((combine ((combine ((combine ((combine ((combine (@part745) ((combine (@part757) (@part769))))) ((combine ((combine (@part781) (@part793))) ((combine (@part805) (@part817))))))) ((combine ((combine ((combine (@part829) (@part841))) ((combine (@part853) (@part865))))) ((combine ((combine (@part877) (@part889))) ((combine (@part901) (@part913))))))))) ((combine ((combine ((combine ((combine (@part925) (@part937))) ((combine (@part949) (@part961))))) ((combine ((combine (@part973) (@part985))) ((combine (@part997) (@part1009))))))) ((combine ((combine ((combine (@part1021) (@part1033))) ((combine (@part1045) (@part1057))))) ((combine ((combine (@part1069) (@part1081))) ((combine (@part1093) (@part1105))))))))))) ((combine ((combine ((combine ((combine ((combine (@part1117) (@part1129))) ((combine (@part1141) (@part1153))))) ((combine ((combine (@part1165) (@part1177))) ((combine (@part1189) (@part1201))))))) ((combine ((combine ((combine (@part1213) (@part1225))) ((combine (@part1237) (@part1249))))) ((combine ((combine (@part1261) (@part1273))) ((combine (@part1285) (@part1297))))))))) ((combine ((combine ((combine ((combine (@part1309) (@part1321))) ((combine (@part1333) (@part1345))))) ((combine ((combine (@part1357) (@part1369))) ((combine (@part1381) (@part1393))))))) ((combine ((combine ((combine (@part1405) (@part1417))) ((combine (@part1429) (@part1441))))) ((combine ((combine (@part1453) (@part1465))) ((combine (@part1477) (@part1489))))))))))))))) ((combine ((combine ((combine ((combine ((combine ((combine (@part1501) ((combine (@part1513) (@part1525))))) ((combine ((combine (@part1537) (@part1549))) ((combine (@part1561) (@part1573))))))) ((combine ((combine ((combine (@part1585) (@part1597))) ((combine (@part1609) (@part1621))))) ((combine ((combine (@part1633) (@part1645))) ((combine (@part1657) (@part1669))))))))) ((combine ((combine ((combine ((combine (@part1681) (@part1693))) ((combine (@part1705) (@part1717))))) ((combine ((combine (@part1729) (@part1741))) ((combine (@part1753) (@part1765))))))) ((combine ((combine ((combine (@part1777) (@part1789))) ((combine (@part1801) (@part1813))))) ((combine ((combine (@part1825) (@part1837))) ((combine (@part1849) (@part1861))))))))))) ((combine ((combine ((combine ((combine (@part1873) ((combine (@part1885) (@part1897))))) ((combine ((combine (@part1909) (@part1921))) ((combine (@part1933) (@part1945))))))) ((combine ((combine ((combine (@part1957) (@part1969))) ((combine (@part1981) (@part1993))))) ((combine ((combine (@part2005) (@part2017))) ((combine (@part2029) (@part2041))))))))) ((combine ((combine ((combine ((combine (@part2053) (@part2065))) ((combine (@part2077) (@part2089))))) ((combine ((combine (@part2101) (@part2113))) ((combine (@part2125) (@part2137))))))) ((combine ((combine ((combine (@part2149) (@part2161))) ((combine (@part2173) (@part2185))))) ((combine ((combine (@part2197) (@part2209))) ((combine (@part2221) (@part2233))))))))))))) ((combine ((combine ((combine ((combine ((combine (@part2245) ((combine (@part2257) (@part2269))))) ((combine ((combine (@part2281) (@part2293))) ((combine (@part2305) (@part2317))))))) ((combine ((combine ((combine (@part2329) (@part2341))) ((combine (@part2353) (@part2365))))) ((combine ((combine (@part2377) (@part2389))) ((combine (@part2401) (@part2413))))))))) ((combine ((combine ((combine ((combine (@part2425) (@part2437))) ((combine (@part2449) (@part2461))))) ((combine ((combine (@part2473) (@part2485))) ((combine (@part2497) (@part2509))))))) ((combine ((combine ((combine (@part2521) (@part2533))) ((combine (@part2545) (@part2557))))) ((combine ((combine (@part2569) (@part2581))) ((combine (@part2593) (@part2605))))))))))) ((combine ((combine ((combine ((combine ((combine (@part2617) (@part2629))) ((combine (@part2641) (@part2653))))) ((combine ((combine (@part2665) (@part2677))) ((combine (@part2689) (@part2701))))))) ((combine ((combine ((combine (@part2713) (@part2725))) ((combine (@part2737) (@part2749))))) ((combine ((combine (@part2761) (@part2773))) ((combine (@part2785) (@part2797))))))))) ((combine ((combine ((combine ((combine (@part2809) (@part2821))) ((combine (@part2833) (@part2845))))) ((combine ((combine (@part2857) (@part2869))) ((combine (@part2881) (@part2893))))))) ((combine ((combine ((combine (@part2905) (@part2917))) ((combine (@part2929) (@part2941))))) ((combine ((combine (@part2953) (@part2965))) ((combine (@part2977) (@part2989))))))))))))))))

private theorem sound {n c : ℕ} (h : Cert n c) : P n (point n c).1 (point n c).2 := by
  obtain ⟨h₁,h₂,hz,he⟩ := h
  exact ⟨⟨c%3,by omega,(isPrime_iff _).mp h₁,(isPrime_iff _).mp h₂⟩,hz,he⟩

private theorem finite {n : ℕ} (hn : n ≤ 3000) : {t : ℕ × ℤ | P n t.1 t.2}.Finite := by
  apply ((Finset.range 3001) ×ˢ (Finset.Icc (-6002:ℤ) 6002)).finite_toSet.subset
  rintro ⟨m,z⟩ h
  have he : (m:ℤ)+z*(3*z-1)/2=n := h.2.2
  have h₀ : 0 ≤ z*(3*z-1) := by
    rcases le_or_gt z 0 with hz|hz
    · exact mul_nonneg_of_nonpos_of_nonpos hz (by omega)
    · exact mul_nonneg (by omega) (by omega)
  have ht : z*(3*z-1) ≤ 6001 := by omega
  simp only [Finset.mem_coe,Finset.mem_product,Finset.mem_range,Finset.mem_Icc]
  exact ⟨by omega,by nlinarith [sq_nonneg z],by nlinarith [sq_nonneg (3*z-1)]⟩

theorem solution : OMA.R_oeis_a257497_R1.H1 := by
  intro n hn ht
  obtain ⟨ha,hb,hal⟩ := total hn (by omega)
  let A := point n (first n)
  let B := point n (second n)
  let X := {t : ℕ × ℤ | P n t.1 t.2}
  have hA : A ∈ X := sound ha
  have hB : B ∈ X := sound hb
  have hf : X.Finite := finite ht
  refine ⟨fun _ => (Set.ncard_pos hf).2 ⟨A,hA⟩, fun hcard => ?_⟩
  rcases hal with hne | he
  · have hs : ({A,B} : Set (ℕ × ℤ)) ⊆ X := by
      intro t h
      rcases (show t=A ∨ t=B by simpa using h) with rfl | rfl
      · exact hA
      · exact hB
    have hle := Set.ncard_le_ncard hs hf
    rw [Set.ncard_pair (show A ≠ B from hne)] at hle
    change X.ncard=1 at hcard
    omega
  · exact he
end Pentagonal
theorem OMA.solution : OMA.R_oeis_a257497_R1.H1 := Pentagonal.solution
