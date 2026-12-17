import UKLaw.Legislation.ExitDayCommencement

namespace UKLaw.EUTransitionTiming

open Std.Time AssimilatedLaw ExitDayCommencement

/-- A civil start uses the beginning of that date. A publication offset
    counts from the following day. See Regulation 1182/71 arts. 3–4. -/
inductive Start where
  | onDay (day : PlainDate)
  | atInstant (instant : CivilInstant)
  | daysAfterPublication (publication : PlainDate) (days : Nat)
  | unverified
deriving DecidableEq, Repr

def Start.instant : Start → Option CivilInstant
  | .onDay day => some (CivilInstant.beginningOfDay day)
  | .atInstant instant => some instant
  | .daysAfterPublication day days => some (CivilInstant.beginningOfDay (day.addDays (Day.Offset.ofNat days)))
  | .unverified => none

def Start.before (start : Start) (cutoff : CivilInstant) : Finding :=
  match start.instant with
  | some instant => if compare instant cutoff == .lt then .established else .ruledOut
  | none => .unverified

inductive Ending where
  | atInstant (instant : CivilInstant)
  | throughDay (lastDay : PlainDate)
  | verifiedThroughCutoff
  | unverified
deriving DecidableEq, Repr

/-- The instant just before the cutoff is covered when an ending takes
    effect exactly at the cutoff. The last civil day includes its last hour. -/
def Ending.coversImmediatelyBefore (ending : Ending) (cutoff : CivilInstant) : Finding :=
  let check (endTime : CivilInstant) := if compare endTime cutoff == .lt then Finding.ruledOut else .established
  match ending with
  | .atInstant instant => check instant
  | .throughDay day => check (CivilInstant.beginningOfDay (day.addDays 1))
  | .verifiedThroughCutoff => .established
  | .unverified => .unverified

inductive Application where
  | fromEntry
  | separatelyDated (start : Start)
  | addressedDecision (notification : Finding)
deriving DecidableEq, Repr

/-- The inputs describe a reviewed provision or phase. The result is the
    temporal test in EUWA 2018 s. 3(3). Part 4 coverage, treaty routes,
    exceptions and reproduction under section 2 are separate inputs. -/
def operationAtTransition (entry : Start) (ending : Ending) (application : Application) :
    OperativeBeforeCompletion :=
  let force := (entry.before ipCompletion).and (ending.coversImmediatelyBefore ipCompletion)
  match application with
  | .fromEntry => .ordinary force
  | .separatelyDated start => .forceAndLaterApplication force (start.before ipCompletion)
  | .addressedDecision notification => .addressedDecision notification

example : (Start.atInstant ipCompletion).before ipCompletion = .ruledOut := by decide +kernel
example : (Ending.atInstant ipCompletion).coversImmediatelyBefore ipCompletion = .established := by decide +kernel

private theorem andRuledOut (finding : Finding) : finding.and .ruledOut = .ruledOut := by
  cases finding <;> rfl

private theorem ruledOutAnd (finding : Finding) : Finding.ruledOut.and finding = .ruledOut := rfl

/-- A negative temporal finding determines the outcome under section 3
    regardless of how the other incorporation tests are resolved. -/
theorem excludedFromSection3 (facts : DirectEUInstrumentFacts)
    (temporal : facts.operativeBefore.finding = .ruledOut) :
    directIncorporation facts = .ruledOut := by
  simp only [directIncorporation, temporal, List.foldl, andRuledOut, ruledOutAnd]

inductive RecordedEnd where
  | oneLastDay (day : PlainDate)
  | noFiniteDate
  | scopeOrDateUnclear
deriving DecidableEq, Repr

/-- Date roles come from the Publications Office annotation vocabulary.
    Regulations with later application dates may have earlier exceptions.
    The lists preserve each kind of date that was recorded. -/
structure RecordedDates where
  entry : List PlainDate
  application : List PlainDate
  partialApplication : List PlainDate
  takingEffect : List PlainDate
  lastValidity : RecordedEnd
  otherTiming : Bool
deriving Repr

inductive OfficeReading where
  | identityNeedsReview
  | recordedLastDayBeforeTransition
  | recordedEntryAfterTransition
  | recordedApplicationAfterTransition
  | recordedEarlierPartBeforeLaterApplication
  | recordedApplicationPhasesAcrossTransition
  | recordedTimingSpansTransition
  | recordedTakingEffectOnly
  | timingOrScopeNeedsReview
deriving DecidableEq, Repr

private def beforeTransitionOn (day : PlainDate) : Bool :=
  (Start.onDay day).before ipCompletion == .established

private def seenValidityEndBefore (lastValidity : RecordedEnd) : Bool :=
  match lastValidity with
  | .oneLastDay day => (Ending.throughDay day).coversImmediatelyBefore ipCompletion == .ruledOut
  | _ => false

def classifyOfficeRecord (linkedIdentity : Bool) (dates : RecordedDates) : OfficeReading :=
  if !linkedIdentity then .identityNeedsReview
  else if seenValidityEndBefore dates.lastValidity then .recordedLastDayBeforeTransition
  else if dates.otherTiming then .timingOrScopeNeedsReview
  else match dates.entry with
  | [] => if dates.takingEffect.isEmpty then .timingOrScopeNeedsReview else .recordedTakingEffectOnly
  | [entry] =>
    if !beforeTransitionOn entry then .recordedEntryAfterTransition
    else if dates.application.any (fun day => !beforeTransitionOn day) then
      if dates.application.any beforeTransitionOn then .recordedApplicationPhasesAcrossTransition
      else if dates.partialApplication.any beforeTransitionOn then .recordedEarlierPartBeforeLaterApplication
      else .recordedApplicationAfterTransition
    else if dates.partialApplication.any (fun day => !beforeTransitionOn day) then .recordedApplicationPhasesAcrossTransition
    else if dates.lastValidity == .scopeOrDateUnclear then .timingOrScopeNeedsReview
    else .recordedTimingSpansTransition
  | _ => .timingOrScopeNeedsReview

end UKLaw.EUTransitionTiming
