import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- uksro-1947-461--uksro_19470461_en 86d0db9f8957c2ab4020d3c951cd05cad58f5cf4eb8e5751797d79d129a179a4
example : validPrintEvidence 80 2 [
  ⟨1, 0, (some 1609), .ocrDraft⟩,
  ⟨2, 0, (some 1523), .ocrDraft⟩
] = true := by decide

-- nisro-1946-229--nisro_19460229_en f181c5b68cad2d20881ae89761f47e84918de525993f969bf2eeca8de07bab47
example : validPrintEvidence 80 5 [
  ⟨1, 1699, none, .embeddedLayer⟩,
  ⟨2, 1594, none, .embeddedLayer⟩,
  ⟨3, 1159, none, .embeddedLayer⟩,
  ⟨4, 1798, none, .embeddedLayer⟩,
  ⟨5, 1211, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-228--nisro_19460228_en 67e3356f6435904733020a9721beb2f1f6172ff56f9147e9337a39094f462447
example : validPrintEvidence 80 2 [
  ⟨1, 1529, none, .embeddedLayer⟩,
  ⟨2, 1597, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-226--nisro_19460226_en 5c30843a6898182f81e10f236ff9851dafb08ebaab7e03fca1cc91aba3ca89ad
example : validPrintEvidence 80 3 [
  ⟨1, 2641, none, .embeddedLayer⟩,
  ⟨2, 1575, none, .embeddedLayer⟩,
  ⟨3, 1572, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-225--nisro_19460225_en 377d5593fc2630c900d14f13cad1fff9981e333c939116ae8970fb5f1d4a4050
example : validPrintEvidence 80 2 [
  ⟨1, 1631, none, .embeddedLayer⟩,
  ⟨2, 1864, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-224--nisro_19460224_en a0c08c0b56d25bcf70413359c89ab90faba1e527c8f8def1c8977911a4ce2ae6
example : validPrintEvidence 80 2 [
  ⟨1, 1725, none, .embeddedLayer⟩,
  ⟨2, 1631, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-223--nisro_19460223_en 4c0a195d5fd04a25aec22358b02d58a5ea0a2e627fe4c9a5b993cfb21177c39a
example : validPrintEvidence 80 1 [
  ⟨1, 1463, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-222--nisro_19460222_en f81fb8383d5191814d83243fcb9d15d1f2f0bbea3066d84306db43dd7819fe15
example : validPrintEvidence 80 2 [
  ⟨1, 1538, none, .embeddedLayer⟩,
  ⟨2, 1529, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-221--nisro_19460221_en 73f71111296c25542e28a515cd684d819edbd7c3d8fdca48a6d2a89837efdcd5
example : validPrintEvidence 80 1 [
  ⟨1, 1463, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-220--nisro_19460220_en 9ce961dd59e326088ae21c5ac8fffeff5025051f083fcd3e3fe104525ebf58ba
example : validPrintEvidence 80 1 [
  ⟨1, 1572, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-219--nisro_19460219_en 12867683ad521d6a7661a34188ba3d130c2b2514db23545fea7abe73735d1ce3
example : validPrintEvidence 80 8 [
  ⟨1, 2151, none, .embeddedLayer⟩,
  ⟨2, 1821, none, .embeddedLayer⟩,
  ⟨3, 2505, none, .embeddedLayer⟩,
  ⟨4, 1730, none, .embeddedLayer⟩,
  ⟨5, 2276, none, .embeddedLayer⟩,
  ⟨6, 2369, none, .embeddedLayer⟩,
  ⟨7, 2862, none, .embeddedLayer⟩,
  ⟨8, 2196, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-218--nisro_19460218_en 8b52983958e54ae296d0dd962808c3e001e4a1d031960c301a4354836b48ba3e
example : validPrintEvidence 80 15 [
  ⟨1, 2196, none, .embeddedLayer⟩,
  ⟨2, 1945, none, .embeddedLayer⟩,
  ⟨3, 1079, none, .embeddedLayer⟩,
  ⟨4, 351, none, .embeddedLayer⟩,
  ⟨5, 1254, none, .embeddedLayer⟩,
  ⟨6, 854, none, .embeddedLayer⟩,
  ⟨7, 834, none, .embeddedLayer⟩,
  ⟨8, 860, none, .embeddedLayer⟩,
  ⟨9, 1224, none, .embeddedLayer⟩,
  ⟨10, 1384, none, .embeddedLayer⟩,
  ⟨11, 1331, none, .embeddedLayer⟩,
  ⟨12, 2181, none, .embeddedLayer⟩,
  ⟨13, 2399, none, .embeddedLayer⟩,
  ⟨14, 2792, none, .embeddedLayer⟩,
  ⟨15, 1924, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-217--nisro_19460217_en b090ba3a68eb119e7b9bd35bd212947200282e87d318e39f4291c67fea2a442a
example : validPrintEvidence 80 2 [
  ⟨1, 1653, none, .embeddedLayer⟩,
  ⟨2, 1373, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-216--nisro_19460216_en a9a28d5364b075a4b4e11263ef70c50bd3c180d62c0377845b123de90dc36c74
example : validPrintEvidence 80 1 [
  ⟨1, 1547, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-215--nisro_19460215_en 6c6cdb779c55a5052c1b9af67d4e27844bbaa9162ffa87332d0a798956789157
example : validPrintEvidence 80 2 [
  ⟨1, 1555, none, .embeddedLayer⟩,
  ⟨2, 1334, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-214--nisro_19460214_en 0a7074f34590892133a64b6a0719ba9f28eee11e23610b42fc2f0f51570d0fa7
example : validPrintEvidence 80 12 [
  ⟨1, 1692, none, .embeddedLayer⟩,
  ⟨2, 1693, none, .embeddedLayer⟩,
  ⟨3, 1985, none, .embeddedLayer⟩,
  ⟨4, 2126, none, .embeddedLayer⟩,
  ⟨5, 1956, none, .embeddedLayer⟩,
  ⟨6, 2107, none, .embeddedLayer⟩,
  ⟨7, 1934, none, .embeddedLayer⟩,
  ⟨8, 2035, none, .embeddedLayer⟩,
  ⟨9, 2012, none, .embeddedLayer⟩,
  ⟨10, 1939, none, .embeddedLayer⟩,
  ⟨11, 2080, none, .embeddedLayer⟩,
  ⟨12, 1857, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-213--nisro_19460213_en 6ebe23b10d059b1abf43b90ea9dc4b008242ff1e85e40feb0642595c4380b057
example : validPrintEvidence 80 6 [
  ⟨1, 1984, none, .embeddedLayer⟩,
  ⟨2, 1906, none, .embeddedLayer⟩,
  ⟨3, 2447, none, .embeddedLayer⟩,
  ⟨4, 2699, none, .embeddedLayer⟩,
  ⟨5, 2634, none, .embeddedLayer⟩,
  ⟨6, 1871, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-212--nisro_19460212_en 436af7928fdd4447c04e63230acb3e2d01ec17041f10a71b36473fba17a0c33e
example : validPrintEvidence 80 3 [
  ⟨1, 2099, none, .embeddedLayer⟩,
  ⟨2, 1797, none, .embeddedLayer⟩,
  ⟨3, 2293, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-211--nisro_19460211_en ab97b25ce03fdcac1fc597cc05287e70530f4721ee77272374180c5a00cf8735
example : validPrintEvidence 80 13 [
  ⟨1, 1964, none, .embeddedLayer⟩,
  ⟨2, 1267, none, .embeddedLayer⟩,
  ⟨3, 1912, none, .embeddedLayer⟩,
  ⟨4, 1771, none, .embeddedLayer⟩,
  ⟨5, 1593, none, .embeddedLayer⟩,
  ⟨6, 1089, none, .embeddedLayer⟩,
  ⟨7, 1130, none, .embeddedLayer⟩,
  ⟨8, 1102, none, .embeddedLayer⟩,
  ⟨9, 1079, none, .embeddedLayer⟩,
  ⟨10, 1281, none, .embeddedLayer⟩,
  ⟨11, 1666, none, .embeddedLayer⟩,
  ⟨12, 2569, none, .embeddedLayer⟩,
  ⟨13, 1793, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-209--nisro_19460209_en 7736ae99156f641f849e3b4e9cdab3c201f8ee469cf1e1951b79ce12022539ac
example : validPrintEvidence 80 2 [
  ⟨1, 1553, none, .embeddedLayer⟩,
  ⟨2, 1424, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-208--nisro_19460208_en 92eaf536ac53ac8c929a57265d2a0325f86ba358534ef2bfef42d53344195643
example : validPrintEvidence 80 2 [
  ⟨1, 2236, none, .embeddedLayer⟩,
  ⟨2, 1688, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-207--nisro_19460207_en 4786d672794384cdb11e728e31534fbc942c726d827ce2c5976843a6da51ce3f
example : validPrintEvidence 80 2 [
  ⟨1, 1739, none, .embeddedLayer⟩,
  ⟨2, 1528, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-206--nisro_19460206_en 811dc3e86af6353f9a8f4522c0ba355e14277a491032e73c1736ad04748f2877
example : validPrintEvidence 80 3 [
  ⟨1, 2024, none, .embeddedLayer⟩,
  ⟨2, 1893, none, .embeddedLayer⟩,
  ⟨3, 1979, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-205--nisro_19460205_en 143c0ec367e60c64c515bf780abc0d1302418af036b24948a62f1510255dbb51
example : validPrintEvidence 80 6 [
  ⟨1, 1528, none, .embeddedLayer⟩,
  ⟨2, 2357, none, .embeddedLayer⟩,
  ⟨3, 2195, none, .embeddedLayer⟩,
  ⟨4, 2082, none, .embeddedLayer⟩,
  ⟨5, 1701, none, .embeddedLayer⟩,
  ⟨6, 1547, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-204--nisro_19460204_en 7562799d1f6df154ccee64caf04f0645ce27bd23239a4888450177b88998d5f6
example : validPrintEvidence 80 1 [
  ⟨1, 1825, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-203--nisro_19460203_en f70927f7e941c28e68330e71866a9c3a5ef937741e6aae94471ab036500061e2
example : validPrintEvidence 80 2 [
  ⟨1, 1546, none, .embeddedLayer⟩,
  ⟨2, 1539, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-202--nisro_19460202_en 12e3a5c4e580bbd416faef5eb1cff86cf2fa6853853da7bcd3e0cee52faa07a3
example : validPrintEvidence 80 1 [
  ⟨1, 1482, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-201--nisro_19460201_en 4991858dc9cd03cc056fd5043996f0f161540adddeaa0c9672be602b4486c042
example : validPrintEvidence 80 9 [
  ⟨1, 1575, none, .embeddedLayer⟩,
  ⟨2, 1560, none, .embeddedLayer⟩,
  ⟨3, 1141, none, .embeddedLayer⟩,
  ⟨4, 1279, none, .embeddedLayer⟩,
  ⟨5, 2170, none, .embeddedLayer⟩,
  ⟨6, 2293, none, .embeddedLayer⟩,
  ⟨7, 2290, none, .embeddedLayer⟩,
  ⟨8, 2704, none, .embeddedLayer⟩,
  ⟨9, 2526, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-200--nisro_19460200_en a5990f98334baa02787db836873060db4af250dbc01c198d637150a9f53c4119
example : validPrintEvidence 80 6 [
  ⟨1, 1851, none, .embeddedLayer⟩,
  ⟨2, 2098, none, .embeddedLayer⟩,
  ⟨3, 2599, none, .embeddedLayer⟩,
  ⟨4, 2568, none, .embeddedLayer⟩,
  ⟨5, 2649, none, .embeddedLayer⟩,
  ⟨6, 2503, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-199--nisro_19460199_en 8a038da09f4c68920005d0cb65a70463b239c44294606a2eedeb3ed39151550c
example : validPrintEvidence 80 2 [
  ⟨1, 1872, none, .embeddedLayer⟩,
  ⟨2, 2131, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-198--nisro_19460198_en 73953b747592359916d7dd111eb39814bd61de4ad1f2c25767fbdf7911448a3b
example : validPrintEvidence 80 1 [
  ⟨1, 1526, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-197--nisro_19460197_en 0e101f671b4d4bb737efb6b9256765aa993fcaa60bc342f50eb378b89ded23ca
example : validPrintEvidence 80 1 [
  ⟨1, 1677, none, .embeddedLayer⟩
] = true := by decide
