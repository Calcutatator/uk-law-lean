import UKLaw.Legislation.ReplacementCommencementSources
import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Interpretation.EventCommencement

namespace UKLaw.ReplacementCommencement

open Std.Time ReplacementCommencementSources
open Interpretation.AppointedCommencement Interpretation.EventCommencement

theorem bothEarlierInstrumentsWereRevokedBeforeTheirAppointments :
    activation housingOld (some housingRevoked) auditDay = .revokedBeforeStart ∧
    activation releaseOld (some releaseRevoked) auditDay = .revokedBeforeStart := by
  decide +kernel

theorem theScottishReplacementAppointsTheSameSixSectionsForMay :
    housingNew = housingOld ∧
    housingSections = ["section/50", "section/51", "section/52", "section/53", "section/54", "section/55"] ∧
    activation housingNew none auditDay = .commencedByDay := by
  decide +kernel

/-- S.S.I. 2026/125 reg. 3. The dates bound a single episode of conduct.
    Evidence that pre-May conduct continued into May is a case fact. -/
def scottishRentingConductDay (first last : PlainDate) : Assessment PlainDate :=
  if compare first last == .gt then .needsEvidence .conflictingRules
  else if compare last housingNew == .lt then .outsideRule
  else if compare first housingNew == .lt then .established housingNew
  else .established first

private def coversBand (band : SentenceBand) (days : Nat) : Bool :=
  band.lowerInclusive <= days && band.upperExclusive.all (days < ·)

def inCustodyStart (days : Nat) : Option PlainDate :=
  (sentenceBands.find? (fun band => coversBand band days)).map (·.day)

private def consecutiveBands (nextLower : Nat) : List SentenceBand → Bool
  | [] => false
  | band :: rest => (band.lowerInclusive == nextLower) &&
    match band.upperExclusive with
    | none => rest.isEmpty
    | some upper => band.lowerInclusive < upper && consecutiveBands upper rest

theorem sentenceBandsHaveNoGapAndNoFiniteUpperLimit : consecutiveBands 0 sentenceBands = true := by
  decide +kernel

theorem theFirstAndLastDayCountInEachBandUseItsRecordedDate :
    sentenceBands.all (fun band => inCustodyStart band.lowerInclusive == some band.day &&
      band.upperExclusive.all (fun upper => inCustodyStart (upper - 1) == some band.day)) = true := by
  decide +kernel

inductive SentenceHistory where
  | ordinary
  | earlierSentenceInCustody (relevantDays : Option Nat)
  | earlierSentenceOnCurfewLicence
  | unverified
deriving DecidableEq, Repr

inductive SentenceLengths where
  | one (days : Nat)
  | concurrentOnly (days : List Nat)
  | consecutiveOnly (days : List Nat)
  | needsIndividualCalculation
deriving DecidableEq, Repr

/-- S.I. 2026/953 reg. 3(3)–(4). The alternatives describe the sentences
    being served immediately before 1 October. A combined or disputed
    arrangement needs its own classification. -/
def SentenceLengths.relevantDays : SentenceLengths → Option Nat
  | .one days => some days
  | .concurrentOnly (first :: rest) => some (rest.foldl max first)
  | .consecutiveOnly (first :: rest) => some (rest.foldl (· + ·) first)
  | _ => none

inductive ReleaseCommencement where
  | day (value : PlainDate)
  | outsideAppointment
  | selectSubsection
  | excludedOffence
  | excludedSentenceForSection23Ten
  | needsTerritory
  | needsOffenceClassification
  | needsSentenceClassification
deriving DecidableEq, Repr

/-- S.I. 2026/953 regs. 1–6. This evaluates the commencement of the selected
    amending provision for a sentence. Release eligibility and an actual
    release date also depend on the law amended by that provision. -/
def releaseCommencement (target : String) (territory : Option Territory) (listedOffence youngOffenderSentence : Finding)
    (history : SentenceHistory) : ReleaseCommencement :=
  let fixed := (Provisions.mk fixedReleaseSections []).coverage target
  let phased := (Provisions.mk phasedReleaseSections []).coverage target
  if fixed == .part || phased == .part then .selectSubsection
  else if fixed == .outside && phased == .outside then .outsideAppointment
  else match territory with
  | none => .needsTerritory
  | some .scotland | some .northernIreland => .outsideAppointment
  | some .england | some .wales =>
    match listedOffence with
    | .established => .excludedOffence
    | .unverified => .needsOffenceClassification
    | .ruledOut =>
      let section23Ten := (Provisions.mk ["section/23/10"] []).coverage target == .entire
      if section23Ten && youngOffenderSentence == .established then .excludedSentenceForSection23Ten
      else if section23Ten && youngOffenderSentence == .unverified then .needsSentenceClassification
      else if fixed == .entire then .day releaseStart
      else match history with
      | .ordinary => .day releaseStart
      | .earlierSentenceOnCurfewLicence => .day releaseOnCurfew
      | .earlierSentenceInCustody days => match days.bind inCustodyStart with
        | some day => .day day
        | none => .needsSentenceClassification
      | .unverified => .needsSentenceClassification

theorem releaseScopeAndSentenceLengthsChangeTheAppointment :
    let b : PlainDate := ⟨2026, 10, 13, by decide +kernel⟩
    releaseCommencement "section/23/1" (some .england) .ruledOut .unverified .unverified = .day releaseStart ∧
    releaseCommencement "section/23/3" (some .england) .ruledOut .unverified
      (.earlierSentenceInCustody ((SentenceLengths.concurrentOnly [100, 475]).relevantDays)) = .day releaseStart ∧
    releaseCommencement "section/23/3" (some .england) .ruledOut .unverified
      (.earlierSentenceInCustody ((SentenceLengths.consecutiveOnly [100, 475]).relevantDays)) = .day b ∧
    releaseCommencement "section/23/10" (some .wales) .ruledOut .established .ordinary = .excludedSentenceForSection23Ten ∧
    releaseCommencement "section/23/3" (some .wales) .established .unverified .ordinary = .excludedOffence ∧
    releaseCommencement "section/23/3" (some .wales) .ruledOut .unverified .earlierSentenceOnCurfewLicence = .day releaseOnCurfew := by
  decide +kernel

end UKLaw.ReplacementCommencement
