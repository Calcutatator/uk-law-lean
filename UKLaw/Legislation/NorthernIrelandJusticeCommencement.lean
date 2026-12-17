import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.Legislation.NorthernIrelandJusticeCommencement

open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionLifecycle

def assentDay : PlainDate := ⟨2015, 7, 24, by decide +kernel⟩
def transitionScheduleStart : PlainDate := assentDay.addDays 1
def courtReorganisationDay : PlainDate := ⟨2016, 10, 31, by decide +kernel⟩

/-- Justice Act (Northern Ireland) 2015 section 106(1)(d). -/
def directScope : Provisions := ⟨["section/104", "schedule/8"], []⟩

/-- The reviewed assignments in S.R. 2016 No. 387 article 2(d), (e) and (l). -/
def orderScope : Provisions :=
  ⟨["section/4", "section/5", "schedule/8/paragraph/1",
    "schedule/8/paragraph/2", "schedule/8/paragraph/3"], []⟩

/-- Section 106(2) refers to the other provisions. Among the reviewed
    assignments, the directly commenced scope is outside that power. -/
def candidateDateUnderOrder (path : String) : Option PlainDate :=
  if orderScope.coverage path == .entire && directScope.coverage path == .outside then
    some courtReorganisationDay
  else none

def commencement (asOf : PlainDate) (path : String) : StartReading :=
  let direct := if directScope.coverage path == .entire then [transitionScheduleStart] else []
  readStart asOf .insidePublishedExtent (direct ++ (candidateDateUnderOrder path).toList) []

/-- Schedule 8 paragraphs 2 and 3 look to the position immediately
    before the separate commencement of sections 4 and 5. -/
def layMagistrateCarriedOver (day : PlainDate) (heldOfficeBeforeSectionFour
    firstDirectionsSpecifyDivision coversWholeOrLargestPart : Finding) : Finding :=
  if compare day courtReorganisationDay == .lt then .ruledOut
  else heldOfficeBeforeSectionFour.and (firstDirectionsSpecifyDivision.and coversWholeOrLargestPart)

def justiceOfThePeaceCarriedOver (day : PlainDate)
    (heldOfficeBeforeSectionFive : Finding) : Finding :=
  if compare day courtReorganisationDay == .lt then .ruledOut else heldOfficeBeforeSectionFive

end UKLaw.Legislation.NorthernIrelandJusticeCommencement
