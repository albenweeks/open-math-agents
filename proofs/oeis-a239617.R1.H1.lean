import OMAReductions.R_oeis_a239617_R1
import Mathlib
open OMA.S_oeis_a239617
namespace PrimeCountWitness

private def piTableData : ℕ := 0x1aed76b75badd6eb75badd6eb75badd6eb75badd6eb75badd6eb75badd6eb75badd6eb359abd5eaf57abd5eab55aad56ab55a9d4ea753a8d46a351a8d46a351a8d46a351a8d469f4fa7d3e9f4fa7d3e9f4fa7d3e9b4da6d369b4da6d369b4da5d2e974ba5d2e974ba4d269349a4d268f47a3d1e8f47a2d168b45a2d168b45a2d168743a1d0e8743a1d0e8341a0d068341a0d068341a0d068341a0d0683419fcfe7f3f9ecf67b3d9ecf6773b9dcee773b9dcee73399cce673399bcde6f379acd66b359acd66b359acd66b359acd6673399cce673399cce673399cce673399cce633197cbe5f2f96cb65b2d96cb6572b94ca6532994ca6532994ca6532993c9e4f2793c9e4f2793c9e4b2592c964b2592c964b2592c964b2591c8e472390c86432190c8643218fc7e3f1f8fc7e3f1f8fc7e3b1d8dc6e371b8dc6e371b8dc6e33198cc6633198bc5e2b158ac56271389c4e271389c4e231188c46231187c3e1f0f86c36170b85c2e130984c26130983c1e0f0783c1e0b0582c160b0582c16070381c0e03017fbfdfeff7fbfdfeff7fbfdfafd7ebf5fafd7ebf5fafd7ebf5fafd7dbedf6fb7dbedf6fb7dbedf6fb7cbe5f2f97bbddeef77bbddeef77abd5eaf57abd5eaf57abd5eaf57abd5eaf579bcde2f178bc5e2f178bc5e2f178bc5deef77bbddeef77bbddeef77bbddeef77bbddeef77bbddeef76bb5daed76bb5d6eb74ba5d2e974ba5cee773b9dcae572b95cae572b95c6e371b8dc6e371b8dc6e370b85c2e170b85c2e170b85c2e170b85c2e170b85bedf6fb7dbedf6fb7dbedf6fb7dbedf6fb7dbedf6fb7dbedf6fb7dbedf6eb75badd6db6db6db6db6db2d96cb65b2d96cb65aed76bb5daed76bb5daed76bb5daad56ab55aad569b4da6d368b45a2d168b45a2d168b45a2d168b459ecf67b3d9ecf66b359acd66b3596cb65b2d96cb65b2d96cb65b2d92c964b2592c963b1d8ec762b158ac562b1586c360b0582c15fafd7ebf5fafd7abd5eaf57abd5eaf57abd5eaf57abd5daed76bb5daed72b95cae56eb75badd6eb75aad566b359acd66b358ac562b158ac562b158ac562b158ac562b158ac562b158ac55eaf56ab55aad56ab55aad56ab55aad55aad56ab54aa552a954aa54ea753a9d4ea752a954aa552a954aa551a8d46a350a853e9f4fa7d3e9f4fa7d3e9f4fa7d3e9f4fa7d3a9d4ea753a9d4ea75369b4da6d32994ba5d2e974ba5d2e974ba5d2e974ba5d2e974aa552a954aa552a9549a4d269349a4d229148a451e8f47a3d1e8f47a3d1e8f47a3d1e8f47a3d1e8f47a3d1e8f47a3d1a8d46a351a8d46a351a8d46a351a8d46a351a8d45a2d168b45a2d168b44a25128944a25128944a250e8742a150a8541a0d068341a0d02813f9fcfe7f3f9fcfe7f3f9fcfe7f3f9fcfe7f3e9f4f67b3d9ecf67b3d9ecf67b3d9ecf2793c9e4f2793c9e4f2793b9dcea753a9d4e673389c4e271389c4e271389c4e271379bcde6f379bcda6d369b4da6d369b4da6d359acd66b359acd66b359acd66b359acd269349a4d269349a4d2693399cca6532994ca6532994ca653198cc6633198cc26130984c26130984be5f2f97cba5d2d96cb65b2c964b2592c964ae572b95cae572b95caa552a954aa552994ca6532994ca6532994ca6532994ca6532994ca6532994ca2512793c9e4f2793c9e4f2793c9e4f2793c9e4f26934964b2592c964b2592c964b2592c964b2592c964b249249249249248e472391c8e47229148a45229148a45229148a452190c86432190c86432190c82411f8fc7e3f1e8f4763b1d8ec72391c8e472391b8dc6e371b8dc6e371b8dc6e371b8dc6a351a8d46a351a8d46a351a8d46a351a8d46633198cc6633198cc6231188c46231188c46231188c45e2f178bc5e2f178bc5e2f168b45a2d168b45a2d168b45a2d158ac5229148a44e271389c4e27128944a25128944a25128944a25128944a251289446231188c4623108844221108843e1f0f87c3e1f0e8743a1d0e8743a1d0d86c361b0d86c361b0d86c32190b85c2e170b85c2e170b85c2e170a8542a150a8542a150a85426130884422110783c1e0f0783c1e0f0783c1e0f0783c1e0f0783c1e0f0783c1e0f06834160b0582c12090482412090381c0e070381c0e070381c0e070381c0e070381c0e07028140a05028140a050281406030180c060300803fdfeff7fbfdfefe7f3f9fcfd7ebf1f8fc7e3f1f8fb7dbedf6fa7d3e9f4fa7d3e9f4fa7d3e9f4fa7d3e5f2f97cbe1f0f87c3e1f0f87c3ddeef77bbd9ecf67b3d9ecf67b3d5eaf57abd5eaf47a3d1e8f379bcde6f379bc9e4f2793c9e4f2793c9e4f2793c5e2f178bc5e2f178bc1e0f0783c1e0f0783c1e0f0783bddeef77bbddeef77bbddeef77bb9dcee773b9dced76bb5daec763add6eb75ba9d4e974ba5d2e974ba5d2e974ba1d0e8743a1d0e8743a1d0e87439dcee773b9dcee673395cae572b91c8e472391c8e47238dc6e371b8dc6e271389c4e170b81c0e07037dbedf6fb7dbedf6fb7dbedf6fb7dbede6f379bcde6f379bcde6f375badd6eb75badd6eb75badd6eb75badd6eb75badc6e371b8dc6e371b8db6db6db6db6db69b4da6d369b4d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb65b2d96cb61b0d86c361b0d76bb59acd66b359acd66b359acd66b355aad56ab51a8d369b4da6d269349a4d269345a2d068341a0d06833d9ecf67b399ccd66b359acd66b359acd66b359acd66b359acd66b3198cc6633198cc6633198cb65b2d96cb65b2d96cb65b2d96ca6532994ca6532592c86432190c86431d8ec763b1d8ec6633198cc562b158ac562b158ac562b158ac46231188c46231188c361b0d86c361b0984c26130984c160b0582c160b0582c160b0180c06030180c0602fd7ebf5fafd7ebf5fafd7ebe5f2f57abd5eaf57abd5eaf57abd5eaf57abd5eaf57abd5eaf57abc5e2f178bc5e2ed76bb5daed76ba5d2e974ba5d2e974b95cae572b95cae170b85c2e170b75badd6eb65b2d56ab55aad168b45a2d168b45a2d168b45a2d168b45a2d168b359acd66b359ac964b158ac562b158ac562b158ac160af57abd5eaf57abd5eaf57ab95cae572b95cad56ab158ac562b158ac562b158ab55aa954aa552a954a954aa552a8542a150a8542a150a8542a150a753a9d4ea753a994ca6532994ca6532954aa552a954aa45229148a45228d46a351a8944a25128944a25128944a25128944a150a8542a150a8140a050281409f4fa7d3e9e4f2793c9e4f2793c9d4ea753a9d4ea753a9d4ea71389c4e271389c4e26d369b4da69349a4d269349a4d269349a4d269349a4d269349a4d26532994ca6130974ba5d2e964b2592c964b2592c964b2592c964b2552a954aa51289349a4d269249249249249249249249249249249245229148a45229148a4522904823d1e8f47a391c8d46a351a8d46a351a8d46a31188b45a2d168b45a2d168b45a2d168a45229148a45229148a45225128944a25128944a25128944a25128844221108743a1d0e8743a1d0e86432190c8542a150a8542a1108844221108844220d068341a09048241209048140a05028140a010080402010080401fcfe7f3f9fcfe7f3f9fcfe7e3f1f8fc7e3f1f8fc7d3e9f4fa7d3e9f4fa7d3e9f0f87c3e1f0f87c3e1ecf67b3d9ecf67a3d1e8f4793c9e4f2793c9e4f2793c9e4f2783c1dcee773b9dcee763b1d8ec763b1d4ea753a9d0e873399cce673399cce673399c8e472391c8e472391c8e472391c4e270381c0e06f379bcde6f379b8dc6e371b8dc6d369b0d86c361b0d86b359acd66b359a8d46a351a8d46a351a8d469349a4d269349a0d0673399cce6733998cc6633198cc6532994ca6532994ca6532990c86432190c8633198cc6633198cc6633198cc6633198cc66331988c46130984c26130984c26130984c26030180c0603017cbe5f2f978bc5e2f178bc5e2f174ba5d2e970b85c2e170b85c2e16cb65b2d96cb65b2d96cb65b2d968b45a2d164b2582c160b0572b95cae572b95cae562b158ac562b154aa552a950a8542a150a85329948a45229148a45229148a45128940a05028140a05028140a04f2793c9e4f2793c9e4e271389c4d269349a4d269349a4c26130984c2612c964b25928944a2512894492492492492492090482412090482411c8e472391c8e46231188c452291088442211088442211088432190c8643219088442211088442211088442211088441209048240200fc7e3f1f8f87c3e1f0f87c3e1f0f87c3e1f0f87c3d1e8f47a3d1e8f47a3d1e8f0783b1d8ec763a1d0e8743a1d0e472381c0e070381c0dc6e371b8dc6e361b0d86c361b0d46a351a8d46a351a8d46a341a0cc6633198cc6632190c86431188c06030180bc5e2f178bc5e2f178bc5e2f178b85c2e170b85c2e170b85c2e170b45a2c160b0582b158a8542a150a8542a150a85429148a05028140a050271389c4e27138984c26130944a25128944a241209048241208c46221108844221108844221108442201008040201007c3e1f0f8783c1e0f0783c1e0f0783c1e0f0783c1d0e8743a1c0e06c361b0d86834190c86432180c06030180c06030170b85c2e170b8582c160b0542a150a8542a140a04c261309848241209048241108840201008040200f0783c1e0f078381c0e070341a0c06030180b0582c160b0582814090482412090482010080401c0e06030180c050281008040200c0602010040000
private def piTable (n : ℕ) := ((piTableData) >>> (9*n)) % 512

-- One witness for each index, packed in fixed-width fields.
private def firstData : ℕ := 0xd02c4901c0b10c070ec1f0ec35184171ac6707c6b0340b05c0707c3507c0d02c4301c831240d02c0d01c3501c1f05c430d41710c0d02c1f01c0b10c0705c1f07c350340b02c0701c170340b02c0701c0b0340705c0702c0b01c0702c0d01c6b01c170ec0d02c1701c0b05c070340b07c0702c4301c0b07c0705c0d02c3b01c0d02c0d01c8301c4320c1f10c3b07c170d41f05c170340b1ac0702c0b01c070d40707c171843505c1f0340b10c0702c1f01c170340b0d4070340b034070ec0702c1701c1f5fc1f0340b07c0705c0d02c0b01c0702c0701d0701c0b02c0701c351243b1ac0d02c3b01c3b0d44307d7f1843505c1f0d46b19c0d02c1f01c170340b0ec070340b034070ec0702c3501c0b0ec0707c3507c3505c1f05c6b10c0d02c0d01c3501c0b02c0701c171240d02c0d01c0b01c0705c4305c1710c0d02c0d01c0b01c0702c1f01c3b07c170d41f05c170340b0ec0702c0b01c070d40702c1701c170d40d02c0b01c0705c0702c1701c0d02c7f01c0b5ec0702c4901c0b10c070d46707c6b07c3505d7b05c3b5ec0d02c0d01c1701c490d4430340b664070ec0d02c1701c1f05c610340b6640702c1f01c0b1240705c4310c170340b02c0701c0b124071ac430340b1240741c1f07c1707c1705c490340b0340702c0701d0701c170ec1f0ec350340b20c0710c170340b0d4070340b07c0705c0d02c6b01c0d02c0d01c1701c3505c430340b19c0702c6101c3507c430ec1f05c3507c170d40d02c6b01c0b05c0702c6b01c0b02c0701c1719c0d02c4901c0b034075fc0705c3b10c3505c0d02c3b01c0d02c4301c3507c0d02c6101c1707c1f1ac0d02c0b01c0705c0d02c0b01c0702c0d01c8301c0b0ec0702c1701c1705c1f0340b0340702c0701c350340b05c0702c1701c0d02ff101c0b0340702c0701c3b07c0d02c4301c350340b20c0702c1701c1f1ac490340b10c0705c1f0340b1240702c4301c3b0340b0d4070d48307c3b0ec4305c3510c1f0d40d02c1701c1720c1f0340b0340705c0707c170340b02c0701c0b0340702c0701c3b01c3b0d47f05c3b1fc3505c0d02c8301c0d02c1f01c1707c170ec610340b034070ec0702c0b01c0705c4307d0710c0d02c4901c3b10c0d02c6101c1707c0d02c1f01c0b07c0720c0d02c1701c0b05c0702c0b01c0702c0d01c0b01c070ec4920c350340b1ac0705c6b07c177ac0d02c8301c0b05c0702c3501c0d02c1f01c6b10c170ec0d02c3501c0b05c070d46b0340b02c0701c3b07c1f05c1f05c1707c0d02c0d01c0b01c070ec0702c1701c1f0d4430340b664071ac0d02c0b01c0705c7f07c1707c0d02c1f01c0b19c0702c0d01c3b01c0b0d40705c1719c1f7040d02c0b01c070d4430340b79c0705c490340b10c0702c4901c1707c350d41f0340b5ec071ac0d02c1701c0b1ac070340b07c0741c0d02c0b01c070d40d02c3501c3b0ec1f0d43519c170ec4907c170340b05c070340b10c0702c1f01c3b0340b02c0701c170340b02c0701c0b07c0720c0d02c0b01c071ac0d02c0b01c0705c0d02c0b01c0702c4301c3b0340b0d4070d483124170ec4310c350340b0d40705c1710c173ec0d02c0b01c0705c0707c171840d02c6101c0b0340702c0701c3507c6b0d40d02c6b01c1705c0d02c3b01c0b02c0701c1710c0d02c1f01c0b07c070ec4905c170340b0d40702c0b01c070d41f05c3b19c1705c0d02c1701c0b02c0701c0b19c0702c0d01c0b01c070ec490340b07c0720c4905c3b10c350d40d02c3501c3505d9905c3507c0d02c0d01c1701c1f05c0d02c0b01c0702c0d01c0b01c0702c0d01c3501c170ec1f0d4170340b20c070340b0340705c0707c3b07c0d02c6701c6b0340b02c0701c1701c1f0d57b0340b124070ec0d02c0b01c0705c1f0d4171fc0d02c4901c0b0340705c0707d0710c0d02c6101c170340b02c0701c0b07c071ac1f05c3b07c170d40d02c8301c0b05c0702c3b01c0d02c1f01c170340b0ec070340b034075fc0702c1701c1705d7b0340b0340702c0701c3507c0d02c1f01c6b07c1720c0d02c3b01c0b05c0702c1701c0d02c4901c0b0340720c0702c1701c1f0d4430340b07c070ec0d02c0b01c070d40d02c1701c3b1ac0d02c0b01c0705c0d02c1701c0b02c0701c0b0340702c0701dbb0340b0ec0702c3501c3505c0d02c3b01c0d02c1f01c6b07c1705c1f05c170340b02c0701c0b01c070d4070340b10c071adf30ec3b0340b0d40707c171243b05c430340b07c0702c4901c1710c6b0ec0d02c0b01c0705c1f07c3b0340b02c0701c350340b02c0701c6b07c0d02c0d01c1701c6105c0d02c0b01c0702c0d01c6b01c0b05c0702c3b01c0b02c0701c3507c611ac4305cfb07c1f41c0d02c1701c1705c0d02c0b01c0702c0701c3510c170ec1f0ec170340b704070340b0340705c070340b07c0702c1f01cfb1840d02c0d01c3b01c0b05c0705d7f0340b02c0701c3501c1f41c610d4171844320c1f0340b10c0705c1f0ec350340b02c0701d070340b1ac0707c1707c3b05c430340b07c0702c0d01c8301c170ec0d02c3501c0b0ec0710c170340b0ec070340b0340705c0705c8310c0d02c0d01c3b01c0d02c4301c350340b02c0701c6b07c1f0ed7b05c171241f05c0d02c0b01c0702d7b01c0b0340705c0707c3510c0d02c1f01c6bfc40d02c6701c170340b05c070340b07c0702d9901c0b1240705c0d02c3501c0d02c1f01c1707c170ec490340b0340705c0702c1701c0d02c6701c0b0340705c071843b07c0d02c1f01c1707c171ac0d02c0b01c070d40702c0b01c070d4490340b10c070d40d02c1701c170ec610340b034070ec070340b07c070d40d02c0b01c0705c0d02c6b01c0b02c0701c1701c0d02c1f01c0b0340702c0701c3b01c0b05c0702c1701c0d02c0d01c0b01c070d40d02c1701c1f0ec1f0340b19c070ec610340b034075fc070340b10c0705c4907c3b0340b02c0701c351240d02c1f01c3507c1720c4905c170340b05c0702c0b01c0702c0d01c6b01c0d02c4301c3b0340b0d40705c6b5ec350ec0d02c3501c1f0ec1f19c1707c170d4670340b0340705c0702c3501c0d02c1f01c171240d02c4301c0b0340705c0707c1710c0d02d7b01c0b6640702c1f01c1707c0d02c1f01c0b034070ec0702c0b01c070d40702c1701c4305c1f0340b1240702c0d01c1701c0b02c0701c0b07c0720c4305c171fc1f0d40d02c0b01c071ac1f0340b034070ec0702c1701c0b05c070340b0340702c0701c3b07c1f05c0d02c1701c0d02c0d01c0b01c0720c6107c170340b05c070340b73c0702c0d01c3b01c430d44305c3b10c350d40d02c3b01c170d44310c170340b0ec070340b07c070ec0d02c0b01c070ec0702c0b01c0705c6707c3b0340b02c0701c3507c0d02c6101c170340b02c0701c0b01c0705c1f0340b10c0702c4901dc10340b05c0707c3510c0d02c1f01c830340b02c0701c350340b05c0702c1701c0d02c0d01c0b01c0705c0702c1701c0d02c7f01c0b07c071ac6105c17184430d40d02c0b01c0705c491243b0340b02c0701c1710c1f05c430340b5ec0702c7f01c0b07c070ec1f0340b07c0705c0d02c0b01c0702c0701c3501c0b05c071ac3507c0d02c4301c8310c3b05c0d02c3501c0d02c1f01c6b10c0d02c1f01c6b0340b05c0705c6b0340b02c0701c3b01c0b0d40705c3b07c170d40d02c3b01c0b0d40702c1701c0b0d4070340b1240720c0d02c0b01c070ec1f0340b184071ac0d02c0b01c0720c0707c3b07c1705c1f05c830340b02c0701c3501c0b0d4070d41707c3b0d41f0340b10c0705c0d02c1701c0b02c0701c0b0340702c0701c0b0340705c0705c6b07c0d02c0d01c6b01c0d02c0d01c1701c0d02c6101c0b034070ec0702c3501c3b05c0d02c3501c0d02c4901cfb10c0d02c1f01c1707c0d02c7f01c0b0340702c0701c0b01c070d40d02c3501c1705c0d02c3b01c0b02c0701c1701c0d02c4301c0b0340702c0701c1701c430d4610340b184070d40d02c6b01c173ec4907c170340b05c070340b19c0702c4901c0b10c070ec430ec3507c350d41f05c3b10c1705c0d02c3501c0b02c0701c1707c0d02c0d01c0b01c0705c0702c0b01c0702c0d01c0b01c0705c1f184351240d02c1f01cfb0340b1ac0705c170340b05c0702c0b01c0702c1f01c0b034070ec0707c170340b05c070340b07c0702c4301c0b10c0705c0d02c8301c0d02c6701c3b0340b02c0701c3507c170d41f05c350340b1ac0702c1701c0b05c070340b07c0702c4901c0b0340702c0701dbb01c170ec4305c170340b0ec0702c0b01c070d40d02c0b01c0705c0d02c6b01c0b02c0701c170340b02c0701c0b034071ac0705c3b0340b05c0702c1701c0d02c4901c0b10c0702c0d01c1701c1f05c1f0340b19c0702c4901c0b034070ec070340b07c0705c0d02c6b01c0d02c0d01c3501c1f05c1f05c171240d02c0d01c0b01c0705c0705c1710c0d02c0d01c0b01c0705c0707c3b07c0d02c6101c170340b02c0701c0b01c070d40d02c0b01c070d4490340b10c070ec0d02c1701c171ac1f0340b034070ec070340b0340705c0702c3b01c0d02c0d01c6b01c0b05c0702c3501c0d02c4301c170340b0ec070340b10c0705c0d02c1701c0d02c1f01c0b0340705c0707c170340b02c0701c0b07c0702c0d01c0b01c070d40d02c1701c1720c0d02c0b01c0705c0702c1701c0b02c0701c0b07c0702c4901c170340b05c0702c0b01c0702c1f01c0b10c070d40d02c3501c0b0ec0705c1719c1f0ec0d02c0b01c0705c430340b07c0702c0d01c3b01c0d02c0d01c3501c0d02c1f01c171240d02c0d01c0b01c0705c070340b1fc0702c0d01c3b01c0b02c0701c350340b02c0701c170340b0ec070340b0340705c070340b07c0702c0d01c6b01c0b05c0702c1701c0d02c1f01c0b0340702c0701c3b0340b0d40702c1701c1705c670340b0340702c0701c1701c1f0d41f0340b07c070ec0d02c0b01c0705c0702c0b01c0702c1f01c0b10c0702c1f01c170340b02c0701c0b0340702c0701c3501c1f0d40d02c1701c1705c0d02c0b01c0702c0701c170340b02c0701c0b07c0702c0d01c1701c0b0d40702c0b01c0705c0d02c0b01c0702c0d01c1701c1705c1f0340b0340702c0701c0b01c0705c070340b07c0702c0d01c3b01c0b02c0701c1701c0b02c0701c0b07c0702c0d01c0b01c0705c0702c0b01c0702c0d01c0b01c0702c0701c0b01c0701c000000000000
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

private abbrev Check (n : ℕ) :=
  piTable n = (if n = 0 then 0 else piTable (n-1) + (if n.Prime then 1 else 0)) ∧
  (4 < n → let p := first n
           p ≤ 2*n ∧ 2*p ≤ 3000 ∧ p.Prime ∧ (2*n-p).Prime ∧
           (piTable (2*p)-piTable p).Prime)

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

theorem solution : OMA.R_oeis_a239617_R1.H1 := by
  intro n hn htop
  let p := first n
  obtain ⟨hp, ht, hprime, hqprime, hcount⟩ := (checked n htop).2 hn
  have hp' : p ≤ 2*n := hp
  have ht' : 2*p ≤ 3000 := ht
  have hw : P n p (2*n-p) := by
    refine ⟨by omega, hprime, hqprime, ?_⟩
    rw [table_eq (2*p) ht',table_eq p (by omega)]
    exact hcount
  let r := Finset.range (2*n+1)
  have hf : {t : ℕ × ℕ | P n t.1 t.2}.Finite := by
    apply (r ×ˢ r).finite_toSet.subset
    intro t ht
    have he : t.1 + t.2 = 2*n := ht.1
    exact Finset.mem_product.mpr ⟨Finset.mem_range.mpr (by omega),Finset.mem_range.mpr (by omega)⟩
  exact (Set.ncard_pos hf).2 ⟨(p,2*n-p),hw⟩

end PrimeCountWitness
theorem OMA.solution : OMA.R_oeis_a239617_R1.H1 := PrimeCountWitness.solution
