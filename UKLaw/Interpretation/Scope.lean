import UKLaw.Interpretation.Commencement
import UKLaw.SourceDates

namespace UKLaw.Interpretation.Scope

open Std.Time

/-- Legislative metadata can establish a date without establishing a time on that day. -/
inductive LegislativeMoment where
  | day (value : PlainDate)
  | instant (value : CivilInstant)
  | withinYear (value : Year.Offset)
  | unverified
deriving DecidableEq, Repr

def LegislativeMoment.date? : LegislativeMoment → Option PlainDate
  | .day value => some value
  | .instant value => some value.day
  | .withinYear _ | .unverified => none

def LegislativeMoment.atOrAfter (moment : LegislativeMoment) (boundary : CivilInstant) : Finding :=
  match moment with
  | .unverified => .unverified
  | .instant value => if compare value boundary == .lt then .ruledOut else .established
  | .withinYear year =>
    match compare year boundary.day.year with
    | .lt => .ruledOut
    | .gt => .established
    | .eq => if boundary.day.month == 1 && boundary.day.day == 1 && boundary.secondOfDay.val == 0
      then .established else .unverified
  | .day value =>
    match compare value boundary.day with
    | .lt => .ruledOut
    | .gt => .established
    | .eq => if boundary.secondOfDay.val == 0 then .established else .unverified

def LegislativeMoment.strictlyAfter (moment : LegislativeMoment) (boundary : CivilInstant) :
    Finding :=
  match moment with
  | .unverified => .unverified
  | .instant value => if compare value boundary == .gt then .established else .ruledOut
  | .withinYear year =>
    match compare year boundary.day.year with
    | .lt => .ruledOut
    | .gt => .established
    | .eq => .unverified
  | .day value =>
    match compare value boundary.day with
    | .lt => .ruledOut
    | .gt => .established
    | .eq => .unverified

inductive PrimaryOrigin where
  | parliament
  | scottishParliament
  | interpretationAndLegislativeReformScotlandAct2010
  | welshMeasure
  | welshAct
  | legislationWalesAct2019
  | northernIrelandParliamentOrAssembly
  | generalSynodMeasure
  | churchAssemblyMeasure
  | other
deriving DecidableEq, Repr

inductive CommencementRoute where
  | standard (kind : LegislativeKind)
  | pre2010ScottishAct
  | pre2010ScottishInstrument
deriving DecidableEq, Repr

/-- Part 1 of the Interpretation and Legislative Reform (Scotland) Act 2010 started the
    day after Royal Assent under s. 58(2). Section 55(2) saves the older interpretation order. -/
def scotlandCutover : CivilInstant := .beginningOfDay (SourceDates.scottishInterpretationAssent.addDays 1)

/-- Legislation (Wales) Act 2019 s. 3 and Interpretation Act 1978 s. 23B. The 2019 Act
    itself has a separate route even though its assent predates this day. -/
def walesCutover : CivilInstant := .beginningOfDay SourceDates.welshInterpretationPart2

def section4FirstDay : CivilInstant := .beginningOfDay ⟨1890, 1, 1, by decide +kernel⟩

/-- Statutory route for the specified-day and default commencement rules modelled here.
    The route concerns the commencement enquiry rather than every provision of an
    Interpretation Act. Older English, British and Irish texts can need other sources. -/
def primaryRoute (origin : PrimaryOrigin) (assent : LegislativeMoment) : Assessment CommencementRoute :=
  match origin with
  | .parliament | .generalSynodMeasure =>
    match assent.atOrAfter section4FirstDay with
    | .established => .established (.standard .parliamentAct)
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .enactmentDate
  | .churchAssemblyMeasure =>
    -- Interpretation Act 1978 s. 22(3) and Sch. 2 para. 2. The lower bound
    -- excludes the whole day named by s. 22(3).
    let firstDay := CivilInstant.beginningOfDay (SourceDates.churchAssemblyLegacyAssentFloor.addDays 1)
    let upperBound := CivilInstant.beginningOfDay SourceDates.interpretationAct1978Commencement
    match assent.atOrAfter firstDay, assent.atOrAfter upperBound with
    | .ruledOut, _ | _, .established => .outsideRule
    | .established, .ruledOut => .established (.standard .parliamentAct)
    | _, _ => .needsEvidence .enactmentDate
  | .scottishParliament =>
    match assent.atOrAfter scotlandCutover with
    | .established => .established (.standard .scottishParliamentAct)
    | .ruledOut => .established .pre2010ScottishAct
    | .unverified => .needsEvidence .enactmentDate
  | .interpretationAndLegislativeReformScotlandAct2010 =>
    .established (.standard .scottishParliamentAct)
  | .welshMeasure => .established (.standard .welshPrimaryUnder1978)
  | .legislationWalesAct2019 => .established (.standard .welshAct)
  | .welshAct =>
    match assent.atOrAfter walesCutover with
    | .established => .established (.standard .welshAct)
    | .ruledOut => .established (.standard .welshPrimaryUnder1978)
    | .unverified => .needsEvidence .enactmentDate
  | .northernIrelandParliamentOrAssembly => .established (.standard .northernIrelandAct)
  | .other => .outsideRule

/-- Apply a classified commencement rule. For an Act under the older Scottish Order,
    Schedule 1 para. 2(b) defaults to the time of assent itself. Scotland Act 1998
    s. 28(3) places assent at the beginning of the day the Letters Patent are recorded.
    Article 7 extends the older Order to subordinate legislation so far as applicable. -/
def commencementUnder (route : CommencementRoute) (enactment : LegislativeMoment)
    (provision : CommencementProvision) : Assessment CivilInstant :=
  match route with
  | .standard kind => commencementFor kind .established enactment.date? provision
  | .pre2010ScottishInstrument => commencementFor .scottishInstrument .established enactment.date? provision
  | .pre2010ScottishAct =>
    match provision with
    | .specifiedDay day => .established (.beginningOfDay day)
    | .specifiedInstant time => .established time
    | .requiresAppointment => .needsEvidence .appointment
    | .unverified => .needsEvidence .commencementText
    | .noProvision =>
      match enactment.date? with
      | some value => .established (.beginningOfDay value)
      | none => .needsEvidence .enactmentDate

/-- A displacement finding concerns a contrary provision or context applicable to
    the chosen statutory rule. It is separate from knowing the Act's legislative maker. -/
def primaryCommencement (origin : PrimaryOrigin) (assent : LegislativeMoment)
    (displacedBySpecialRule : Finding) (provision : CommencementProvision) : Assessment CivilInstant :=
  (primaryRoute origin assent).andThen fun route =>
    match displacedBySpecialRule with
    | .established => .displaced
    | .unverified => .needsEvidence .contraryIntention
    | .ruledOut => commencementUnder route assent provision

end UKLaw.Interpretation.Scope
