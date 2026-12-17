import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1946-196--nisro_19460196_en 8871aed99c89b34cc4eacf3ea5638f637d9fa949475c14f26a42c26c37fdb477
example : validPrintEvidence 80 2 [
  ⟨1, 1878, none, .embeddedLayer⟩,
  ⟨2, 1771, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-195--nisro_19460195_en 4091ae34bd985f1408adb086a90bdabd7123131522c3128e887c3e9c7a9efa58
example : validPrintEvidence 80 9 [
  ⟨1, 1943, none, .embeddedLayer⟩,
  ⟨2, 511, none, .embeddedLayer⟩,
  ⟨3, 1301, none, .embeddedLayer⟩,
  ⟨4, 887, none, .embeddedLayer⟩,
  ⟨5, 903, none, .embeddedLayer⟩,
  ⟨6, 1343, none, .embeddedLayer⟩,
  ⟨7, 2306, none, .embeddedLayer⟩,
  ⟨8, 3007, none, .embeddedLayer⟩,
  ⟨9, 2416, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-194--nisro_19460194_en 37a04edde7ad88729afd1c5c0c849b26ff814956f6f33d651f4fa4cc47fcee7d
example : validPrintEvidence 80 2 [
  ⟨1, 2178, none, .embeddedLayer⟩,
  ⟨2, 1592, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-193--nisro_19460193_en dcd014332b2d3b28cfae4b963ae3b429893cc4902891cb8b18687e93ac1dddb6
example : validPrintEvidence 80 1 [
  ⟨1, 1361, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-192--nisro_19460192_en 2b40f7e2d9b184bc18a3fbf9ad2dfd29cac8e586bd02a962bff52715cd684b5f
example : validPrintEvidence 80 2 [
  ⟨1, 1424, none, .embeddedLayer⟩,
  ⟨2, 1298, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-191--nisro_19460191_en d4d988afc9d1b11cd950d81690ec6bac2f24c356ad8a587347282e027f3788cf
example : validPrintEvidence 80 7 [
  ⟨1, 1786, none, .embeddedLayer⟩,
  ⟨2, 2432, none, .embeddedLayer⟩,
  ⟨3, 2206, none, .embeddedLayer⟩,
  ⟨4, 2287, none, .embeddedLayer⟩,
  ⟨5, 2170, none, .embeddedLayer⟩,
  ⟨6, 1791, none, .embeddedLayer⟩,
  ⟨7, 1052, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-190--nisro_19460190_en 28354fb46a817f5bb0ae546eb58067e8ed19690d43d56f03c015c217c66a7803
example : validPrintEvidence 80 2 [
  ⟨1, 1773, none, .embeddedLayer⟩,
  ⟨2, 1694, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-189--nisro_19460189_en 0e5e24459e501ca0e8eb8bd46d45c6b0eac50c65a73f054c45a2f5bd25862980
example : validPrintEvidence 80 2 [
  ⟨1, 1659, none, .embeddedLayer⟩,
  ⟨2, 1725, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-188--nisro_19460188_en 28c448f6b6845f4f0c85fde62af8aa83d5911634d39d3e1e3b92b6d22671aa92
example : validPrintEvidence 80 2 [
  ⟨1, 1745, none, .embeddedLayer⟩,
  ⟨2, 1877, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-187--nisro_19460187_en b1eb008dcd9b235c9ed25007aed9b5ea59cbfae2f9a53f43295af8d835d6ccb0
example : validPrintEvidence 80 2 [
  ⟨1, 1809, none, .embeddedLayer⟩,
  ⟨2, 1482, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-186--nisro_19460186_en 0bbb6ee99c0d90a48f147d46e9595da78d07f04b6d90f4792d54f2ec448bb159
example : validPrintEvidence 80 3 [
  ⟨1, 2513, none, .embeddedLayer⟩,
  ⟨2, 1987, none, .embeddedLayer⟩,
  ⟨3, 2109, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-185--nisro_19460185_en 7b336c254559dc6b36587cfa32575818eff78a8bee094d328554d2f3074a9872
example : validPrintEvidence 80 6 [
  ⟨1, 1796, none, .embeddedLayer⟩,
  ⟨2, 1956, none, .embeddedLayer⟩,
  ⟨3, 2913, none, .embeddedLayer⟩,
  ⟨4, 2525, none, .embeddedLayer⟩,
  ⟨5, 2809, none, .embeddedLayer⟩,
  ⟨6, 2807, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-184--nisro_19460184_en 82eb4353ca900502352ffc74fca89864183a829e8daaa212867b8784069fe5c1
example : validPrintEvidence 80 3 [
  ⟨1, 1711, none, .embeddedLayer⟩,
  ⟨2, 2073, none, .embeddedLayer⟩,
  ⟨3, 2323, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-182--nisro_19460182_en fab759963ed06f27e32634a79c0c463a341c1c47071bf1c22ea1326a7276e044
example : validPrintEvidence 80 8 [
  ⟨1, 2126, none, .embeddedLayer⟩,
  ⟨2, 1984, none, .embeddedLayer⟩,
  ⟨3, 1633, none, .embeddedLayer⟩,
  ⟨4, 2146, none, .embeddedLayer⟩,
  ⟨5, 1749, none, .embeddedLayer⟩,
  ⟨6, 2052, none, .embeddedLayer⟩,
  ⟨7, 2012, none, .embeddedLayer⟩,
  ⟨8, 2067, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-181--nisro_19460181_en 742bb231cdd294586b2804a573c75b3e7c781c8a438bfb667806eba5dffed2ab
example : validPrintEvidence 80 25 [
  ⟨1, 1367, none, .embeddedLayer⟩,
  ⟨2, 2027, none, .embeddedLayer⟩,
  ⟨3, 1896, none, .embeddedLayer⟩,
  ⟨4, 2140, none, .embeddedLayer⟩,
  ⟨5, 2055, none, .embeddedLayer⟩,
  ⟨6, 2119, none, .embeddedLayer⟩,
  ⟨7, 1911, none, .embeddedLayer⟩,
  ⟨8, 2306, none, .embeddedLayer⟩,
  ⟨9, 2123, none, .embeddedLayer⟩,
  ⟨10, 2098, none, .embeddedLayer⟩,
  ⟨11, 2330, none, .embeddedLayer⟩,
  ⟨12, 2223, none, .embeddedLayer⟩,
  ⟨13, 1782, none, .embeddedLayer⟩,
  ⟨14, 1851, none, .embeddedLayer⟩,
  ⟨15, 2051, none, .embeddedLayer⟩,
  ⟨16, 2059, none, .embeddedLayer⟩,
  ⟨17, 2316, none, .embeddedLayer⟩,
  ⟨18, 1777, none, .embeddedLayer⟩,
  ⟨19, 1742, none, .embeddedLayer⟩,
  ⟨20, 2543, none, .embeddedLayer⟩,
  ⟨21, 2835, none, .embeddedLayer⟩,
  ⟨22, 2037, none, .embeddedLayer⟩,
  ⟨23, 1263, none, .embeddedLayer⟩,
  ⟨24, 323, none, .embeddedLayer⟩,
  ⟨25, 1646, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-180--nisro_19460180_en 2b8b46b048af2acf15943f7db24e8a590c5ee0ea7d78b51f827e78eed395855d
example : validPrintEvidence 80 3 [
  ⟨1, 1711, none, .embeddedLayer⟩,
  ⟨2, 1907, none, .embeddedLayer⟩,
  ⟨3, 1745, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-179--nisro_19460179_en 99933c2cc093018492f0ffa9f722b57268fc448a08ffcec051cc40378aa06efd
example : validPrintEvidence 80 2 [
  ⟨1, 1590, none, .embeddedLayer⟩,
  ⟨2, 1727, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-178--nisro_19460178_en 7d5d6f1e8d6bc633c1261d54104cf593ff22f66e8f1face7a9b4a893e92facf9
example : validPrintEvidence 80 2 [
  ⟨1, 1215, none, .embeddedLayer⟩,
  ⟨2, 1821, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-177--nisro_19460177_en b3497669763b4ec0bbfa1cdd53b1a01be57eabdd9385c0675774141672d733b8
example : validPrintEvidence 80 3 [
  ⟨1, 1334, none, .embeddedLayer⟩,
  ⟨2, 1841, none, .embeddedLayer⟩,
  ⟨3, 1491, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-176--nisro_19460176_en 69dfd14f9071e60622e99767e9b211e0d47cec0cbed365faf908d2a50d0e8b6f
example : validPrintEvidence 80 14 [
  ⟨1, 1597, none, .embeddedLayer⟩,
  ⟨2, 1924, none, .embeddedLayer⟩,
  ⟨3, 2109, none, .embeddedLayer⟩,
  ⟨4, 2340, none, .embeddedLayer⟩,
  ⟨5, 1961, none, .embeddedLayer⟩,
  ⟨6, 2153, none, .embeddedLayer⟩,
  ⟨7, 2019, none, .embeddedLayer⟩,
  ⟨8, 2199, none, .embeddedLayer⟩,
  ⟨9, 2540, none, .embeddedLayer⟩,
  ⟨10, 2370, none, .embeddedLayer⟩,
  ⟨11, 2079, none, .embeddedLayer⟩,
  ⟨12, 1331, none, .embeddedLayer⟩,
  ⟨13, 1158, none, .embeddedLayer⟩,
  ⟨14, 1289, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-175--nisro_19460175_en 54a822c4d31283c0b84af02141eb9fbeca7b6de69b8f1beb1422b249ab88522d
example : validPrintEvidence 80 6 [
  ⟨1, 1569, none, .embeddedLayer⟩,
  ⟨2, 1475, none, .embeddedLayer⟩,
  ⟨3, 2765, none, .embeddedLayer⟩,
  ⟨4, 2459, none, .embeddedLayer⟩,
  ⟨5, 2745, none, .embeddedLayer⟩,
  ⟨6, 2579, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-174--nisro_19460174_en b92b8cc375a02d18157968798301d98d83d5e65fefecb6e1dfc0febe73c756df
example : validPrintEvidence 80 2 [
  ⟨1, 1946, none, .embeddedLayer⟩,
  ⟨2, 1772, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-173--nisro_19460173_en e7a0bc30d6e7520eebf526b3423b1ad708591a7359f16e47d768f29935825c4b
example : validPrintEvidence 80 4 [
  ⟨1, 1908, none, .embeddedLayer⟩,
  ⟨2, 1835, none, .embeddedLayer⟩,
  ⟨3, 2154, none, .embeddedLayer⟩,
  ⟨4, 1796, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-172--nisro_19460172_en 65348067c8402dfc6e8fff42e9fdd5b49c4990ca132683a5eac5db925faa5d1b
example : validPrintEvidence 80 5 [
  ⟨1, 1953, none, .embeddedLayer⟩,
  ⟨2, 1560, none, .embeddedLayer⟩,
  ⟨3, 2487, none, .embeddedLayer⟩,
  ⟨4, 3018, none, .embeddedLayer⟩,
  ⟨5, 2179, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-171--nisro_19460171_en 1467d27b920ed74825c65ad6244593a51c53047d66ec2571d862424ab84ebdc7
example : validPrintEvidence 80 6 [
  ⟨1, 2416, none, .embeddedLayer⟩,
  ⟨2, 1871, none, .embeddedLayer⟩,
  ⟨3, 2720, none, .embeddedLayer⟩,
  ⟨4, 2709, none, .embeddedLayer⟩,
  ⟨5, 2784, none, .embeddedLayer⟩,
  ⟨6, 2908, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-170--nisro_19460170_en 627c6bf070a71b436182d8979ec3161bd9ba3bffe08d77ebb419f4e469845ddd
example : validPrintEvidence 80 9 [
  ⟨1, 1954, none, .embeddedLayer⟩,
  ⟨2, 1711, none, .embeddedLayer⟩,
  ⟨3, 2505, none, .embeddedLayer⟩,
  ⟨4, 1615, none, .embeddedLayer⟩,
  ⟨5, 1848, none, .embeddedLayer⟩,
  ⟨6, 2607, none, .embeddedLayer⟩,
  ⟨7, 1633, none, .embeddedLayer⟩,
  ⟨8, 2716, none, .embeddedLayer⟩,
  ⟨9, 2117, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-169--nisro_19460169_en 282cf2200d642f06989af1c6d179bac4b3a842236a14647b624ea7b56df1beeb
example : validPrintEvidence 80 3 [
  ⟨1, 148, none, .embeddedLayer⟩,
  ⟨2, 2059, none, .embeddedLayer⟩,
  ⟨3, 2643, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-167--nisro_19460167_en b71f3b87dd56fbc27b16cdfbb282a86e86bb45d2ceb5b1eaf4cf5a53cd200e10
example : validPrintEvidence 80 2 [
  ⟨1, 1584, none, .embeddedLayer⟩,
  ⟨2, 2133, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-166--nisro_19460166_en 2caae822d5e820d63148acfc98669c7ca2308433d14840345ac07ffdf16a8aed
example : validPrintEvidence 80 5 [
  ⟨1, 1491, none, .embeddedLayer⟩,
  ⟨2, 1907, none, .embeddedLayer⟩,
  ⟨3, 1158, none, .embeddedLayer⟩,
  ⟨4, 1157, none, .embeddedLayer⟩,
  ⟨5, 1321, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-165--nisro_19460165_en 0722ca01f575cbb2ee75396b0a2af8c13e218cbda7bd10fe501d78895ed63f57
example : validPrintEvidence 80 4 [
  ⟨1, 1694, none, .embeddedLayer⟩,
  ⟨2, 1852, none, .embeddedLayer⟩,
  ⟨3, 2144, none, .embeddedLayer⟩,
  ⟨4, 1871, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-164--nisro_19460164_en 3f3ab2931f02778c60afac15d3ce83eaffeb976eddbe80154c7174e0df36a685
example : validPrintEvidence 80 10 [
  ⟨1, 2017, none, .embeddedLayer⟩,
  ⟨2, 1486, none, .embeddedLayer⟩,
  ⟨3, 1375, none, .embeddedLayer⟩,
  ⟨4, 565, none, .embeddedLayer⟩,
  ⟨5, 1068, none, .embeddedLayer⟩,
  ⟨6, 647, none, .embeddedLayer⟩,
  ⟨7, 2489, none, .embeddedLayer⟩,
  ⟨8, 2401, none, .embeddedLayer⟩,
  ⟨9, 2808, none, .embeddedLayer⟩,
  ⟨10, 2151, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1946-163--nisro_19460163_en 1025f9e4cc472a0c2a9fd1aa10baa1629a836b23d65cf239ee381281525ff487
example : validPrintEvidence 80 3 [
  ⟨1, 1819, none, .embeddedLayer⟩,
  ⟨2, 1531, none, .embeddedLayer⟩,
  ⟨3, 1891, none, .embeddedLayer⟩
] = true := by decide
