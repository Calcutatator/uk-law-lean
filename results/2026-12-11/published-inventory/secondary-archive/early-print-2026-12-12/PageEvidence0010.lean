import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1946-125--nisro_19460125_en b1f99029c3792188af8ecad871491c4d2c85f7078128fd259d39df25043690ff
example : validPrintEvidence 80 3 [
  ⟨1, 1521, none, .embeddedLayer⟩,
  ⟨2, 1661, none, .embeddedLayer⟩,
  ⟨3, 1562, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-124--nisro_19460124_en 24b7221129c78cf25eae328e45dab29284bbcc9720460712e0a998c93fe9ebe2
example : validPrintEvidence 80 3 [
  ⟨1, 1880, none, .embeddedLayer⟩,
  ⟨2, 2102, none, .embeddedLayer⟩,
  ⟨3, 1566, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-122--nisro_19460122_en dbbb97874bf3e41a8396f30cfa603223bc5861b6ff8121aec462033b3c9eac7c
example : validPrintEvidence 80 2 [
  ⟨1, 1721, none, .embeddedLayer⟩,
  ⟨2, 1538, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-121--nisro_19460121_en 3da183832c3640905b9a2c284e365dfe7a759408afbdc008dd0a415a5807c23b
example : validPrintEvidence 80 4 [
  ⟨1, 1630, none, .embeddedLayer⟩,
  ⟨2, 2033, none, .embeddedLayer⟩,
  ⟨3, 2032, none, .embeddedLayer⟩,
  ⟨4, 1603, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-120--nisro_19460120_en 9c460489481462edf2adf16c67458674bff6738bbd20be237b698a27b8b18eb0
example : validPrintEvidence 80 3 [
  ⟨1, 1539, none, .embeddedLayer⟩,
  ⟨2, 1902, none, .embeddedLayer⟩,
  ⟨3, 1633, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-118--nisro_19460118_en c00113f49eaa95b5e34ce67956d151300ef4a349f346039cf301c3722f400836
example : validPrintEvidence 80 11 [
  ⟨1, 1896, none, .embeddedLayer⟩,
  ⟨2, 1933, none, .embeddedLayer⟩,
  ⟨3, 2021, none, .embeddedLayer⟩,
  ⟨4, 1957, none, .embeddedLayer⟩,
  ⟨5, 1892, none, .embeddedLayer⟩,
  ⟨6, 1601, none, .embeddedLayer⟩,
  ⟨7, 2598, none, .embeddedLayer⟩,
  ⟨8, 1337, none, .embeddedLayer⟩,
  ⟨9, 1517, none, .embeddedLayer⟩,
  ⟨10, 1359, none, .embeddedLayer⟩,
  ⟨11, 2039, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-117--nisro_19460117_en 933a4332a2cf590879f464fad73c5ced42773c696a955595f1ca0009287dbc5d
example : validPrintEvidence 80 13 [
  ⟨1, 2039, none, .embeddedLayer⟩,
  ⟨2, 1831, none, .embeddedLayer⟩,
  ⟨3, 1889, none, .embeddedLayer⟩,
  ⟨4, 1751, none, .embeddedLayer⟩,
  ⟨5, 1748, none, .embeddedLayer⟩,
  ⟨6, 1762, none, .embeddedLayer⟩,
  ⟨7, 1340, none, .embeddedLayer⟩,
  ⟨8, 1834, none, .embeddedLayer⟩,
  ⟨9, 1947, none, .embeddedLayer⟩,
  ⟨10, 1026, none, .embeddedLayer⟩,
  ⟨11, 2007, none, .embeddedLayer⟩,
  ⟨12, 1531, none, .embeddedLayer⟩,
  ⟨13, 2167, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-116--nisro_19460116_en ed980ee644a251668ea0c99324fa3a59b6160471599b766ae4a03c706de42336
example : validPrintEvidence 80 10 [
  ⟨1, 2167, none, .embeddedLayer⟩,
  ⟨2, 2118, none, .embeddedLayer⟩,
  ⟨3, 1911, none, .embeddedLayer⟩,
  ⟨4, 1805, none, .embeddedLayer⟩,
  ⟨5, 1417, none, .embeddedLayer⟩,
  ⟨6, 3183, none, .embeddedLayer⟩,
  ⟨7, 1654, none, .embeddedLayer⟩,
  ⟨8, 1429, none, .embeddedLayer⟩,
  ⟨9, 1703, none, .embeddedLayer⟩,
  ⟨10, 1587, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-115--nisro_19460115_en b4029470c683a211e9eb45f939f81df8fa077f82b868c30e022346b11ea9ac2f
example : validPrintEvidence 80 3 [
  ⟨1, 2323, none, .embeddedLayer⟩,
  ⟨2, 1412, none, .embeddedLayer⟩,
  ⟨3, 2178, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-114--nisro_19460114_en a8b655694941c0ac89438877bc7801a042df4c787a05053691de3ece57a51a28
example : validPrintEvidence 80 30 [
  ⟨1, 1793, none, .embeddedLayer⟩,
  ⟨2, 1445, none, .embeddedLayer⟩,
  ⟨3, 1320, none, .embeddedLayer⟩,
  ⟨4, 2005, none, .embeddedLayer⟩,
  ⟨5, 1922, none, .embeddedLayer⟩,
  ⟨6, 1715, none, .embeddedLayer⟩,
  ⟨7, 1222, none, .embeddedLayer⟩,
  ⟨8, 1103, none, .embeddedLayer⟩,
  ⟨9, 1149, none, .embeddedLayer⟩,
  ⟨10, 1106, none, .embeddedLayer⟩,
  ⟨11, 1403, none, .embeddedLayer⟩,
  ⟨12, 1204, none, .embeddedLayer⟩,
  ⟨13, 1068, none, .embeddedLayer⟩,
  ⟨14, 1017, none, .embeddedLayer⟩,
  ⟨15, 2209, none, .embeddedLayer⟩,
  ⟨16, 1861, none, .embeddedLayer⟩,
  ⟨17, 1788, none, .embeddedLayer⟩,
  ⟨18, 1215, none, .embeddedLayer⟩,
  ⟨19, 1787, none, .embeddedLayer⟩,
  ⟨20, 1302, none, .embeddedLayer⟩,
  ⟨21, 1250, none, .embeddedLayer⟩,
  ⟨22, 1512, none, .embeddedLayer⟩,
  ⟨23, 1744, none, .embeddedLayer⟩,
  ⟨24, 1176, none, .embeddedLayer⟩,
  ⟨25, 1215, none, .embeddedLayer⟩,
  ⟨26, 1442, none, .embeddedLayer⟩,
  ⟨27, 2766, none, .embeddedLayer⟩,
  ⟨28, 2867, none, .embeddedLayer⟩,
  ⟨29, 2720, none, .embeddedLayer⟩,
  ⟨30, 2247, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-112--nisro_19460112_en 37f4826706e507234934e066a5c5993f5de6724626787525747bbe4f7dc67532
example : validPrintEvidence 80 11 [
  ⟨1, 1247, none, .embeddedLayer⟩,
  ⟨2, 1842, none, .embeddedLayer⟩,
  ⟨3, 1687, none, .embeddedLayer⟩,
  ⟨4, 1334, none, .embeddedLayer⟩,
  ⟨5, 1678, none, .embeddedLayer⟩,
  ⟨6, 1841, none, .embeddedLayer⟩,
  ⟨7, 2554, none, .embeddedLayer⟩,
  ⟨8, 2036, none, .embeddedLayer⟩,
  ⟨9, 1300, none, .embeddedLayer⟩,
  ⟨10, 1113, none, .embeddedLayer⟩,
  ⟨11, 1653, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-111--nisro_19460111_en 1029387b9db448a689535598239766ed6c807a4eaa7683027688c9636ae86ea1
example : validPrintEvidence 80 1 [
  ⟨1, 1645, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-110--nisro_19460110_en 317a429cd917fea4ff85cd01123295f0c799111380a8b55b4b6e9932090b0c0a
example : validPrintEvidence 80 1 [
  ⟨1, 1702, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-109--nisro_19460109_en 060b2ee20ee73be125155c463f72bb21dc3cb4b5a348b4b69e1b49164fa88505
example : validPrintEvidence 80 2 [
  ⟨1, 1583, none, .embeddedLayer⟩,
  ⟨2, 1546, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-108--nisro_19460108_en 4d04f987eee7a74213d58a6cf507f84f6300052e3e8d6a3fcfa126b02dbc85fd
example : validPrintEvidence 80 5 [
  ⟨1, 1449, none, .embeddedLayer⟩,
  ⟨2, 1854, none, .embeddedLayer⟩,
  ⟨3, 1911, none, .embeddedLayer⟩,
  ⟨4, 1845, none, .embeddedLayer⟩,
  ⟨5, 1692, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-107--nisro_19460107_en f654d7a1308d004bace652a4f6e7743ba45facb8b1d58242f730f912355a1392
example : validPrintEvidence 80 3 [
  ⟨1, 1682, none, .embeddedLayer⟩,
  ⟨2, 2082, none, .embeddedLayer⟩,
  ⟨3, 1583, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-106--nisro_19460106_en 55f66081dbd93d7be90986a08c795814f228e92d7adfe55c1203d6c891762114
example : validPrintEvidence 80 2 [
  ⟨1, 1960, none, .embeddedLayer⟩,
  ⟨2, 655, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-105--nisro_19460105_en 128c4074025de03e0e9fdb75e382c1dd81fd2a1a2c6f18c941c5740c4ec020fa
example : validPrintEvidence 80 5 [
  ⟨1, 1488, none, .embeddedLayer⟩,
  ⟨2, 658, none, .embeddedLayer⟩,
  ⟨3, 1372, none, .embeddedLayer⟩,
  ⟨4, 1101, none, .embeddedLayer⟩,
  ⟨5, 1095, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-104--nisro_19460104_en af799eddf21370057ae45b50fe6459c48c484cfd2d3930d958e926c2dd42178a
example : validPrintEvidence 80 2 [
  ⟨1, 1653, none, .embeddedLayer⟩,
  ⟨2, 1453, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-103--nisro_19460103_en 0aeb78e3ae66bdfb179db487f19336fe66ac2e07eaf5fb1d22e0826e90f9950d
example : validPrintEvidence 80 2 [
  ⟨1, 1688, none, .embeddedLayer⟩,
  ⟨2, 1458, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-102--nisro_19460102_en 3100fae18670e60e0af86ef4508fd2ca8c32b76c38ef4f36367ac0506665cd21
example : validPrintEvidence 80 2 [
  ⟨1, 1663, none, .embeddedLayer⟩,
  ⟨2, 1721, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-100--nisro_19460100_en d1810165903d92fe05d3f4db979b4f4138a6cd40fcf6816d517928bdd73f9005
example : validPrintEvidence 80 3 [
  ⟨1, 1758, none, .embeddedLayer⟩,
  ⟨2, 1561, none, .embeddedLayer⟩,
  ⟨3, 1819, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-99--nisro_19460099_en 9091614ef5e33de401e9119218096d17ce739926f9dc185e5eba5182e9fa9aab
example : validPrintEvidence 80 5 [
  ⟨1, 1915, none, .embeddedLayer⟩,
  ⟨2, 1920, none, .embeddedLayer⟩,
  ⟨3, 2227, none, .embeddedLayer⟩,
  ⟨4, 2152, none, .embeddedLayer⟩,
  ⟨5, 1173, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-98--nisro_19460098_en ea8c9172c6c1dabf4c8387f67c485fc9e1ad97b48542a3cc526787774ea9d127
example : validPrintEvidence 80 7 [
  ⟨1, 2129, none, .embeddedLayer⟩,
  ⟨2, 1793, none, .embeddedLayer⟩,
  ⟨3, 936, none, .embeddedLayer⟩,
  ⟨4, 955, none, .embeddedLayer⟩,
  ⟨5, 1102, none, .embeddedLayer⟩,
  ⟨6, 1557, none, .embeddedLayer⟩,
  ⟨7, 2173, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-96--nisro_19460096_en ec7f93bdfd815fd2865ce096555844639c8efdeb7a063538d83017a646e529c5
example : validPrintEvidence 80 2 [
  ⟨1, 1534, none, .embeddedLayer⟩,
  ⟨2, 1556, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-95--nisro_19460095_en 9e52c1ffcbf3ac5f2023d79aa01e30d08ebf4462c27f240f0d590d74ee40330c
example : validPrintEvidence 80 5 [
  ⟨1, 1749, none, .embeddedLayer⟩,
  ⟨2, 1607, none, .embeddedLayer⟩,
  ⟨3, 1328, none, .embeddedLayer⟩,
  ⟨4, 1697, none, .embeddedLayer⟩,
  ⟨5, 1444, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-94--nisro_19460094_en 01c5b63cb337e771576acb7a69c044117d117119ab2b1855357e98d55d86bb3c
example : validPrintEvidence 80 5 [
  ⟨1, 1405, none, .embeddedLayer⟩,
  ⟨2, 974, none, .embeddedLayer⟩,
  ⟨3, 866, none, .embeddedLayer⟩,
  ⟨4, 1451, none, .embeddedLayer⟩,
  ⟨5, 621, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-93--nisro_19460093_en 4e94d08bf799bceeeb10b9c3d96a59a19852ae2f4e14ef58f62ff8b523adcdaf
example : validPrintEvidence 80 10 [
  ⟨1, 1772, none, .embeddedLayer⟩,
  ⟨2, 1745, none, .embeddedLayer⟩,
  ⟨3, 1256, none, .embeddedLayer⟩,
  ⟨4, 1261, none, .embeddedLayer⟩,
  ⟨5, 1702, none, .embeddedLayer⟩,
  ⟨6, 2431, none, .embeddedLayer⟩,
  ⟨7, 2373, none, .embeddedLayer⟩,
  ⟨8, 2806, none, .embeddedLayer⟩,
  ⟨9, 2564, none, .embeddedLayer⟩,
  ⟨10, 2787, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-92--nisro_19460092_en 9ca9c62a08db72bba092012cdf79b5839f04b4baef0ecabdb59f82d213468b04
example : validPrintEvidence 80 1 [
  ⟨1, 1739, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-88--nisro_19460088_en d694b0512e8609a5c866dd3dbaab9ac66d7c7e83c28089a8c0d4ffec6ce67229
example : validPrintEvidence 80 5 [
  ⟨1, 1424, none, .embeddedLayer⟩,
  ⟨2, 1958, none, .embeddedLayer⟩,
  ⟨3, 2160, none, .embeddedLayer⟩,
  ⟨4, 1985, none, .embeddedLayer⟩,
  ⟨5, 1659, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-87--nisro_19460087_en e35f81a9e4fe1b6ba3ce56440df9cfcf2c9a9557d27c873ab3d3ca5806a6d8ed
example : validPrintEvidence 80 2 [
  ⟨1, 1268, none, .embeddedLayer⟩,
  ⟨2, 2146, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-84--nisro_19460084_en 8a17faa40e16ad445a25e479ebf5e812ff3a879f081bb7ab9f9a0c07666f5ec8
example : validPrintEvidence 80 2 [
  ⟨1, 1754, none, .embeddedLayer⟩,
  ⟨2, 1878, none, .embeddedLayer⟩
] = true := by decide
