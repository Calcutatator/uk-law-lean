import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1946-82--nisro_19460082_en 8403065ca0d8cf5bc55f614f6d445dfbd047a247fdfedeecfc9821b6ae885940
example : validPrintEvidence 80 5 [
  ⟨1, 1425, none, .embeddedLayer⟩,
  ⟨2, 0, (some 0), .noDetectedAlphanumericText⟩,
  ⟨3, 1676, none, .embeddedLayer⟩,
  ⟨4, 1628, none, .embeddedLayer⟩,
  ⟨5, 1374, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-81--nisro_19460081_en 938e83c65c58fc985de303ad8305ab35bca988dc8d9c0c1ebd08520796207313
example : validPrintEvidence 80 2 [
  ⟨1, 1374, none, .embeddedLayer⟩,
  ⟨2, 1512, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-80--nisro_19460080_en 50b7866540fa745d0da259053285e6ca1ac755f268867a2cdf85bf4d057e0db3
example : validPrintEvidence 80 3 [
  ⟨1, 1514, none, .embeddedLayer⟩,
  ⟨2, 1805, none, .embeddedLayer⟩,
  ⟨3, 1553, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-79--nisro_19460079_en 883a51085667399d0180fc74ef5a78a7f2801f52b3a75e5b258ae3a8d118b9bd
example : validPrintEvidence 80 2 [
  ⟨1, 1714, none, .embeddedLayer⟩,
  ⟨2, 1410, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-75--nisro_19460075_en 1784247db748d2d0d03443e0f5ceb7636f6e5e4da6957d74aa99b9d1ee3abdc6
example : validPrintEvidence 80 2 [
  ⟨1, 1512, none, .embeddedLayer⟩,
  ⟨2, 1572, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-74--nisro_19460074_en 78c8cc5b59467f8215b48980fbb980a3f4d15bda7deb2ff531bb279c27410196
example : validPrintEvidence 80 4 [
  ⟨1, 1727, none, .embeddedLayer⟩,
  ⟨2, 1893, none, .embeddedLayer⟩,
  ⟨3, 2116, none, .embeddedLayer⟩,
  ⟨4, 1746, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-69--nisro_19460069_en a9fbcaae19d7c4b90307daf5135b47da05a10058ea76179bfcdd808fb1858479
example : validPrintEvidence 80 1 [
  ⟨1, 1373, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-68--nisro_19460068_en a7a01a6a35073829b303644f97cdc2793db8bc6c257250e4af7da3237512dba7
example : validPrintEvidence 80 2 [
  ⟨1, 1871, none, .embeddedLayer⟩,
  ⟨2, 1512, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-66--nisro_19460066_en 370b7d837bdde97bc74e19ee1db97fd4b95b3e9eee7b391c0c1eed371309f7f3
example : validPrintEvidence 80 3 [
  ⟨1, 1583, none, .embeddedLayer⟩,
  ⟨2, 1577, none, .embeddedLayer⟩,
  ⟨3, 1709, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-65--nisro_19460065_en a2f82a6df6c3679b53bd780e6f9868bfbb489ef819d6c3aa945b607b9ca4a35a
example : validPrintEvidence 80 2 [
  ⟨1, 2133, none, .embeddedLayer⟩,
  ⟨2, 2059, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-64--nisro_19460064_en 5e985694499f4945e6a421048ec12c97209800b3e86839fedf449e08a08d5867
example : validPrintEvidence 80 2 [
  ⟨1, 1361, none, .embeddedLayer⟩,
  ⟨2, 1958, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-63--nisro_19460063_en 2a89ae127a12fb6d1fe5dfa88da7af320e7a34c697e5e0fc7a7732d47bea6dba
example : validPrintEvidence 80 4 [
  ⟨1, 1052, none, .embeddedLayer⟩,
  ⟨2, 2197, none, .embeddedLayer⟩,
  ⟨3, 2057, none, .embeddedLayer⟩,
  ⟨4, 1806, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-62--nisro_19460062_en 240d79f11d88e107802c91f99221b76a3dee83336b02b49043955b066d449c53
example : validPrintEvidence 80 6 [
  ⟨1, 1626, none, .embeddedLayer⟩,
  ⟨2, 2142, none, .embeddedLayer⟩,
  ⟨3, 2248, none, .embeddedLayer⟩,
  ⟨4, 1472, none, .embeddedLayer⟩,
  ⟨5, 1806, none, .embeddedLayer⟩,
  ⟨6, 1521, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-61--nisro_19460061_en 16a1a6521e674b7e0f7554304ff8df83d96cfde1af9d0a980daf5e044403c4eb
example : validPrintEvidence 80 2 [
  ⟨1, 1690, none, .embeddedLayer⟩,
  ⟨2, 1896, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-59--nisro_19460059_en f5d93b9f76d9366afeab01ffbec567dc42fc77a39486d1310f3dd38ea0e795db
example : validPrintEvidence 80 36 [
  ⟨1, 2020, none, .embeddedLayer⟩,
  ⟨2, 1363, none, .embeddedLayer⟩,
  ⟨3, 1439, none, .embeddedLayer⟩,
  ⟨4, 2159, none, .embeddedLayer⟩,
  ⟨5, 2480, none, .embeddedLayer⟩,
  ⟨6, 2206, none, .embeddedLayer⟩,
  ⟨7, 2026, none, .embeddedLayer⟩,
  ⟨8, 1852, none, .embeddedLayer⟩,
  ⟨9, 1997, none, .embeddedLayer⟩,
  ⟨10, 1932, none, .embeddedLayer⟩,
  ⟨11, 2452, none, .embeddedLayer⟩,
  ⟨12, 2153, none, .embeddedLayer⟩,
  ⟨13, 2194, none, .embeddedLayer⟩,
  ⟨14, 2116, none, .embeddedLayer⟩,
  ⟨15, 2056, none, .embeddedLayer⟩,
  ⟨16, 2035, none, .embeddedLayer⟩,
  ⟨17, 2252, none, .embeddedLayer⟩,
  ⟨18, 1980, none, .embeddedLayer⟩,
  ⟨19, 2303, none, .embeddedLayer⟩,
  ⟨20, 1964, none, .embeddedLayer⟩,
  ⟨21, 1791, none, .embeddedLayer⟩,
  ⟨22, 2924, none, .embeddedLayer⟩,
  ⟨23, 2484, none, .embeddedLayer⟩,
  ⟨24, 2017, none, .embeddedLayer⟩,
  ⟨25, 2323, none, .embeddedLayer⟩,
  ⟨26, 2173, none, .embeddedLayer⟩,
  ⟨27, 2406, none, .embeddedLayer⟩,
  ⟨28, 2228, none, .embeddedLayer⟩,
  ⟨29, 1633, none, .embeddedLayer⟩,
  ⟨30, 2983, none, .embeddedLayer⟩,
  ⟨31, 2351, none, .embeddedLayer⟩,
  ⟨32, 1630, none, .embeddedLayer⟩,
  ⟨33, 1038, none, .embeddedLayer⟩,
  ⟨34, 702, none, .embeddedLayer⟩,
  ⟨35, 457, none, .embeddedLayer⟩,
  ⟨36, 1068, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-58--nisro_19460058_en 0a8bc506c3202e546b3b12fa86742f696ef6622cb895765a9a286288d13ea540
example : validPrintEvidence 80 2 [
  ⟨1, 1788, none, .embeddedLayer⟩,
  ⟨2, 1268, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-56--nisro_19460056_en ca27434cf95600c44e477ab373d289f7c58915d891c24836b6ade0d0c28b39f9
example : validPrintEvidence 80 3 [
  ⟨1, 1662, none, .embeddedLayer⟩,
  ⟨2, 2142, none, .embeddedLayer⟩,
  ⟨3, 1663, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-55--nisro_19460055_en ae5b005f7c3c90b6ab6a09c72052427ec80bfb39a79c692b8c05da2cd4c04dc4
example : validPrintEvidence 80 3 [
  ⟨1, 1599, none, .embeddedLayer⟩,
  ⟨2, 1688, none, .embeddedLayer⟩,
  ⟨3, 1691, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-54--nisro_19460054_en 9982fef8275b982f87370939b6693e40ed2fcacc2973b60caf3a6781a5ed0aa2
example : validPrintEvidence 80 2 [
  ⟨1, 1453, none, .embeddedLayer⟩,
  ⟨2, 1548, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-53--nisro_19460053_en 43b655bc6a40837f37bb78bb5d4d54e645f16578fb105ffff082a0e7d2442df1
example : validPrintEvidence 80 50 [
  ⟨1, 1180, none, .embeddedLayer⟩,
  ⟨2, 2011, none, .embeddedLayer⟩,
  ⟨3, 2331, none, .embeddedLayer⟩,
  ⟨4, 2349, none, .embeddedLayer⟩,
  ⟨5, 2433, none, .embeddedLayer⟩,
  ⟨6, 1951, none, .embeddedLayer⟩,
  ⟨7, 2136, none, .embeddedLayer⟩,
  ⟨8, 2401, none, .embeddedLayer⟩,
  ⟨9, 2327, none, .embeddedLayer⟩,
  ⟨10, 1769, none, .embeddedLayer⟩,
  ⟨11, 2338, none, .embeddedLayer⟩,
  ⟨12, 2106, none, .embeddedLayer⟩,
  ⟨13, 2127, none, .embeddedLayer⟩,
  ⟨14, 2461, none, .embeddedLayer⟩,
  ⟨15, 1742, none, .embeddedLayer⟩,
  ⟨16, 1647, none, .embeddedLayer⟩,
  ⟨17, 1198, none, .embeddedLayer⟩,
  ⟨18, 1979, none, .embeddedLayer⟩,
  ⟨19, 2094, none, .embeddedLayer⟩,
  ⟨20, 1548, none, .embeddedLayer⟩,
  ⟨21, 2204, none, .embeddedLayer⟩,
  ⟨22, 1865, none, .embeddedLayer⟩,
  ⟨23, 1441, none, .embeddedLayer⟩,
  ⟨24, 2641, none, .embeddedLayer⟩,
  ⟨25, 1422, none, .embeddedLayer⟩,
  ⟨26, 2914, none, .embeddedLayer⟩,
  ⟨27, 1022, none, .embeddedLayer⟩,
  ⟨28, 1560, none, .embeddedLayer⟩,
  ⟨29, 1419, none, .embeddedLayer⟩,
  ⟨30, 1228, none, .embeddedLayer⟩,
  ⟨31, 1329, none, .embeddedLayer⟩,
  ⟨32, 1457, none, .embeddedLayer⟩,
  ⟨33, 1655, none, .embeddedLayer⟩,
  ⟨34, 950, none, .embeddedLayer⟩,
  ⟨35, 1334, none, .embeddedLayer⟩,
  ⟨36, 1407, none, .embeddedLayer⟩,
  ⟨37, 1619, none, .embeddedLayer⟩,
  ⟨38, 571, none, .embeddedLayer⟩,
  ⟨39, 749, none, .embeddedLayer⟩,
  ⟨40, 1533, none, .embeddedLayer⟩,
  ⟨41, 872, none, .embeddedLayer⟩,
  ⟨42, 1019, none, .embeddedLayer⟩,
  ⟨43, 2226, none, .embeddedLayer⟩,
  ⟨44, 230, none, .embeddedLayer⟩,
  ⟨45, 1381, none, .embeddedLayer⟩,
  ⟨46, 1055, none, .embeddedLayer⟩,
  ⟨47, 1726, none, .embeddedLayer⟩,
  ⟨48, 901, none, .embeddedLayer⟩,
  ⟨49, 393, none, .embeddedLayer⟩,
  ⟨50, 57, (some 489), .ocrDraft⟩
] = true := by decide

-- nisro-1946-52--nisro_19460052_en 311e5555f250b3e1be02202ee6cb048c0a303b6e72fea1df140e2ec6158cd61f
example : validPrintEvidence 80 1 [
  ⟨1, 1662, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-51--nisro_19460051_en cd89591363354f895ce89069a88e41e0f0e6310c29ad30757b69406753e8da71
example : validPrintEvidence 80 2 [
  ⟨1, 1897, none, .embeddedLayer⟩,
  ⟨2, 1864, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-50--nisro_19460050_en 66b616e36a0cf85ed525d5b381e4958e25f7f47ac012fd0f57cc71116b65c02d
example : validPrintEvidence 80 2 [
  ⟨1, 1864, none, .embeddedLayer⟩,
  ⟨2, 1541, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-49--nisro_19460049_en 878fd247bf1c8b39469f158aa69c38023b572603b2ced060d9df4a434a6d7eda
example : validPrintEvidence 80 4 [
  ⟨1, 2503, none, .embeddedLayer⟩,
  ⟨2, 2027, none, .embeddedLayer⟩,
  ⟨3, 1731, none, .embeddedLayer⟩,
  ⟨4, 2243, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-48--nisro_19460048_en 46b7c9c0775f80ad3e0c4b9a646bfd984621595be0310594c077b453284e8deb
example : validPrintEvidence 80 11 [
  ⟨1, 1933, none, .embeddedLayer⟩,
  ⟨2, 2104, none, .embeddedLayer⟩,
  ⟨3, 1817, none, .embeddedLayer⟩,
  ⟨4, 3127, none, .embeddedLayer⟩,
  ⟨5, 2903, none, .embeddedLayer⟩,
  ⟨6, 2643, none, .embeddedLayer⟩,
  ⟨7, 2531, none, .embeddedLayer⟩,
  ⟨8, 2014, none, .embeddedLayer⟩,
  ⟨9, 2206, none, .embeddedLayer⟩,
  ⟨10, 2103, none, .embeddedLayer⟩,
  ⟨11, 1645, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-47--nisro_19460047_en cb5f1df0a0c050635ea5425aaaa27e4350e0505ebedd5808c66d843dbe50939e
example : validPrintEvidence 80 15 [
  ⟨1, 1663, none, .embeddedLayer⟩,
  ⟨2, 1931, none, .embeddedLayer⟩,
  ⟨3, 2077, none, .embeddedLayer⟩,
  ⟨4, 2368, none, .embeddedLayer⟩,
  ⟨5, 2356, none, .embeddedLayer⟩,
  ⟨6, 2118, none, .embeddedLayer⟩,
  ⟨7, 2427, none, .embeddedLayer⟩,
  ⟨8, 2003, none, .embeddedLayer⟩,
  ⟨9, 2101, none, .embeddedLayer⟩,
  ⟨10, 2107, none, .embeddedLayer⟩,
  ⟨11, 1666, none, .embeddedLayer⟩,
  ⟨12, 834, none, .embeddedLayer⟩,
  ⟨13, 1923, none, .embeddedLayer⟩,
  ⟨14, 1951, none, .embeddedLayer⟩,
  ⟨15, 1724, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-46--nisro_19460046_en b860cdf18f95323626f5cdba6f77410c8a74f8573d8281471ca5f024f3da2d28
example : validPrintEvidence 80 1 [
  ⟨1, 1814, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-45--nisro_19460045_en 07c5762afb6ce0551eff7e064f8080b9335d44c0339654526b5ed947eaae2b36
example : validPrintEvidence 80 1 [
  ⟨1, 1222, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-44--nisro_19460044_en 3b07b4fe81597110f6fd7a28b4efb09fe6db8c58905da56153303c3ab14b4666
example : validPrintEvidence 80 2 [
  ⟨1, 1833, none, .embeddedLayer⟩,
  ⟨2, 1496, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-43--nisro_19460043_en 6036f94e7b3d0bacb29a25251ebec7bf0d2ef4cb7bc77e8170a7f555afd4af00
example : validPrintEvidence 80 1 [
  ⟨1, 1514, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-42--nisro_19460042_en 8f2d2bdf3dd80213eb0e2ddc7b3ec50f3a59bbd3597f42a64d5b4015245c196d
example : validPrintEvidence 80 1 [
  ⟨1, 1498, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-41--nisro_19460041_en aae9beb439263c482aa8cef2c95c279175823dcc20be01079a5915b9a8b7ab4f
example : validPrintEvidence 80 1 [
  ⟨1, 1392, none, .embeddedLayer⟩
] = true := by decide
