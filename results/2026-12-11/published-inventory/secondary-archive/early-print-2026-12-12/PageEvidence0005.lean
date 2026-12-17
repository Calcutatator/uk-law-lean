import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1947-56--nisro_19470056_en 5e2dedf8fefca7fa9fb3cd714df55dff5dea93c45ea6020ef0b15c57dfd55a3e
example : validPrintEvidence 80 4 [
  ⟨1, 1742, none, .embeddedLayer⟩,
  ⟨2, 1335, none, .embeddedLayer⟩,
  ⟨3, 2663, none, .embeddedLayer⟩,
  ⟨4, 2142, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-55--nisro_19470055_en be3f6f8c4a930939700e3b283014208b45658e9ff156be05aefaceb4c439c493
example : validPrintEvidence 80 2 [
  ⟨1, 1877, none, .embeddedLayer⟩,
  ⟨2, 1520, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-54--nisro_19470054_en 16f908fd4dd1bda7134e7a1c58761a27b828668ec1c033a433d0a96ba1aec409
example : validPrintEvidence 80 3 [
  ⟨1, 1905, none, .embeddedLayer⟩,
  ⟨2, 1991, none, .embeddedLayer⟩,
  ⟨3, 1877, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-53--nisro_19470053_en 9324601b23c4836da3ec3a4c0cf1a41145c11604fa2770b884b61b30d5eee782
example : validPrintEvidence 80 7 [
  ⟨1, 1861, none, .embeddedLayer⟩,
  ⟨2, 1697, none, .embeddedLayer⟩,
  ⟨3, 1667, none, .embeddedLayer⟩,
  ⟨4, 2545, none, .embeddedLayer⟩,
  ⟨5, 2362, none, .embeddedLayer⟩,
  ⟨6, 3089, none, .embeddedLayer⟩,
  ⟨7, 2411, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-52--nisro_19470052_en ac258058152934efb9738c72d1b66346a097845d4da2e187da6cb5ef9b038926
example : validPrintEvidence 80 3 [
  ⟨1, 1721, none, .embeddedLayer⟩,
  ⟨2, 2073, none, .embeddedLayer⟩,
  ⟨3, 1808, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-51--nisro_19470051_en 1e9566333f027e92caa97373328f7274edd8e61e5fbd01fb88fe1cdc5a6c8fc1
example : validPrintEvidence 80 3 [
  ⟨1, 1836, none, .embeddedLayer⟩,
  ⟨2, 1896, none, .embeddedLayer⟩,
  ⟨3, 1721, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-50--nisro_19470050_en b9cc389887e9f3a3fe6578654cd5c6a3a1c98fa16d6b3abf467a029bdead939c
example : validPrintEvidence 80 3 [
  ⟨1, 1450, none, .embeddedLayer⟩,
  ⟨2, 1869, none, .embeddedLayer⟩,
  ⟨3, 1581, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-49--nisro_19470049_en a5768dcffe909f4a379f3ae59f2eebec73dcf1245bed20f4b98265a92b1ba14a
example : validPrintEvidence 80 3 [
  ⟨1, 2472, none, .embeddedLayer⟩,
  ⟨2, 1316, none, .embeddedLayer⟩,
  ⟨3, 2637, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-46--nisro_19470046_en 7490d7fad865e0e76b65d1967b7daa28f23a75fef87e9ccf5ec0cab3a287ca26
example : validPrintEvidence 80 3 [
  ⟨1, 1808, none, .embeddedLayer⟩,
  ⟨2, 1957, none, .embeddedLayer⟩,
  ⟨3, 1905, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-45--nisro_19470045_en 563a30090fea71bfc6c530561ed6014d36ab88ef93a45dda48c3af5b7c4e36e9
example : validPrintEvidence 80 1 [
  ⟨1, 1578, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-44--nisro_19470044_en 22d653170683eeaf902352a3cf85392cf02bf900456b9720cc25a92892c76a02
example : validPrintEvidence 80 2 [
  ⟨1, 1588, none, .embeddedLayer⟩,
  ⟨2, 1524, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-43--nisro_19470043_en cd0fc32279aaae6904e104b424f3ca30fc7fbf4636851c414f988f018d1d7104
example : validPrintEvidence 80 2 [
  ⟨1, 1708, none, .embeddedLayer⟩,
  ⟨2, 1953, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-42--nisro_19470042_en 23ec58ec189e97019e0fd705f4c0c79f56ec66307ea0473182c420af692a1be8
example : validPrintEvidence 80 6 [
  ⟨1, 2411, none, .embeddedLayer⟩,
  ⟨2, 2031, none, .embeddedLayer⟩,
  ⟨3, 2625, none, .embeddedLayer⟩,
  ⟨4, 2756, none, .embeddedLayer⟩,
  ⟨5, 2601, none, .embeddedLayer⟩,
  ⟨6, 2851, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-41--nisro_19470041_en 84c06f3b44b2ab98b01f073a64f569155275676f6becc2fe3ebefcd12cbfc804
example : validPrintEvidence 80 4 [
  ⟨1, 1649, none, .embeddedLayer⟩,
  ⟨2, 1569, none, .embeddedLayer⟩,
  ⟨3, 1776, none, .embeddedLayer⟩,
  ⟨4, 1247, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-40--nisro_19470040_en 010fa670748e6297e4a0bccad1529b2d05de82242ea8985f833ffef2a0908823
example : validPrintEvidence 80 2 [
  ⟨1, 1671, none, .embeddedLayer⟩,
  ⟨2, 1649, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-39--nisro_19470039_en a79ced3ee6964a6d4ddf8dc878f24f3c5f69e313078b3d3b1f110ad7214f7d58
example : validPrintEvidence 80 5 [
  ⟨1, 1526, none, .embeddedLayer⟩,
  ⟨2, 1934, none, .embeddedLayer⟩,
  ⟨3, 2267, none, .embeddedLayer⟩,
  ⟨4, 1911, none, .embeddedLayer⟩,
  ⟨5, 2454, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-38--nisro_19470038_en def867054de553977c827718a25009af269a146905a5831a992f6d92f8d94cc9
example : validPrintEvidence 80 2 [
  ⟨1, 1661, none, .embeddedLayer⟩,
  ⟨2, 1627, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-37--nisro_19470037_en ffd1f6906a648e526d0de8e928381f0f8a3df14ee9a72e38b8153153d506acb3
example : validPrintEvidence 80 2 [
  ⟨1, 1696, none, .embeddedLayer⟩,
  ⟨2, 1838, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-36--nisro_19470036_en d0be5c2a075c1adab874ccf5154b695e3fd4082c30d0b14fc90dfbc1166b58a0
example : validPrintEvidence 80 5 [
  ⟨1, 2187, none, .embeddedLayer⟩,
  ⟨2, 2079, none, .embeddedLayer⟩,
  ⟨3, 2384, none, .embeddedLayer⟩,
  ⟨4, 3093, none, .embeddedLayer⟩,
  ⟨5, 2359, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-35--nisro_19470035_en 610df902263c6dd65da54c8336bae36215fd42858515564246411ca046c1d3a8
example : validPrintEvidence 80 3 [
  ⟨1, 2226, none, .embeddedLayer⟩,
  ⟨2, 1977, none, .embeddedLayer⟩,
  ⟨3, 2187, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-34--nisro_19470034_en 4289f4c4a67ccf8ab917936f6baf0937f95e169ff85f338ca7dee38a7a51c7f4
example : validPrintEvidence 80 3 [
  ⟨1, 1534, none, .embeddedLayer⟩,
  ⟨2, 1919, none, .embeddedLayer⟩,
  ⟨3, 1727, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-33--nisro_19470033_en 123e7940761d91c0fcb0ae024c002f4e34a15349fb0d337f0be8ad70fa2f0b87
example : validPrintEvidence 80 2 [
  ⟨1, 1598, none, .embeddedLayer⟩,
  ⟨2, 1700, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-32--nisro_19470032_en 175830a093cb4004bc15ea442b26bc45470ab7c9f922376f0513600464af6011
example : validPrintEvidence 80 2 [
  ⟨1, 1738, none, .embeddedLayer⟩,
  ⟨2, 1778, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-31--nisro_19470031_en b8746e488b64851e497b1805c685427a563f1f76f0f12fcb2162d6a4a70227f8
example : validPrintEvidence 80 2 [
  ⟨1, 2301, none, .embeddedLayer⟩,
  ⟨2, 1657, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-30--nisro_19470030_en 98d65d45cea9f40e2abe74713a6a07ca8a89cf9072ca1ca0ce4612adeef9033d
example : validPrintEvidence 80 9 [
  ⟨1, 1931, none, .embeddedLayer⟩,
  ⟨2, 1379, none, .embeddedLayer⟩,
  ⟨3, 2338, none, .embeddedLayer⟩,
  ⟨4, 2369, none, .embeddedLayer⟩,
  ⟨5, 1635, none, .embeddedLayer⟩,
  ⟨6, 2730, none, .embeddedLayer⟩,
  ⟨7, 2386, none, .embeddedLayer⟩,
  ⟨8, 3263, none, .embeddedLayer⟩,
  ⟨9, 2181, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-29--nisro_19470029_en 05bb2c4a56ee5074a74d7351a6965b952d27d9c48245bab72e3404f967113ff5
example : validPrintEvidence 80 3 [
  ⟨1, 1694, none, .embeddedLayer⟩,
  ⟨2, 1934, none, .embeddedLayer⟩,
  ⟨3, 1592, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-28--nisro_19470028_en c6d7be967308abde8b4cdc29a727d6cd67fa241dc040e54d9154a1559c3d8c86
example : validPrintEvidence 80 5 [
  ⟨1, 1251, none, .embeddedLayer⟩,
  ⟨2, 1829, none, .embeddedLayer⟩,
  ⟨3, 1798, none, .embeddedLayer⟩,
  ⟨4, 1831, none, .embeddedLayer⟩,
  ⟨5, 1574, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-27--nisro_19470027_en e23ea9b165d115335892450831b6847074ca3697a54736448c8063739d5981e3
example : validPrintEvidence 80 2 [
  ⟨1, 2852, none, .embeddedLayer⟩,
  ⟨2, 1629, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-26--nisro_19470026_en 62748b32b079a8545f0228747b02c45309ce02a8dd08039f7573d0b74eee9979
example : validPrintEvidence 80 2 [
  ⟨1, 1678, none, .embeddedLayer⟩,
  ⟨2, 1661, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-25--nisro_19470025_en 0aedca5cfb15786bea69d1dfb5d865094d337b82f94031229243ed1f1959db6b
example : validPrintEvidence 80 2 [
  ⟨1, 1529, none, .embeddedLayer⟩,
  ⟨2, 1678, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-24--nisro_19470024_en 4609ba3536bef3a4c17f358a84885fcdd42d39eff63069dd111be6a4f72bfffd
example : validPrintEvidence 80 2 [
  ⟨1, 1465, none, .embeddedLayer⟩,
  ⟨2, 1864, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-23--nisro_19470023_en c8cefb42ecf0ca6b3ecefbb4f67028c8bd0cc1d12f7e350617bd1d2677965693
example : validPrintEvidence 80 4 [
  ⟨1, 1452, none, .embeddedLayer⟩,
  ⟨2, 1775, none, .embeddedLayer⟩,
  ⟨3, 1947, none, .embeddedLayer⟩,
  ⟨4, 1410, none, .embeddedLayer⟩
] = true := by decide
