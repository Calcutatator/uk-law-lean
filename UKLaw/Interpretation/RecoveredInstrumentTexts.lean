namespace UKLaw.Interpretation.RecoveredInstrumentTexts

inductive Evidence where
  | wholeOriginalXml | identifiedOriginalPrint | unresolved
deriving DecidableEq, Repr

structure Facts where
  wholeOriginalXmlWithText : Bool
  originalPrintWithMatchingTitleAndNumber : Bool
deriving DecidableEq, Repr

/-- The classification concerns the available original text of a
    registered instrument. Commencement and subsequent effects require
    their own evidence. -/
def classify (facts : Facts) : Evidence :=
  if facts.wholeOriginalXmlWithText then .wholeOriginalXml
  else if facts.originalPrintWithMatchingTitleAndNumber then .identifiedOriginalPrint
  else .unresolved

def recovered (facts : Facts) : Bool :=
  classify facts != .unresolved

theorem recoveryRequiresIdentifiedText (facts : Facts) :
    recovered facts = (facts.wholeOriginalXmlWithText || facts.originalPrintWithMatchingTitleAndNumber) := by
  cases facts with
  | mk xml print =>
    cases xml <;> cases print <;> decide +kernel

end UKLaw.Interpretation.RecoveredInstrumentTexts
