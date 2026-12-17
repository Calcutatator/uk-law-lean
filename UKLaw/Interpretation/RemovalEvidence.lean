import UKLaw.Interpretation.RemovalAuthority
import UKLaw.Interpretation.EventCommencement

namespace UKLaw.Interpretation.RemovalEvidence

open Std.Time ProvisionLifecycle

/-- A comparison can be sound even when the clause cannot be assigned to
    the reported instrument. Preserve the reason for withholding attribution. -/
inductive Basis where
  | originalClause
  | qualified
  | personSpecific
  | namedDespiteFootnote
  | disputedPrint
  | conflictingIdentity
  | differentSubject
  | annotationOnly
  | unresolved
deriving DecidableEq, Repr

structure Ending where
  basis : Basis
  boundary : Option DayBoundary
deriving DecidableEq, Repr

/-- Only an ordinary, independently identified clause can supply a general
    date. Any more specific rule must be evaluated using its own facts. -/
def Ending.byDay (e : Ending) (day : PlainDate) : Finding :=
  match e.basis, e.boundary with
  | .originalClause, some bound => bound.hasEndedBy day
  | _, _ => .unverified

/-- Each list is for one reported instrument. If one independently accepted
    ending has occurred, an additional later expiry cannot undo it. -/
private def evaluate (day : PlainDate) : List Ending → Finding
  | [] => .ruledOut
  | e :: more => (e.byDay day).or (evaluate day more)

def anyEnd (day : PlainDate) : List Ending → Finding
  | [] => .unverified
  | e :: more => (e.byDay day).or (evaluate day more)

theorem absentRecordsDoNotProveNoEnding (day : PlainDate) :
    anyEnd day [] = .unverified := rfl

theorem duplicateRecordHasNoEffect (day : PlainDate) (e : Ending) (rest : List Ending) :
    anyEnd day (e :: e :: rest) = anyEnd day (e :: rest) := by
  simp only [anyEnd, evaluate]
  cases e.byDay day <;> cases evaluate day rest <;> rfl

theorem establishedEndingSurvivesALaterExpiry (day : PlainDate) (e : Ending) (others : List Ending)
    (h : e.byDay day = .established) : anyEnd day (e :: others) = .established := by
  rw [anyEnd, h]
  rfl

theorem onlyAnOrdinaryClauseCanSupplyAGeneralDate (day : PlainDate)
    (basis : Basis) (boundary : Option DayBoundary) (h : basis ≠ .originalClause) :
    Ending.byDay ⟨basis, boundary⟩ day = .unverified := by
  cases basis <;> first | rfl | contradiction

/-- Statutory Instrument Practice, section 1.3. This assumption addresses
    the moment of making rather than midnight. A verified date alone cannot
    supply a time or establish that the assumption applies. -/
def assumedMakingDay (practiceApplies noOtherStart : Finding) (made : Option PlainDate) :
    Option DayBoundary :=
  if practiceApplies.and noOtherStart == .established then made.map .onDay else none

theorem aMissingTextCannotSupplyAMakingDefault (review : Finding) (made : Option PlainDate) :
    assumedMakingDay review .unverified made = none := by cases review <;> rfl

/-- Evaluate an inclusive application condition only after the legislation is
    in effect for the purpose. The date is that of the relevant claim, deemed
    disposal or start of a financial year. It may precede the enactment. -/
def appliesFrom (operativeInScope : Finding) (first : PlainDate) (event : Option PlainDate) : Finding :=
  operativeInScope.and (match event with
    | none => .unverified
    | some day => if compare day first == .lt then .ruledOut else .established)

theorem anApplicationDateDoesNotEstablishCommencement (first : PlainDate)
    (event : Option PlainDate) : appliesFrom .unverified first event ≠ .established := by
  have ordinary (x : Finding) : Finding.unverified.and x ≠ .established := by
    cases x <;> decide +kernel
  exact ordinary _

/-- A table revokes a whole instrument only when its governing clause
    gives the table effect and the same row identifies complete coverage. -/
def fullTableRevocation (governing : Finding) (subject citation : String)
    (titleAgrees : Bool) (extent : String) : Finding :=
  if citation != subject || !titleAgrees then .unverified
  else if extent == "Fully" then governing else .unverified

theorem partialTableRowCannotSupplyAWholeRevocation (governing : Finding)
    (subject citation : String) (titleAgrees : Bool) :
    fullTableRevocation governing subject citation titleAgrees "Regulation 17" = .unverified := by
  simp [fullTableRevocation]

/-- Provisions expressly named in an opening have their own start. Keep a
    subparagraph exception separate from an appointment of the whole article. -/
def startFor (scope : EventCommencement.Scope) (provision : String) (day : PlainDate) : Option PlainDate :=
  if scope.includes provision && !scope.subdivides provision then some day else none

theorem partialAppointmentCannotTimeTheWhole (day : PlainDate) :
    startFor (.only ["1/5"]) "1" day = none := by
  have h : (EventCommencement.Scope.only ["1/5"]).includes "1" = false := by decide +kernel
  simp [startFor, h]

end UKLaw.Interpretation.RemovalEvidence
