import UKLaw.Evidence
import UKLaw.Legislation.ReplacementCommencement

namespace UKLaw.Legislation.SentencingRecall

open Std.Time Interpretation.AppointedCommencement

/-- S.I. 2026/86 reg. 4(3). A day count is for the relevant sentence,
    independently of days served. -/
def relevantDay (days : Nat) : PlainDate :=
  if days < 1702 then ⟨2026, 3, 31, by decide +kernel⟩
  else if days < 2129 then ⟨2026, 4, 14, by decide +kernel⟩
  else if days < 2577 then ⟨2026, 4, 21, by decide +kernel⟩
  else if days < 3305 then ⟨2026, 4, 28, by decide +kernel⟩
  else if days < 4439 then ⟨2026, 5, 5, by decide +kernel⟩
  else ⟨2026, 5, 12, by decide +kernel⟩

inductive RelevantSentence where
  | single (days : Nat)
  | concurrent (first : Nat) (others : List Nat)
  | unclassified
deriving DecidableEq, Repr

/-- Reg. 4(4) addresses concurrency. No rule for adding terms is imported
    from the other commencement instrument. -/
def RelevantSentence.duration : RelevantSentence → Option Nat
  | .single n => if n == 0 then none else some n
  | .concurrent first others =>
    if first == 0 || others.contains 0 then none else some (others.foldl max first)
  | .unclassified => none

/-- The delayed branch requires detention caused by an unsuitability
    decision on a Criminal Justice Act 2003 s.255C(4) reference. Service
    is on the Secretary of State. A decision alone is insufficient. -/
inductive BoardDecision where
  | outsideParagraphTwo
  | detainedForUnsuitability (servedOnSecretary : PlainDate)
  | unverified
deriving DecidableEq, Repr

/-- Reg. 4(2). Day one is the day after service. The relevant comparison
    uses the day after the end of the 56 days. -/
def afterDecisionPeriod (served : PlainDate) : PlainDate :=
  ((served.addDays 1).addDays 55).addDays 1

/-- Appointment of s.33(13)(f) for a particular person under regs. 3(b)(iv)
    and 4. Applies to a provision still awaiting commencement. The recall
    must precede 31 March, and custody immediately before that date must
    result from that recall. This rule does not decide release eligibility. -/
def appointment (territory : Option Territory) (awaitingStart priorRecall heldForRecall : Finding)
    (sentence : RelevantSentence) (board : BoardDecision) : Assessment PlainDate :=
  match territory with
  | none => .needsEvidence .territorialExtent
  | some .scotland | some .northernIreland => .outsideRule
  | some .england | some .wales =>
    match awaitingStart with
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .earlierCommencement
    | .established =>
      match priorRecall.and heldForRecall with
      | .ruledOut => .established ⟨2026, 3, 31, by decide +kernel⟩
      | .unverified => .needsEvidence .subjectMatter
      | .established =>
        match sentence.duration, board with
        | none, _ | _, .unverified => .needsEvidence .subjectMatter
        | some days, .outsideParagraphTwo => .established (relevantDay days)
        | some days, .detainedForUnsuitability served =>
          let later := afterDecisionPeriod served
          let standard := relevantDay days
          .established (if compare later standard == .gt then later else standard)

theorem aMissingBoardDecisionLeavesTimingOpen (days : Nat) :
    appointment (some .england) .established .established .established (.single days) .unverified =
      .needsEvidence .subjectMatter := by
  simp [appointment, Finding.and, RelevantSentence.duration]
  split <;> first | rfl | contradiction

theorem serviceCanDelayTheAppointment :
    appointment (some .wales) .established .established .established (.concurrent 1701 [2129])
      (.detainedForUnsuitability ⟨2026, 3, 31, by decide +kernel⟩) =
        .established ⟨2026, 5, 27, by decide +kernel⟩ ∧
    appointment (some .wales) .established .established .established (.concurrent 1701 [2129])
      (.detainedForUnsuitability ⟨2026, 1, 1, by decide +kernel⟩) =
        .established ⟨2026, 4, 21, by decide +kernel⟩ := by decide +kernel

/-- Section 33(14) asks about custody and treatment immediately before the
    applicable appointed day. The March snapshot in regulation 4 is separate. -/
def amendmentsApply (recall appointed : PlainDate) (heldBefore under255C : Finding) : Finding :=
  if compare recall appointed != .lt then .established
  else heldBefore.not.or under255C

theorem earlierRecallException (recall appointed : PlainDate) (h : compare recall appointed = .lt) :
    amendmentsApply recall appointed .established .ruledOut = .ruledOut ∧
    amendmentsApply recall appointed .established .established = .established := by
  simp [amendmentsApply, h]
  decide +kernel

/-- Section 23(12)–(15). Status is assessed immediately before the
    applicable commencement of the relevant amendment. The life-sentence
    question uses the adult maximum at commencement. The last field tests
    s.244ZA(4) or (5) with all three modifications in s.23(15)(c).
    Classification of the offence and the modified test are evidence inputs. -/
structure EarlierSentenceFacts where
  heldUnderSentence : Finding
  licenceWithSection253Curfew : Finding
  listedPartThreeSchedule13 : Finding
  imposedUnder91or209or250 : Finding
  section244 : Finding
  adultLifeMaximumAtStart : Finding
  modifiedSection244ZA : Finding
deriving DecidableEq, Repr

def excludedBy14 (f : EarlierSentenceFacts) : Finding :=
  f.listedPartThreeSchedule13.and f.imposedUnder91or209or250.not

def excludedBy15 (f : EarlierSentenceFacts) : Finding :=
  f.section244.and (f.adultLifeMaximumAtStart.and f.modifiedSection244ZA)

/-- This answers the statutory application question for amendments once
    the relevant start is known. It does not decide a date of release. -/
def section23Application (imposed start : PlainDate) (f : EarlierSentenceFacts) : Finding :=
  if compare imposed start == .lt then
    (f.heldUnderSentence.or f.licenceWithSection253Curfew).and
      ((excludedBy14 f).or (excludedBy15 f)).not
  else .established

theorem newSentenceWithinApplication (imposed start : PlainDate) (f : EarlierSentenceFacts)
    (h : compare imposed start ≠ .lt) :
    section23Application imposed start f = .established := by
  simp [section23Application, h]

theorem priorExclusionPrevailsOverCustody (imposed start : PlainDate) (f : EarlierSentenceFacts)
    (prior : compare imposed start = .lt)
    (excluded : excludedBy14 f = .established ∨ excludedBy15 f = .established) :
    section23Application imposed start f = .ruledOut := by
  simp [section23Application, prior]
  rcases excluded with left | right
  · rw [left]
    cases f.heldUnderSentence.or f.licenceWithSection253Curfew <;> rfl
  · rw [right]
    cases excludedBy14 f <;> cases f.heldUnderSentence.or f.licenceWithSection253Curfew <;> rfl

open ReplacementCommencement ReplacementCommencementSources in
theorem curfewCommencementCanFollowTheAudit :
    releaseCommencement "section/23/10" (some .wales) .ruledOut .ruledOut
      .earlierSentenceOnCurfewLicence = .day releaseOnCurfew ∧
    compare releaseStart auditDay = .lt ∧ compare auditDay releaseOnCurfew = .lt := by
  decide +kernel

end UKLaw.Legislation.SentencingRecall
