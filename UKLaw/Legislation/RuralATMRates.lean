import UKLaw.Core

namespace UKLaw.Legislation.RuralATMRates

open Std.Time

structure AffirmedOrder where
  resolutionDay : PlainDate
  lastYearBefore : PlainDate
deriving DecidableEq, Repr

/-- Article 1 in the 2024, 2025 and 2026 orders uses the day after the
    Assembly's resolution. The relevant year remains a separate test. -/
def AffirmedOrder.starts (order : AffirmedOrder) : PlainDate :=
  order.resolutionDay.addDays 1

structure ReviewedTimeline where
  reviewedFrom : PlainDate
  reviewedThrough : PlainDate
  previousLimit : PlainDate
  affirmed : List AffirmedOrder
deriving Repr

/-- The source review supplies orders in ascending order of commencement
    and records the last day to which the effect search extends. -/
def ReviewedTimeline.dateLimitAt (timeline : ReviewedTimeline) (day : PlainDate) :
    Assessment PlainDate :=
  if compare day timeline.reviewedFrom == .lt || compare day timeline.reviewedThrough == .gt then
    .needsEvidence .documentDate
  else
    let active := timeline.affirmed.filter (fun order => compare order.starts day != .gt)
    .established ((active.getLast?).map (·.lastYearBefore) |>.getD timeline.previousLimit)

def yearStartingApril (year : Int) : PlainDate := PlainDate.ofYearMonthDayClip year 4 1

def ratingYearOf (day : PlainDate) : Int :=
  let year : Int := day.year
  if compare day (yearStartingApril year) == .lt then year - 1 else year

def endOfRatingYear (year : Int) : PlainDate :=
  (yearStartingApril (year + 1)).addDays (-1)

def firstRatingYear : Int := 2007

def yearCovered (year : Int) (limit : PlainDate) : Bool :=
  year >= firstRatingYear && compare (endOfRatingYear year) limit == .lt

structure Ward where
  district : String
  name : String
deriving DecidableEq, Repr

structure MachineFacts where
  separatelyRatedHereditament : Finding
  usedOnlyForBankOrBuildingSocietyATM : Finding
  situatedInWardDuringYear : Finding
  ward : Option Ward
deriving Repr

inductive Listing where
  | distinguishedInNAVListAsWhollyExempt
deriving DecidableEq, Repr

private def territoryFinding (wards : List Ward) (facts : MachineFacts) : Finding :=
  match facts.ward with
  | none => .unverified
  | some present =>
    if wards.contains present then facts.situatedInWardDuringYear else .ruledOut

/-- Rates (Northern Ireland) Order 1977 art. 42(1F)–(1G). The ward identity
    and the machine's situation during the rating year are findings about
    the property. Earlier assessments and accrued liability are separate. -/
def currentYearListing (timeline : ReviewedTimeline) (wards : List Ward) (asOf : PlainDate)
    (facts : MachineFacts) : Assessment Listing :=
  (timeline.dateLimitAt asOf).andThen fun limit =>
    if !(yearCovered (ratingYearOf asOf) limit) then .outsideRule else
    match facts.separatelyRatedHereditament.and
        (facts.usedOnlyForBankOrBuildingSocietyATM.and (territoryFinding wards facts)) with
    | .established => .established .distinguishedInNAVListAsWhollyExempt
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .subjectMatter

end UKLaw.Legislation.RuralATMRates
