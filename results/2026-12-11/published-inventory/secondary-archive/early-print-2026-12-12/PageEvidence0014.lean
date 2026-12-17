import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1945-135--nisro_19450135_en fb9a89daae58e4963646cd38142837b200012251e0b63a8da2374943a1086cd3
example : validPrintEvidence 80 2 [
  ⟨1, 1418, none, .embeddedLayer⟩,
  ⟨2, 1341, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-134--nisro_19450134_en e179d36e55e276aeabad7529c81b648beca467fcf9b959f927064e2286b0e444
example : validPrintEvidence 80 1 [
  ⟨1, 1554, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-131--nisro_19450131_en 65d061d5889cc4ac53b521431c90a8971a0ecbe246e3cf6dbe7f0650636ece33
example : validPrintEvidence 80 2 [
  ⟨1, 1827, none, .embeddedLayer⟩,
  ⟨2, 1582, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-130--nisro_19450130_en 7d703aae97182c6e70940365981ee53dd41ca6252110e2e7018e9b4604fa1d77
example : validPrintEvidence 80 18 [
  ⟨1, 1559, none, .embeddedLayer⟩,
  ⟨2, 1846, none, .embeddedLayer⟩,
  ⟨3, 1686, none, .embeddedLayer⟩,
  ⟨4, 1493, none, .embeddedLayer⟩,
  ⟨5, 1180, none, .embeddedLayer⟩,
  ⟨6, 1428, none, .embeddedLayer⟩,
  ⟨7, 1317, none, .embeddedLayer⟩,
  ⟨8, 1516, none, .embeddedLayer⟩,
  ⟨9, 1525, none, .embeddedLayer⟩,
  ⟨10, 1640, none, .embeddedLayer⟩,
  ⟨11, 1427, none, .embeddedLayer⟩,
  ⟨12, 1464, none, .embeddedLayer⟩,
  ⟨13, 1313, none, .embeddedLayer⟩,
  ⟨14, 1429, none, .embeddedLayer⟩,
  ⟨15, 1633, none, .embeddedLayer⟩,
  ⟨16, 1706, none, .embeddedLayer⟩,
  ⟨17, 1417, none, .embeddedLayer⟩,
  ⟨18, 1952, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-129--nisro_19450129_en daad17c9381f56db2f7d0071989069a68b8ecd2e2f63906c5989ab51fb09e08d
example : validPrintEvidence 80 1 [
  ⟨1, 1182, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-128--nisro_19450128_en de3194666f1c3999fa65aaa57902b2fcd10ab64a0c8ceb513d5c212edd924407
example : validPrintEvidence 80 5 [
  ⟨1, 1711, none, .embeddedLayer⟩,
  ⟨2, 1557, none, .embeddedLayer⟩,
  ⟨3, 1806, none, .embeddedLayer⟩,
  ⟨4, 1296, none, .embeddedLayer⟩,
  ⟨5, 805, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-127--nisro_19450127_en 926c93208794d310aee84fd6b82f9cacc16097879f347053f39976c94f0c3a93
example : validPrintEvidence 80 2 [
  ⟨1, 1451, none, .embeddedLayer⟩,
  ⟨2, 1479, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-126--nisro_19450126_en d6e515147a5c6a318c4a0003a6342b0ef51c0b9ce54f360927828dd324d1a36c
example : validPrintEvidence 80 2 [
  ⟨1, 1601, none, .embeddedLayer⟩,
  ⟨2, 1322, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-125--nisro_19450125_en 7a9bd81586a1bf7a988c244cbefc06a7680056ef011b4e866d62cf11bbfd074a
example : validPrintEvidence 80 1 [
  ⟨1, 440, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-124--nisro_19450124_en 9782b7aa0c5d8145086554acdd8df9592b87ebe06689c6cd489218b5e3d5324c
example : validPrintEvidence 80 1 [
  ⟨1, 1262, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-123--nisro_19450123_en 288dc3d5bb82cc6fca1bfc263ccb5b2e628aea6757866e9c618372da663c7290
example : validPrintEvidence 80 2 [
  ⟨1, 440, none, .embeddedLayer⟩,
  ⟨2, 1615, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-122--nisro_19450122_en f93c1667346d56347ab9b0fb0ab366e55124ac7ecedd1c935e3159139a917f8f
example : validPrintEvidence 80 2 [
  ⟨1, 1917, none, .embeddedLayer⟩,
  ⟨2, 1407, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-120--nisro_19450120_en 8c8e6bfa6e18233dbf961078d833fbac0f25bf57b48a972eb5f7847c10149676
example : validPrintEvidence 80 6 [
  ⟨1, 1884, none, .embeddedLayer⟩,
  ⟨2, 1711, none, .embeddedLayer⟩,
  ⟨3, 2173, none, .embeddedLayer⟩,
  ⟨4, 1817, none, .embeddedLayer⟩,
  ⟨5, 2102, none, .embeddedLayer⟩,
  ⟨6, 1887, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-118--nisro_19450118_en e9bbbf8e95cf45abab259d335c98a72b7ec3318488eb42946aca0bdb097b1810
example : validPrintEvidence 80 3 [
  ⟨1, 1871, none, .embeddedLayer⟩,
  ⟨2, 1907, none, .embeddedLayer⟩,
  ⟨3, 1898, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-117--nisro_19450117_en 6028598d1a5b00875ebe0311a97e21c231df40c04e5a384663212c921002c643
example : validPrintEvidence 80 3 [
  ⟨1, 2014, none, .embeddedLayer⟩,
  ⟨2, 1451, none, .embeddedLayer⟩,
  ⟨3, 2919, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-116--nisro_19450116_en 9122b3fb14276df2d33db5a29918cc5df7362c8ed494b5b4c289fe0cbb3ad78d
example : validPrintEvidence 80 2 [
  ⟨1, 1495, none, .embeddedLayer⟩,
  ⟨2, 1908, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-115--nisro_19450115_en cae2e9975fc68a6014ea00c0c7d468827d3f1a74b6a728996cd6637e12bbdf1a
example : validPrintEvidence 80 2 [
  ⟨1, 1321, none, .embeddedLayer⟩,
  ⟨2, 1888, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-114--nisro_19450114_en ae93336284a6cd9855c482aa534c34434db34389cc0fd268ea291229c56fddd4
example : validPrintEvidence 80 2 [
  ⟨1, 1674, none, .embeddedLayer⟩,
  ⟨2, 1595, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-113--nisro_19450113_en 29edf8f720629d24b1ae300c4a88b2044dc068a849d835dc476d2f6ce7a18c89
example : validPrintEvidence 80 10 [
  ⟨1, 1586, none, .embeddedLayer⟩,
  ⟨2, 1808, none, .embeddedLayer⟩,
  ⟨3, 1968, none, .embeddedLayer⟩,
  ⟨4, 2129, none, .embeddedLayer⟩,
  ⟨5, 2023, none, .embeddedLayer⟩,
  ⟨6, 2298, none, .embeddedLayer⟩,
  ⟨7, 1991, none, .embeddedLayer⟩,
  ⟨8, 1914, none, .embeddedLayer⟩,
  ⟨9, 2128, none, .embeddedLayer⟩,
  ⟨10, 1827, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-112--nisro_19450112_en 301fd9384998bc5c013bbf49000163a9df04596867790d43d4ddd707ed8e69fd
example : validPrintEvidence 80 2 [
  ⟨1, 1734, none, .embeddedLayer⟩,
  ⟨2, 1690, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-110--nisro_19450110_en e1e0ab105080b57e294975bf3bfa41c291c8e159056b6d5ed8a4a5cb3344bb90
example : validPrintEvidence 80 12 [
  ⟨1, 1702, none, .embeddedLayer⟩,
  ⟨2, 1901, none, .embeddedLayer⟩,
  ⟨3, 210, none, .embeddedLayer⟩,
  ⟨4, 1, (some 0), .sparseEmbeddedLayer⟩,
  ⟨5, 2184, none, .embeddedLayer⟩,
  ⟨6, 2300, none, .embeddedLayer⟩,
  ⟨7, 2183, none, .embeddedLayer⟩,
  ⟨8, 2248, none, .embeddedLayer⟩,
  ⟨9, 2231, none, .embeddedLayer⟩,
  ⟨10, 2125, none, .embeddedLayer⟩,
  ⟨11, 1875, none, .embeddedLayer⟩,
  ⟨12, 1999, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-109--nisro_19450109_en dec083771e5b6588ca98272070185b355df658a1a7db9e0bfc9ec91c20e6542b
example : validPrintEvidence 80 3 [
  ⟨1, 1530, none, .embeddedLayer⟩,
  ⟨2, 1871, none, .embeddedLayer⟩,
  ⟨3, 1963, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-108--nisro_19450108_en b7e00604157e61426ece6dcccd9a7c494d381d6d032d6eb60d53424e8db34d7d
example : validPrintEvidence 80 7 [
  ⟨1, 1690, none, .embeddedLayer⟩,
  ⟨2, 2179, none, .embeddedLayer⟩,
  ⟨3, 2061, none, .embeddedLayer⟩,
  ⟨4, 2272, none, .embeddedLayer⟩,
  ⟨5, 986, none, .embeddedLayer⟩,
  ⟨6, 1581, none, .embeddedLayer⟩,
  ⟨7, 1752, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-107--nisro_19450107_en 76a3abaf35bd4857c0fd62a0cc96929142a541f03f8d76e486ee1a6722792a17
example : validPrintEvidence 80 1 [
  ⟨1, 1542, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-106--nisro_19450106_en 2e47bb8d50f7813ec299f922e26cd96d2568e13a7c58ecd1b31493cdaba98aab
example : validPrintEvidence 80 1 [
  ⟨1, 1351, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-105--nisro_19450105_en dcb8f8d4a942c68400d1ccd6bcfed1c4ae2a782e51753977acf4b7448af8ef97
example : validPrintEvidence 80 1 [
  ⟨1, 1418, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-103--nisro_19450103_en 4367efa731553479a073abd75d00017a64cde78813ddd7e21f9889c570d5cf16
example : validPrintEvidence 80 4 [
  ⟨1, 1437, none, .embeddedLayer⟩,
  ⟨2, 2158, none, .embeddedLayer⟩,
  ⟨3, 2272, none, .embeddedLayer⟩,
  ⟨4, 1431, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-102--nisro_19450102_en e37550bead813a3aefdd77223b7bed7188aefd75d8d78ae5a1a886f84253f173
example : validPrintEvidence 80 4 [
  ⟨1, 1550, none, .embeddedLayer⟩,
  ⟨2, 1895, none, .embeddedLayer⟩,
  ⟨3, 1875, none, .embeddedLayer⟩,
  ⟨4, 1486, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-101--nisro_19450101_en 50ffb072013893df330b772f24bf0c4b77c53d9e747765666e15723527c1eab4
example : validPrintEvidence 80 2 [
  ⟨1, 1451, none, .embeddedLayer⟩,
  ⟨2, 1550, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-100--nisro_19450100_en fc06ef1b4658e5b827b10b59da338d70625fa4e5d306f917423c5d2331f00771
example : validPrintEvidence 80 2 [
  ⟨1, 1373, none, .embeddedLayer⟩,
  ⟨2, 1451, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-99--nisro_19450099_en 7ad2d7861271ef5826aabea89b425e89532cce817ef6a1cb3f3a9ffaf7acaee0
example : validPrintEvidence 80 2 [
  ⟨1, 1431, none, .embeddedLayer⟩,
  ⟨2, 1530, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1945-97--nisro_19450097_en f8b96dcc3a056ba46634310e6c92db0bc50ddcbffc5527b201ceeaba9297aed9
example : validPrintEvidence 80 2 [
  ⟨1, 1752, none, .embeddedLayer⟩,
  ⟨2, 1293, none, .embeddedLayer⟩
] = true := by decide
