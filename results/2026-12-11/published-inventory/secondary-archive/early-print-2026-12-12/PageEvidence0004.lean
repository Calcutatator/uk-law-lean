import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1947-91--nisro_19470091_en e58dae00d2ed997427f6a64184049778e24b2ff94818cdc6adae943a263ab497
example : validPrintEvidence 80 1 [
  ⟨1, 1534, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-90--nisro_19470090_en f550dd67e430745439e86514bcde357d4b25c4cfdeaddfcfb646a31631f72ad8
example : validPrintEvidence 80 1 [
  ⟨1, 1528, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-89--nisro_19470089_en c9ce3566a11bbfc2cabc1dca10b2873108c65c0cb6e870be7665b68ba53f932e
example : validPrintEvidence 80 3 [
  ⟨1, 1760, none, .embeddedLayer⟩,
  ⟨2, 2185, none, .embeddedLayer⟩,
  ⟨3, 1510, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-88--nisro_19470088_en dbdf572f28fbad17be354f9fe5a6e89c1ea9222002035f96cf888b661c8c6957
example : validPrintEvidence 80 4 [
  ⟨1, 1825, none, .embeddedLayer⟩,
  ⟨2, 1904, none, .embeddedLayer⟩,
  ⟨3, 2048, none, .embeddedLayer⟩,
  ⟨4, 1571, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-87--nisro_19470087_en 41c7d4efcfb6ecf5aab0567e61e2940138d831fe6a47b9af20a1d7294d819044
example : validPrintEvidence 80 3 [
  ⟨1, 1186, none, .embeddedLayer⟩,
  ⟨2, 1874, none, .embeddedLayer⟩,
  ⟨3, 1937, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-86--nisro_19470086_en 2e1c66b0d7244a5ef6dbc4a4f712172256a9705df17f676dcbcf804531e6900c
example : validPrintEvidence 80 11 [
  ⟨1, 1567, none, .embeddedLayer⟩,
  ⟨2, 1780, none, .embeddedLayer⟩,
  ⟨3, 1844, none, .embeddedLayer⟩,
  ⟨4, 2153, none, .embeddedLayer⟩,
  ⟨5, 1718, none, .embeddedLayer⟩,
  ⟨6, 2000, none, .embeddedLayer⟩,
  ⟨7, 1612, none, .embeddedLayer⟩,
  ⟨8, 1805, none, .embeddedLayer⟩,
  ⟨9, 1455, none, .embeddedLayer⟩,
  ⟨10, 1510, none, .embeddedLayer⟩,
  ⟨11, 1411, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-85--nisro_19470085_en fd59fb17595f3546387fb6236cbcfd4e5b36602c9aebdcda21b078aa9304726c
example : validPrintEvidence 80 2 [
  ⟨1, 1878, none, .embeddedLayer⟩,
  ⟨2, 1149, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-84--nisro_19470084_en 4a4bb0ccfb4364baea7e72d9a8197ae10db1a689dce9b52ea03d4379acbdda8e
example : validPrintEvidence 80 3 [
  ⟨1, 1832, none, .embeddedLayer⟩,
  ⟨2, 2172, none, .embeddedLayer⟩,
  ⟨3, 1674, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-83--nisro_19470083_en 49db77da2385e9653b83c79cf4112ee8ce824e24960aadceeba141e671f419f3
example : validPrintEvidence 80 4 [
  ⟨1, 1454, none, .embeddedLayer⟩,
  ⟨2, 1939, none, .embeddedLayer⟩,
  ⟨3, 2089, none, .embeddedLayer⟩,
  ⟨4, 1780, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-82--nisro_19470082_en b1ea947b869d1ecf4a001a0653895b2c9de0087874234915aa829ae862c1ae21
example : validPrintEvidence 80 4 [
  ⟨1, 1505, none, .embeddedLayer⟩,
  ⟨2, 2187, none, .embeddedLayer⟩,
  ⟨3, 1970, none, .embeddedLayer⟩,
  ⟨4, 1454, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-81--nisro_19470081_en fd4cc0799fea95323c2f2f0fc5efb695e19fbe632408caf2c14504d93a956d6c
example : validPrintEvidence 80 1 [
  ⟨1, 1532, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-80--nisro_19470080_en ea59ffd80099c74dbeb9ed6fbf43d9b5454cd28194fd7e10bf3c2ede788db0de
example : validPrintEvidence 80 2 [
  ⟨1, 1574, none, .embeddedLayer⟩,
  ⟨2, 1608, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-79--nisro_19470079_en c054421a45fcfb1f55553e4b9ff1d2c59f164473f941130974ccbb6e23cdd0e4
example : validPrintEvidence 80 15 [
  ⟨1, 1423, none, .embeddedLayer⟩,
  ⟨2, 2076, none, .embeddedLayer⟩,
  ⟨3, 2478, none, .embeddedLayer⟩,
  ⟨4, 1990, none, .embeddedLayer⟩,
  ⟨5, 2219, none, .embeddedLayer⟩,
  ⟨6, 1746, none, .embeddedLayer⟩,
  ⟨7, 2249, none, .embeddedLayer⟩,
  ⟨8, 2037, none, .embeddedLayer⟩,
  ⟨9, 2058, none, .embeddedLayer⟩,
  ⟨10, 1879, none, .embeddedLayer⟩,
  ⟨11, 2209, none, .embeddedLayer⟩,
  ⟨12, 1983, none, .embeddedLayer⟩,
  ⟨13, 1896, none, .embeddedLayer⟩,
  ⟨14, 2079, none, .embeddedLayer⟩,
  ⟨15, 1833, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-78--nisro_19470078_en 2ca6fbc952f8565647178223bc5f5fbe972dfa8fbde19f99eb31aa24b8248723
example : validPrintEvidence 80 9 [
  ⟨1, 1776, none, .embeddedLayer⟩,
  ⟨2, 1932, none, .embeddedLayer⟩,
  ⟨3, 2192, none, .embeddedLayer⟩,
  ⟨4, 1923, none, .embeddedLayer⟩,
  ⟨5, 1993, none, .embeddedLayer⟩,
  ⟨6, 1961, none, .embeddedLayer⟩,
  ⟨7, 1945, none, .embeddedLayer⟩,
  ⟨8, 2060, none, .embeddedLayer⟩,
  ⟨9, 1616, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-77--nisro_19470077_en 48b72729dc46a1d9438ea21c238c2a625d8d2f8a992755b3f96a463e98648a92
example : validPrintEvidence 80 7 [
  ⟨1, 2181, none, .embeddedLayer⟩,
  ⟨2, 1764, none, .embeddedLayer⟩,
  ⟨3, 2216, none, .embeddedLayer⟩,
  ⟨4, 2451, none, .embeddedLayer⟩,
  ⟨5, 2555, none, .embeddedLayer⟩,
  ⟨6, 2665, none, .embeddedLayer⟩,
  ⟨7, 2761, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-76--nisro_19470076_en 9719ee1c5ea507be2d62979a566b8f2918ccf6d1db48ea4ecd4a31400db1d671
example : validPrintEvidence 80 2 [
  ⟨1, 1629, none, .embeddedLayer⟩,
  ⟨2, 1567, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-75--nisro_19470075_en 90f63047c345a6e5865ad05f0cd04606af50837b280403c8826e3d955f1cda47
example : validPrintEvidence 80 2 [
  ⟨1, 2164, none, .embeddedLayer⟩,
  ⟨2, 1747, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-74--nisro_19470074_en a83669934b05c35e070118e13fbd6c2cecbcb845ea61cc2b9c567e41ba6a0e15
example : validPrintEvidence 80 2 [
  ⟨1, 1610, none, .embeddedLayer⟩,
  ⟨2, 1671, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-73--nisro_19470073_en 1fda091685af788b3cef106da7bb015e36fb1b8586036679a12ce12921be6e95
example : validPrintEvidence 80 6 [
  ⟨1, 1764, none, .embeddedLayer⟩,
  ⟨2, 1937, none, .embeddedLayer⟩,
  ⟨3, 1856, none, .embeddedLayer⟩,
  ⟨4, 2054, none, .embeddedLayer⟩,
  ⟨5, 2067, none, .embeddedLayer⟩,
  ⟨6, 1817, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-72--nisro_19470072_en d07fe154687f36608328efa1261af00cb183da0a4fea249807da44ae9fa61822
example : validPrintEvidence 80 3 [
  ⟨1, 1411, none, .embeddedLayer⟩,
  ⟨2, 1950, none, .embeddedLayer⟩,
  ⟨3, 1667, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-71--nisro_19470071_en a0bd604a9fe9cfcffdf38fae791fd1480f27b9f23d79317b85cad9e84888af97
example : validPrintEvidence 80 3 [
  ⟨1, 759, none, .embeddedLayer⟩,
  ⟨2, 1791, none, .embeddedLayer⟩,
  ⟨3, 1561, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-69--nisro_19470069_en fda62f9321eb3ac7992d3fbf6e7b3a3cd7487f1b7dac5e7eb9b8a9fe3efa96c5
example : validPrintEvidence 80 3 [
  ⟨1, 1747, none, .embeddedLayer⟩,
  ⟨2, 1836, none, .embeddedLayer⟩,
  ⟨3, 1364, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-66--nisro_19470066_en 4f06db093d5481e12ef194a004580170846596e71c366afe8193d63f0c88e2ec
example : validPrintEvidence 80 1 [
  ⟨1, 1377, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-65--nisro_19470065_en f99effdd8cd75a8b405c8cd872d04a0c506c20665cc843aec91fe48e0936d36c
example : validPrintEvidence 80 1 [
  ⟨1, 1419, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-64--nisro_19470064_en 415548224fc5e68094657ee078857ea064c711dbef42e143b79092da7f492d89
example : validPrintEvidence 80 1 [
  ⟨1, 1676, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-63--nisro_19470063_en 462fc25b8fbda7ac43ac79b0f2f0aff8e3c99e91b8a092b13a7b26d09e95eaee
example : validPrintEvidence 80 2 [
  ⟨1, 1707, none, .embeddedLayer⟩,
  ⟨2, 2120, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-62--nisro_19470062_en 2324b151d055e8082c5e68eb344196c73f3924242b5db90ad317020ed5875f29
example : validPrintEvidence 80 2 [
  ⟨1, 1873, none, .embeddedLayer⟩,
  ⟨2, 1877, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-61--nisro_19470061_en b06885fbc63542f694a5ad4e489b6d82efddabfc32470cd78cd2b66212b89006
example : validPrintEvidence 80 1 [
  ⟨1, 1933, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-60--nisro_19470060_en 29dca29e415b604a98a957223a3b9d14440d54aa7904ab048205c9a24cef7560
example : validPrintEvidence 80 28 [
  ⟨1, 1230, none, .embeddedLayer⟩,
  ⟨2, 2020, none, .embeddedLayer⟩,
  ⟨3, 1971, none, .embeddedLayer⟩,
  ⟨4, 2298, none, .embeddedLayer⟩,
  ⟨5, 2518, none, .embeddedLayer⟩,
  ⟨6, 2476, none, .embeddedLayer⟩,
  ⟨7, 2078, none, .embeddedLayer⟩,
  ⟨8, 2354, none, .embeddedLayer⟩,
  ⟨9, 2296, none, .embeddedLayer⟩,
  ⟨10, 2386, none, .embeddedLayer⟩,
  ⟨11, 2245, none, .embeddedLayer⟩,
  ⟨12, 2359, none, .embeddedLayer⟩,
  ⟨13, 2233, none, .embeddedLayer⟩,
  ⟨14, 2454, none, .embeddedLayer⟩,
  ⟨15, 1743, none, .embeddedLayer⟩,
  ⟨16, 1202, none, .embeddedLayer⟩,
  ⟨17, 1142, none, .embeddedLayer⟩,
  ⟨18, 2601, none, .embeddedLayer⟩,
  ⟨19, 1733, none, .embeddedLayer⟩,
  ⟨20, 1470, none, .embeddedLayer⟩,
  ⟨21, 1728, none, .embeddedLayer⟩,
  ⟨22, 1159, none, .embeddedLayer⟩,
  ⟨23, 2026, none, .embeddedLayer⟩,
  ⟨24, 1265, none, .embeddedLayer⟩,
  ⟨25, 2161, none, .embeddedLayer⟩,
  ⟨26, 583, none, .embeddedLayer⟩,
  ⟨27, 1828, none, .embeddedLayer⟩,
  ⟨28, 2173, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-59--nisro_19470059_en a683b7870ad514479793da53c06ba8604110b221c50b7f65f142bcfd925134e0
example : validPrintEvidence 80 2 [
  ⟨1, 1667, none, .embeddedLayer⟩,
  ⟨2, 1553, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-58--nisro_19470058_en a2707c6db6425e6b9dc2e5ca2a8e7494b346b549f5c57815bebe1c74081695c3
example : validPrintEvidence 80 9 [
  ⟨1, 1632, none, .embeddedLayer⟩,
  ⟨2, 2102, none, .embeddedLayer⟩,
  ⟨3, 2136, none, .embeddedLayer⟩,
  ⟨4, 2191, none, .embeddedLayer⟩,
  ⟨5, 2064, none, .embeddedLayer⟩,
  ⟨6, 1785, none, .embeddedLayer⟩,
  ⟨7, 1399, none, .embeddedLayer⟩,
  ⟨8, 834, none, .embeddedLayer⟩,
  ⟨9, 909, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-57--nisro_19470057_en 640b7a1f81d10a974e464e4ecff14ddb0dad44f689f465459b50b7a13bd5e999
example : validPrintEvidence 80 2 [
  ⟨1, 1592, none, .embeddedLayer⟩,
  ⟨2, 1753, none, .embeddedLayer⟩
] = true := by decide
