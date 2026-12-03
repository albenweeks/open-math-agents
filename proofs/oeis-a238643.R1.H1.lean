import OMAReductions.R_oeis_a238643_R1
import Mathlib
open OMA.S_oeis_a238643
namespace PrimeCountWitness

private def piTableData : ℕ := 0x1aed76b75badd6eb75badd6eb75badd6eb75badd6eb75badd6eb75badd6eb75badd6eb359abd5eaf57abd5eab55aad56ab55a9d4ea753a8d46a351a8d46a351a8d46a351a8d469f4fa7d3e9f4fa7d3e9f4fa7d3e9b4da6d369b4da6d369b4da5d2e974ba5d2e974ba4d269349a4d268f47a3d1e8f47a2d168b45a2d168b45a2d168743a1d0e8743a1d0e8341a0d068341a0d068341a0d068341a0d0683419fcfe7f3f9ecf67b3d9ecf6773b9dcee773b9dcee73399cce673399bcde6f379acd66b359acd66b359acd66b359acd6673399cce673399cce673399cce673399cce633197cbe5f2f96cb65b2d96cb6572b94ca6532994ca6532994ca6532993c9e4f2793c9e4f2793c9e4b2592c964b2592c964b2592c964b2591c8e472390c86432190c8643218fc7e3f1f8fc7e3f1f8fc7e3b1d8dc6e371b8dc6e371b8dc6e33198cc6633198bc5e2b158ac56271389c4e271389c4e231188c46231187c3e1f0f86c36170b85c2e130984c26130983c1e0f0783c1e0b0582c160b0582c16070381c0e03017fbfdfeff7fbfdfeff7fbfdfafd7ebf5fafd7ebf5fafd7ebf5fafd7dbedf6fb7dbedf6fb7dbedf6fb7cbe5f2f97bbddeef77bbddeef77abd5eaf57abd5eaf57abd5eaf57abd5eaf579bcde2f178bc5e2f178bc5e2f178bc5deef77bbddeef77bbddeef77bbddeef77bbddeef77bbddeef76bb5daed76bb5d6eb74ba5d2e974ba5cee773b9dcae572b95cae572b95c6e371b8dc6e371b8dc6e370b85c2e170b85c2e170b85c2e170b85c2e170b85bedf6fb7dbedf6fb7dbedf6fb7dbedf6fb7dbedf6fb7dbedf6fb7dbedf6eb75badd6db6db6db6db6db2d96cb65b2d96cb65aed76bb5daed76bb5daed76bb5daad56ab55aad569b4da6d368b45a2d168b45a2d168b45a2d168b459ecf67b3d9ecf66b359acd66b3596cb65b2d96cb65b2d96cb65b2d92c964b2592c963b1d8ec762b158ac562b1586c360b0582c15fafd7ebf5fafd7abd5eaf57abd5eaf57abd5eaf57abd5daed76bb5daed72b95cae56eb75badd6eb75aad566b359acd66b358ac562b158ac562b158ac562b158ac562b158ac562b158ac55eaf56ab55aad56ab55aad56ab55aad55aad56ab54aa552a954aa54ea753a9d4ea752a954aa552a954aa551a8d46a350a853e9f4fa7d3e9f4fa7d3e9f4fa7d3e9f4fa7d3a9d4ea753a9d4ea75369b4da6d32994ba5d2e974ba5d2e974ba5d2e974ba5d2e974aa552a954aa552a9549a4d269349a4d229148a451e8f47a3d1e8f47a3d1e8f47a3d1e8f47a3d1e8f47a3d1e8f47a3d1a8d46a351a8d46a351a8d46a351a8d46a351a8d45a2d168b45a2d168b44a25128944a25128944a250e8742a150a8541a0d068341a0d02813f9fcfe7f3f9fcfe7f3f9fcfe7f3f9fcfe7f3e9f4f67b3d9ecf67b3d9ecf67b3d9ecf2793c9e4f2793c9e4f2793b9dcea753a9d4e673389c4e271389c4e271389c4e271379bcde6f379bcda6d369b4da6d369b4da6d359acd66b359acd66b359acd66b359acd269349a4d269349a4d2693399cca6532994ca6532994ca653198cc6633198cc26130984c26130984be5f2f97cba5d2d96cb65b2c964b2592c964ae572b95cae572b95caa552a954aa552994ca6532994ca6532994ca6532994ca6532994ca6532994ca2512793c9e4f2793c9e4f2793c9e4f2793c9e4f26934964b2592c964b2592c964b2592c964b2592c964b249249249249248e472391c8e47229148a45229148a45229148a452190c86432190c86432190c82411f8fc7e3f1e8f4763b1d8ec72391c8e472391b8dc6e371b8dc6e371b8dc6e371b8dc6a351a8d46a351a8d46a351a8d46a351a8d46633198cc6633198cc6231188c46231188c46231188c45e2f178bc5e2f178bc5e2f168b45a2d168b45a2d168b45a2d158ac5229148a44e271389c4e27128944a25128944a25128944a25128944a251289446231188c4623108844221108843e1f0f87c3e1f0e8743a1d0e8743a1d0d86c361b0d86c361b0d86c32190b85c2e170b85c2e170b85c2e170a8542a150a8542a150a85426130884422110783c1e0f0783c1e0f0783c1e0f0783c1e0f0783c1e0f0783c1e0f06834160b0582c12090482412090381c0e070381c0e070381c0e070381c0e070381c0e07028140a05028140a050281406030180c060300803fdfeff7fbfdfefe7f3f9fcfd7ebf1f8fc7e3f1f8fb7dbedf6fa7d3e9f4fa7d3e9f4fa7d3e9f4fa7d3e5f2f97cbe1f0f87c3e1f0f87c3ddeef77bbd9ecf67b3d9ecf67b3d5eaf57abd5eaf47a3d1e8f379bcde6f379bc9e4f2793c9e4f2793c9e4f2793c5e2f178bc5e2f178bc1e0f0783c1e0f0783c1e0f0783bddeef77bbddeef77bbddeef77bb9dcee773b9dced76bb5daec763add6eb75ba9d4e974ba5d2e974ba5d2e974ba1d0e8743a1d0e8743a1d0e87439dcee773b9dcee673395cae572b91c8e472391c8e47238dc6e371b8dc6e271389c4e170b81c0e07037dbedf6fb7dbedf6fb7dbedf6fb7dbede6f379bcde6f379bcde6f375badd6eb75badd6eb75badd6eb75badd6eb75badc6e371b8dc6e371b8db6db6db6db6db69b4da6d369b4d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb61b0d86c361b0d76bb59acd66b359acd66b359acd66b355aad56ab51a8d369b4da6d269349a4d269345a2d068341a0d06833d9ecf67b399ccd66b359acd66b359acd66b359acd66b359acd66b3198cc6633198cc6633198cb65b2d96cb65b2d96cb65b2d96ca6532994ca6532592c86432190c86431d8ec763b1d8ec6633198cc562b158ac562b158ac562b158ac46231188c46231188c361b0d86c361b0984c26130984c160b0582c160b0582c160b0180c06030180c0602fd7ebf5fafd7ebf5fafd7ebe5f2f57abd5eaf57abd5eaf57abd5eaf57abd5eaf57abd5eaf57abc5e2f178bc5e2ed76bb5daed76ba5d2e974ba5d2e974b95cae572b95cae170b85c2e170b75badd6eb65b2d56ab55aad168b45a2d168b45a2d168b45a2d168b45a2d168b359acd66b359ac964b158ac562b158ac562b158ac160af57abd5eaf57abd5eaf57ab95cae572b95cad56ab158ac562b158ac562b158ab55aa954aa552a954a954aa552a8542a150a8542a150a8542a150a753a9d4ea753a994ca6532994ca6532954aa552a954aa45229148a45228d46a351a8944a25128944a25128944a25128944a150a8542a150a8140a050281409f4fa7d3e9e4f2793c9e4f2793c9d4ea753a9d4ea753a9d4ea71389c4e271389c4e26d369b4da69349a4d269349a4d269349a4d269349a4d269349a4d26532994ca6130974ba5d2e964b2592c964b2592c964b2592c964b2552a954aa51289349a4d269249249249249249249249249249249245229148a45229148a4522904823d1e8f47a391c8d46a351a8d46a351a8d46a31188b45a2d168b45a2d168b45a2d168a45229148a45229148a45225128944a25128944a25128944a25128844221108743a1d0e8743a1d0e86432190c8542a150a8542a1108844221108844220d068341a09048241209048140a05028140a010080402010080401fcfe7f3f9fcfe7f3f9fcfe7e3f1f8fc7e3f1f8fc7d3e9f4fa7d3e9f4fa7d3e9f0f87c3e1f0f87c3e1ecf67b3d9ecf67a3d1e8f4793c9e4f2793c9e4f2793c9e4f2783c1dcee773b9dcee763b1d8ec763b1d4ea753a9d0e873399cce673399cce673399c8e472391c8e472391c8e472391c4e270381c0e06f379bcde6f379b8dc6e371b8dc6d369b0d86c361b0d86b359acd66b359a8d46a351a8d46a351a8d469349a4d269349a0d0673399cce6733998cc6633198cc6532994ca6532994ca6532990c86432190c8633198cc6633198cc6633198cc6633198cc66331988c46130984c26130984c26130984c26030180c0603017cbe5f2f978bc5e2f178bc5e2f174ba5d2e970b85c2e170b85c2e16cb65b2d96cb65b2d96cb65b2d968b45a2d164b2582c160b0572b95cae572b95cae562b158ac562b154aa552a950a8542a150a85329948a45229148a45229148a45128940a05028140a05028140a04f2793c9e4f2793c9e4e271389c4d269349a4d269349a4c26130984c2612c964b25928944a2512894492492492492492090482412090482411c8e472391c8e46231188c452291088442211088442211088432190c8643219088442211088442211088442211088441209048240200fc7e3f1f8f87c3e1f0f87c3e1f0f87c3e1f0f87c3d1e8f47a3d1e8f47a3d1e8f0783b1d8ec763a1d0e8743a1d0e472381c0e070381c0dc6e371b8dc6e361b0d86c361b0d46a351a8d46a351a8d46a341a0cc6633198cc6632190c86431188c06030180bc5e2f178bc5e2f178bc5e2f178b85c2e170b85c2e170b85c2e170b45a2c160b0582b158a8542a150a8542a150a85429148a05028140a050271389c4e27138984c26130944a25128944a241209048241208c46221108844221108844221108442201008040201007c3e1f0f8783c1e0f0783c1e0f0783c1e0f0783c1d0e8743a1c0e06c361b0d86834190c86432180c06030180c06030170b85c2e170b8582c160b0542a150a8542a140a04c261309848241209048241108840201008040200f0783c1e0f078381c0e070341a0c06030180b0582c160b0582814090482412090482010080401c0e06030180c050281008040200c0602010040000
private def piTable (n : ℕ) := ((piTableData) >>> (9*n)) % 512

-- One witness for each index, packed in fixed-width fields.
private def firstData : ℕ := 0x302c59014430340511c1d00c0307c0305c050140325c0700c1704c0300c0500c050ac9d1b407014350340d00c0700d0d02c070f40d0140300c0307c05014032244f00c03014030140700c0302c1d0140300c0502c11014071b40300c0502c0d0341d00c11014030ac0302c0300c4300c050141700c0700c0500c110140304c0300c050340300c4302c030bc03034070140500c0700c1702c0500c0300c0502c110340307c1700c03014070341d00c11014030340700c7103407034050140300c030f42500c1100c0d04c030bcad014031240501405014b50341711c1700c0700c070bd0d0140300c0702c1d00c0325c0300c0502c0d25c0502c0507c0d00c0305c1100c070ac0302c030140700c0d01411014251b45900c050140700c0500c1704c0d0340300c0300c0704c0502c0300c4300c0d0140502c0725c0305c0300c031240500c030140d00c0505c050344f00c0511c1700c070340300c1100c4304c4914c0302c0d03411014350bc0304c03014030140700c050bc0300c0304c030141102c0307c1d00c1d00c07034077dc0307c491b40702cc500ed700c030bc0504c0700c0d0140502c2525c1d14c1d00c0d0340500c0302cb504c0300c0500c0704c0302c3501403034030140507c4f0f40300c0300c0700c0501405014030340719403014250340301403014030340d02c050140707c0300c050140d0ac050141102c8b00c0300c0502c4300c05014051c40300c0d00c1d0140704c0300c050140300c0500c0504c0300c0705c1701407034030140300c2503407014e300c2504c050bc0300c070ac0500c0302c033040300c050147f00c0329c0500c030340300c11014034cc031c4030342500c110140302c4900c030140300c070340d0bc1700c0303403014050340707c0314c050140700c1100c170140d0340500c1102c430341d0bc0500c0704c050145900c033c405254c500c0307c0700c1125c4f00c0302c3500c25034050140305c0704c050140505c7f04c0305c0300c2500c0711c030144900c0d00c0300c251b42502c030340304c0500c050140704c0500c170140303405014111b44f00c0305c03014070f4030bc03014070ac070141102c0304c0500c0502c0700c1111c170140300c0702c0500c43034033ec031b40d07c0300c5900c2504c03014030340300c0700c030140d00c0302cad05c070ac052541d0340304c0300c11014030f4050141700c0707c1d00c030140304c030142f02c0700c050140300c0300c056ec2f014070f40314c0500c030f41100c0302c970340500c0302c4304c07014050340300c2f01411034035ec1700c1100c030340500c0302cb500c0700c050144300c0301403014070340500c0507c0d04c0d00c110340700c07014030140d034050140300c8b00c0302c030346700c0300c050140704c0500c1705c0325c050141d02c0d0ac0702c0305c9d00c0502c0300c071b40714c1100c0304c05014050144900c0500d0104c0d0340705c1100c070340302c0500c4f00c0700c1100c0307c030bc1d00c0700c0514c0302c0304c0305c030140700c0302c71034031b40700c0500c031b403014030340d00c1114c0504c4900c0d0bc0300c0700c070140300c0304c07014110140704c0305c1700c0d0340500c110140304c0700c030340700c1101403034070f4030140500c0307c0500c3500c2500c07014050140304c0300c0500c07034030bc050bc433040300c0505c0707c1714c030140307c1111c0507c4f0ac0500c1707c0707c0302c590140300c2502c050340704c030140302c670ac1100c0307c0d00c0302c0300c2500c030140300c4907c0500c1100c0d07c0305c0302c030340700c050140300c05014050149d0341702c1d00c0700c0300c1102c4904c05014030340307c0700c1102c0300c0500c2f01425124031940500c0300c0300c1d00c030f40d1c41100c2507c0714c050144f0ac110140307c0700c0d0140300c4300c1100dc102c0d04c052541704c0300c0500c0304c0d0340300c0302c070340702c0300c0304c0302c050140725c0d00c1100c0300c0500c05014b500c0300c1700c0704c030bc0304c03034030142f02c0d07c49014050140300c0705c11014030340d00c17014250340302c0305c030340502c2f00c0325c030140504c0303407014c502c670340300c0300c250ac050140500c0d07c0500c110340307c1d00c050140300c0505c051940304c03014110148b04c070140500c0700c0700c1100c0307c0d0bc0304c0300c2505c110140d00c050140305c2503403254050340700c030141d00c030f40300c0500c4300c0702c110140300c030140500c8b00c07014030140300c031940502c0304c1d00c0500c070340702c0304c0d034030140302c0700c0d014050340725c0505c0500c0d07c050bc0300c430ac0500c030140300c0300c35014430340502c1700c4304c031c41102c0707c0300c0500c0307c070141702c03034050140302c250ac030140304c0700c0d00c0500c0304c0300c030140d0ac9d00c0502c0d0341100c0500c0700c050140314c431240700c1100c0704c0500c030140707c0502c0504c0300c0300c1700c0704c0502c0305c0d00c0302c050340704c030140302c0300c2500c170140d3940700c030ac070340311c1d0140307c0302c0502c0d0f4030141700c0700c07014030146700c0311c0500c0703407014170344307c0700c0502c034cc032240500c0307c0500c0302c0304c0500c0302c0700c030140500c0304c030141100c0d25c350141d0340d00c0502c0502c0d00c0300c350342504c030bc0300c030ac050142f00d5d07c0d00c0500c0312407014030140337c051c41100c0700c0319435014070340500c0500c0304c0314c0300c0303405014031944f0ac070bc0500c9704c050bc170ac0300c050141100c0307c0300c030340300c1105c1d0bc9700c110140300c0704c0502c030340700c0300ce30344f0f4030bc0500c0303405014110140304c0300c11034b504c0311c1700c0307c030141102c0d1b40d00c0500c0700c070140302c4900c0d0140300c0700c07014710140300c030141104c0304c0514c0500c2500c2500c1d014030ac0300c1700c8b04c1102c030344f00c0302c5900c0707c0500c030140700c0700c0302c0300c0302c0500c8b00c050140500c0704c0301411034433c40d00c0300c0300c1102c030140d5440d00c110bc07034110140301403034052240500c031b40505c1100c030f40700c0307c0d0340300c050142500c0302c0300c0700c0500c1d00c0304c170140502c0d0340700c050140d00c0300c0301407034050141700c433940300c1102c033c403014110140300c0500c17194b500c0300c2f0342507c07224170140304c0702c0500c0304c0500c0502c070ac1d0140302c0300c0d02c0500c2500c053ecef00c251240300c0502c0707c0300c1d014030340500c030140d03407014050344300c03014030140300c050bc050140307c0505c0302c2500c071c40302c030340302c1700c070340301405014070340300c0500c25394030140300c0707c2f0140304c490ac0500c0300c2500c03014050340304c0d00c1d0140d1b40300c1704c030342f00c031946700c0d00c0300c4f04c030140300c0300c0700c1d00c0704c0300c030140d00c0502c3504c03034070140300c97034030bc052cc0d00c0302c1105c0304c05014110146700c0500c030140300c0502c030342500c0702c1704c0700c1102c050140d04c050140300c0d00c4302c030144f0ac030140300c070ac051940304c0303403014110140307c0300c1700c0300c1100c170140d04c030140300c2500c03224030340704c07014c500c033c41d0140300c0700c0700c110140300c03194050342500c0d02c0300c0304c0502c0500c0707c0314c0300c4307c0502c110140d00c07014170142500c07014030140700c0300c0500c0304c050140500c03034113ec0302c8b00c0300c030142504c0302c030140700c070141102c0304c0500c030140d00c0500c1d0140300c0300c0500c971b40302c03034070340d05c0500c0304c0d05c0500c030ac05014c502c0304c0302c030140704c0302c1d00c0300c0300c0500c074cc050140302c0707c0700c050bc030ac070140307c2500c050bc1d00c0300c0500c1d0140707c0500c1700c0d00c0500c1102c030340500c0302c0704c030141700c0300c050bcfb0140707c0500c0300c0700c070140502c4f0340311c0500c0700c030140300c0304c0300c0502c073940300c110340300c0505c030140300c0500c1102c0700c050140304c070340302c1d0140304c0300c0300c030f40500c111b40d00c0d00c0300c0704c030140300c0300c2f0bc1d02c0307c0500c1d02c251240500c1d0140303403014030ac070340d014050ac070341100c2f00c030f40d14c0300c0300c0700c030140300c0302c1101407034033ec0500c0d0340500cc500c031b4031c40300c250341100c050140304c03014030342500c0511c030142500c0301459034070f40500c0500c0700c1102c0302c0304c0300c0300c4f0340d02c0500c2500c0302c0500c031b40d00c1100c030340500c030140300c0705c0500c4f00c0702c0304c0304c0300c0502c0707c030140302c0300c05014030140d00c070140300c0703405014050140300c0300c05014070f40300c0300c070340502c0302c0d00c0300c0302c4300c0302c17034030ac0500cc50142504c0300c0502c0300c0500c0504c0300c0500c2f00c070f4030143500c0d04c030141100c0704c030bc0300c070340500c03014030340300c030140700c0502c0500c0300c0500c0500c0304c030140302c0d00c2500c0307c030ac0305c0500c2500c07194170140700c03014050140304c0300c050140300c0505c0302c0d0340300c0300c0707c030140300c0700c0302c0500c031b41d00c110140300c05014030140300c0700c0500c07034030140300c030340500c5900c0704c4905c0300c0300c050140502c030340500c0300c0700c0301403014030340302c0500c0304c0300c0300c430340500c0502c0d00c0300c030140700c03014030140300c0500c1100c0304c0500c030140300c0702c050140300c0300c0300c070340302c0300c0700c0300c0500c0304c030140300c0300c0500c030140300c0300c0300c0000000
private def first (n : ℕ) := (firstData >>> (10*n)) % 1024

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

private def largeModulus : ℕ := 35247176223640345395051690739023104736736703234354950197965834251240160329651266778709346754310075105367659260051616052791131632263027977031930778011676526793993930490743481238173243828773844781591313101779519115899106972310407457235379846455477556962243810152202139700630685971688967862786352044699659936519084170792369724681678094878881312775764739160859463386593295676144365061704258688351365495645512440734102898844087986506118765514728540604248448006628400917411715567235634057962277682426765593148278961582356139370189136664035728703428867543493793005628749396248567811316258358965197191040000
set_option maxRecDepth 8000 in
private theorem cover : ∀ q : Fin 1394, 2 ≤ q.val → largeModulus % q.val = 0 := by decide +kernel

private def primeTest (p : ℕ) : Bool :=
  if p ≤ 1393 then decide p.Prime else decide (p ≤ 1942543 ∧ Nat.gcd p largeModulus = 1)

private theorem primeTest_sound {p : ℕ} (h : primeTest p = true) : p.Prime := by
  unfold primeTest at h
  split at h
  · exact of_decide_eq_true h
  · obtain ⟨hb,hg⟩ := of_decide_eq_true h
    by_contra hn
    have hs := Nat.minFac_sq_le_self (by omega : 0 < p) hn
    have hm := Nat.minFac_prime (by omega : p ≠ 1)
    have hsmall : p.minFac < 1394 := by
      by_contra! hh
      have hh' := Nat.mul_self_le_mul_self hh
      nlinarith
    have hd := Nat.dvd_of_mod_eq_zero (cover ⟨p.minFac,hsmall⟩ hm.two_le)
    have hx := Nat.dvd_gcd (Nat.minFac_dvd p) hd
    rw [hg] at hx
    exact hm.ne_one (Nat.dvd_one.mp hx)

private abbrev Check (n : ℕ) :=
  piTable n = (if n = 0 then 0 else piTable (n-1) + (if n.Prime then 1 else 0)) ∧
  (2 < n → let p := first n
           p.Prime ∧ p ≤ n ∧ (2*piTable p + 2*(n%2) - 1).Prime ∧
           primeTest (p*n-(1+n%2)) = true)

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
private theorem check0 {n : ℕ} (l : 0 ≤ n) (h : n < 48) : Check n :=
  within (b := 0) (k := 48) (by decide +kernel) l h
private theorem check48 {n : ℕ} (l : 48 ≤ n) (h : n < 96) : Check n :=
  within (b := 48) (k := 48) (by decide +kernel) l h
private theorem check96 {n : ℕ} (l : 96 ≤ n) (h : n < 144) : Check n :=
  within (b := 96) (k := 48) (by decide +kernel) l h
private theorem check144 {n : ℕ} (l : 144 ≤ n) (h : n < 192) : Check n :=
  within (b := 144) (k := 48) (by decide +kernel) l h
private theorem check192 {n : ℕ} (l : 192 ≤ n) (h : n < 240) : Check n :=
  within (b := 192) (k := 48) (by decide +kernel) l h
private theorem check240 {n : ℕ} (l : 240 ≤ n) (h : n < 288) : Check n :=
  within (b := 240) (k := 48) (by decide +kernel) l h
private theorem check288 {n : ℕ} (l : 288 ≤ n) (h : n < 336) : Check n :=
  within (b := 288) (k := 48) (by decide +kernel) l h
private theorem check336 {n : ℕ} (l : 336 ≤ n) (h : n < 384) : Check n :=
  within (b := 336) (k := 48) (by decide +kernel) l h
private theorem check384 {n : ℕ} (l : 384 ≤ n) (h : n < 432) : Check n :=
  within (b := 384) (k := 48) (by decide +kernel) l h
private theorem check432 {n : ℕ} (l : 432 ≤ n) (h : n < 480) : Check n :=
  within (b := 432) (k := 48) (by decide +kernel) l h
private theorem check480 {n : ℕ} (l : 480 ≤ n) (h : n < 528) : Check n :=
  within (b := 480) (k := 48) (by decide +kernel) l h
private theorem check528 {n : ℕ} (l : 528 ≤ n) (h : n < 576) : Check n :=
  within (b := 528) (k := 48) (by decide +kernel) l h
private theorem check576 {n : ℕ} (l : 576 ≤ n) (h : n < 624) : Check n :=
  within (b := 576) (k := 48) (by decide +kernel) l h
private theorem check624 {n : ℕ} (l : 624 ≤ n) (h : n < 672) : Check n :=
  within (b := 624) (k := 48) (by decide +kernel) l h
private theorem check672 {n : ℕ} (l : 672 ≤ n) (h : n < 720) : Check n :=
  within (b := 672) (k := 48) (by decide +kernel) l h
private theorem check720 {n : ℕ} (l : 720 ≤ n) (h : n < 768) : Check n :=
  within (b := 720) (k := 48) (by decide +kernel) l h
private theorem check768 {n : ℕ} (l : 768 ≤ n) (h : n < 816) : Check n :=
  within (b := 768) (k := 48) (by decide +kernel) l h
private theorem check816 {n : ℕ} (l : 816 ≤ n) (h : n < 864) : Check n :=
  within (b := 816) (k := 48) (by decide +kernel) l h
private theorem check864 {n : ℕ} (l : 864 ≤ n) (h : n < 912) : Check n :=
  within (b := 864) (k := 48) (by decide +kernel) l h
private theorem check912 {n : ℕ} (l : 912 ≤ n) (h : n < 960) : Check n :=
  within (b := 912) (k := 48) (by decide +kernel) l h
private theorem check960 {n : ℕ} (l : 960 ≤ n) (h : n < 1008) : Check n :=
  within (b := 960) (k := 48) (by decide +kernel) l h
private theorem check1008 {n : ℕ} (l : 1008 ≤ n) (h : n < 1056) : Check n :=
  within (b := 1008) (k := 48) (by decide +kernel) l h
private theorem check1056 {n : ℕ} (l : 1056 ≤ n) (h : n < 1104) : Check n :=
  within (b := 1056) (k := 48) (by decide +kernel) l h
private theorem check1104 {n : ℕ} (l : 1104 ≤ n) (h : n < 1152) : Check n :=
  within (b := 1104) (k := 48) (by decide +kernel) l h
private theorem check1152 {n : ℕ} (l : 1152 ≤ n) (h : n < 1200) : Check n :=
  within (b := 1152) (k := 48) (by decide +kernel) l h
private theorem check1200 {n : ℕ} (l : 1200 ≤ n) (h : n < 1248) : Check n :=
  within (b := 1200) (k := 48) (by decide +kernel) l h
private theorem check1248 {n : ℕ} (l : 1248 ≤ n) (h : n < 1296) : Check n :=
  within (b := 1248) (k := 48) (by decide +kernel) l h
private theorem check1296 {n : ℕ} (l : 1296 ≤ n) (h : n < 1344) : Check n :=
  within (b := 1296) (k := 48) (by decide +kernel) l h
private theorem check1344 {n : ℕ} (l : 1344 ≤ n) (h : n < 1392) : Check n :=
  within (b := 1344) (k := 48) (by decide +kernel) l h
private theorem check1392 {n : ℕ} (l : 1392 ≤ n) (h : n < 1440) : Check n :=
  within (b := 1392) (k := 48) (by decide +kernel) l h
private theorem check1440 {n : ℕ} (l : 1440 ≤ n) (h : n < 1488) : Check n :=
  within (b := 1440) (k := 48) (by decide +kernel) l h
private theorem check1488 {n : ℕ} (l : 1488 ≤ n) (h : n < 1536) : Check n :=
  within (b := 1488) (k := 48) (by decide +kernel) l h
private theorem check1536 {n : ℕ} (l : 1536 ≤ n) (h : n < 1584) : Check n :=
  within (b := 1536) (k := 48) (by decide +kernel) l h
private theorem check1584 {n : ℕ} (l : 1584 ≤ n) (h : n < 1632) : Check n :=
  within (b := 1584) (k := 48) (by decide +kernel) l h
private theorem check1632 {n : ℕ} (l : 1632 ≤ n) (h : n < 1680) : Check n :=
  within (b := 1632) (k := 48) (by decide +kernel) l h
private theorem check1680 {n : ℕ} (l : 1680 ≤ n) (h : n < 1728) : Check n :=
  within (b := 1680) (k := 48) (by decide +kernel) l h
private theorem check1728 {n : ℕ} (l : 1728 ≤ n) (h : n < 1776) : Check n :=
  within (b := 1728) (k := 48) (by decide +kernel) l h
private theorem check1776 {n : ℕ} (l : 1776 ≤ n) (h : n < 1824) : Check n :=
  within (b := 1776) (k := 48) (by decide +kernel) l h
private theorem check1824 {n : ℕ} (l : 1824 ≤ n) (h : n < 1872) : Check n :=
  within (b := 1824) (k := 48) (by decide +kernel) l h
private theorem check1872 {n : ℕ} (l : 1872 ≤ n) (h : n < 1920) : Check n :=
  within (b := 1872) (k := 48) (by decide +kernel) l h
private theorem check1920 {n : ℕ} (l : 1920 ≤ n) (h : n < 1968) : Check n :=
  within (b := 1920) (k := 48) (by decide +kernel) l h
private theorem check1968 {n : ℕ} (l : 1968 ≤ n) (h : n < 2016) : Check n :=
  within (b := 1968) (k := 48) (by decide +kernel) l h
private theorem check2016 {n : ℕ} (l : 2016 ≤ n) (h : n < 2064) : Check n :=
  within (b := 2016) (k := 48) (by decide +kernel) l h
private theorem check2064 {n : ℕ} (l : 2064 ≤ n) (h : n < 2112) : Check n :=
  within (b := 2064) (k := 48) (by decide +kernel) l h
private theorem check2112 {n : ℕ} (l : 2112 ≤ n) (h : n < 2160) : Check n :=
  within (b := 2112) (k := 48) (by decide +kernel) l h
private theorem check2160 {n : ℕ} (l : 2160 ≤ n) (h : n < 2208) : Check n :=
  within (b := 2160) (k := 48) (by decide +kernel) l h
private theorem check2208 {n : ℕ} (l : 2208 ≤ n) (h : n < 2256) : Check n :=
  within (b := 2208) (k := 48) (by decide +kernel) l h
private theorem check2256 {n : ℕ} (l : 2256 ≤ n) (h : n < 2304) : Check n :=
  within (b := 2256) (k := 48) (by decide +kernel) l h
private theorem check2304 {n : ℕ} (l : 2304 ≤ n) (h : n < 2352) : Check n :=
  within (b := 2304) (k := 48) (by decide +kernel) l h
private theorem check2352 {n : ℕ} (l : 2352 ≤ n) (h : n < 2400) : Check n :=
  within (b := 2352) (k := 48) (by decide +kernel) l h
private theorem check2400 {n : ℕ} (l : 2400 ≤ n) (h : n < 2448) : Check n :=
  within (b := 2400) (k := 48) (by decide +kernel) l h
private theorem check2448 {n : ℕ} (l : 2448 ≤ n) (h : n < 2496) : Check n :=
  within (b := 2448) (k := 48) (by decide +kernel) l h
private theorem check2496 {n : ℕ} (l : 2496 ≤ n) (h : n < 2544) : Check n :=
  within (b := 2496) (k := 48) (by decide +kernel) l h
private theorem check2544 {n : ℕ} (l : 2544 ≤ n) (h : n < 2592) : Check n :=
  within (b := 2544) (k := 48) (by decide +kernel) l h
private theorem check2592 {n : ℕ} (l : 2592 ≤ n) (h : n < 2640) : Check n :=
  within (b := 2592) (k := 48) (by decide +kernel) l h
private theorem check2640 {n : ℕ} (l : 2640 ≤ n) (h : n < 2688) : Check n :=
  within (b := 2640) (k := 48) (by decide +kernel) l h
private theorem check2688 {n : ℕ} (l : 2688 ≤ n) (h : n < 2736) : Check n :=
  within (b := 2688) (k := 48) (by decide +kernel) l h
private theorem check2736 {n : ℕ} (l : 2736 ≤ n) (h : n < 2784) : Check n :=
  within (b := 2736) (k := 48) (by decide +kernel) l h
private theorem check2784 {n : ℕ} (l : 2784 ≤ n) (h : n < 2832) : Check n :=
  within (b := 2784) (k := 48) (by decide +kernel) l h
private theorem check2832 {n : ℕ} (l : 2832 ≤ n) (h : n < 2880) : Check n :=
  within (b := 2832) (k := 48) (by decide +kernel) l h
private theorem check2880 {n : ℕ} (l : 2880 ≤ n) (h : n < 2928) : Check n :=
  within (b := 2880) (k := 48) (by decide +kernel) l h
private theorem check2928 {n : ℕ} (l : 2928 ≤ n) (h : n < 2976) : Check n :=
  within (b := 2928) (k := 48) (by decide +kernel) l h
private theorem check2976 {n : ℕ} (l : 2976 ≤ n) (h : n < 3001) : Check n :=
  within (b := 2976) (k := 25) (by decide +kernel) l h
private theorem checked (n : ℕ) (hn : n ≤ 3000) : Check n := by
  by_cases h1488 : n < 1488
  · by_cases h720 : n < 720
    · by_cases h336 : n < 336
      · by_cases h144 : n < 144
        · by_cases h48 : n < 48
          · exact check0 (by omega) (by omega)
          · by_cases h96 : n < 96
            · exact check48 (by omega) (by omega)
            · exact check96 (by omega) (by omega)
        · by_cases h240 : n < 240
          · by_cases h192 : n < 192
            · exact check144 (by omega) (by omega)
            · exact check192 (by omega) (by omega)
          · by_cases h288 : n < 288
            · exact check240 (by omega) (by omega)
            · exact check288 (by omega) (by omega)
      · by_cases h528 : n < 528
        · by_cases h432 : n < 432
          · by_cases h384 : n < 384
            · exact check336 (by omega) (by omega)
            · exact check384 (by omega) (by omega)
          · by_cases h480 : n < 480
            · exact check432 (by omega) (by omega)
            · exact check480 (by omega) (by omega)
        · by_cases h624 : n < 624
          · by_cases h576 : n < 576
            · exact check528 (by omega) (by omega)
            · exact check576 (by omega) (by omega)
          · by_cases h672 : n < 672
            · exact check624 (by omega) (by omega)
            · exact check672 (by omega) (by omega)
    · by_cases h1104 : n < 1104
      · by_cases h912 : n < 912
        · by_cases h816 : n < 816
          · by_cases h768 : n < 768
            · exact check720 (by omega) (by omega)
            · exact check768 (by omega) (by omega)
          · by_cases h864 : n < 864
            · exact check816 (by omega) (by omega)
            · exact check864 (by omega) (by omega)
        · by_cases h1008 : n < 1008
          · by_cases h960 : n < 960
            · exact check912 (by omega) (by omega)
            · exact check960 (by omega) (by omega)
          · by_cases h1056 : n < 1056
            · exact check1008 (by omega) (by omega)
            · exact check1056 (by omega) (by omega)
      · by_cases h1296 : n < 1296
        · by_cases h1200 : n < 1200
          · by_cases h1152 : n < 1152
            · exact check1104 (by omega) (by omega)
            · exact check1152 (by omega) (by omega)
          · by_cases h1248 : n < 1248
            · exact check1200 (by omega) (by omega)
            · exact check1248 (by omega) (by omega)
        · by_cases h1392 : n < 1392
          · by_cases h1344 : n < 1344
            · exact check1296 (by omega) (by omega)
            · exact check1344 (by omega) (by omega)
          · by_cases h1440 : n < 1440
            · exact check1392 (by omega) (by omega)
            · exact check1440 (by omega) (by omega)
  · by_cases h2256 : n < 2256
    · by_cases h1872 : n < 1872
      · by_cases h1680 : n < 1680
        · by_cases h1584 : n < 1584
          · by_cases h1536 : n < 1536
            · exact check1488 (by omega) (by omega)
            · exact check1536 (by omega) (by omega)
          · by_cases h1632 : n < 1632
            · exact check1584 (by omega) (by omega)
            · exact check1632 (by omega) (by omega)
        · by_cases h1776 : n < 1776
          · by_cases h1728 : n < 1728
            · exact check1680 (by omega) (by omega)
            · exact check1728 (by omega) (by omega)
          · by_cases h1824 : n < 1824
            · exact check1776 (by omega) (by omega)
            · exact check1824 (by omega) (by omega)
      · by_cases h2064 : n < 2064
        · by_cases h1968 : n < 1968
          · by_cases h1920 : n < 1920
            · exact check1872 (by omega) (by omega)
            · exact check1920 (by omega) (by omega)
          · by_cases h2016 : n < 2016
            · exact check1968 (by omega) (by omega)
            · exact check2016 (by omega) (by omega)
        · by_cases h2160 : n < 2160
          · by_cases h2112 : n < 2112
            · exact check2064 (by omega) (by omega)
            · exact check2112 (by omega) (by omega)
          · by_cases h2208 : n < 2208
            · exact check2160 (by omega) (by omega)
            · exact check2208 (by omega) (by omega)
    · by_cases h2640 : n < 2640
      · by_cases h2448 : n < 2448
        · by_cases h2352 : n < 2352
          · by_cases h2304 : n < 2304
            · exact check2256 (by omega) (by omega)
            · exact check2304 (by omega) (by omega)
          · by_cases h2400 : n < 2400
            · exact check2352 (by omega) (by omega)
            · exact check2400 (by omega) (by omega)
        · by_cases h2544 : n < 2544
          · by_cases h2496 : n < 2496
            · exact check2448 (by omega) (by omega)
            · exact check2496 (by omega) (by omega)
          · by_cases h2592 : n < 2592
            · exact check2544 (by omega) (by omega)
            · exact check2592 (by omega) (by omega)
      · by_cases h2832 : n < 2832
        · by_cases h2736 : n < 2736
          · by_cases h2688 : n < 2688
            · exact check2640 (by omega) (by omega)
            · exact check2688 (by omega) (by omega)
          · by_cases h2784 : n < 2784
            · exact check2736 (by omega) (by omega)
            · exact check2784 (by omega) (by omega)
        · by_cases h2928 : n < 2928
          · by_cases h2880 : n < 2880
            · exact check2832 (by omega) (by omega)
            · exact check2880 (by omega) (by omega)
          · by_cases h2976 : n < 2976
            · exact check2928 (by omega) (by omega)
            · exact check2976 (by omega) (by omega)

private theorem table_eq (n : ℕ) (hn : n ≤ 3000) : n.primeCounting = piTable n := by
  induction n with
  | zero => decide +kernel
  | succ n ih =>
    have hr := (checked (n+1) hn).1
    simp only [Nat.add_one_ne_zero, if_false, Nat.add_sub_cancel] at hr
    change Nat.count Nat.Prime ((n+1)+1) = _
    rw [Nat.count_succ]
    change n.primeCounting + (if (n+1).Prime then 1 else 0) = _
    rw [ih (by omega)]
    by_cases hp : (n+1).Prime <;> simpa only [hp, if_true, if_false] using hr.symm

theorem solution : OMA.R_oeis_a238643_R1.H1 := by
  intro n hn htop
  let p := first n
  obtain ⟨hp, hle, hleft, hright⟩ := (checked n htop).2 hn
  have hle' : p ≤ n := hle
  unfold a
  apply (Set.ncard_pos ?_).2
  · refine ⟨p, hp, hle, ?_, primeTest_sound hright⟩
    rw [table_eq p (by omega)]
    exact hleft
  · apply (Finset.range (n+1)).finite_toSet.subset
    intro v hv
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le hv.2.1)

end PrimeCountWitness
theorem OMA.solution : OMA.R_oeis_a238643_R1.H1 := PrimeCountWitness.solution
