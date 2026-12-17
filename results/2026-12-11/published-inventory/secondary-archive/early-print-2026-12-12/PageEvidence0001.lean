import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1947-211--nisro_19470211_en 76874db6e1aa0f490cb3101bcc4ec049a7c81245b14c7a19fd6cb0aec04fe8c3
example : validPrintEvidence 80 3 [
  ⟨1, 1695, none, .embeddedLayer⟩,
  ⟨2, 1990, none, .embeddedLayer⟩,
  ⟨3, 1450, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-210--nisro_19470210_en caa22be162f872a6d828a38896742c198e7542db39e66d99af47e50be0c0e3ef
example : validPrintEvidence 80 2 [
  ⟨1, 1142, none, .embeddedLayer⟩,
  ⟨2, 1230, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-209--nisro_19470209_en c54fd78ce461a2658b2f4acbfbd34fa131b4d5a0d76a62f226d48c2e3fd42a2b
example : validPrintEvidence 80 4 [
  ⟨1, 2600, none, .embeddedLayer⟩,
  ⟨2, 1871, none, .embeddedLayer⟩,
  ⟨3, 1468, none, .embeddedLayer⟩,
  ⟨4, 1859, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-208--nisro_19470208_en 5fb0526f036640ed4eb942c2ee3eed649637308335a4aa6e9211192a4b303497
example : validPrintEvidence 80 5 [
  ⟨1, 1951, none, .embeddedLayer⟩,
  ⟨2, 1721, none, .embeddedLayer⟩,
  ⟨3, 1222, none, .embeddedLayer⟩,
  ⟨4, 1030, none, .embeddedLayer⟩,
  ⟨5, 2600, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-207--nisro_19470207_en ec44485de876aea7304d5e0a5c8ce2e7c9cff8a8fd8378c4fa605311430d59ba
example : validPrintEvidence 80 5 [
  ⟨1, 1937, none, .embeddedLayer⟩,
  ⟨2, 1727, none, .embeddedLayer⟩,
  ⟨3, 1303, none, .embeddedLayer⟩,
  ⟨4, 1620, none, .embeddedLayer⟩,
  ⟨5, 1951, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-206--nisro_19470206_en f6025686a648e113e60e49be075563c79ae203a25f4809816a6b15be077d1743
example : validPrintEvidence 80 2 [
  ⟨1, 1189, none, .embeddedLayer⟩,
  ⟨2, 1565, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-205--nisro_19470205_en 631cf4e4fc07079015b856dbcb5727328d6ab0b85593af1decb5d0cbda120988
example : validPrintEvidence 80 3 [
  ⟨1, 1515, none, .embeddedLayer⟩,
  ⟨2, 1756, none, .embeddedLayer⟩,
  ⟨3, 1262, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-204--nisro_19470204_en 09fcf3cedb65abcbf12c0feb5bde8e875ddc8ac2e85e9e11dbb13741a6603dcc
example : validPrintEvidence 80 3 [
  ⟨1, 1567, none, .embeddedLayer⟩,
  ⟨2, 1811, none, .embeddedLayer⟩,
  ⟨3, 1515, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-203--nisro_19470203_en 3b4c94a16fb28dba5f43ebe0a8c77df0ad92461b6b49d09b25b79eb7a19507df
example : validPrintEvidence 80 3 [
  ⟨1, 1297, none, .embeddedLayer⟩,
  ⟨2, 1840, none, .embeddedLayer⟩,
  ⟨3, 1567, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-202--nisro_19470202_en 839db731d0a6a571177df21f5eea15ea5dd48e79190847e4abb295fd453b8f46
example : validPrintEvidence 80 3 [
  ⟨1, 1648, none, .embeddedLayer⟩,
  ⟨2, 1952, none, .embeddedLayer⟩,
  ⟨3, 1297, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-201--nisro_19470201_en 67142368c3b40be9583b8732c9eab67a889ad920b8c2d68769d9fbd3e8953abb
example : validPrintEvidence 80 2 [
  ⟨1, 1565, none, .embeddedLayer⟩,
  ⟨2, 1837, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-200--nisro_19470200_en 483300e5c5f20277e8737862f6765cdd1e9c36fef07655d64fb95fc5a3382574
example : validPrintEvidence 80 1 [
  ⟨1, 1334, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-199--nisro_19470199_en 88830c0f21c0dcc636d3e637696d7ce080fcc56957110e38614e3be151f167d3
example : validPrintEvidence 80 3 [
  ⟨1, 1737, none, .embeddedLayer⟩,
  ⟨2, 1613, none, .embeddedLayer⟩,
  ⟨3, 807, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-197--nisro_19470197_en cbcc22c594dfadfd989bce86bcf32d7abc1622cdbd08a9ea63575e8e9dde1a7b
example : validPrintEvidence 80 2 [
  ⟨1, 1723, none, .embeddedLayer⟩,
  ⟨2, 1851, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-196--nisro_19470196_en a78bda95b404dccf0c5b0ba88b1ea92c612c2b94a174f78e0565f8a6813741a9
example : validPrintEvidence 80 2 [
  ⟨1, 1683, none, .embeddedLayer⟩,
  ⟨2, 1532, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-195--nisro_19470195_en e3da48ec95d966a79502b94208337d343cde7f596db7f162f348f76d3cacecfc
example : validPrintEvidence 80 2 [
  ⟨1, 2637, none, .embeddedLayer⟩,
  ⟨2, 1142, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-194--nisro_19470194_en 2d0f3ece7ba1185a69534d5ed40bd36623f30ff8525d9d040d17db5a07839179
example : validPrintEvidence 80 2 [
  ⟨1, 1716, none, .embeddedLayer⟩,
  ⟨2, 1608, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-193--nisro_19470193_en 3c33ba081753544110381e11921b26595c72e656c1ffa45beba8c2ea1459ce56
example : validPrintEvidence 80 3 [
  ⟨1, 1396, none, .embeddedLayer⟩,
  ⟨2, 346, none, .embeddedLayer⟩,
  ⟨3, 1196, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-191--nisro_19470191_en 25493ad974383f72aa0ea134d661ea58748d444f9cc2ad9ed4eb2f6d93df6990
example : validPrintEvidence 80 2 [
  ⟨1, 1572, none, .embeddedLayer⟩,
  ⟨2, 1526, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-190--nisro_19470190_en 1ab10c6d38fe22a38d04ad062077e5fdd18af8f4a77cc1c62f1be457874cb47a
example : validPrintEvidence 80 5 [
  ⟨1, 2004, none, .embeddedLayer⟩,
  ⟨2, 1544, none, .embeddedLayer⟩,
  ⟨3, 2109, none, .embeddedLayer⟩,
  ⟨4, 2755, none, .embeddedLayer⟩,
  ⟨5, 2301, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-189--nisro_19470189_en df756ccd53637688ac1460c7438ad3151bcf6e59984a7ac7819222f892a9d3e5
example : validPrintEvidence 80 2 [
  ⟨1, 1740, none, .embeddedLayer⟩,
  ⟨2, 1738, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-187--nisro_19470187_en c9b43356df98b7330b13941a8a6be524814df023d56342935df2979a67f49949
example : validPrintEvidence 80 1 [
  ⟨1, 2173, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-186--nisro_19470186_en 68b3649e67dc90b2e2a70094b4fd5fb3484c7b0b73cad9137c0f9365477844cf
example : validPrintEvidence 80 3 [
  ⟨1, 1602, none, .embeddedLayer⟩,
  ⟨2, 1765, none, .embeddedLayer⟩,
  ⟨3, 2448, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-185--nisro_19470185_en 42ae7b14c4ec5a9a3878f9acae382bb9d43155394272c4a23b9ded4a09a45fe0
example : validPrintEvidence 80 4 [
  ⟨1, 1553, none, .embeddedLayer⟩,
  ⟨2, 2063, none, .embeddedLayer⟩,
  ⟨3, 1967, none, .embeddedLayer⟩,
  ⟨4, 1631, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-184--nisro_19470184_en 7ab4c2fcbaa9ab7688e1a76e20a30c67e83d1d6f2eede6e9aee8cd1cfc8afb42
example : validPrintEvidence 80 2 [
  ⟨1, 1561, none, .embeddedLayer⟩,
  ⟨2, 1624, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-181--nisro_19470181_en 583f7a1b25e929ec3b43addcc5bf5fe87484e9d8477573bf6aa753b0abfda55c
example : validPrintEvidence 80 2 [
  ⟨1, 1624, none, .embeddedLayer⟩,
  ⟨2, 1534, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-179--nisro_19470179_en 2d5de80dbda3edd3cedc849e008828ca7ba1983b05eabe88c6e624c43460b2d7
example : validPrintEvidence 80 2 [
  ⟨1, 1778, none, .embeddedLayer⟩,
  ⟨2, 1548, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-178--nisro_19470178_en 1cff39bbaf197d961cc092ced7608fd65e29dc3837ce467c8b34702cf8ba40d2
example : validPrintEvidence 80 3 [
  ⟨1, 1808, none, .embeddedLayer⟩,
  ⟨2, 2084, none, .embeddedLayer⟩,
  ⟨3, 1611, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-177--nisro_19470177_en b0e8cb79ec83f06b31de24ad22445fdd698155628100b50d10954b15a75d67b0
example : validPrintEvidence 80 7 [
  ⟨1, 1845, none, .embeddedLayer⟩,
  ⟨2, 1668, none, .embeddedLayer⟩,
  ⟨3, 2174, none, .embeddedLayer⟩,
  ⟨4, 1821, none, .embeddedLayer⟩,
  ⟨5, 1976, none, .embeddedLayer⟩,
  ⟨6, 2001, none, .embeddedLayer⟩,
  ⟨7, 1716, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-176--nisro_19470176_en d009428b8d5bb95250a530e7d243d0fb2fe00a8925e6dd5c603d25a172bf5263
example : validPrintEvidence 80 2 [
  ⟨1, 1623, none, .embeddedLayer⟩,
  ⟨2, 1657, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-175--nisro_19470175_en 66c32fbc06f12d18b893f38fcded443054f0b6335712b529f726cf7d88aa16c0
example : validPrintEvidence 80 2 [
  ⟨1, 1491, none, .embeddedLayer⟩,
  ⟨2, 1695, none, .embeddedLayer⟩
] = true := by decide

-- nisro-1947-173--nisro_19470173_en 64faaab33f5cb637b4a4e1c2fcfd15b2ad0997bf14f68ea9d47530f542e1cf31
example : validPrintEvidence 80 2 [
  ⟨1, 1735, none, .embeddedLayer⟩,
  ⟨2, 1721, none, .embeddedLayer⟩
] = true := by decide
