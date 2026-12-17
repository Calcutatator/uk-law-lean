import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.Interpretation.ProvisionVersions

open AppointedCommencement (Territory)
open Std.Time

def territories : List Territory := [.england, .wales, .scotland, .northernIreland]

inductive Marker where
  | ordinary
  | prospective
  | repealed
  | discarded
  | inactive
  | unclear
deriving DecidableEq, Repr

structure Variant where
  extent : Option (List Territory)
  view : List Territory
  startDay : Option PlainDate
  nextVersionDay : Option PlainDate
  marker : Marker
  suppressed : Bool
  dottedText : Bool
  retainedRepeal : Bool
  unresolved : Bool
deriving Repr

inductive Reading where
  | outsideView
  | outsideExtent
  | requiresEvidence
  | outsideEditionDates
  | prospective
  | repealed
  | discarded
  | inactive
  | omissionShown
  | retainedWording
  | displayedWording
deriving DecidableEq, Repr

/-- Read one publisher variant within the edition captured on `day`.
    The bounds describe the edition. Commencement and legal application
    require their own authority. -/
def readIn (variant : Variant) (day : PlainDate) (territory : Territory) : Reading :=
  if !variant.view.contains territory then .outsideView
  else if variant.unresolved then .requiresEvidence
  else match variant.extent with
  | none => .requiresEvidence
  | some extent =>
    if !extent.contains territory then .outsideExtent
    else if variant.startDay.any (fun start => compare day start == .lt) ||
        variant.nextVersionDay.any (fun endDay => compare day endDay != .lt) then .outsideEditionDates
    else match variant.marker with
    | .prospective => .prospective
    | .repealed => .repealed
    | .discarded => .discarded
    | .inactive => .inactive
    | .unclear => .requiresEvidence
    | .ordinary =>
      if variant.suppressed then .inactive
      else if variant.dottedText then .omissionShown
      else if variant.retainedRepeal then .retainedWording
      else .displayedWording

def readings (variant : Variant) (day : PlainDate) : List Reading :=
  territories.map (readIn variant day)

theorem aTerritoryOutsideTheViewIsUnobserved (variant : Variant) (day : PlainDate)
    (territory : Territory) (outside : variant.view.contains territory = false) :
    readIn variant day territory = .outsideView := by
  have absent : territory ∉ variant.view := by simpa using outside
  simp [readIn, absent]

theorem displayedWordingRequiresASupportedExtent (variant : Variant) (day : PlainDate)
    (territory : Territory) (shown : readIn variant day territory = .displayedWording) :
    ∃ extent, variant.extent = some extent ∧ extent.contains territory = true := by
  by_cases inView : territory ∈ variant.view
  · by_cases unresolved : variant.unresolved = true
    · simp [readIn, inView, unresolved] at shown
    · cases h : variant.extent with
      | none => simp [readIn, inView, unresolved, h] at shown
      | some extent =>
        by_cases inside : territory ∈ extent
        · exact ⟨extent, rfl, by simpa using inside⟩
        · simp [readIn, inView, unresolved, h, inside] at shown
  · simp [readIn, inView] at shown

end UKLaw.Interpretation.ProvisionVersions
