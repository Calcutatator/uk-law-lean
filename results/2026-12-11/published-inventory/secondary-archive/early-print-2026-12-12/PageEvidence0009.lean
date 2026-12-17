import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1946-162--nisro_19460162_en 1c4eecc4b0d4d18660e6822ffd251f26c4dba323894a9661ce73a98f0eaa969e
example : validPrintEvidence 80 1 [
  ⟨1, 1658, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-161--nisro_19460161_en af61a5dba38aceb7a765c5193bb0ebc61c8c038fcf7d6e1862ae1adf07544c5f
example : validPrintEvidence 80 28 [
  ⟨1, 1466, none, .embeddedLayer⟩,
  ⟨2, 1281, none, .embeddedLayer⟩,
  ⟨3, 1998, none, .embeddedLayer⟩,
  ⟨4, 1402, none, .embeddedLayer⟩,
  ⟨5, 1447, none, .embeddedLayer⟩,
  ⟨6, 1795, none, .embeddedLayer⟩,
  ⟨7, 1876, none, .embeddedLayer⟩,
  ⟨8, 1730, none, .embeddedLayer⟩,
  ⟨9, 1584, none, .embeddedLayer⟩,
  ⟨10, 1942, none, .embeddedLayer⟩,
  ⟨11, 1422, none, .embeddedLayer⟩,
  ⟨12, 1729, none, .embeddedLayer⟩,
  ⟨13, 1355, none, .embeddedLayer⟩,
  ⟨14, 1827, none, .embeddedLayer⟩,
  ⟨15, 2149, none, .embeddedLayer⟩,
  ⟨16, 2193, none, .embeddedLayer⟩,
  ⟨17, 2253, none, .embeddedLayer⟩,
  ⟨18, 2286, none, .embeddedLayer⟩,
  ⟨19, 2505, none, .embeddedLayer⟩,
  ⟨20, 1628, none, .embeddedLayer⟩,
  ⟨21, 1595, none, .embeddedLayer⟩,
  ⟨22, 1934, none, .embeddedLayer⟩,
  ⟨23, 1995, none, .embeddedLayer⟩,
  ⟨24, 1938, none, .embeddedLayer⟩,
  ⟨25, 1925, none, .embeddedLayer⟩,
  ⟨26, 1456, none, .embeddedLayer⟩,
  ⟨27, 845, none, .embeddedLayer⟩,
  ⟨28, 1424, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-160--nisro_19460160_en b4bfa60312c33b95dd2ba074a719107d82b4a808e543a6a29c0d9f01b39f554a
example : validPrintEvidence 80 4 [
  ⟨1, 1469, none, .embeddedLayer⟩,
  ⟨2, 1883, none, .embeddedLayer⟩,
  ⟨3, 1836, none, .embeddedLayer⟩,
  ⟨4, 1545, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-159--nisro_19460159_en 25db6561e0b65fc2d2448498b65ec4d78110f5368beee26236a7a37e999b321c
example : validPrintEvidence 80 6 [
  ⟨1, 2293, none, .embeddedLayer⟩,
  ⟨2, 1628, none, .embeddedLayer⟩,
  ⟨3, 2352, none, .embeddedLayer⟩,
  ⟨4, 2819, none, .embeddedLayer⟩,
  ⟨5, 2763, none, .embeddedLayer⟩,
  ⟨6, 1788, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-158--nisro_19460158_en 150efdb8f289b9d520d5b86e18cfa68cfd2117bec4047d6a87d232658d8bcfb8
example : validPrintEvidence 80 2 [
  ⟨1, 1659, none, .embeddedLayer⟩,
  ⟨2, 1694, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-157--nisro_19460157_en 10987884d0beb73441f5e2fe6b990ca60c3bd92753c34dceda769e59e742f113
example : validPrintEvidence 80 6 [
  ⟨1, 1979, none, .embeddedLayer⟩,
  ⟨2, 2087, none, .embeddedLayer⟩,
  ⟨3, 2256, none, .embeddedLayer⟩,
  ⟨4, 2304, none, .embeddedLayer⟩,
  ⟨5, 2733, none, .embeddedLayer⟩,
  ⟨6, 2680, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-156--nisro_19460156_en d441187b1659481570a2ed47d9e41afc2779adacebe3d5c269bff4f4877b3edd
example : validPrintEvidence 80 16 [
  ⟨1, 1298, none, .embeddedLayer⟩,
  ⟨2, 2115, none, .embeddedLayer⟩,
  ⟨3, 2162, none, .embeddedLayer⟩,
  ⟨4, 3068, none, .embeddedLayer⟩,
  ⟨5, 1711, none, .embeddedLayer⟩,
  ⟨6, 1314, none, .embeddedLayer⟩,
  ⟨7, 1234, none, .embeddedLayer⟩,
  ⟨8, 1702, none, .embeddedLayer⟩,
  ⟨9, 1732, none, .embeddedLayer⟩,
  ⟨10, 2269, none, .embeddedLayer⟩,
  ⟨11, 2562, none, .embeddedLayer⟩,
  ⟨12, 2733, none, .embeddedLayer⟩,
  ⟨13, 2842, none, .embeddedLayer⟩,
  ⟨14, 2393, none, .embeddedLayer⟩,
  ⟨15, 1438, none, .embeddedLayer⟩,
  ⟨16, 1215, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-155--nisro_19460155_en bdc4d59d655cbe2a9ae57ea8a81858fb8ab1961244952ddfe373f6827f209606
example : validPrintEvidence 80 23 [
  ⟨1, 1821, none, .embeddedLayer⟩,
  ⟨2, 2014, none, .embeddedLayer⟩,
  ⟨3, 3133, none, .embeddedLayer⟩,
  ⟨4, 2682, none, .embeddedLayer⟩,
  ⟨5, 2408, none, .embeddedLayer⟩,
  ⟨6, 1990, none, .embeddedLayer⟩,
  ⟨7, 1662, none, .embeddedLayer⟩,
  ⟨8, 1336, none, .embeddedLayer⟩,
  ⟨9, 1432, none, .embeddedLayer⟩,
  ⟨10, 1458, none, .embeddedLayer⟩,
  ⟨11, 1821, none, .embeddedLayer⟩,
  ⟨12, 1605, none, .embeddedLayer⟩,
  ⟨13, 1902, none, .embeddedLayer⟩,
  ⟨14, 1407, none, .embeddedLayer⟩,
  ⟨15, 2215, none, .embeddedLayer⟩,
  ⟨16, 2378, none, .embeddedLayer⟩,
  ⟨17, 2766, none, .embeddedLayer⟩,
  ⟨18, 2954, none, .embeddedLayer⟩,
  ⟨19, 2283, none, .embeddedLayer⟩,
  ⟨20, 2327, none, .embeddedLayer⟩,
  ⟨21, 2124, none, .embeddedLayer⟩,
  ⟨22, 1045, none, .embeddedLayer⟩,
  ⟨23, 1590, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-154--nisro_19460154_en dbcccc5895380cf76a22e2cda70cf52a8ea647e8a4115e0f99376b5a959972a3
example : validPrintEvidence 80 1 [
  ⟨1, 1321, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-153--nisro_19460153_en fd619df21ffe026a47add4ce414beb647e26c074145c79b8499fd3ee8380b561
example : validPrintEvidence 80 7 [
  ⟨1, 2020, none, .embeddedLayer⟩,
  ⟨2, 1591, none, .embeddedLayer⟩,
  ⟨3, 2658, none, .embeddedLayer⟩,
  ⟨4, 2488, none, .embeddedLayer⟩,
  ⟨5, 2752, none, .embeddedLayer⟩,
  ⟨6, 2605, none, .embeddedLayer⟩,
  ⟨7, 1946, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-150--nisro_19460150_en d183e49e46ece22d9e47eda956760d969933c43d5debb93ee13cd15d4dbccb69
example : validPrintEvidence 80 3 [
  ⟨1, 1289, none, .embeddedLayer⟩,
  ⟨2, 1794, none, .embeddedLayer⟩,
  ⟨3, 814, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-149--nisro_19460149_en ff11c4604993683a83ae1753eff182197b7c02ef5946f00aaee1493ef1877fb1
example : validPrintEvidence 80 1 [
  ⟨1, 1496, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-146--nisro_19460146_en 39a06055a6eb04a436cf466090372504dbdf1df792191bfa0c012e07916ed8dd
example : validPrintEvidence 80 9 [
  ⟨1, 2247, none, .embeddedLayer⟩,
  ⟨2, 1890, none, .embeddedLayer⟩,
  ⟨3, 1827, none, .embeddedLayer⟩,
  ⟨4, 1068, none, .embeddedLayer⟩,
  ⟨5, 1197, none, .embeddedLayer⟩,
  ⟨6, 1093, none, .embeddedLayer⟩,
  ⟨7, 1135, none, .embeddedLayer⟩,
  ⟨8, 1340, none, .embeddedLayer⟩,
  ⟨9, 2024, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-145--nisro_19460145_en e25f92bd521e3d06bd17283445f0519a6d63c5c6351a143aeb56cc480505b7e8
example : validPrintEvidence 80 8 [
  ⟨1, 1924, none, .embeddedLayer⟩,
  ⟨2, 1392, none, .embeddedLayer⟩,
  ⟨3, 1289, none, .embeddedLayer⟩,
  ⟨4, 1010, none, .embeddedLayer⟩,
  ⟨5, 1381, none, .embeddedLayer⟩,
  ⟨6, 2713, none, .embeddedLayer⟩,
  ⟨7, 2589, none, .embeddedLayer⟩,
  ⟨8, 2229, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-144--nisro_19460144_en 3d5b8b4a32155e90ccc41f86c956b4ffe0a915a83805dc0d0da76e1d9caa2214
example : validPrintEvidence 80 2 [
  ⟨1, 1526, none, .embeddedLayer⟩,
  ⟨2, 1512, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-143--nisro_19460143_en d83aa68162663d2c5b80a460910cd8f615ef24be689f6c2cf8e0ccc7b6963da6
example : validPrintEvidence 80 6 [
  ⟨1, 2229, none, .embeddedLayer⟩,
  ⟨2, 1938, none, .embeddedLayer⟩,
  ⟨3, 2745, none, .embeddedLayer⟩,
  ⟨4, 2371, none, .embeddedLayer⟩,
  ⟨5, 2808, none, .embeddedLayer⟩,
  ⟨6, 2766, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-141--nisro_19460141_en 518f585766cc0a9a203025bef620138fd48ba17ab66482e95cc78bc2ca667650
example : validPrintEvidence 80 1 [
  ⟨1, 1507, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-140--nisro_19460140_en bb28fa3a06c85004bdec758c0160ec3fe4a90633770c4ab13b02eb8c0fa65a32
example : validPrintEvidence 80 2 [
  ⟨1, 1841, none, .embeddedLayer⟩,
  ⟨2, 1848, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-139--nisro_19460139_en bf63512108d5a8767499116f5352cda9e45ff81c34de7ef74277bb1c57af9c26
example : validPrintEvidence 80 2 [
  ⟨1, 1443, none, .embeddedLayer⟩,
  ⟨2, 1897, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-138--nisro_19460138_en dad8353a61c25356ec6c5327d05d34ee4bb5bd066ff7937d217a601d0c7323f4
example : validPrintEvidence 80 12 [
  ⟨1, 2243, none, .embeddedLayer⟩,
  ⟨2, 2059, none, .embeddedLayer⟩,
  ⟨3, 2189, none, .embeddedLayer⟩,
  ⟨4, 2391, none, .embeddedLayer⟩,
  ⟨5, 2473, none, .embeddedLayer⟩,
  ⟨6, 1339, none, .embeddedLayer⟩,
  ⟨7, 849, none, .embeddedLayer⟩,
  ⟨8, 1292, none, .embeddedLayer⟩,
  ⟨9, 1919, none, .embeddedLayer⟩,
  ⟨10, 1619, none, .embeddedLayer⟩,
  ⟨11, 1915, none, .embeddedLayer⟩,
  ⟨12, 2280, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-137--nisro_19460137_en f650e5513e783adbd7d40311225d664997bd41c93637f3a7417c4f09fc7aa04b
example : validPrintEvidence 80 12 [
  ⟨1, 2109, none, .embeddedLayer⟩,
  ⟨2, 775, none, .embeddedLayer⟩,
  ⟨3, 1300, none, .embeddedLayer⟩,
  ⟨4, 1406, none, .embeddedLayer⟩,
  ⟨5, 1191, none, .embeddedLayer⟩,
  ⟨6, 678, none, .embeddedLayer⟩,
  ⟨7, 978, none, .embeddedLayer⟩,
  ⟨8, 422, none, .embeddedLayer⟩,
  ⟨9, 2507, none, .embeddedLayer⟩,
  ⟨10, 2770, none, .embeddedLayer⟩,
  ⟨11, 2622, none, .embeddedLayer⟩,
  ⟨12, 1984, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-136--nisro_19460136_en c5a364aa7e5d1c8fd90e6dec27f9402a7a4133c14c3a48b212c6939f64761ae1
example : validPrintEvidence 80 18 [
  ⟨1, 1771, none, .embeddedLayer⟩,
  ⟨2, 1303, none, .embeddedLayer⟩,
  ⟨3, 1944, none, .embeddedLayer⟩,
  ⟨4, 2108, none, .embeddedLayer⟩,
  ⟨5, 1756, none, .embeddedLayer⟩,
  ⟨6, 2397, none, .embeddedLayer⟩,
  ⟨7, 2120, none, .embeddedLayer⟩,
  ⟨8, 1973, none, .embeddedLayer⟩,
  ⟨9, 2201, none, .embeddedLayer⟩,
  ⟨10, 2190, none, .embeddedLayer⟩,
  ⟨11, 2078, none, .embeddedLayer⟩,
  ⟨12, 2191, none, .embeddedLayer⟩,
  ⟨13, 1287, none, .embeddedLayer⟩,
  ⟨14, 1179, none, .embeddedLayer⟩,
  ⟨15, 1331, none, .embeddedLayer⟩,
  ⟨16, 1815, none, .embeddedLayer⟩,
  ⟨17, 998, none, .embeddedLayer⟩,
  ⟨18, 1590, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-135--nisro_19460135_en d3d64d196f3875145307afd9ef49ffdc7e62b76b0bd2f1ffd1fccff39c1e64b1
example : validPrintEvidence 80 2 [
  ⟨1, 1857, none, .embeddedLayer⟩,
  ⟨2, 1575, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-134--nisro_19460134_en bff20f8c72984bec351003d182c1abc9ba214aa5f74875f894a0526b6ca911d3
example : validPrintEvidence 80 6 [
  ⟨1, 2117, none, .embeddedLayer⟩,
  ⟨2, 1923, none, .embeddedLayer⟩,
  ⟨3, 1197, none, .embeddedLayer⟩,
  ⟨4, 2731, none, .embeddedLayer⟩,
  ⟨5, 2478, none, .embeddedLayer⟩,
  ⟨6, 1964, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-133--nisro_19460133_en 85604f14ca71debe329bba4128468a30c7c67c938a6e7fb678d996f35179f78a
example : validPrintEvidence 80 8 [
  ⟨1, 1924, none, .embeddedLayer⟩,
  ⟨2, 2184, none, .embeddedLayer⟩,
  ⟨3, 612, none, .embeddedLayer⟩,
  ⟨4, 2625, none, .embeddedLayer⟩,
  ⟨5, 2216, none, .embeddedLayer⟩,
  ⟨6, 2379, none, .embeddedLayer⟩,
  ⟨7, 2912, none, .embeddedLayer⟩,
  ⟨8, 1908, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-132--nisro_19460132_en e6e7fe08fba00416538ec8e91e76b552168504fa23dc09ce38af3fc9883e4034
example : validPrintEvidence 80 5 [
  ⟨1, 1980, none, .embeddedLayer⟩,
  ⟨2, 1139, none, .embeddedLayer⟩,
  ⟨3, 1588, none, .embeddedLayer⟩,
  ⟨4, 1635, none, .embeddedLayer⟩,
  ⟨5, 2099, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-131--nisro_19460131_en 790b5f7bc311f1eb7b7b163f089673a65e89e7a7f83030b9ce95d5eda8aa8e44
example : validPrintEvidence 80 3 [
  ⟨1, 1864, none, .embeddedLayer⟩,
  ⟨2, 3378, none, .embeddedLayer⟩,
  ⟨3, 2236, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-130--nisro_19460130_en d78435b00a671c78628394a47c63591a540b68a73a2ca4ede3fe083247e3d8aa
example : validPrintEvidence 80 2 [
  ⟨1, 2067, none, .embeddedLayer⟩,
  ⟨2, 1536, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-129--nisro_19460129_en a871f9e3a051d9b99e91914823b3a20eabbadf7363f4392704c30527d61b382c
example : validPrintEvidence 80 1 [
  ⟨1, 1709, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-128--nisro_19460128_en 4f419d07e208577b74164af6fa95dd1da9f3ef7188e8817f490d4fc44a3fda64
example : validPrintEvidence 80 3 [
  ⟨1, 1648, none, .embeddedLayer⟩,
  ⟨2, 1935, none, .embeddedLayer⟩,
  ⟨3, 2641, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-127--nisro_19460127_en 4e96046cc6fe57b10470b06cbe8fd206fe3d908108dd48072d6397545dcbc562
example : validPrintEvidence 80 4 [
  ⟨1, 1888, none, .embeddedLayer⟩,
  ⟨2, 1714, none, .embeddedLayer⟩,
  ⟨3, 1827, none, .embeddedLayer⟩,
  ⟨4, 1711, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-126--nisro_19460126_en fb28b15cd725f89371d81c98ef5ecdb9eaa1604f1ae972f76784cfe3e424ddb2
example : validPrintEvidence 80 6 [
  ⟨1, 2179, none, .embeddedLayer⟩,
  ⟨2, 2096, none, .embeddedLayer⟩,
  ⟨3, 2537, none, .embeddedLayer⟩,
  ⟨4, 2180, none, .embeddedLayer⟩,
  ⟨5, 2668, none, .embeddedLayer⟩,
  ⟨6, 2513, none, .embeddedLayer⟩
] = true := by decide
