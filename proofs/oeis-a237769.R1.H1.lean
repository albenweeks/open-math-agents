import OMAReductions.R_oeis_a237769_R1
import Mathlib
open OMA.S_oeis_a237769
namespace PrimeCountWitness

private def piTableData : ℕ := 0x1aed76b75badd6eb75badd6eb75badd6eb75badd6eb75badd6eb75badd6eb75badd6eb359abd5eaf57abd5eab55aad56ab55a9d4ea753a8d46a351a8d46a351a8d46a351a8d469f4fa7d3e9f4fa7d3e9f4fa7d3e9b4da6d369b4da6d369b4da5d2e974ba5d2e974ba4d269349a4d268f47a3d1e8f47a2d168b45a2d168b45a2d168743a1d0e8743a1d0e8341a0d068341a0d068341a0d068341a0d0683419fcfe7f3f9ecf67b3d9ecf6773b9dcee773b9dcee73399cce673399bcde6f379acd66b359acd66b359acd66b359acd6673399cce673399cce673399cce673399cce633197cbe5f2f96cb65b2d96cb6572b94ca6532994ca6532994ca6532993c9e4f2793c9e4f2793c9e4b2592c964b2592c964b2592c964b2591c8e472390c86432190c8643218fc7e3f1f8fc7e3f1f8fc7e3b1d8dc6e371b8dc6e371b8dc6e33198cc6633198bc5e2b158ac56271389c4e271389c4e231188c46231187c3e1f0f86c36170b85c2e130984c26130983c1e0f0783c1e0b0582c160b0582c16070381c0e03017fbfdfeff7fbfdfeff7fbfdfafd7ebf5fafd7ebf5fafd7ebf5fafd7dbedf6fb7dbedf6fb7dbedf6fb7cbe5f2f97bbddeef77bbddeef77abd5eaf57abd5eaf57abd5eaf57abd5eaf579bcde2f178bc5e2f178bc5e2f178bc5deef77bbddeef77bbddeef77bbddeef77bbddeef77bbddeef76bb5daed76bb5d6eb74ba5d2e974ba5cee773b9dcae572b95cae572b95c6e371b8dc6e371b8dc6e370b85c2e170b85c2e170b85c2e170b85c2e170b85bedf6fb7dbedf6fb7dbedf6fb7dbedf6fb7dbedf6fb7dbedf6fb7dbedf6eb75badd6db6db6db6db6db2d96cb65b2d96cb65aed76bb5daed76bb5daed76bb5daad56ab55aad569b4da6d368b45a2d168b45a2d168b45a2d168b459ecf67b3d9ecf66b359acd66b3596cb65b2d96cb65b2d96cb65b2d92c964b2592c963b1d8ec762b158ac562b1586c360b0582c15fafd7ebf5fafd7abd5eaf57abd5eaf57abd5eaf57abd5daed76bb5daed72b95cae56eb75badd6eb75aad566b359acd66b358ac562b158ac562b158ac562b158ac562b158ac562b158ac55eaf56ab55aad56ab55aad56ab55aad55aad56ab54aa552a954aa54ea753a9d4ea752a954aa552a954aa551a8d46a350a853e9f4fa7d3e9f4fa7d3e9f4fa7d3e9f4fa7d3a9d4ea753a9d4ea75369b4da6d32994ba5d2e974ba5d2e974ba5d2e974ba5d2e974aa552a954aa552a9549a4d269349a4d229148a451e8f47a3d1e8f47a3d1e8f47a3d1e8f47a3d1e8f47a3d1e8f47a3d1a8d46a351a8d46a351a8d46a351a8d46a351a8d45a2d168b45a2d168b44a25128944a25128944a250e8742a150a8541a0d068341a0d02813f9fcfe7f3f9fcfe7f3f9fcfe7f3f9fcfe7f3e9f4f67b3d9ecf67b3d9ecf67b3d9ecf2793c9e4f2793c9e4f2793b9dcea753a9d4e673389c4e271389c4e271389c4e271379bcde6f379bcda6d369b4da6d369b4da6d359acd66b359acd66b359acd66b359acd269349a4d269349a4d2693399cca6532994ca6532994ca653198cc6633198cc26130984c26130984be5f2f97cba5d2d96cb65b2c964b2592c964ae572b95cae572b95caa552a954aa552994ca6532994ca6532994ca6532994ca6532994ca6532994ca2512793c9e4f2793c9e4f2793c9e4f2793c9e4f26934964b2592c964b2592c964b2592c964b2592c964b249249249249248e472391c8e47229148a45229148a45229148a452190c86432190c86432190c82411f8fc7e3f1e8f4763b1d8ec72391c8e472391b8dc6e371b8dc6e371b8dc6e371b8dc6a351a8d46a351a8d46a351a8d46a351a8d46633198cc6633198cc6231188c46231188c46231188c45e2f178bc5e2f178bc5e2f168b45a2d168b45a2d168b45a2d158ac5229148a44e271389c4e27128944a25128944a25128944a25128944a251289446231188c4623108844221108843e1f0f87c3e1f0e8743a1d0e8743a1d0d86c361b0d86c361b0d86c32190b85c2e170b85c2e170b85c2e170a8542a150a8542a150a85426130884422110783c1e0f0783c1e0f0783c1e0f0783c1e0f0783c1e0f0783c1e0f06834160b0582c12090482412090381c0e070381c0e070381c0e070381c0e070381c0e07028140a05028140a050281406030180c060300803fdfeff7fbfdfefe7f3f9fcfd7ebf1f8fc7e3f1f8fb7dbedf6fa7d3e9f4fa7d3e9f4fa7d3e9f4fa7d3e5f2f97cbe1f0f87c3e1f0f87c3ddeef77bbd9ecf67b3d9ecf67b3d5eaf57abd5eaf47a3d1e8f379bcde6f379bc9e4f2793c9e4f2793c9e4f2793c5e2f178bc5e2f178bc1e0f0783c1e0f0783c1e0f0783bddeef77bbddeef77bbddeef77bb9dcee773b9dced76bb5daec763add6eb75ba9d4e974ba5d2e974ba5d2e974ba1d0e8743a1d0e8743a1d0e87439dcee773b9dcee673395cae572b91c8e472391c8e47238dc6e371b8dc6e271389c4e170b81c0e07037dbedf6fb7dbedf6fb7dbedf6fb7dbede6f379bcde6f379bcde6f375badd6eb75badd6eb75badd6eb75badd6eb75badc6e371b8dc6e371b8db6db6db6db6db69b4da6d369b4d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb61b0d86c361b0d76bb59acd66b359acd66b359acd66b355aad56ab51a8d369b4da6d269349a4d269345a2d068341a0d06833d9ecf67b399ccd66b359acd66b359acd66b359acd66b359acd66b3198cc6633198cc6633198cb65b2d96cb65b2d96cb65b2d96ca6532994ca6532592c86432190c86431d8ec763b1d8ec6633198cc562b158ac562b158ac562b158ac46231188c46231188c361b0d86c361b0984c26130984c160b0582c160b0582c160b0180c06030180c0602fd7ebf5fafd7ebf5fafd7ebe5f2f57abd5eaf57abd5eaf57abd5eaf57abd5eaf57abd5eaf57abc5e2f178bc5e2ed76bb5daed76ba5d2e974ba5d2e974b95cae572b95cae170b85c2e170b75badd6eb65b2d56ab55aad168b45a2d168b45a2d168b45a2d168b45a2d168b359acd66b359ac964b158ac562b158ac562b158ac160af57abd5eaf57abd5eaf57ab95cae572b95cad56ab158ac562b158ac562b158ab55aa954aa552a954a954aa552a8542a150a8542a150a8542a150a753a9d4ea753a994ca6532994ca6532954aa552a954aa45229148a45228d46a351a8944a25128944a25128944a25128944a150a8542a150a8140a050281409f4fa7d3e9e4f2793c9e4f2793c9d4ea753a9d4ea753a9d4ea71389c4e271389c4e26d369b4da69349a4d269349a4d269349a4d269349a4d269349a4d26532994ca6130974ba5d2e964b2592c964b2592c964b2592c964b2552a954aa51289349a4d269249249249249249249249249249249245229148a45229148a4522904823d1e8f47a391c8d46a351a8d46a351a8d46a31188b45a2d168b45a2d168b45a2d168a45229148a45229148a45225128944a25128944a25128944a25128844221108743a1d0e8743a1d0e86432190c8542a150a8542a1108844221108844220d068341a09048241209048140a05028140a010080402010080401fcfe7f3f9fcfe7f3f9fcfe7e3f1f8fc7e3f1f8fc7d3e9f4fa7d3e9f4fa7d3e9f0f87c3e1f0f87c3e1ecf67b3d9ecf67a3d1e8f4793c9e4f2793c9e4f2793c9e4f2783c1dcee773b9dcee763b1d8ec763b1d4ea753a9d0e873399cce673399cce673399c8e472391c8e472391c8e472391c4e270381c0e06f379bcde6f379b8dc6e371b8dc6d369b0d86c361b0d86b359acd66b359a8d46a351a8d46a351a8d469349a4d269349a0d0673399cce6733998cc6633198cc6532994ca6532994ca6532990c86432190c8633198cc6633198cc6633198cc6633198cc66331988c46130984c26130984c26130984c26030180c0603017cbe5f2f978bc5e2f178bc5e2f174ba5d2e970b85c2e170b85c2e16cb65b2d96cb65b2d96cb65b2d968b45a2d164b2582c160b0572b95cae572b95cae562b158ac562b154aa552a950a8542a150a85329948a45229148a45229148a45128940a05028140a05028140a04f2793c9e4f2793c9e4e271389c4d269349a4d269349a4c26130984c2612c964b25928944a2512894492492492492492090482412090482411c8e472391c8e46231188c452291088442211088442211088432190c8643219088442211088442211088442211088441209048240200fc7e3f1f8f87c3e1f0f87c3e1f0f87c3e1f0f87c3d1e8f47a3d1e8f47a3d1e8f0783b1d8ec763a1d0e8743a1d0e472381c0e070381c0dc6e371b8dc6e361b0d86c361b0d46a351a8d46a351a8d46a341a0cc6633198cc6632190c86431188c06030180bc5e2f178bc5e2f178bc5e2f178b85c2e170b85c2e170b85c2e170b45a2c160b0582b158a8542a150a8542a150a85429148a05028140a050271389c4e27138984c26130944a25128944a241209048241208c46221108844221108844221108442201008040201007c3e1f0f8783c1e0f0783c1e0f0783c1e0f0783c1d0e8743a1c0e06c361b0d86834190c86432180c06030180c06030170b85c2e170b8582c160b0542a150a8542a140a04c261309848241209048241108840201008040200f0783c1e0f078381c0e070341a0c06030180b0582c160b0582814090482412090482010080401c0e06030180c050281008040200c0602010040000
private def piTable (n : ℕ) := ((piTableData) >>> (9*n)) % 512

private def firstData : ℕ := 0x61e5f9716459164591645914c5314c5313c4f13c4f13c4f1244911c4711c4710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c02008020080200a2dcdf37cd735cd73588e2388e23cd7358761d8761dca729ca729ca729ca729ca729c771dc771d82e0b8260982609c4f13c4f13c4f13c4f137f5fd7f5fdfc7f17ddf77ddf77cdf37cdf3c0701c07017adeb7adeb79de779de7bd6f5bbeef77ddf77ddfbbeefb9ee7b9ee7b8ee374dd374dd373dcf735cd735cd725c9725c9b5ed7b5ed7705c1705c1b3ecf6edbb6edbb6ddb76ddb7b16c56c5b16bdaf6bdafaf6bdaf6bdaf6bd695a568da368da3aceb3aaeabaaeab6659966599a96a5a86a164591645916358d6358da86a1a56956158561585a4e935fd7f5fd7f5ed7b5ed7ba1e875d5755d575a06815bd6f5bd6fa06819de7759d6759d679de7758561585615755d56d5b56d5b996659966599665545515455197e5f52d4b52d4b95e5795e579465194651946514f53d4f53d4e5394dd374dd374cd334cd33906418ee3b8e6398e6398e63949525495258ce338b62d8b62d46d1b4651946519455154551588e2343d0f4350d4350d8761d41d0741d07c0701405014050182e0b3ecfb3ecfb8260982609826093c4f13bcef3bcef7f5fd3a4e93a4e9394e538ce338ce337cdf37cdf7adeb79de779de779de734cd334cd377ddf77ddf77ddf77ddf31cc7314c5314c5304c12fcbf2fcbf725c9725c9725c92d4b52ccb32ccb3705c12b4ad2b4ad6ddb729ca729ca728ca328ca36bdaf2749d2749d6bdaf25c97254952549568da368da368da322c8b22489224896659920c8320c831fc7f1fc7f6358d6358d6158561585615851c4711c4711b46d1ac6b1ac6b19c67194651946518461184615bd6f5bd6f164591645959d6714c5314c5313c4f13c4f56d5b1244911c4711c4710c4310c43545510f43d0ec3b0ec3b52d4b0d4350d4358b62d0bc2f0bc2f0ac2b0a4290a42909425094254cd3307c1f0741d0741d8761d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c02008020090d4350d4350d41d0741d0741d074050140501405013ecfb3ecfb3ecfb3ecfb3ecfb3c4f13bcef3bcef3bcef3a4e93a4e9394e538ce338ce337cdf37cdf37cdf37cdf37cdf37cdf34cd334cd334cd334cd334cd334cd331cc7314c5314c5304c12fcbf2fcbf2fcbf2fcbf2fcbf2d4b52ccb32ccb32ccb32b4ad2b4ad2b4ad29ca729ca728ca328ca328ca32749d2749d2749d25c97254952549525495254952549522c8b22489224892248920c8320c831fc7f1fc7f1fc7f1fc7f1fc7f1fc7f5755d1c4711c4711b46d1ac6b1ac6b19c6719465194651846118461184611846116459164591645914c5314c5313c4f13c4f13c4f1244911c4711c4710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c020080200802008020080200802008e337cdf37cdf37cdf37cdf37cdf37cdf34cd334cd334cd334cd334cd334cd331cc7314c5314c5304c12fcbf2fcbf2fcbf2fcbf2fcbf2d4b52ccb32ccb32ccb32b4ad2b4ad2b4ad29ca729ca728ca328ca328ca32749d2749d2749d25c97254952549525495254952549522c8b22489224892248920c8320c831fc7f1fc7f1fc7f1fc7f1fc7f1fc7f1fc7f1c4711c4711b46d1ac6b1ac6b19c6719465194651846118461184611846116459164591645914c5314c5313c4f13c4f13c4f1244911c4711c4710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c0200802008020080200802008020080200802008611846116459164591645914c5314c5313c4f13c4f13c4f1244911c4711c4710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c02008020080200802008df34cd334cd334cd334cd334cd334cd331cc7314c5314c5304c12fcbf2fcbf2fcbf2fcbf2fcbf2d4b52ccb32ccb32ccb32b4ad2b4ad2b4ad29ca729ca728ca328ca328ca32749d2749d2749d25c97254952549525495254952549522c8b22489224892248920c8320c831fc7f1fc7f1fc7f1fc7f1fc7f1fc7f2fcbf1c4711c4711b46d1ac6b1ac6b19c6719465194651846118461184611846116459164591645914c5314c5313c4f13c4f13c4f1244911c4711c4710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c0200802008020080200802008020084310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c02008020080200802008e337cdf37cdf4350d41d0741d0741d0734cd334cd3405013ecfb3ecfb3ecfb31cc7314c5314c5304c12fcbf2fcbf3a4e93a4e9394e52d4b52ccb32ccb337cdf2b4ad2b4ad4cd3329ca729ca728ca328ca334cd32749d2749d31cc725c9725495254952fcbf2fcbf2fcbf22c8b22489224892ccb320c8320c831fc7f1fc7f2b4ad29ca729ca728ca328ca31c4711c4711b46d1ac6b1ac6b19c671946519465184611846122c8b22489164591645920c8314c5314c5313c4f13c4f1fc7f1244911c4711c4710c4310c431b46d0f43d0ec3b0ec3b194650d4350d435184610bc2f0bc2f0ac2b0a4290a429094250942513c4f07c1f0741d0741d11c4705c1705c1704c1304411044110340d02c0b02c0b01c070140500c02008020082f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c020080200802008020084f13c4f13c4f1244911c4711c4710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c020080200802008020080200802008020080200802008c5304c12fcbf2fcbf2fcbf2fcbf2fcbf2d4b52ccb32ccb32ccb32b4ad2b4ad2b4ad29ca729ca728ca328ca328ca32749d2749d2749d25c97254952549525495254952549522c8b22489224892248920c8320c831fc7f1fc7f1fc7f1fc7f1fc7f1fc7f1fc7f1c4711c4711b46d1ac6b1ac6b19c6719465194651846118461184611846116459164591645914c5314c5313c4f13c4f13c4f1244911c4711c4710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c020080200802008020080200802008020084710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c0200802008020080200802008bf2fcbf2fcbf37cdf37cdf2d4b52ccb32ccb32ccb32b4ad2b4ad2b4ad29ca729ca728ca328ca328ca32749d2749d2749d25c972549525495254952ccb32ccb322c8b22489224892248920c8320c831fc7f1fc7f1fc7f2749d2749d2749d25c971c4711c4711b46d1ac6b1ac6b19c6719465194651846118461184611fc7f16459164591645914c5314c5313c4f13c4f13c4f1244911c4711c4710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c0200802008020082507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c020080200802008c12fcbf2fcbf2fcbf2fcbf59d672d4b52ccb32ccb32ccb32b4ad2b4ad2b4ad29ca729ca728ca328ca328ca32749d2749d2749d25c97254952549525495254954f53d22c8b22489224892248920c8320c831fc7f1fc7f1fc7f1fc7f59d674952531cc71c4711c4711b46d1ac6b1ac6b19c6719465194651846118461184611846116459164591645914c5314c5313c4f13c4f13c4f1244911c4711c4710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c020080200802008020084f2b4ad29ca71244911c4728ca310c432749d2749d0f43d0ec3b25495254950d43525495254950bc2f224890ac2b0a42920c83094251fc7f1fc7f07c1f0741d1fc7f2d4b505c171c47104c13044111ac6b0340d02c0b1946501c070140500c02008611846116459164591645914c5314c5313c4f13c4f13c4f1244911c4711c4710c4310c4310c430f43d0ec3b0ec3b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c02008020080200802008020083b0ec3b0d4350d4350d4350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c02008020080200802008020080200802008350bc2f0bc2f0ac2b0a4290a42909425094250942507c1f0741d0741d0741d05c1705c1704c1304411044110340d02c0b02c0b01c070140500c0200802008020081705c1704c1304411044110340d02c0b02c0b01c070140500c02008020081705c1704c1304411044110340d02c0b02c0b01c070140500c02008020080500c02008020080000000000000000000000
private def first (n : ℕ) := (firstData >>> (10*n)) % 1024

private def secondData : ℕ := 0x28d742e8543a8750ea1d41a83502a0540a810a614dc5b8b716e2d3ba770921242484908e11e34c698d31a535a6b07a0f41e83d4ca99532a656e2dc52fa5f4be97db6b6d05e0bc1582b0560ac148294a294528a516b6d6c0f81f03e07daab556aad55aab5502e05c0981302604c0881101a0340680d01602c0380700a00c0180300600d16b3b676ced9bb3766ecdd9ab3566acd59bb37656cad94b29656cad95b2b656cad95b2b81302603c0780f01d8eb1d41682d8eb1d63ac75fdbfb7f6fedfdbfb626c4d89b137eafd582b0560ac1580b01602c0582b0560ac157caf95f2be57aaf55eabd57caf95eabd577aef5debbdebbd75debbd77aef5ceb9d71ae35c6b8d6eadd39e73d6eadd5aeb5d6bad75bab75e3bc759eb3d67acf772ee567acf59eb3d62ac558ab15d6bad58ab14d89b157aaf5d4ba9742e85d0ba1566accd29a5566acdcbb97566acd59ab3556aad52aa5556aad52aa5542a8550aa1542a8550aa1716e2dc5b8b526a4d49a9352aa5546a8d51aa3546a8d50ea1d46a8d506a0d40a81506a0d40a81502a0541a83502a053ba774ee9ddadb5b4ee9dd3ba774d69acae95d4d29a534a694d29a534a694be97d2fa5f4ca9952ca594ae95d2ca594b29652ba574ae95d2ba5749692d25a4b49692c9c93949692d20a4148290594b294829051da3b4768ed1da3b4668cd19a334728e519a334668cd16a2d23646d16a2d44688d11a23626c4d0ea1d21e43d0ea1d602c050ea1d43a87582b055f2be57caf95eabd504a0941282505a0b41682d05a0b412824788f13fa7f571ae33ee7dcfb9f73e67cc728e53e67ccf99f33d67acf99f33d67acf59eb3d67acf39e73be77cf39e758ab1562ac558ab14ef9df18e31ce99d339e73c608c139a734e69cd39a734e69cd3927245a8b538270555aab3766ecdd9bb3766ecdb9b736e6dcd89b135e6bcd89b135e6bcd79af3626c4d29a512e25cd19a334a694d29a534a694cc99911622ccc999502a04c8991322644c698d31a634c8991322644c698d31a63535a6b2fe5fcbf97f2f65ec3686d2f65ecba9750ce19cba9752de5bcb796f2ea5d52ba572ce59cb39674a2944b09612c2584ae95d2b656cae95d2b656c248492b656ca89512a25451ca3929652c1e83d29652d19a3329652ca594b4668cc9e93d27a4f49c9390560ac9b9372664cc9993326e4dc9993303e07c99933502a049292524a4949292502604c9292523646c0680d2324648a91500e01c0280300600c8690f21e43c8790f21a4348690d21a4348390720e41c8390720240480901202404ef9df3be77c7d8fb1e23c4788f11e23c4778ef1de3bc748e91ca394728e51c638c718e31c638c718e3382704e09c1382704dd9bb3766ecdb9b736e6dcdb9b73626c4638c718e31c628c5182304608c1182304608c11823045f8bf16a2d45a8b516a2d4598b31662cc598b315a2b4568ad14e29c538a714e29c518a314628c518a313a2744b89712e25c4b89712e25c4b89712a2544588b11622c4588b1122244488910620c4188310620c418832c2584b09612c2584ad95b2b656c388710da1b43686d0d61ac338670ce19c328650ca194328650ca194308610c2184a594b0b21642c8590a614c298530a614c2784f0921242484908e11c2384708e11c2184307a0f41e83d07a0f41d83b0760ec1d83b06a0d41a83505e0bc1582b0560ac148290520a41482904a0940f81f03e07c0f81f03a0740e81d02e05c0981302604c0881101a0340680d01602c0380700a00c0180300600c0180300600c018031c6394718e31c638c718e31c638c718e31c638c6f8df1be37c9c93926e4dc9b9372664cc698d318e31c638c718a314608c1182304608c1182304608c117e2fc5a8b516a2d45a8b51662cc598b31662cc568ad15a2b4538a714e29c538a714628c518a314628c4e89d12e25c4b89712e25c4b89712e25c4a89511622c4588b11622c448891122244188310620c4188310620c4188310620c6f8df0fe1fc6f8df0e21c43686d0da1b43586b0ce19c338670ca194328650ca194328650c2184308610c21842c8590b2164298530a614c2985309e13c248490921242384708e11c2384708610c1e83d07a0f41e83d0760ec1d83b0760ec1a83506a0d41782f0560ac1582b0520a4148290520a41282503e07c0f81f03e07c0e81d03a0740b81702604c098130220440680d01a0340580b00e01c0280300600c0180300600c0180300600c0180300600c3093726e4dc999332664cc999330b2164999330a614c2985324a4942784f0921242484908e11c238472324642184307a0f41e83d07a0f41d83b21a4348690d06a0d48390705e0bc1582b0560ac148290520a47d8fb04a0940f81f03e07c0f81f03a074778ef02e05c0981302604c0881101a0340680d01602c0380700a00c0180300600c018031be494929254668cc8d91b2324648c91922a4548a91518e31c638c718a314608c1182304608c1182304608c117e2fc5a8b516a2d45a8b51662cc598b31662cc568ad15a2b4538a714e29c538a714628c518a314628c4e89d12e25c4b89712e25c4b89712e25c4a89511622c4588b11622c448891122244188310620c4188310620c628c5182304608c117e2fc5f8bf0e21c43686d0da1b43586b0ce19c338670ca194328650ca194328650c21843086114628c2c8590b2164298530a614c2985309e13c248490921242384708e11c2384708610c1e83d07a0f41e83d0760ec1d83b0760ec1a83506a0d41782f0560ac1582b0520a4148290520a41282503e07c0f81f03e07c0e81d03a0740b81702604c098130220440680d01a0340580b00e01c0280300600c0180300600c0180300600c2184708e11c9292508610c1e83d07a0f41e83d0760ec8c9192324641a83522a4541782f0560ac1582b0520a41482920e41c1282503e07c0f81f03e07c0e81d1f63ec0b81702604c098130220440680d01a0340580b00e01c0280300600c0180300600c7190f21a4348690d21e43c8690d2b656cad95b202404809012a2544809012a2544a594b1f63ec638c71e23c4778ef182304778ef1de3bc9e93d1d23a4718e316a2d46f8df1c638c6f8df1be37c9b9372664cc698d31a634c698d324a4949292524a4948d91b18a3144b897182304608c1182304608c117e2fc4588b16a2d45a8b51662cc598b315a2b4568ad202404568ad1f63ec538a714e29c518a313a2744e89d0da1b44b89712a2543386712a2544a8951c638c6f8df11622c448891122244488910620c3f87f0fe1fc3f87f1a634c698d3092124638c70e21c4388710e21c43586b07a0f4338670ce19c328650c2184328650c2184308610b21641582b0b2164298530a614c2985309e13c0f81f0921242484908e11c2184308610c0981307a0f41d83b01a0341d83b06a0d40380700a00c0180305e20c1782f0560ac1582b0520a4148290fe1fc1282503e07c0f81f03e07c0e81d0d61ac0b81702604c098130220440680d01a0340580b00e01c0280300600c0180300600c278530a614c2985309e13c248490921242384708e11c2384708610c1e83d07a0f41e83d0760ec1d83b0760ec1a83506a0d41782f0560ac1582b0520a4148290520a41282503e07c0f81f03e07c0e81d03a0740b81702604c098130220440680d01a0340580b00e01c0280300600c0180300600c0180300600c0180300600c0180318a31c628c5182304608c1182304608c11823045f8bf16a2d45a8b516a2d4598b31662cc598b315a2b4568ad14e29c538a714e29c518a314628c518a313a2744b89712e25c4b89712e25c4b89712a2544588b11622c4588b1122244488910620c4188310620c4188310620c628c518a314608c117e2fc388710da1b43686d0d61ac338670ce19c328650ca194328650ca194308610c2184308610b21642c8590a614c298530a614c2784f0921242484908e11c2384708e11c2184307a0f41e83d07a0f41d83b0760ec1d83b06a0d41a83505e0bc1582b0560ac148290520a41482904a0940f81f03e07c0f81f03a0740e81d02e05c0981302604c0881101a0340680d01602c0380700a00c0180300600c0180300600c0180300600c2384908e11c2384708e11c2184307a0f41e83d07a0f41d83b0760ec7d8fb06a0d41a83505e0bc1582b0560ac148290520a41482904a0940f81f03e07c0f81f03a0740e81d02e05c0981302604c0881101a0340680d01602c0380700a00c0180300600c0180300600c5f8c11823046f8df34668cd19a334668c5a8b516a2d4698d31a634c698d3322644c899131a634538a718a314628c51823045f8bf17e2fc5f8bf12e25c4b89716a2d45a8b516a2d4598b311622c4588b15a2b4538a714e29c4188314628c518a32c2584b09612ba574ad95b12a2544a8950e21c43686d0da1b43586b0ce19c338670ca1944188310620c418830fe1fc3f87f27a4f49e93d2724e4298530e21c4388710da1b424849092124238470ca194328650c21841e83d07a0f4929250b21642c8590b2164298530a614c1782f0560ac1582b0520a42384708e11c2184303e07c0f81f07a0f41d83b0760ec0b81702604c098130220440680d01a0340580b00e01c0280300600c0180304a394718e303e07c0f81f1be37c6f8df1be37c0b81702604c098130220440680d01a0340580b00e01c0280300600c01803182314608c1182304608c121a434b796f2ce59c5a8b516a2d45a8b51662ccad95b2b656c568ad2b656c538a714e29ca895114628c778ef29652c4e89d12e25c4b89712e25c718e32fe5fc6f8df11622c4588b11622c448892664cc4188310620c999332de5bcb796f2ce59c9292518a314929250e21c43686d0da1b43586b0ce19c338670ca1943286521a4348690d15a2b48390720e41c2c859202404298530a614c7d8fb09e13c248490921242384708e11c778ef08610c1e83d07a0f41e83d0760ec718e31c638c1a8351be37c1782f0560ac1582b0520a4148291a634c1282503e07c0f81f03e07c0e81d18a3140b81702604c098130220440680d01a0340580b00e01c0280300600c0180300600c278ad1d23a4568ad14e29c518a314e29c518a314628c518a313a2744b89712e25c4b89712a2544b8971a634c4588b11622c448891122244488910620c4188310620c3f87f0fe1fc5f8bf17e2fc598b31662cc388710da1b43686d0d61ac338670ce19c328650c2184308030c21944e89d0c21844b89712a2542c8590b2164298530a614c2985309e13c248490921242384708e11c2384708610c1e83d07a0f41e83d0760ec1d83b0e21c41a83506a0d41782f0560ac1582b0520a4148290520a41282503e07c0f81f03e07c0e81d03a0740b81702604c098130220440680d01a0340580b00e01c0280300600c0180300600c018030760f41e83d0760ec1d83b0760ec1a83506a0d41782f0560ac1582b0520a4148290520a41282503e07c0f81f03e07c0e81d03a0740b81702604c098130220440680d01a0340580b00e01c0280300600c0180300600c0180300600c0180306a1942484908e11c1782f0560ac1582b0520a41e83d0760ec1d83b03e07c0f81f06a0d42484905e0bc0b81702604c098130220440680d01a0340580b00e01c0280300600c0180302e0bc1782f0560ac098130520a41282501a0341482903e07c0380700a00c0180302e0740e81d02604c0981302e05c0981301a0340881101a0340380700a00c0180300a01c0280300600c010000000000000000000000000
private def second (n : ℕ) := (secondData >>> (11*n)) % 2048


-- Below 55^2 primality above 55 is equivalent to coprimality with 55!.
private def modulus : ℕ := 12696403353658275925965100847566516959580321051449436762275840000000000000
private theorem modulus_eq : Nat.factorial 55 = modulus := by decide +kernel
private theorem prime_iff_gcd {n : ℕ} (hlo : 55 < n) (hhi : n < 3025) :
    n.Prime ↔ n.gcd modulus = 1 := by
  constructor
  · intro hp
    rw [← modulus_eq]
    exact hp.coprime_factorial_of_lt hlo
  · intro hg
    by_contra hn
    have hs := Nat.minFac_sq_le_self (by omega : 0 < n) hn
    have hm := Nat.minFac_prime (by omega : n ≠ 1)
    have hl : n.minFac ≤ 55 := by
      by_contra! hh
      have := Nat.mul_self_le_mul_self hh
      nlinarith
    have hd := Nat.dvd_factorial hm.pos hl
    rw [modulus_eq] at hd
    have hx := Nat.dvd_gcd (Nat.minFac_dvd n) hd
    rw [hg] at hx
    exact hm.ne_one (Nat.dvd_one.mp hx)

private def fastPrime (n : ℕ) : Decidable n.Prime :=
  if h : 55 < n ∧ n < 3025 then decidable_of_iff (n.gcd modulus = 1) (prime_iff_gcd h.1 h.2).symm
  else inferInstance
section
local instance (priority := high) (n : ℕ) : Decidable n.Prime := fastPrime n

private abbrev E : Finset ℕ := {9,34,35}
private abbrev Test (n p : ℕ) := p.Prime ∧ p < n ∧ (piTable (n-p)-1).Prime ∧ (piTable (n-p)+1).Prime
private abbrev Check (n : ℕ) :=
  piTable n = (if n = 0 then 0 else piTable (n-1) + (if n.Prime then 1 else 0)) ∧
  (8 < n → Test n (first n) ∧ Test n (second n) ∧ (first n ≠ second n ∨ n ∈ E))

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

private theorem sound {n p : ℕ} (hn : n ≤ 3000) (hp : Test n p) : P n p := by
  exact ⟨hp.1, hp.2.1, by rw [table_eq (n-p) (by omega)]; exact hp.2.2⟩

theorem solution : OMA.R_oeis_a237769_R1.H1 := by
  intro n hn htop
  by_cases h4 : 8 < n
  · obtain ⟨h₁,h₂,hal⟩ := (checked n htop).2 h4
    have hp := sound htop h₁
    have hq := sound htop h₂
    have hf : {p : ℕ | P n p}.Finite :=
      (Finset.range n).finite_toSet.subset (fun p h => Finset.mem_range.mpr h.2.1)
    refine ⟨fun _ => (Set.ncard_pos hf).2 ⟨first n, hp⟩, fun hcard => ?_⟩
    rcases hal with hne | he
    · have hs : ({first n, second n} : Set ℕ) ⊆ {p : ℕ | P n p} := by
        intro p h
        rcases (show p = first n ∨ p = second n by simpa using h) with rfl | rfl
        · exact hp
        · exact hq
      have hle := Set.ncard_le_ncard hs hf
      rw [Set.ncard_pair hne] at hle
      change {p | P n p}.ncard = 1 at hcard
      omega
    · exact he
  · have hem : {p : ℕ | P n p} = ∅ := by
      ext p
      simp only [Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
      rintro ⟨hp, hpn, hpi⟩
      have hsmall : ∀ j : Fin 7, ¬ ((j.val.primeCounting-1).Prime ∧ (j.val.primeCounting+1).Prime) := by decide +kernel
      exact hsmall ⟨n-p, by have := hp.two_le; omega⟩ hpi
    simp [a, hem, h4]

end PrimeCountWitness
theorem OMA.solution : OMA.R_oeis_a237769_R1.H1 := PrimeCountWitness.solution
