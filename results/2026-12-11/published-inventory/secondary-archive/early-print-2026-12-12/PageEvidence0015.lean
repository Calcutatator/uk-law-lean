import UKLaw.Interpretation.PrintedTextEvidence
open UKLaw.Interpretation.PrintedTextEvidence
set_option maxRecDepth 8192

-- nisro-1945-96--nisro_19450096_en 0f0ab66df6602ba23d8350b61574e48722c4af8421aec264932e226810a2ae66
example : validPrintEvidence 80 2 [
  ⟨1, 1448, none, .embeddedLayer⟩,
  ⟨2, 1599, none, .embeddedLayer⟩
] = true := by decide
