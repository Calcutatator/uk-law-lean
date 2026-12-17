import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1947-211--nisro_19470211_en 76874db6e1aa0f490cb3101bcc4ec049a7c81245b14c7a19fd6cb0aec04fe8c3
example : validPrintEvidence 80 3 [
  ⟨1, 1695, none, .embeddedLayer⟩,
  ⟨2, 1990, none, .embeddedLayer⟩,
  ⟨3, 1450, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1947-2662--uksro_19472662_en 46b918e9f8ffa8c76c755d956b3dfec01a509542852054517c75f15566b0e2c4
example : validPrintEvidence 80 12 [
  ⟨1, 0, (some 1206), .ocrDraft⟩,
  ⟨2, 0, (some 2348), .ocrDraft⟩,
  ⟨3, 0, (some 2351), .ocrDraft⟩,
  ⟨4, 0, (some 2285), .ocrDraft⟩,
  ⟨5, 0, (some 2466), .ocrDraft⟩,
  ⟨6, 0, (some 2315), .ocrDraft⟩,
  ⟨7, 0, (some 1264), .ocrDraft⟩,
  ⟨8, 0, (some 1127), .ocrDraft⟩,
  ⟨9, 0, (some 818), .ocrDraft⟩,
  ⟨10, 0, (some 962), .ocrDraft⟩,
  ⟨11, 0, (some 756), .ocrDraft⟩,
  ⟨12, 0, (some 1807), .ocrDraft⟩
] = true := by decide

-- nisro-1922-1--nisro_19220001_en de0a76c230787cfc36ebe01f77052220c7f9e7aae5b19e95d6edcb037dbab7da
example : validPrintEvidence 80 3 [
  ⟨1, 1319, none, .embeddedLayer⟩,
  ⟨2, 1927, none, .embeddedLayer⟩,
  ⟨3, 1854, none, .embeddedLayer⟩
] = true := by decide

-- uksro-1823-513--uksro_18230513_en 09151c2d7aafbd3135525cee151cc75a78887b8334bf684c589b5cd2f5531da3
example : validPrintEvidence 80 4 [
  ⟨1, 1399, none, .embeddedLayer⟩,
  ⟨2, 2580, none, .embeddedLayer⟩,
  ⟨3, 2390, none, .embeddedLayer⟩,
  ⟨4, 333, none, .embeddedLayer⟩
] = true := by decide
