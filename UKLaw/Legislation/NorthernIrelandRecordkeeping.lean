import UKLaw.Interpretation.Commencement
import UKLaw.Evidence

namespace UKLaw.Legislation.NorthernIrelandRecordkeeping

open Std.Time Interpretation

inductive Edition where
  | sr1990 | sr1995 | sr2000 | sr2003
deriving DecidableEq, Repr

def Edition.firstDay : Edition → PlainDate
  | .sr1990 => ⟨1991, 4, 11, by decide +kernel⟩
  | .sr1995 => ⟨1995, 3, 30, by decide +kernel⟩
  | .sr2000 => ⟨2000, 6, 1, by decide +kernel⟩
  | .sr2003 => ⟨2003, 2, 28, by decide +kernel⟩

def extensionFrom : PlainDate := ⟨1993, 3, 15, by decide +kernel⟩
def executiveFrom : PlainDate := ⟨1999, 4, 1, by decide +kernel⟩
def checkedTo : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

def start (edition : Edition) (governingRegime : Finding) : Assessment CivilInstant :=
  commencementFor .northernIrelandInstrument governingRegime none (.specifiedDay edition.firstDay)

private def before (d e : PlainDate) : Bool := compare d e == .lt

/-- Identify the edition creating a fresh obligation. A record already subject
    to a duty is assessed by its own date of origin and the later express savings. -/
def editionOn (d : PlainDate) : Assessment Edition :=
  if before d Edition.sr1990.firstDay then .outsideRule
  else if before d Edition.sr1995.firstDay then .established .sr1990
  else if before d Edition.sr2000.firstDay then .established .sr1995
  else if before d Edition.sr2003.firstDay then .established .sr2000
  else if before checkedTo d then .needsEvidence .subsequentMatter
  else .established .sr2003

inductive Saving where
  | regulation17of1995
  | regulation18of2000
  | regulation18of2003
deriving DecidableEq, Repr

/-- A succession of savings is read to carry forward the duty already
    required at each transition. A later rule does not revive a spent period. -/
def route (origin : Edition) (d : PlainDate) : List Saving :=
  (if origin == .sr1990 && !before d Edition.sr1995.firstDay
    then [.regulation17of1995] else []) ++
  (if (origin == .sr1990 || origin == .sr1995) && !before d Edition.sr2000.firstDay
    then [.regulation18of2000] else []) ++
  (if origin != .sr2003 && !before d Edition.sr2003.firstDay
    then [.regulation18of2003] else [])

inductive RecordKind where
  | examinationsTestsAndRepairs
  | monitoring (representsPersonalExposuresOfIdentifiableEmployees : Finding)
  | healthSurveillance
  | employeeList (formerParagraph11Subparagraph3 : Finding)
deriving DecidableEq, Repr

inductive Clock where
  | made | lastEntry | lastKnownExposure | noExpressStart
deriving DecidableEq, Repr

inductive Preservation where
  | recordOrSuitableSummary | recordOrCopyInSuitableForm | list
deriving DecidableEq, Repr

structure Terms where
  years : Nat
  clock : Clock
  manner : Preservation
  expressedAsMinimum : Bool
deriving DecidableEq, Repr

/-- Regulations 9(4), 10(3) (from 2003, 10(5)) and 11(3).
    The older monitoring clauses specify a duration but no express starting
    event. The 2003 last-entry wording sits outside both lettered paragraphs.
    Employee lists have separate rules in Schedule 9 paragraph 11 (1995),
    Schedule 3 paragraph 11 (2000) and Schedule 3 paragraph 4 (2003). -/
def terms (origin : Edition) (record : RecordKind) (amended1993 : Bool) : Assessment Terms :=
  let long := if origin == .sr1990 && !amended1993 then 30 else 40
  match record with
  | .examinationsTestsAndRepairs => .established ⟨5, .made, .recordOrSuitableSummary, true⟩
  | .healthSurveillance => .established ⟨long, .lastEntry, .recordOrCopyInSuitableForm, true⟩
  | .monitoring personal =>
      let clock := if origin == .sr2003 then Clock.lastEntry else Clock.noExpressStart
      match personal with
      | .established => .established ⟨long, clock, .recordOrSuitableSummary, true⟩
      | .ruledOut => .established ⟨5, clock, .recordOrSuitableSummary, true⟩
      | .unverified => .needsEvidence .subjectMatter
  | .employeeList special =>
      match origin, special with
      | .sr1990, _ => .outsideRule
      | .sr2003, _ => .established ⟨40, .lastEntry, .recordOrCopyInSuitableForm, true⟩
      | _, .established => .established ⟨40, .lastKnownExposure, .list, false⟩
      | _, .ruledOut => .established ⟨10, .lastKnownExposure, .list, true⟩
      | _, .unverified => .needsEvidence .subjectMatter

structure Record where
  firstRequired : PlainDate
  kind : RecordKind
  /-- Evidence of a legal duty under the original provision, including its
      application to the employer, person, activity and territory. -/
  requiredUnderOriginal : Finding
  /-- Includes any applicable exemption and subsequent displacement. -/
  displaced : Finding
  /-- Only lists raise a classification issue under "record or register".
      Regulations 9, 10 and 11 label the other three items as records. -/
  employeeListCountsAsRecordOrRegister : Finding := .unverified
  /-- Only consulted for duties already extant when S.R. 1993/41 reg 7
      substituted forty years for thirty in regulations 10(3)(a) and 11(3). -/
  amendmentAppliesToExistingDuty : Finding := .unverified
  made : Option PlainDate := none
  lastEntry : Option PlainDate := none
  lastKnownExposure : Option PlainDate := none
deriving DecidableEq, Repr

def Record.anchor (r : Record) : Clock → Option PlainDate
  | .made => r.made
  | .lastEntry => r.lastEntry
  | .lastKnownExposure => r.lastKnownExposure
  | .noExpressStart => none

def Record.isRecordOrRegister (r : Record) : Finding :=
  match r.kind with
  | .employeeList _ => r.employeeListCountsAsRecordOrRegister
  | _ => .established

def applicableTerms (r : Record) (d : PlainDate) (origin : Edition) : Assessment Terms :=
  if origin != .sr1990 || before d extensionFrom then terms origin r.kind false
  else if !before r.firstRequired extensionFrom then terms origin r.kind true
  else match r.kind with
    | .monitoring .established | .healthSurveillance =>
      match r.amendmentAppliesToExistingDuty with
      | .established => terms origin r.kind true
      | .ruledOut => terms origin r.kind false
      | .unverified => .needsEvidence .transitionalRegulations
    | _ => terms origin r.kind false

structure Obligation where
  origin : Edition
  via : List Saving
  originalTerms : Terms
  anchor : Option PlainDate
deriving DecidableEq, Repr

def carryForward (r : Record) (d : PlainDate) (origin : Edition) (t : Terms) : Obligation :=
  ⟨origin, route origin d, t, r.anchor t.clock⟩

/-- The duty's manner, period and starting event are independent of how
    many revocations intervene. -/
theorem samePeriodAndManner (r : Record) (d e : PlainDate) (origin : Edition) (t : Terms) :
    (carryForward r d origin t).originalTerms = (carryForward r e origin t).originalTerms ∧
    (carryForward r d origin t).anchor = (carryForward r e origin t).anchor := by
  exact ⟨rfl, rfl⟩

/-- Select the governing rule. Whether its period covers the query date
    is a separate question, decided by ordinaryPeriodCovers. -/
def governingRule (r : Record) (d : PlainDate) : Assessment Obligation :=
  if before d r.firstRequired then .outsideRule
  else if before checkedTo d then .needsEvidence .subsequentMatter
  else match r.requiredUnderOriginal, r.displaced with
    | .ruledOut, _ => .outsideRule
    | _, .established => .displaced
    | .unverified, _ => .needsEvidence .accruedMatter
    | _, .unverified => .needsEvidence .conflictingRules
    | .established, .ruledOut =>
      (editionOn r.firstRequired).andThen fun origin =>
        let via := route origin d
        if !via.isEmpty && r.isRecordOrRegister == .ruledOut then .outsideRule
        else if !via.isEmpty && r.isRecordOrRegister == .unverified then
          .needsEvidence .transitionalRegulations
        else (applicableTerms r d origin).map (carryForward r d origin)

/-- For every qualifying record originally required under S.R. 2000/120,
    the express saving uses those terms after the 2003 transition. No 2003
    last-entry clock can be supplied for an earlier monitoring record. -/
theorem applies2000TermsAfterRevocation (r : Record) (d : PlainDate)
    (origin : editionOn r.firstRequired = .established .sr2000)
    (arisen : compare d r.firstRequired ≠ .lt)
    (afterRevocation : compare d Edition.sr2003.firstDay ≠ .lt)
    (withinAudit : compare checkedTo d ≠ .lt)
    (required : r.requiredUnderOriginal = .established)
    (inScope : r.isRecordOrRegister = .established)
    (undisplaced : r.displaced = .ruledOut) :
    governingRule r d = (terms .sr2000 r.kind false).map
      (fun t => ⟨.sr2000, [.regulation18of2003], t, r.anchor t.clock⟩) := by
  simp [governingRule, before, arisen, withinAudit, required, undisplaced, origin,
    Assessment.andThen, inScope, applicableTerms, route, afterRevocation]
  cases terms .sr2000 r.kind false <;>
    simp [Assessment.map, carryForward, route, before, afterRevocation]

/-- Section 39(2), (6)(c)–(d) of the Interpretation Act (Northern Ireland)
    1954, assuming the ordinary rule applies. A date reckoned from is
    excluded. The corresponding anniversary is the ordinary last day.
    A possible extension of time under section 39(4) remains separate. -/
def ordinaryLastDay (rule : Obligation) (ordinaryNIReckoning : Finding) : Assessment PlainDate :=
  match ordinaryNIReckoning, rule.anchor with
  | .ruledOut, _ => .displaced
  | .unverified, _ => .needsEvidence .applicableRegime
  | _, none => if rule.originalTerms.clock == .noExpressStart then .needsEvidence .referenceContext
    else .needsEvidence .documentDate
  | .established, some anchor =>
    let anniversary := anchor.addYearsClip (Year.Offset.ofNat rule.originalTerms.years)
    if anniversary.day != anchor.day then .needsEvidence .anniversaryDate
    else .established anniversary

/-- Check only the stated ordinary period for a record whose relevant
    history is confined to a single edition. Later entries across transitions
    need review. A negative result never authorises disposal. -/
def ordinaryPeriodCovers (r : Record) (d : PlainDate) (ordinaryNIReckoning : Finding) :
    Assessment Bool :=
  (governingRule r d).andThen fun rule =>
    match rule.anchor with
    | none => if rule.originalTerms.clock == .noExpressStart then .needsEvidence .referenceContext
      else .needsEvidence .documentDate
    | some anchor =>
      if before d anchor then .needsEvidence .documentDate
      else if editionOn anchor != .established rule.origin then .needsEvidence .transitionalRegulations
      else if rule.originalTerms.clock != .lastKnownExposure && before anchor r.firstRequired then
        .needsEvidence .documentDate
      else (ordinaryLastDay rule ordinaryNIReckoning).map (fun lastDay => !before lastDay d)

inductive Approver where
  | department | executive
deriving DecidableEq, Repr

/-- A substitution of the Executive for the Department in 1995 reg 17(4)
    took effect on 1 April 1999. The 2000 and 2003 savings name the Executive. -/
def variationAuthority (rule : Obligation) (d : PlainDate) : Option Approver :=
  if rule.via.isEmpty then none
  else if before d executiveFrom then some .department else some .executive

/-- S.R. 1999/150 reg 3 bridges an existing approval under the modified
    clause. The effect of a subsequent revocation is a distinct question. -/
def approvalAtTransfer (forModifiedProvision inForceImmediatelyBefore : Finding) : Finding :=
  forModifiedProvision.and inForceImmediatelyBefore

structure Storage where
  originalPlace : Finding
  originalForm : Finding
  /-- Current lawful approvals for this precise change, including any
      continuing approval granted before a transfer of functions. -/
  placeApproved : Finding
  formApproved : Finding
  allOtherRequirementsMet : Finding
deriving DecidableEq, Repr

/-- The express exception is confined to place and form. Evidence of one
    variation does not determine the other, duration or substantive contents. -/
def storageUnderSaving (r : Record) (d : PlainDate) (s : Storage) : Assessment Finding :=
  (governingRule r d).andThen fun rule =>
    if (variationAuthority rule d).isNone then .outsideRule
    else .established (((s.originalPlace.or s.placeApproved).and
        (s.originalForm.or s.formApproved)).and s.allOtherRequirementsMet)

theorem noApprovalWaivesOtherRequirements (r : Record) (d : PlainDate) (s : Storage)
    (missing : s.allOtherRequirementsMet = .ruledOut) :
    storageUnderSaving r d s ≠ .established .established := by
  unfold storageUnderSaving
  cases governingRule r d with
  | established rule =>
      simp only [Assessment.andThen]
      split
      · simp
      · rw [missing]
        cases (s.originalPlace.or s.placeApproved).and (s.originalForm.or s.formApproved) <;>
          decide
  | _ => simp [Assessment.andThen]

end UKLaw.Legislation.NorthernIrelandRecordkeeping
