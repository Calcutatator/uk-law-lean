import UKLaw.Interpretation.ProvisionChanges

namespace UKLaw.Finance2025.PillarTwo

open Std.Time Interpretation.ProvisionChanges

/- The calendar limits in Finance (No. 2) Act 2023 s. 264 and Finance Act
   2025 Sch. 4 paras. 47(2), 51(4) and 72. The source replay checks these
   values and the period rules against the pinned official XML. -/
def earlierActAssent : PlainDate := ⟨2023, 7, 11, by decide +kernel⟩
def firstPeriod : PlainDate := ⟨2023, 12, 31, by decide +kernel⟩
def ordinaryAmendmentPeriod : PlainDate := ⟨2024, 12, 31, by decide +kernel⟩
def amendmentAssent : PlainDate := ⟨2025, 3, 20, by decide +kernel⟩
def accrualCutoff : PlainDate := ⟨2024, 3, 14, by decide +kernel⟩
def specifiedTerritoryDeemedDate : PlainDate := ⟨2024, 11, 7, by decide +kernel⟩
def consentWindowDays : Nat := 60

inductive Timing where
  | firstPeriod
  | firstPeriodWithAccrualCutoff
  | ordinaryPeriod
  | electionMayChangePeriod
  | firstPeriodWithDeemedCommencement
deriving DecidableEq, Repr

/-- The paragraph and its numbered or lettered subparagraphs. For the
    uniform paragraphs the caller identifies an actual clause from the
    statute. The provision inventory checks the paths of the split rules. -/
structure Clause where
  paragraph : Nat
  subdivisions : List String := []
deriving DecidableEq, Repr

def timingFor (clause : Clause) : Option Timing :=
  let number := clause.paragraph
  if number < 11 || number > 71 then none
  else if number == 39 then
    match clause.subdivisions with
    | "a" :: _ | "b" :: _ | "c" :: _ => some .ordinaryPeriod
    | "d" :: _ => some .firstPeriod
    | "e" :: _ => some .electionMayChangePeriod
    | _ => none
  else if number == 47 then
    match clause.subdivisions with
    | "1" :: _ => some .firstPeriodWithAccrualCutoff
    | "3" :: _ | "4" :: _ | "5" :: _ => some .firstPeriod
    | _ => none
  else if number == 51 then
    match clause.subdivisions with
    | "1" :: "f" :: _ | "2" :: "f" :: _ | "3" :: "b" :: "i" :: _ | "3" :: "b" :: "iv" :: _ =>
        some .firstPeriodWithDeemedCommencement
    | "1" :: part :: _ | "2" :: part :: _ =>
        if ["a", "b", "c", "d", "e"].contains part then some .firstPeriod else none
    | "3" :: "a" :: _ | "3" :: "b" :: "ii" :: _ | "3" :: "b" :: "iii" :: _ => some .firstPeriod
    | _ => none
  else if [11, 48, 52, 66].contains number then some .firstPeriod
  else if 18 ≤ number && number ≤ 24 then some .ordinaryPeriod
  else some .electionMayChangePeriod

inductive Accrual where
  | disqualifiedExpense (accruesOn : PlainDate)
  | disqualifiedTaxExpense (underlyingProfitsAccrueOn : PlainDate)
  | outsideBoth
  | unknown
deriving DecidableEq, Repr

def qualifiesUnderParagraph47 : Accrual → Finding
  | .disqualifiedExpense day | .disqualifiedTaxExpense day =>
      if onOrAfter day accrualCutoff then .established else .ruledOut
  | .outsideBoth => .ruledOut
  | .unknown => .unverified

inductive Subject where
  | multinationalGroup
  | domesticGroup
  | qualifyingEntityOutsideGroup
deriving DecidableEq, Repr

inductive Elector where
  | filingMember
  | qualifyingEntity
  | other
deriving DecidableEq, Repr

def permitsElector : Subject → Elector → Bool
  | .multinationalGroup, .filingMember | .domesticGroup, .filingMember
  | .qualifyingEntityOutsideGroup, .qualifyingEntity => true
  | _, _ => false

inductive FirstFiling where
  | filed (day : PlainDate)
  | notYetFiled
  | unknown
deriving DecidableEq, Repr

/-- The return or notification is for the first qualifying accounting period
    of the same subject. A known filing day is inclusive. -/
def timelyElection (made : PlainDate) : FirstFiling → Finding
  | .filed day => if onOrAfter day made then .established else .ruledOut
  | .notYetFiled => .established
  | .unknown => .unverified

inductive LaterConsent where
  | noConsent
  | unknown
  | written (firstAware given : PlainDate) (reasonableAtMaking : Finding)
deriving DecidableEq, Repr

structure Consent where
  writtenWhenMade : Finding
  later : LaterConsent := .noConsent
deriving DecidableEq, Repr

/-- Paragraph 72(10)–(11) counts the awareness day as day one. The
    caller supplies the first day on which the filing member became aware
    of the possible requirement, and the reviewed reasonableness finding. -/
def deemedConsent (asOf made : PlainDate) (byFilingMember : Bool) : LaterConsent → Finding
  | .noConsent => .ruledOut
  | .unknown => if byFilingMember then .unverified else .ruledOut
  | .written aware given reasonable =>
    if byFilingMember && onOrAfter aware made && onOrAfter given aware &&
        onOrAfter asOf given &&
        compare given (aware.addDays (Day.Offset.ofNat consentWindowDays)) == .lt
    then reasonable else .ruledOut

def Consent.satisfied (consent : Consent) (asOf made : PlainDate)
    (byFilingMember : Bool) : Finding :=
  consent.writtenWhenMade.or (deemedConsent asOf made byFilingMember consent.later)

/-- The application of para. 72(6)–(9) determines the people whose written
    consent is required. The supplied set is reviewed under the relevant
    assumptions about both elections, or under the responsible member
    criteria respectively. An incomplete list cannot establish unanimity. -/
structure Consents where
  complete : Bool
  required : List Consent
deriving DecidableEq, Repr

def Consents.satisfied (consents : Consents) (asOf made : PlainDate) (byFilingMember : Bool) :
    Finding :=
  consents.required.foldl (fun accepted consent => accepted.and
    (consent.satisfied asOf made byFilingMember))
    (if consents.complete then .established else .unverified)

structure ElectionFacts where
  subject : Subject
  elector : Elector
  /-- The elector held the named role and the election identifies the group
      or entity whose accounting period is being assessed. -/
  authorizedForSubject : Finding
  made : PlainDate
  firstFiling : FirstFiling
  domesticConsents : Consents
  responsibleMemberConsents : Consents
deriving DecidableEq, Repr

inductive Retrospection where
  | noElection
  | unknown
  | election (facts : ElectionFacts)
deriving DecidableEq, Repr

/-- Paragraph 72(5) provides no way to revoke a valid election. Ordinary
    election eligibility and timeliness, and any required consents, still
    need their own evidence. -/
def validElection (asOf : PlainDate) : Retrospection → Finding
  | .noElection => .ruledOut
  | .unknown => .unverified
  | .election facts =>
    if !(permitsElector facts.subject facts.elector) || !(onOrAfter facts.made amendmentAssent) ||
        !(onOrAfter asOf facts.made) then .ruledOut
    else
      let consentByFilingMember := facts.elector == .filingMember
      let domestic :=
        if facts.subject == .qualifyingEntityOutsideGroup then .established else
        facts.domesticConsents.satisfied asOf facts.made consentByFilingMember
      let responsible :=
        if facts.subject == .multinationalGroup then
          facts.responsibleMemberConsents.satisfied asOf facts.made consentByFilingMember
        else .established
      let eligible := facts.authorizedForSubject.and (timelyElection facts.made facts.firstFiling)
      (eligible.and domestic).and responsible

structure PeriodFacts where
  asOf : PlainDate
  begins : PlainDate
  retrospection : Retrospection := .unknown
  accrual : Accrual := .unknown
deriving DecidableEq, Repr

/-- Period application under paragraph 72. The paragraph 51(4) fiction
    can be queried separately after the Act exists. It does not erase the
    accounting-period conditions or change the historical publication. -/
def amendmentApplies (timing : Timing) (facts : PeriodFacts) : Finding :=
  if !(PeriodGate.applies ⟨amendmentAssent, firstPeriod⟩ facts.asOf facts.begins) then .ruledOut
  else
    match timing with
    | .firstPeriod | .firstPeriodWithDeemedCommencement => .established
    | .firstPeriodWithAccrualCutoff => qualifiesUnderParagraph47 facts.accrual
    | .ordinaryPeriod => if onOrAfter facts.begins ordinaryAmendmentPeriod then .established else .ruledOut
    | .electionMayChangePeriod =>
      if onOrAfter facts.begins ordinaryAmendmentPeriod then .established
      else validElection facts.asOf facts.retrospection

def deemedCommencement (timing : Timing) (asOf : PlainDate) : Option PlainDate :=
  if timing == .firstPeriodWithDeemedCommencement && onOrAfter asOf amendmentAssent then
    some specifiedTerritoryDeemedDate else none

inductive OmittedProvision where
  | section201Subsection4
  | section220Subsection2
deriving DecidableEq, Repr

def omittingClause : OmittedProvision → Clause
  | .section201Subsection4 => ⟨49, ["3"]⟩
  | .section220Subsection2 => ⟨66, ["b"]⟩

inductive WordingForPeriod where
  | outsidePart3Periods
  | earlierActNotEnacted
  | beforeOmission
  | omittedBy2025Act
  | needsElectionEvidence
  | unknownTiming
deriving DecidableEq, Repr

/-- Relative effect of the named 2025 omission. This conclusion concerns
    the target's wording and does not resolve how to construe a surviving
    cross-reference, or what follows on a person's tax facts. -/
def targetWording (provision : OmittedProvision) (facts : PeriodFacts) : WordingForPeriod :=
  if !(onOrAfter facts.begins firstPeriod) then .outsidePart3Periods
  else
    match timingFor (omittingClause provision) with
    | none => .unknownTiming
    | some timing =>
      match amendmentApplies timing facts with
      | .established => .omittedBy2025Act
      | .ruledOut =>
        if onOrAfter facts.asOf earlierActAssent then .beforeOmission else .earlierActNotEnacted
      | .unverified => .needsElectionEvidence

theorem section220Subsection2OmittedForEveryPeriodInScope (facts : PeriodFacts)
    (enacted : onOrAfter facts.asOf amendmentAssent = true)
    (inScope : onOrAfter facts.begins firstPeriod = true) :
    targetWording .section220Subsection2 facts = .omittedBy2025Act := by
  have applies := sharedFirstPeriodLeavesNoEarlierCase ⟨amendmentAssent, firstPeriod⟩
    facts.asOf facts.begins enacted inScope
  have timing : timingFor (omittingClause .section220Subsection2) = some .firstPeriod := by decide +kernel
  simp [targetWording, inScope, timing, amendmentApplies, applies]

end UKLaw.Finance2025.PillarTwo
