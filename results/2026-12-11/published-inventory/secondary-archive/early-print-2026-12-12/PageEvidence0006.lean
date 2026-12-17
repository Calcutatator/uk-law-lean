import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1947-22--nisro_19470022_en 7173a8722fe7e5903a0ab7c02a0631ee0bbf31f6245a208841dafb1edcf11ee8
example : validPrintEvidence 80 4 [
  ⟨1, 1769, none, .embeddedLayer⟩,
  ⟨2, 1858, none, .embeddedLayer⟩,
  ⟨3, 1657, none, .embeddedLayer⟩,
  ⟨4, 1452, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-21--nisro_19470021_en ccba1e4ed2b71875896e4fb372d47d4d2fe62ee4429a172ad29f2d070eb20f2e
example : validPrintEvidence 80 1 [
  ⟨1, 759, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-20--nisro_19470020_en 5d76d9efd7a3442d8b2d7b4ce7224cb7698dccf0fc1ee27abbce00233d28512c
example : validPrintEvidence 80 3 [
  ⟨1, 1576, none, .embeddedLayer⟩,
  ⟨2, 1857, none, .embeddedLayer⟩,
  ⟨3, 1707, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-19--nisro_19470019_en edb1d7358a228533a1c53478ef577f55e3a93156f8a84b5a58f5a40d28560d29
example : validPrintEvidence 80 2 [
  ⟨1, 1793, none, .embeddedLayer⟩,
  ⟨2, 1870, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-18--nisro_19470018_en 7411c934c7debc69de66088e8ac1be588adba49e3a628dc08c4e5f540d1bcb90
example : validPrintEvidence 80 2 [
  ⟨1, 2142, none, .embeddedLayer⟩,
  ⟨2, 1220, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-16--nisro_19470016_en 2d3de3cd2c9b5f082c438daee4b286db67b38d85e0661f0b2af5b9dcaeeae4c8
example : validPrintEvidence 80 2 [
  ⟨1, 2328, none, .embeddedLayer⟩,
  ⟨2, 1588, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-14--nisro_19470014_en fc010c3600dc9fb689e63e0009e427f1785d9610d746071dede4589485cf8f0a
example : validPrintEvidence 80 2 [
  ⟨1, 1616, none, .embeddedLayer⟩,
  ⟨2, 1572, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-13--nisro_19470013_en 3a57bf302167b94dfae38cbe60af9b8e8706cb25e620a09fa80dc8376d890836
example : validPrintEvidence 80 6 [
  ⟨1, 1805, none, .embeddedLayer⟩,
  ⟨2, 1659, none, .embeddedLayer⟩,
  ⟨3, 2290, none, .embeddedLayer⟩,
  ⟨4, 1963, none, .embeddedLayer⟩,
  ⟨5, 2155, none, .embeddedLayer⟩,
  ⟨6, 1189, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-12--nisro_19470012_en c81b1419860469ec38b1030d4e734c12bfeae1d31b2f503ebb15bb0c1e220be6
example : validPrintEvidence 80 2 [
  ⟨1, 1549, none, .embeddedLayer⟩,
  ⟨2, 1485, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-11--nisro_19470011_en d06de4474e56d8637bc81a80c69576e8a79d2e946a5d9e6194fcbe818fb4001b
example : validPrintEvidence 80 2 [
  ⟨1, 1549, none, .embeddedLayer⟩,
  ⟨2, 1700, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-10--nisro_19470010_en da88f30e07497c9392c7a41589d9241df45cc752fd49c07f6477b7b60c65b3b9
example : validPrintEvidence 80 8 [
  ⟨1, 1631, none, .embeddedLayer⟩,
  ⟨2, 1930, none, .embeddedLayer⟩,
  ⟨3, 2171, none, .embeddedLayer⟩,
  ⟨4, 1936, none, .embeddedLayer⟩,
  ⟨5, 1573, none, .embeddedLayer⟩,
  ⟨6, 1644, none, .embeddedLayer⟩,
  ⟨7, 1613, none, .embeddedLayer⟩,
  ⟨8, 1598, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-9--nisro_19470009_en e759d727ac43da43da3749463af5e117b68b5da3b1576d25336ab1878e029634
example : validPrintEvidence 80 8 [
  ⟨1, 1942, none, .embeddedLayer⟩,
  ⟨2, 1946, none, .embeddedLayer⟩,
  ⟨3, 2007, none, .embeddedLayer⟩,
  ⟨4, 1666, none, .embeddedLayer⟩,
  ⟨5, 2025, none, .embeddedLayer⟩,
  ⟨6, 1759, none, .embeddedLayer⟩,
  ⟨7, 1933, none, .embeddedLayer⟩,
  ⟨8, 1722, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-8--nisro_19470008_en c02c8c10c0a8c74755b27e3e27641dde31147ed69cf4095555b6cfa3cfac6347
example : validPrintEvidence 80 2 [
  ⟨1, 1805, none, .embeddedLayer⟩,
  ⟨2, 1825, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-6--nisro_19470006_en ab2c5176583d464c36b0aefda3d2ad9792084eb4c1bf98b2845e45d8f7365f6b
example : validPrintEvidence 80 4 [
  ⟨1, 1886, none, .embeddedLayer⟩,
  ⟨2, 1527, none, .embeddedLayer⟩,
  ⟨3, 1902, none, .embeddedLayer⟩,
  ⟨4, 1694, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-5--nisro_19470005_en b49c7a685d6c1c325521bfdcd06cc45f5b2d2248443a3ba810f91b4dab03ad8c
example : validPrintEvidence 80 2 [
  ⟨1, 1485, none, .embeddedLayer⟩,
  ⟨2, 2370, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-3--nisro_19470003_en 73a7d1c8e3391d643cf9bc65a91b4d709cdefc904dc2c989d01a628f8db98d1d
example : validPrintEvidence 80 3 [
  ⟨1, 1627, none, .embeddedLayer⟩,
  ⟨2, 2066, none, .embeddedLayer⟩,
  ⟨3, 1693, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-2--nisro_19470002_en 649e3db330b092b356547c4f0d0c42e9af33b3c5aaf5bf9c919fdb51fad10629
example : validPrintEvidence 80 1 [
  ⟨1, 1262, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1947-2662--uksro_19472662_en 46b918e9f8ffa8c76c755d956b3dfec01a509542852054517c75f15566b0e2c4
example : validPrintEvidence 80 12 [
  ⟨1, 0, (some 1206), .ocrDraft⟩,
  ⟨2, 0, (some 2348), .ocrDraft⟩,
  ⟨3, 0, (some 2351), .ocrDraft⟩,
  ⟨4, 0, (some 2285), .ocrDraft⟩,
  ⟨5, 0, (some 2466), .ocrDraft⟩,
  ⟨6, 0, (some 2315), .ocrDraft⟩,
  ⟨7, 0, (some 1264), .ocrDraft⟩,
  ⟨8, 0, (some 1127), .ocrDraft⟩,
  ⟨9, 0, (some 818), .ocrDraft⟩,
  ⟨10, 0, (some 962), .ocrDraft⟩,
  ⟨11, 0, (some 756), .ocrDraft⟩,
  ⟨12, 0, (some 1807), .ocrDraft⟩
] = true := by decide

-- uksro-1947-2217--uksro_19472217_en 637892f820599bee927edd58b60abdeca308390f24472cc06a52111cb0c57a3d
example : validPrintEvidence 80 10 [
  ⟨1, 0, (some 2023), .ocrDraft⟩,
  ⟨2, 0, (some 2639), .ocrDraft⟩,
  ⟨3, 0, (some 2978), .ocrDraft⟩,
  ⟨4, 0, (some 2697), .ocrDraft⟩,
  ⟨5, 0, (some 2631), .ocrDraft⟩,
  ⟨6, 0, (some 2766), .ocrDraft⟩,
  ⟨7, 0, (some 2623), .ocrDraft⟩,
  ⟨8, 0, (some 2802), .ocrDraft⟩,
  ⟨9, 0, (some 2078), .ocrDraft⟩,
  ⟨10, 0, (some 1459), .ocrDraft⟩
] = true := by decide

-- uksro-1947-2204--uksro_19472204_en c6700e44e781c8235e1596700154c347c27c1f57806df1bb7f98c6333d322ead
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1447), .ocrDraft⟩,
  ⟨2, 0, (some 1837), .ocrDraft⟩
] = true := by decide

-- uksro-1947-2203--uksro_19472203_en 52b6ba85bfb1af9c231c76ee7a3e297ff463e739dd07dd4ca7efd4411e804387
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1816), .ocrDraft⟩,
  ⟨2, 0, (some 1742), .ocrDraft⟩
] = true := by decide

-- uksro-1947-2192--uksro_19472192_en 9d65073f2b32b96e8be66907a9b2c8330ba87e810b8491e01f28767568d77eec
example : validPrintEvidence 80 2 [
  ⟨1, 1094, none, .embeddedLayer⟩,
  ⟨2, 1829, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1947-2185--uksro_19472185_en 3acc7345d1fe679f138c2d3ec2ee2f8ddb52f680dbee6085cd2948586edf4588
example : validPrintEvidence 80 2 [
  ⟨1, 531, none, .embeddedLayer⟩,
  ⟨2, 1466, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1947-2088--uksro_19472088_en db49424605e89c8f78cdabb6b8782ae69be3080e6e22dc922a76acfe91d037eb
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1679), .ocrDraft⟩,
  ⟨2, 0, (some 1962), .ocrDraft⟩
] = true := by decide

-- uksro-1947-1767--uksro_19471767_en 886fc2b40821c81cc16615579a9ea30a07d6667977725aef88c37249347b6b1b
example : validPrintEvidence 80 1 [
  ⟨1, 980, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1947-1594--uksro_19471594_en a3d6bb5bd64b2e3baea794159056e367b3642f78456c4c168038da4871f95c35
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1025), .ocrDraft⟩,
  ⟨2, 0, (some 64), .ocrDraft⟩
] = true := by decide

-- uksro-1947-1353--uksro_19471353_en 430b4125c129840d116a6bf292a3e8b71d5218fca490a8e3af607db6ff9edf52
example : validPrintEvidence 80 2 [
  ⟨1, 474, none, .embeddedLayer⟩,
  ⟨2, 2077, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1947-1189--uksro_19471189_en 1e13a79c094b9ead5d7758706828c92b12e84cf74940086625e2ab47fa2b60dc
example : validPrintEvidence 80 16 [
  ⟨1, 0, (some 2038), .ocrDraft⟩,
  ⟨2, 0, (some 2007), .ocrDraft⟩,
  ⟨3, 0, (some 2584), .ocrDraft⟩,
  ⟨4, 0, (some 3203), .ocrDraft⟩,
  ⟨5, 0, (some 2859), .ocrDraft⟩,
  ⟨6, 0, (some 2952), .ocrDraft⟩,
  ⟨7, 0, (some 2487), .ocrDraft⟩,
  ⟨8, 0, (some 2846), .ocrDraft⟩,
  ⟨9, 0, (some 2873), .ocrDraft⟩,
  ⟨10, 0, (some 2865), .ocrDraft⟩,
  ⟨11, 0, (some 2935), .ocrDraft⟩,
  ⟨12, 0, (some 2536), .ocrDraft⟩,
  ⟨13, 0, (some 653), .ocrDraft⟩,
  ⟨14, 0, (some 958), .ocrDraft⟩,
  ⟨15, 0, (some 737), .ocrDraft⟩,
  ⟨16, 0, (some 523), .ocrDraft⟩
] = true := by decide

-- uksro-1947-1143--uksro_19471143_en bed7c8e221b03d57f32c2b3646d310b2c382a4d5496de388617f22b59a0afb4f
example : validPrintEvidence 80 1 [
  ⟨1, 1726, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1947-805--uksro_19470805_en 502b6ed8b0fec83f21929465f09d17d594f847ad62ec1bf5538045fb0a14bfa8
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 2199), .ocrDraft⟩,
  ⟨2, 0, (some 2205), .ocrDraft⟩
] = true := by decide

-- uksro-1947-790--uksro_19470790_en 0693891691a6fd14863302d68bbb639dc0ede36c0b002e1dc6e3865bf5e66d77
example : validPrintEvidence 80 1 [
  ⟨1, 1096, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1947-665--uksro_19470665_en 733b549549d9ef0850faef3cbddbd8adc8476db7a50e64a69b33c5c9aa6a7941
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1805), .ocrDraft⟩,
  ⟨2, 0, (some 1505), .ocrDraft⟩
] = true := by decide
