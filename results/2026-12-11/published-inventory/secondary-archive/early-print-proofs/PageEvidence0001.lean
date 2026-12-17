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
