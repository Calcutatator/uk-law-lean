import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1947-131--nisro_19470131_en f477c771ae4fb4e7fd36ade4c0b144ac59b73beb4b0407b42c303d5872191988
example : validPrintEvidence 80 1 [
  ⟨1, 1547, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-130--nisro_19470130_en 979f5ef67c2e256605cfc9040e978cd6848715a0fdef0eb9a73793e5580453c5
example : validPrintEvidence 80 2 [
  ⟨1, 1728, none, .embeddedLayer⟩,
  ⟨2, 1663, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-129--nisro_19470129_en 1aa16bab1e3c744132abd3ceffe4f8f8abbb3475f4f981ed584c8487832cc332
example : validPrintEvidence 80 15 [
  ⟨1, 1548, none, .embeddedLayer⟩,
  ⟨2, 1690, none, .embeddedLayer⟩,
  ⟨3, 1466, none, .embeddedLayer⟩,
  ⟨4, 1895, none, .embeddedLayer⟩,
  ⟨5, 2191, none, .embeddedLayer⟩,
  ⟨6, 1881, none, .embeddedLayer⟩,
  ⟨7, 2368, none, .embeddedLayer⟩,
  ⟨8, 2801, none, .embeddedLayer⟩,
  ⟨9, 2705, none, .embeddedLayer⟩,
  ⟨10, 1850, none, .embeddedLayer⟩,
  ⟨11, 1296, none, .embeddedLayer⟩,
  ⟨12, 1562, none, .embeddedLayer⟩,
  ⟨13, 2671, none, .embeddedLayer⟩,
  ⟨14, 2267, none, .embeddedLayer⟩,
  ⟨15, 1465, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-128--nisro_19470128_en 2aecdaeb0703895a5fb71c72007560685be766a5dddbd09ce553635244305a41
example : validPrintEvidence 80 6 [
  ⟨1, 1634, none, .embeddedLayer⟩,
  ⟨2, 1972, none, .embeddedLayer⟩,
  ⟨3, 1821, none, .embeddedLayer⟩,
  ⟨4, 1942, none, .embeddedLayer⟩,
  ⟨5, 1888, none, .embeddedLayer⟩,
  ⟨6, 1764, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-127--nisro_19470127_en 26b5f9dc70fe7bf237317e73b5604c2a9feb92db0d6711f73dea9a5bca4da2e1
example : validPrintEvidence 80 4 [
  ⟨1, 1524, none, .embeddedLayer⟩,
  ⟨2, 2034, none, .embeddedLayer⟩,
  ⟨3, 1637, none, .embeddedLayer⟩,
  ⟨4, 1538, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-126--nisro_19470126_en c6b7ae3112e327ea7e40431838158d34dde08b5ef66f270383c1af22053bd96f
example : validPrintEvidence 80 2 [
  ⟨1, 1608, none, .embeddedLayer⟩,
  ⟨2, 1604, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-125--nisro_19470125_en 9e8cf29eb18fe6b2cbd16111980105ce1fbd73c8117fe02690fcda21a1305632
example : validPrintEvidence 80 3 [
  ⟨1, 1385, none, .embeddedLayer⟩,
  ⟨2, 1555, none, .embeddedLayer⟩,
  ⟨3, 1186, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-124--nisro_19470124_en 0cd7511529b0f423bbc5786c2cf14b77b674f110c733f7349cf088129d43ba0d
example : validPrintEvidence 80 3 [
  ⟨1, 1450, none, .embeddedLayer⟩,
  ⟨2, 2355, none, .embeddedLayer⟩,
  ⟨3, 1886, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-123--nisro_19470123_en b07aafdbb543c8f6809631f88835392a30d38d6973317aaf04e5d1cbe7716fc8
example : validPrintEvidence 80 5 [
  ⟨1, 1342, none, .embeddedLayer⟩,
  ⟨2, 1720, none, .embeddedLayer⟩,
  ⟨3, 1119, none, .embeddedLayer⟩,
  ⟨4, 912, none, .embeddedLayer⟩,
  ⟨5, 711, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-122--nisro_19470122_en 294bac717e57a6144ff5f283546a5a5a5406b6b960cdb7ab7b3cc658c77eebeb
example : validPrintEvidence 80 12 [
  ⟨1, 325, none, .embeddedLayer⟩,
  ⟨2, 1912, none, .embeddedLayer⟩,
  ⟨3, 2720, none, .embeddedLayer⟩,
  ⟨4, 2769, none, .embeddedLayer⟩,
  ⟨5, 2142, none, .embeddedLayer⟩,
  ⟨6, 1179, none, .embeddedLayer⟩,
  ⟨7, 1267, none, .embeddedLayer⟩,
  ⟨8, 1924, none, .embeddedLayer⟩,
  ⟨9, 1635, none, .embeddedLayer⟩,
  ⟨10, 2141, none, .embeddedLayer⟩,
  ⟨11, 2286, none, .embeddedLayer⟩,
  ⟨12, 2273, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-121--nisro_19470121_en 4d5c40eabb2f62bf5bac7950d1f800b5ae88464d15e8a433a6bdc7410e0dcfee
example : validPrintEvidence 80 2 [
  ⟨1, 2128, none, .embeddedLayer⟩,
  ⟨2, 2264, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-119--nisro_19470119_en 6c98ae47c53fe4fa9124c30c207263020d97abf8bae09c65e61cacbc0f9629cb
example : validPrintEvidence 80 3 [
  ⟨1, 1973, none, .embeddedLayer⟩,
  ⟨2, 1215, none, .embeddedLayer⟩,
  ⟨3, 1738, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-118--nisro_19470118_en a274b29d6fa729b549bae9865555c8cade2a7f6941d12b363c04befd3a812bc8
example : validPrintEvidence 80 2 [
  ⟨1, 1697, none, .embeddedLayer⟩,
  ⟨2, 1942, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-117--nisro_19470117_en 48c11d5c8d86a41c24cfd2fae44c7b421990e6c506bbc9abe124e1c9e4649386
example : validPrintEvidence 80 3 [
  ⟨1, 1427, none, .embeddedLayer⟩,
  ⟨2, 3263, none, .embeddedLayer⟩,
  ⟨3, 1534, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-116--nisro_19470116_en 5d47e3f145cc2789f047c39aca85e5a56b3eef11dc9add1cbe18fe401b9262b8
example : validPrintEvidence 80 4 [
  ⟨1, 1571, none, .embeddedLayer⟩,
  ⟨2, 1652, none, .embeddedLayer⟩,
  ⟨3, 2187, none, .embeddedLayer⟩,
  ⟨4, 1873, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-115--nisro_19470115_en 5fed56b4b64a796b7955aca779be01040477fe57015ac7cb2fb2821e6f24522b
example : validPrintEvidence 80 5 [
  ⟨1, 1510, none, .embeddedLayer⟩,
  ⟨2, 1871, none, .embeddedLayer⟩,
  ⟨3, 2342, none, .embeddedLayer⟩,
  ⟨4, 2119, none, .embeddedLayer⟩,
  ⟨5, 1805, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-114--nisro_19470114_en a0fed08336c43641d6228fe8c3fac1bde9cd236bab7d89a00eb42a5ea7b2cc75
example : validPrintEvidence 80 4 [
  ⟨1, 1588, none, .embeddedLayer⟩,
  ⟨2, 1786, none, .embeddedLayer⟩,
  ⟨3, 1926, none, .embeddedLayer⟩,
  ⟨4, 1794, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-113--nisro_19470113_en 9459094359e7779acae0666219a9bd8e13b10353cb2b725acf53a8d9bb5ae00e
example : validPrintEvidence 80 2 [
  ⟨1, 1520, none, .embeddedLayer⟩,
  ⟨2, 1783, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-112--nisro_19470112_en 656699119a977efe2262b8e41034e0e57ca5ba65e034712b351b2c4e8c8ffaf1
example : validPrintEvidence 80 7 [
  ⟨1, 1770, none, .embeddedLayer⟩,
  ⟨2, 1082, none, .embeddedLayer⟩,
  ⟨3, 1653, none, .embeddedLayer⟩,
  ⟨4, 2254, none, .embeddedLayer⟩,
  ⟨5, 2614, none, .embeddedLayer⟩,
  ⟨6, 2655, none, .embeddedLayer⟩,
  ⟨7, 2385, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-110--nisro_19470110_en 898b5e16ce0594ea8b8a14f31afddbd4ef08867b8e820c240b0f08543abd763a
example : validPrintEvidence 80 5 [
  ⟨1, 1854, none, .embeddedLayer⟩,
  ⟨2, 1711, none, .embeddedLayer⟩,
  ⟨3, 2067, none, .embeddedLayer⟩,
  ⟨4, 2479, none, .embeddedLayer⟩,
  ⟨5, 2558, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-105--nisro_19470105_en 6bb2aa4aa983994b76d7048379669ba847969d59f921a605f364478dbdb8bb82
example : validPrintEvidence 80 2 [
  ⟨1, 1410, none, .embeddedLayer⟩,
  ⟨2, 1565, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-104--nisro_19470104_en 18501993e09ca3af23c0534beb35044e789c1895902230a67381130d3f8ef83c
example : validPrintEvidence 80 2 [
  ⟨1, 1816, none, .embeddedLayer⟩,
  ⟨2, 1634, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-103--nisro_19470103_en e7dbb6fac62e21de4346ab740135163dcbebbcc9887193e091da332bf066a305
example : validPrintEvidence 80 3 [
  ⟨1, 1693, none, .embeddedLayer⟩,
  ⟨2, 1797, none, .embeddedLayer⟩,
  ⟨3, 1755, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-102--nisro_19470102_en 7aedd8f5bc4dbb5964292caee6f6f02f52ba80d1bf146111895a42937e4d7b48
example : validPrintEvidence 80 3 [
  ⟨1, 1581, none, .embeddedLayer⟩,
  ⟨2, 2135, none, .embeddedLayer⟩,
  ⟨3, 1836, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-101--nisro_19470101_en 8d7edcec9829b345d061f41861d1d9a0a9b15e56c76041085280523211787fb1
example : validPrintEvidence 80 6 [
  ⟨1, 1817, none, .embeddedLayer⟩,
  ⟨2, 1898, none, .embeddedLayer⟩,
  ⟨3, 1791, none, .embeddedLayer⟩,
  ⟨4, 2036, none, .embeddedLayer⟩,
  ⟨5, 1959, none, .embeddedLayer⟩,
  ⟨6, 1759, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-100--nisro_19470100_en cffaa788092cb1f47fdd8a79ccc50354e6f353790edd55916fd673d567a400d5
example : validPrintEvidence 80 2 [
  ⟨1, 1740, none, .embeddedLayer⟩,
  ⟨2, 1549, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-98--nisro_19470098_en d40fab4b09b4627fb625e468e33f38dbf109702639f514f12670feb2c9376943
example : validPrintEvidence 80 6 [
  ⟨1, 1844, none, .embeddedLayer⟩,
  ⟨2, 1835, none, .embeddedLayer⟩,
  ⟨3, 1873, none, .embeddedLayer⟩,
  ⟨4, 1973, none, .embeddedLayer⟩,
  ⟨5, 1975, none, .embeddedLayer⟩,
  ⟨6, 1817, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-97--nisro_19470097_en d7fd35870485fe180bd5139bbe888b61a4bddf4ad090bcba650a1c4103ecf71e
example : validPrintEvidence 80 4 [
  ⟨1, 1838, none, .embeddedLayer⟩,
  ⟨2, 1411, none, .embeddedLayer⟩,
  ⟨3, 1634, none, .embeddedLayer⟩,
  ⟨4, 1248, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-95--nisro_19470095_en 3c43032e50f8ec74bfbfef161cdb232229432c0f45ce56e528f7e92b3655c90c
example : validPrintEvidence 80 2 [
  ⟨1, 1727, none, .embeddedLayer⟩,
  ⟨2, 1699, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-94--nisro_19470094_en e56587c356baf9ceeae6cf8ae739d836498c34c1c1cbfc1ce9044609d3688601
example : validPrintEvidence 80 14 [
  ⟨1, 1663, none, .embeddedLayer⟩,
  ⟨2, 1751, none, .embeddedLayer⟩,
  ⟨3, 1422, none, .embeddedLayer⟩,
  ⟨4, 1755, none, .embeddedLayer⟩,
  ⟨5, 2402, none, .embeddedLayer⟩,
  ⟨6, 2076, none, .embeddedLayer⟩,
  ⟨7, 1974, none, .embeddedLayer⟩,
  ⟨8, 2089, none, .embeddedLayer⟩,
  ⟨9, 1866, none, .embeddedLayer⟩,
  ⟨10, 2152, none, .embeddedLayer⟩,
  ⟨11, 1959, none, .embeddedLayer⟩,
  ⟨12, 1988, none, .embeddedLayer⟩,
  ⟨13, 1726, none, .embeddedLayer⟩,
  ⟨14, 1519, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-93--nisro_19470093_en 8fa857686becc4bfb50ceb76a390609e7cb00ef7cfa922bfc3655fa31b0415c4
example : validPrintEvidence 80 4 [
  ⟨1, 1596, none, .embeddedLayer⟩,
  ⟨2, 2309, none, .embeddedLayer⟩,
  ⟨3, 1878, none, .embeddedLayer⟩,
  ⟨4, 1588, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-92--nisro_19470092_en 4f29cd3d52aad6ca1417f23704c5292064fd2a0b09f37ab1a2874fe97d680c4c
example : validPrintEvidence 80 3 [
  ⟨1, 1492, none, .embeddedLayer⟩,
  ⟨2, 1856, none, .embeddedLayer⟩,
  ⟨3, 1635, none, .embeddedLayer⟩
] = true := by decide
