import UKLaw.Interpretation.Periods

namespace UKLaw.Legislation.FinanceTiming2013

open Std.Time

/- Finance Act 2013 as enacted. These rules select an amendment, an
   interpretive context or a deadline. They do not compute tax liability. -/
def royalAssent : PlainDate := ⟨2013, 7, 17, by decide +kernel⟩

/-- Section 181(2) deems the substituted tobacco duty table effective
    at 6 pm, in local civil time. A date alone can leave this unresolved. -/
def tobaccoStart : CivilInstant := ⟨⟨2013, 3, 20, by decide +kernel⟩, 64800⟩

def tobaccoTableAmendment (day : PlainDate) (second : Option (Fin 86400)) : Finding :=
  match compare day tobaccoStart.day with
  | .lt => .ruledOut
  | .gt => .established
  | .eq => match second with
    | none => .unverified
    | some time => if time < tobaccoStart.secondOfDay then .ruledOut else .established

theorem tobaccoThreshold (second : Fin 86400) :
    tobaccoTableAmendment tobaccoStart.day (some second) = .established ↔
      tobaccoStart.secondOfDay ≤ second := by
  simp [tobaccoTableAmendment, Fin.not_lt]

/-- Section 38(2) controls the wording of inserted CTA 2010 s. 987A. -/
def policeStart : PlainDate := ⟨2012, 1, 16, by decide +kernel⟩
def paragraphAStart : PlainDate := ⟨2012, 11, 22, by decide +kernel⟩

inductive PoliceText where
  | beforeAmendment | paragraphBOnly | bothParagraphs
deriving DecidableEq, Repr

def policeVersion (day : PlainDate) : PoliceText :=
  if (compare day policeStart).isLT then .beforeAmendment
  else if (compare day paragraphAStart).isLT then .paragraphBOnly
  else .bothParagraphs

inductive Office where
  | chiefConstableUnderPoliceAct1996Section2
  | commissionerOfPoliceOfTheMetropolis
  | other
deriving DecidableEq, Repr

/-- Coverage under this inserted provision alone. Office status is supplied. -/
def coveredBy987A (day : PlainDate) (office : Option Office) : Finding :=
  match policeVersion day, office with
  | .beforeAmendment, _ | _, some .other => .ruledOut
  | _, none => .unverified
  | .paragraphBOnly, some .chiefConstableUnderPoliceAct1996Section2 => .ruledOut
  | _, _ => .established

theorem onlyParagraphAIsOmitted (day : PlainDate) (started : compare day policeStart ≠ .lt)
    (beforeA : compare day paragraphAStart = .lt) :
    coveredBy987A day (some .commissionerOfPoliceOfTheMetropolis) = .established ∧
      coveredBy987A day (some .chiefConstableUnderPoliceAct1996Section2) = .ruledOut := by
  simp [coveredBy987A, policeVersion, beforeA, Ordering.isLT]

inductive ContextRule where
  | noOtherArrangements | consider | ignore | unresolved
deriving DecidableEq, Repr

/-- A single set of wider arrangements within s. 207(3). The counterfactual
    in s. 215(3) requires an independent finding. -/
inductive Wider where
  | none
  | unverified
  | partOf (entered : Option PlainDate) (takingAccountMakesNonAbusive : Finding)
deriving DecidableEq, Repr

def contextRule : Wider → ContextRule
  | .none => .noOtherArrangements
  | .partOf none .established => .consider
  | .unverified | .partOf none _ => .unresolved
  | .partOf (some entered) finding =>
    if (compare entered royalAssent).isLT then
      match finding with
      | .established => .consider
      | .ruledOut => .ignore
      | .unverified => .unresolved
    else .consider

/-- Sections 206(3), 207(1), 215(1)–(3). Whether a listed tax and tax
    arrangements are involved remains a factual and legal input.
    The contextual instruction is limited to s. 207(3). -/
def gaar (listedTax taxArrangements : Finding) (entered : Option PlainDate)
    (wider : Wider) : Assessment ContextRule :=
  let timely := match entered with
    | none => Finding.unverified
    | some day => if (compare day royalAssent).isLT then .ruledOut else .established
  match (listedTax.and taxArrangements).and timely with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter
  | .established => .established (contextRule wider)

theorem olderWiderArrangements (earlier : PlainDate) (h : compare earlier royalAssent = .lt) :
    contextRule (.partOf (some earlier) .established) = .consider ∧
    contextRule (.partOf (some earlier) .ruledOut) = .ignore ∧
    contextRule (.partOf (some earlier) .unverified) = .unresolved := by
  simp [contextRule, h, Ordering.isLT]

/-- Schedule 49 para 8. The interval starts the day after the last day of
    the accounting period. The relevant day is the day AFTER this interval. -/
def months : Nat := 9
def deemedDay : PlainDate := ⟨2012, 12, 11, by decide +kernel⟩
def substitutedLastDay : PlainDate := ⟨2013, 3, 31, by decide +kernel⟩

def ordinaryLastDay (periodEnd : PlainDate) : PlainDate :=
  Interpretation.Periods.lastDayBeginningWith (periodEnd.addDays 1) months

def relevantDay (periodEnd : PlainDate) : PlainDate := (ordinaryLastDay periodEnd).addDays 1

inductive Treatment where
  | beforeScope | substituted | ordinary
deriving DecidableEq, Repr

def treatment (relevant : PlainDate) : Treatment :=
  if (compare relevant deemedDay).isLT then .beforeScope
  else if (compare relevant substitutedLastDay).isGT then .ordinary
  else .substituted

theorem substitutionExactlyInWindow (relevant : PlainDate) :
    treatment relevant = .substituted ↔
      compare relevant deemedDay ≠ .lt ∧ compare relevant substitutedLastDay ≠ .gt := by
  unfold treatment
  cases compare relevant deemedDay <;> cases compare relevant substitutedLastDay <;> decide

structure PlanDates where
  amendmentDeemedOn : PlainDate
  relevant : PlainDate
  lastApplicationDay : PlainDate
deriving DecidableEq, Repr

/-- Applies to the two application provisions of inserted TMA 1970
    Schedule 3ZB, paras 1(4) and 4(3). The substitution does not move the
    relevant day or any other deadlines such as instalment dates. -/
def planDates (migrationPeriodEnd : Option PlainDate) : Assessment PlanDates :=
  match migrationPeriodEnd with
  | none => .needsEvidence .endingDate
  | some last =>
    let relevant := relevantDay last
    match treatment relevant with
    | .beforeScope => .outsideRule
    | .substituted => .established ⟨deemedDay, relevant, substitutedLastDay⟩
    | .ordinary => .established ⟨deemedDay, relevant, ordinaryLastDay last⟩

theorem substitutionPreservesRelevantDay (last : PlainDate)
    (h : treatment (relevantDay last) = .substituted) :
    planDates (some last) = .established ⟨deemedDay, relevantDay last, substitutedLastDay⟩ := by
  unfold planDates
  dsimp only
  rw [h]

/-- Only the application deadline and prescribed details. The caller supplies
    the legally effective HMRC application date and the Part 3 finding.
    Eligibility and the other conditions for a plan are separate. -/
def applicationRequirement (migrationPeriodEnd applicationDay : Option PlainDate)
    (containsAllPart3Details : Finding) : Assessment Finding :=
  (planDates migrationPeriodEnd).map fun dates =>
    let timely := match applicationDay with
      | none => Finding.unverified
      | some day => if (compare day dates.lastApplicationDay).isGT then .ruledOut else .established
    timely.and containsAllPart3Details

end UKLaw.Legislation.FinanceTiming2013
