import UKLaw.Legislation.AssimilatedLawCatalogue
import UKLaw.Legislation.EUTransitionTiming

namespace UKLaw.EUDashboardTiming

open AssimilatedLawCatalogue EUTransitionTiming

inductive Link
  | byTitle (item : String)
  | byPrintedNumber (item : String)
  | needsIdentity
  | noEUItemLocated
deriving DecidableEq, Repr

def identify (titleMatches : List String) (printedCandidate : Option String)
    (printedCandidateInCorpus : Bool) : Link :=
  match titleMatches, printedCandidate with
  | [item], none => .byTitle item
  | [item], some printed => if item == printed then .byTitle item else .needsIdentity
  | candidates, some item =>
    if printedCandidateInCorpus && (candidates.isEmpty || candidates.contains item)
      then .byPrintedNumber item else .needsIdentity
  | [], none => .noEUItemLocated
  | _, none => .needsIdentity

/-- A publication comparison flags cases requiring the domestic route and
    legal scope. An administrative label supplies no incorporation proof. -/
def needsRouteReview (status : Status) (timing : OfficeReading) : Bool :=
  (status == .unchanged || status == .amended) &&
    match timing with
    | .recordedLastDayBeforeTransition | .recordedEntryAfterTransition
    | .recordedApplicationAfterTransition => true
    | _ => false

end UKLaw.EUDashboardTiming
