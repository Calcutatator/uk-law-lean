namespace UKLaw.Interpretation.PublishedInventory

structure TextFacts where
  datedRevisedCLML : Bool
  otherWholeCLML : Bool
  screenedProvision : Bool
  screenedItem : Bool
  officialFragment : Bool
deriving DecidableEq, Repr

inductive TextEvidence where
  | datedRevisedCLML
  | otherWholeCLML
  | screenedProvisionRows
  | screenedItemRowsOnly
  | officialFragmentOnly
  | noCapturedText
deriving DecidableEq, Repr

/-- Choose the strongest evidence of acquired text under this audit's reporting order.
    Registration, wording and legal applicability are separate questions. A datum
    here establishes nothing about the start or continuance of a provision's effect. -/
def classify (facts : TextFacts) : TextEvidence :=
  if facts.datedRevisedCLML then .datedRevisedCLML
  else if facts.otherWholeCLML then .otherWholeCLML
  else if facts.screenedProvision then .screenedProvisionRows
  else if facts.screenedItem then .screenedItemRowsOnly
  else if facts.officialFragment then .officialFragmentOnly
  else .noCapturedText

def classes : List TextEvidence :=
  [.datedRevisedCLML, .otherWholeCLML, .screenedProvisionRows, .screenedItemRowsOnly,
   .officialFragmentOnly, .noCapturedText]

def totals (facts : List TextFacts) : List Nat :=
  let classified := facts.map classify
  classes.map fun evidence => classified.count evidence

theorem missingTextIffNoEvidence (facts : TextFacts) :
    classify facts = .noCapturedText ↔
      facts.datedRevisedCLML = false ∧ facts.otherWholeCLML = false ∧
      facts.screenedProvision = false ∧ facts.screenedItem = false ∧ facts.officialFragment = false := by
  obtain ⟨a, b, c, d, e⟩ := facts
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide +kernel

theorem provisionTextTakesPrecedenceOverAnOpaqueItem (fragment : Bool) :
    classify ⟨false, false, true, true, fragment⟩ = .screenedProvisionRows := by
  rfl

structure LinkFacts where
  datedCLML : Bool
  otherCLML : Bool
  originalPrint : Bool
deriving DecidableEq, Repr

inductive LinkEvidence where
  | datedCLML
  | otherCLML
  | originalPrint
  | noMatchingLink
deriving DecidableEq, Repr

/-- The edition advertised by a catalogue entry. A link records the
    publisher's offer of a source, independently of captured text. -/
def classifyLink (facts : LinkFacts) : LinkEvidence :=
  if facts.datedCLML then .datedCLML
  else if facts.otherCLML then .otherCLML
  else if facts.originalPrint then .originalPrint
  else .noMatchingLink

def linkTotals (facts : List LinkFacts) : List Nat :=
  let classified := facts.map classifyLink
  [LinkEvidence.datedCLML, .otherCLML, .originalPrint, .noMatchingLink].map fun evidence => classified.count evidence

end UKLaw.Interpretation.PublishedInventory
