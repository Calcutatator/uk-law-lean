import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1946-40--nisro_19460040_en 9caf3c8348b9cc0cddef6db1751e6464235ddcc640145bf934232d2fa52d9c16
example : validPrintEvidence 80 6 [
  ⟨1, 1795, none, .embeddedLayer⟩,
  ⟨2, 1776, none, .embeddedLayer⟩,
  ⟨3, 2053, none, .embeddedLayer⟩,
  ⟨4, 2279, none, .embeddedLayer⟩,
  ⟨5, 2044, none, .embeddedLayer⟩,
  ⟨6, 1342, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-39--nisro_19460039_en bf4a0345268d140b407ea2c2bcd38ce50a713225c12d13cafe2c21efaa988958
example : validPrintEvidence 80 2 [
  ⟨1, 1566, none, .embeddedLayer⟩,
  ⟨2, 1733, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-37--nisro_19460037_en 8a2aaef3f0925bbf80068139c9c9f8602f073d4bae91b1dc7c72e7bf08ea63d6
example : validPrintEvidence 80 21 [
  ⟨1, 1582, none, .embeddedLayer⟩,
  ⟨2, 2104, none, .embeddedLayer⟩,
  ⟨3, 20, (some 1941), .ocrDraft⟩,
  ⟨4, 1791, none, .embeddedLayer⟩,
  ⟨5, 2011, none, .embeddedLayer⟩,
  ⟨6, 1895, none, .embeddedLayer⟩,
  ⟨7, 1821, none, .embeddedLayer⟩,
  ⟨8, 2007, none, .embeddedLayer⟩,
  ⟨9, 1868, none, .embeddedLayer⟩,
  ⟨10, 2042, none, .embeddedLayer⟩,
  ⟨11, 1770, none, .embeddedLayer⟩,
  ⟨12, 3429, none, .embeddedLayer⟩,
  ⟨13, 3204, none, .embeddedLayer⟩,
  ⟨14, 2575, none, .embeddedLayer⟩,
  ⟨15, 2274, none, .embeddedLayer⟩,
  ⟨16, 1996, none, .embeddedLayer⟩,
  ⟨17, 2572, none, .embeddedLayer⟩,
  ⟨18, 2835, none, .embeddedLayer⟩,
  ⟨19, 2010, none, .embeddedLayer⟩,
  ⟨20, 1655, none, .embeddedLayer⟩,
  ⟨21, 2020, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-36--nisro_19460036_en a02e64fd63098144d5c1811cc374c9585430bb192bd6102a605bb07460d89ae8
example : validPrintEvidence 80 1 [
  ⟨1, 1367, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-35--nisro_19460035_en f6be35f8dedc1481f267e7bfa908165685a6e5858c077b398b72c591f5baefd7
example : validPrintEvidence 80 1 [
  ⟨1, 1659, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-34--nisro_19460034_en bee46e14dd858d8fae63a43d7b888be999e17689e38e7c0c55dd48d72a2072bd
example : validPrintEvidence 80 3 [
  ⟨1, 1726, none, .embeddedLayer⟩,
  ⟨2, 2138, none, .embeddedLayer⟩,
  ⟨3, 1569, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-33--nisro_19460033_en ec10530275f454f4c864071ae192423fb040aed99f1eb3080debdcd694185558
example : validPrintEvidence 80 2 [
  ⟨1, 1619, none, .embeddedLayer⟩,
  ⟨2, 1726, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-32--nisro_19460032_en 88e5ff990b09c9ce7e441508f7b755ca3d78d2777477a01de7aae0b25936e4b8
example : validPrintEvidence 80 1 [
  ⟨1, 1626, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-31--nisro_19460031_en 149235f2d36f32fce49a62cae32e82357b46e21cfd0f6a31a8b9de75abac8f69
example : validPrintEvidence 80 9 [
  ⟨1, 1848, none, .embeddedLayer⟩,
  ⟨2, 2351, none, .embeddedLayer⟩,
  ⟨3, 1927, none, .embeddedLayer⟩,
  ⟨4, 2037, none, .embeddedLayer⟩,
  ⟨5, 1158, none, .embeddedLayer⟩,
  ⟨6, 978, none, .embeddedLayer⟩,
  ⟨7, 1027, none, .embeddedLayer⟩,
  ⟨8, 1130, none, .embeddedLayer⟩,
  ⟨9, 1443, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-30--nisro_19460030_en 8d3c74aa0b4146010271e1c57ddc2d3d8008a9df2cd1ec3273ac783af3e1408a
example : validPrintEvidence 80 4 [
  ⟨1, 1556, none, .embeddedLayer⟩,
  ⟨2, 1677, none, .embeddedLayer⟩,
  ⟨3, 1930, none, .embeddedLayer⟩,
  ⟨4, 1603, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-29--nisro_19460029_en b1a46ded73ce4a50020d9b211b3c1289a0ff9b5e7faee5a2ebfeb398c4d62d27
example : validPrintEvidence 80 5 [
  ⟨1, 1699, none, .embeddedLayer⟩,
  ⟨2, 904, none, .embeddedLayer⟩,
  ⟨3, 1070, none, .embeddedLayer⟩,
  ⟨4, 1258, none, .embeddedLayer⟩,
  ⟨5, 2129, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-27--nisro_19460027_en 20b703f204cf43dfebe42d00d6d7b6e807943882bd1f14c04264f1f1a6eac1a8
example : validPrintEvidence 80 1 [
  ⟨1, 1646, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-26--nisro_19460026_en 877c3e3410971e4eaa005c2b3c0f50fe4e774e72300491ec448ef15b79a3aae7
example : validPrintEvidence 80 7 [
  ⟨1, 1317, none, .embeddedLayer⟩,
  ⟨2, 2090, none, .embeddedLayer⟩,
  ⟨3, 1964, none, .embeddedLayer⟩,
  ⟨4, 1874, none, .embeddedLayer⟩,
  ⟨5, 2039, none, .embeddedLayer⟩,
  ⟨6, 1986, none, .embeddedLayer⟩,
  ⟨7, 1507, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-25--nisro_19460025_en 6b34d8f1167f4d70fe647b30da0a6cbc41f183fa6a4596dc1f1beaf2cded816c
example : validPrintEvidence 80 9 [
  ⟨1, 2050, none, .embeddedLayer⟩,
  ⟨2, 2047, none, .embeddedLayer⟩,
  ⟨3, 2311, none, .embeddedLayer⟩,
  ⟨4, 2048, none, .embeddedLayer⟩,
  ⟨5, 1991, none, .embeddedLayer⟩,
  ⟨6, 1951, none, .embeddedLayer⟩,
  ⟨7, 2087, none, .embeddedLayer⟩,
  ⟨8, 1758, none, .embeddedLayer⟩,
  ⟨9, 2381, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-24--nisro_19460024_en e68141b28546e793dc9b085fc8f43f22f4b8c82e05a6ee6cf15a6e1294e142fc
example : validPrintEvidence 80 5 [
  ⟨1, 1342, none, .embeddedLayer⟩,
  ⟨2, 1825, none, .embeddedLayer⟩,
  ⟨3, 2103, none, .embeddedLayer⟩,
  ⟨4, 2297, none, .embeddedLayer⟩,
  ⟨5, 2050, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-23--nisro_19460023_en e574ef22de4617addb9b383e98b9588de3ff7c4287ee00f006fb48b91cfa6d9e
example : validPrintEvidence 80 6 [
  ⟨1, 1733, none, .embeddedLayer⟩,
  ⟨2, 2099, none, .embeddedLayer⟩,
  ⟨3, 2482, none, .embeddedLayer⟩,
  ⟨4, 1906, none, .embeddedLayer⟩,
  ⟨5, 2223, none, .embeddedLayer⟩,
  ⟨6, 1795, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-22--nisro_19460022_en dcf338b0b9ac0fdafe058a5dd132711e571b3f1017934a94e6fa0982ce1f04b1
example : validPrintEvidence 80 2 [
  ⟨1, 1395, none, .embeddedLayer⟩,
  ⟨2, 1534, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-21--nisro_19460021_en b00b54fdb2528dad300c6dc12d8dc7c37e15fb1a3ba64288e01313f4551bc7b1
example : validPrintEvidence 80 2 [
  ⟨1, 1587, none, .embeddedLayer⟩,
  ⟨2, 1754, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-18--nisro_19460018_en 41d341bca787f8cb42873c6319e0266f3397ed251226a0d22032aebdebb995fb
example : validPrintEvidence 80 1 [
  ⟨1, 1694, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-15--nisro_19460015_en 67525dc4ab422b6550b387775bba6cf98d64e425af436fdb49aa6121cdf0be1b
example : validPrintEvidence 80 11 [
  ⟨1, 1603, none, .embeddedLayer⟩,
  ⟨2, 1767, none, .embeddedLayer⟩,
  ⟨3, 1885, none, .embeddedLayer⟩,
  ⟨4, 1974, none, .embeddedLayer⟩,
  ⟨5, 1821, none, .embeddedLayer⟩,
  ⟨6, 1471, none, .embeddedLayer⟩,
  ⟨7, 2274, none, .embeddedLayer⟩,
  ⟨8, 2421, none, .embeddedLayer⟩,
  ⟨9, 2318, none, .embeddedLayer⟩,
  ⟨10, 1805, none, .embeddedLayer⟩,
  ⟨11, 1690, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-14--nisro_19460014_en aa6c377a0066b0899d992862214b86e52dd17c6befc5cbad2177feb306271b52
example : validPrintEvidence 80 2 [
  ⟨1, 1541, none, .embeddedLayer⟩,
  ⟨2, 1809, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-13--nisro_19460013_en 080c8181b6b7b05957f96bec82a05505dc0459b2048dc39358013e718e7dd2b1
example : validPrintEvidence 80 4 [
  ⟨1, 1832, none, .embeddedLayer⟩,
  ⟨2, 1822, none, .embeddedLayer⟩,
  ⟨3, 1589, none, .embeddedLayer⟩,
  ⟨4, 2126, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-11--nisro_19460011_en eac36c5f20782738ce7da6084f7d3f13fce9693e55cf4a5daf1acf13c710c89b
example : validPrintEvidence 80 4 [
  ⟨1, 1724, none, .embeddedLayer⟩,
  ⟨2, 1563, none, .embeddedLayer⟩,
  ⟨3, 1674, none, .embeddedLayer⟩,
  ⟨4, 1466, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-10--nisro_19460010_en ac186c061e8bb1e1a4434bd5f0830bf0dff1673261b0647cce4d6aa98d5781c0
example : validPrintEvidence 80 2 [
  ⟨1, 1410, none, .embeddedLayer⟩,
  ⟨2, 1653, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-9--nisro_19460009_en 8598b4fa10ff5c0570901bb15ba1526d3239d43c5c4eed3fca21286e6a83ee00
example : validPrintEvidence 80 1 [
  ⟨1, 1395, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-8--nisro_19460008_en 1c8fbedb5132fb8b9be052e8df4552cb27c807d0b20c32e15d840a12143b6b98
example : validPrintEvidence 80 2 [
  ⟨1, 1297, none, .embeddedLayer⟩,
  ⟨2, 1449, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-6--nisro_19460006_en 2988e71a48846deef766980318d56eb58b81507563dfd8db53eaaf9b61d9848d
example : validPrintEvidence 80 3 [
  ⟨1, 1590, none, .embeddedLayer⟩,
  ⟨2, 1797, none, .embeddedLayer⟩,
  ⟨3, 1699, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-5--nisro_19460005_en 112b64140d7e1c420c7eafef1782eb7c9f778aea8931170adcfe44389fe91e1e
example : validPrintEvidence 80 11 [
  ⟨1, 1859, none, .embeddedLayer⟩,
  ⟨2, 1485, none, .embeddedLayer⟩,
  ⟨3, 2101, none, .embeddedLayer⟩,
  ⟨4, 2099, none, .embeddedLayer⟩,
  ⟨5, 2256, none, .embeddedLayer⟩,
  ⟨6, 1946, none, .embeddedLayer⟩,
  ⟨7, 2324, none, .embeddedLayer⟩,
  ⟨8, 2202, none, .embeddedLayer⟩,
  ⟨9, 1768, none, .embeddedLayer⟩,
  ⟨10, 2084, none, .embeddedLayer⟩,
  ⟨11, 1682, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-4--nisro_19460004_en 3fe1bd6426156d783f194413598d464d6f76c26f0320f42d52c1e0b0d0d54fb9
example : validPrintEvidence 80 10 [
  ⟨1, 1633, none, .embeddedLayer⟩,
  ⟨2, 1472, none, .embeddedLayer⟩,
  ⟨3, 1595, none, .embeddedLayer⟩,
  ⟨4, 1438, none, .embeddedLayer⟩,
  ⟨5, 2212, none, .embeddedLayer⟩,
  ⟨6, 1825, none, .embeddedLayer⟩,
  ⟨7, 2193, none, .embeddedLayer⟩,
  ⟨8, 2384, none, .embeddedLayer⟩,
  ⟨9, 2186, none, .embeddedLayer⟩,
  ⟨10, 1630, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-3--nisro_19460003_en 93c38bc64eeb8db6bacbd852f4c65695900adb0ea949670af9ee2669c26a24d1
example : validPrintEvidence 80 2 [
  ⟨1, 1536, none, .embeddedLayer⟩,
  ⟨2, 1648, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-2--nisro_19460002_en 74e82e85ecd29a8c541ced088dc7b75045012ddf8a4a270cb1d4320868d3a11a
example : validPrintEvidence 80 2 [
  ⟨1, 1444, none, .embeddedLayer⟩,
  ⟨2, 1424, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1946-2141--uksro_19462141_en c8c28c93994990743b872c217158e4768069a2e21a4e05f0e0d9fe421de79d2e
example : validPrintEvidence 80 3 [
  ⟨1, 0, (some 1984), .ocrDraft⟩,
  ⟨2, 0, (some 2369), .ocrDraft⟩,
  ⟨3, 0, (some 1946), .ocrDraft⟩
] = true := by decide
