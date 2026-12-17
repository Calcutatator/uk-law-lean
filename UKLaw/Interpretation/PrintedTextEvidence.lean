namespace UKLaw.Interpretation.PrintedTextEvidence

inductive Evidence where
  | embeddedLayer | ocrDraft | sparseEmbeddedLayer | noDetectedAlphanumericText
deriving DecidableEq, Repr

structure PageEvidence where
  page : Nat
  layerCharacters : Nat
  ocrCharacters : Option Nat
  reported : Evidence
deriving DecidableEq, Repr

/-- Every sparse text layer gets an OCR attempt. A stronger draft is useful for
    discovery even when the passage still needs comparison with the official print. -/
def preferredEvidence (threshold : Nat) (page : PageEvidence) : Option Evidence :=
  if page.layerCharacters ≥ threshold then
    if page.ocrCharacters.isNone then some .embeddedLayer else none
  else do
    let ocr ← page.ocrCharacters
    if ocr > page.layerCharacters then some .ocrDraft
    else if page.layerCharacters > 0 then some .sparseEmbeddedLayer
    else some .noDetectedAlphanumericText

def validPrintEvidence (threshold printPages : Nat) (pages : List PageEvidence) : Bool :=
  threshold > 0 && printPages > 0 &&
    pages.map (·.page) == (List.range printPages).map (· + 1) &&
    pages.all (fun page => preferredEvidence threshold page == some page.reported)

theorem missingOcrLeavesSparseLayerUnverified (page : Nat) :
    preferredEvidence 80 ⟨page, 7, none, .sparseEmbeddedLayer⟩ = none := rfl

theorem twoReceiptsForOnePageDoNotEstablishCoverage :
    validPrintEvidence 80 2 [⟨1, 200, none, .embeddedLayer⟩, ⟨1, 200, none, .embeddedLayer⟩] =
      false := by decide

end UKLaw.Interpretation.PrintedTextEvidence
