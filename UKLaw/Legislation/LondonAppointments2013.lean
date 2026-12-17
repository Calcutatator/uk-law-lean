import UKLaw.Interpretation.Periods

/-! London Local Authorities and Transport for London Act 2013, ss.1, 3 and 4(13).
The evidence rules below are conservative. An unverified start does not imply non-commencement. -/
namespace UKLaw.Legislation.LondonAppointments2013

open Std.Time

inductive Route where
  | general
  | attachment
  | sectionFive
  | skips
  | splitSection
  | outsideModel
deriving Repr, DecidableEq

/-- Original numbered sections only. A request for section 4 as a whole
cannot silently assign one commencement day to all of it. -/
def route (sectionNumber : Nat) (subsection : Option Nat := none) : Route :=
  if sectionNumber == 0 || sectionNumber > 20 then .outsideModel
  else if sectionNumber == 4 then
    match subsection with
    | none => .splitSection
    | some 13 => .general
    | some n => if n >= 1 && n <= 15 then .attachment else .outsideModel
  else if sectionNumber == 5 then .sectionFive
  else if sectionNumber >= 7 && sectionNumber <= 14 then .skips
  else .general

def ordinaryDay (assent : PlainDate) : PlainDate :=
  (Interpretation.Periods.lastDayBeginningWith assent 2).addDays 1

/-- Only the three areas or functions for which a notice was examined.
A TfL decision never proves a separate borough resolution. -/
inductive Area where
  | tflHighways
  | hackney
  | barnet
deriving Repr, DecidableEq

structure Notice where
  area : Area
  provision : Route
  gazetted : PlainDate
  announced : PlainDate
  decisionDay : Option PlainDate
  localPublication : Bool
  priorCode : Bool
deriving Repr, DecidableEq

/-- S.3(4). Demand a date strictly beyond the corresponding calendar day.
An exact boundary or a missing corresponding day is reserved for review. -/
def clearNoticeInterval (published announced : PlainDate) : Bool :=
  let following := published.addMonthsClip 1
  following.day == published.day && compare announced following == .gt

inductive Finding where
  | noMatchingNotice
  | conflictingDays
  | intervalNeedsReview
  | missingDecision
  | missingLocalNotice
  | missingCode
  | supported (day : PlainDate)
deriving Repr, DecidableEq

/-- A decisionDay is the day fixed by the decision, not its meeting date.
The local and code flags mean that the necessary evidence has been verified.
No positive finding is made merely because a day appears in the Gazette. -/
def assess (area : Area) (provision : Route) (n : Notice) : Finding :=
  if area != n.area || provision != n.provision ||
      ![Route.attachment, .sectionFive, .skips].contains provision then .noMatchingNotice
  else if n.decisionDay.any (· != n.announced) then .conflictingDays
  else if !clearNoticeInterval n.gazetted n.announced then .intervalNeedsReview
  else if n.decisionDay.isNone then .missingDecision
  else if !n.localPublication then .missingLocalNotice
  else if provision == .attachment && !n.priorCode then .missingCode
  else .supported n.announced

theorem absentLocalNoticeCannotEstablish (a : Area) (p : Route) (n : Notice)
    (missing : n.localPublication = false) (d : PlainDate) :
    assess a p n ≠ .supported d := by
  simp [assess, missing]
  split <;> simp_all
  repeat' first | split | simp_all

theorem sectionFourNeedsCode (a : Area) (n : Notice) (missing : n.priorCode = false) (d : PlainDate) :
    assess a .attachment n ≠ .supported d := by
  simp [assess, missing]
  repeat' first | split | simp_all

end UKLaw.Legislation.LondonAppointments2013
