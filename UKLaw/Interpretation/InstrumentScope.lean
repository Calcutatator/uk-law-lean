import UKLaw.Interpretation.Scope

namespace UKLaw.Interpretation.Scope

open Std.Time

inductive EnablingLaw where
  | scottishAct
  | welshActOrMeasure
  | northernIrelandAct
  | parliamentAct
  | assimilatedDirect
  | assimilatedDirectCAP
  | orderPowerExceptedBy1978Section23
  | other
deriving DecidableEq, BEq, Repr

inductive InstrumentForm where
  | orderInCouncil
  | order
  | regulations
  | rules
  | scheme
  | warrant
  | byelaws
  | courtOrderOrWarrant
  | other
  | unverified
deriving DecidableEq, BEq, Repr

inductive WelshMakers where
  | onlyDevolvedWelsh
  | jointWithOthers
  | noneDevolvedWelsh
  | unverified
deriving DecidableEq, Repr

inductive WalesApplication where
  | walesOnly
  | walesAndWelshZoneOnly
  | outsideWalesAndWelshZone
  | unverified
deriving DecidableEq, Repr

/-- Review the enabling powers and application for each part of the instrument
    with a distinct basis in law. Application is separate from territorial extent. -/
structure InstrumentContent where
  powers : List EnablingLaw
  application : WalesApplication
  fisheries : Finding
deriving Repr

/-- An established completeness finding covers the enabling powers as well as the
    full instrument's content. Classification assumes an actual legislative instrument. -/
structure InstrumentFacts where
  form : InstrumentForm
  made : LegislativeMoment
  makers : WelshMakers
  contentComplete : Finding
  contents : List InstrumentContent
deriving Repr

-- Both definitions specify 11 p.m., which is 82,800 seconds from midnight.
private def ipCompletion : CivilInstant := ⟨SourceDates.ipCompletionDate, 82800⟩
private def exitDay : CivilInstant := ⟨SourceDates.exitDate, 82800⟩
private def fisheriesCutover : CivilInstant :=
  .beginningOfDay (SourceDates.fisheriesActAssent.addMonthsClip 2)

private def fromBoundary (made : LegislativeMoment) (cutover : CivilInstant)
    (after before : Assessment CommencementRoute) : Assessment CommencementRoute :=
  match made.atOrAfter cutover with
  | .established => after
  | .ruledOut => before
  | .unverified => .needsEvidence .instrumentMakingTime

private def authorityBoundary (powers : List EnablingLaw) : Option CivilInstant :=
  match powers.contains .assimilatedDirect, powers.contains .assimilatedDirectCAP with
  | true, true => none
  | true, false => some ipCompletion
  | false, true => some exitDay
  | false, false => some section4FirstDay

private def isParliamentOrAssimilated : EnablingLaw → Bool
  | .parliamentAct | .assimilatedDirect | .assimilatedDirectCAP => true
  | _ => false

private def listedForm : InstrumentForm → Bool
  | .orderInCouncil | .order | .regulations | .rules | .scheme | .warrant | .byelaws => true
  | _ => false

private def scottishRoute (facts : InstrumentFacts) (powers : List EnablingLaw) :
    Assessment CommencementRoute :=
  let modern := if facts.form == .unverified then .needsEvidence .instrumentForm
    else if listedForm facts.form then .established (.standard .scottishInstrument)
    else .outsideRule
  let historic := if powers.all (· == .scottishAct) then
    .established .pre2010ScottishInstrument else .needsEvidence .conflictingRules
  if !powers.all (fun source => source == .scottishAct || isParliamentOrAssimilated source)
    then .needsEvidence .conflictingRules
  else match authorityBoundary powers with
    | none => .needsEvidence .conflictingRules
    | some boundary =>
      if compare boundary scotlandCutover == .lt then
        fromBoundary facts.made scotlandCutover modern historic
      else fromBoundary facts.made boundary modern .outsideRule

private def applicationInWales (made : LegislativeMoment) (part : InstrumentContent) :
    Finding × EvidenceNeeded :=
  match part.application with
  | .walesOnly => (.established, .territorialApplication)
  | .outsideWalesAndWelshZone => (.ruledOut, .territorialApplication)
  | .unverified => (.unverified, .territorialApplication)
  | .walesAndWelshZoneOnly =>
    (part.fisheries.and (made.strictlyAfter fisheriesCutover),
      if part.fisheries == .unverified then .fisheriesSubject else .instrumentMakingTime)

private def welshContent (facts : InstrumentFacts) (part : InstrumentContent) :
    Finding × EvidenceNeeded :=
  if part.powers.all (· == .welshActOrMeasure) then (.established, .instrumentAuthority)
  else if !part.powers.all isParliamentOrAssimilated then (.unverified, .conflictingRules)
  else
    let (application, evidence) := applicationInWales facts.made part
    match facts.makers with
    | .onlyDevolvedWelsh => (application, evidence)
    | .jointWithOthers | .noneDevolvedWelsh => (.ruledOut, .legislativeMaker)
    | .unverified => (application.and .unverified,
        if application == .unverified then evidence else .legislativeMaker)

private def westminsterRoute (facts : InstrumentFacts) (powers : List EnablingLaw) :
    Assessment CommencementRoute :=
  match authorityBoundary powers with
  | none => .needsEvidence .conflictingRules
  | some boundary =>
    fromBoundary facts.made boundary (.established (.standard .ukSubordinateLegislation)) .outsideRule

private def welshOrWestminsterRoute (facts : InstrumentFacts) (powers : List EnablingLaw) :
    Assessment CommencementRoute :=
  let from1978 := westminsterRoute facts powers
  let contents := facts.contents.map (welshContent facts)
  let hasWelshPowers := powers.contains .welshActOrMeasure
  if !hasWelshPowers && contents.any (fun x => x.1 == .ruledOut) then from1978
  else match facts.made.atOrAfter walesCutover with
    | .ruledOut => from1978
    | .unverified => .needsEvidence .instrumentMakingTime
    | .established =>
      if contents.all (fun x => x.1 == .established) then
        match authorityBoundary powers with
        | none => .needsEvidence .conflictingRules
        | some boundary =>
          fromBoundary facts.made boundary (.established (.standard .welshInstrument)) .outsideRule
      else if contents.any (fun x => x.1 == .ruledOut) then .needsEvidence .conflictingRules
      else match contents.find? (fun x => x.1 == .unverified) with
        | some (_, fact) => .needsEvidence fact
        | none => .needsEvidence .conflictingRules

/-- Classify the commencement provisions for a legislative instrument by power,
    form, date of making and, where required, Welsh makers and application. The
    1978 Act's other sections can have separately defined scopes. An Order that
    expressly imports an interpretation statute needs its own provision-level review. -/
def instrumentRoute (facts : InstrumentFacts) : Assessment CommencementRoute :=
  let powers := facts.contents.flatMap (·.powers)
  if facts.contentComplete != .established || powers.isEmpty ||
      facts.contents.any (·.powers.isEmpty) then .needsEvidence .instrumentAuthority
  else if powers.contains .orderPowerExceptedBy1978Section23 then
    if powers.all (· == .orderPowerExceptedBy1978Section23) && facts.form == .orderInCouncil
    then .outsideRule else .needsEvidence .conflictingRules
  else if powers.contains .scottishAct then scottishRoute facts powers
  else if powers.all (· == .northernIrelandAct) then
    if facts.form == .courtOrderOrWarrant then .outsideRule
    else if listedForm facts.form then .established (.standard .northernIrelandInstrument)
    else .needsEvidence .instrumentForm
  else if powers.all (fun source => source == .welshActOrMeasure || isParliamentOrAssimilated source)
    then welshOrWestminsterRoute facts powers
  else .needsEvidence .instrumentAuthority

/-- Use the reviewed interpretation rule for a provision of the instrument. A
    separate finding concerns any contrary provision or context. -/
def instrumentCommencement (facts : InstrumentFacts) (displacedBySpecialRule : Finding)
    (provision : CommencementProvision) : Assessment CivilInstant :=
  (instrumentRoute facts).andThen fun route =>
    match displacedBySpecialRule with
    | .established => .displaced
    | .unverified => .needsEvidence .contraryIntention
    | .ruledOut => commencementUnder route facts.made provision

/-- Interpretation Act (Northern Ireland) 1954 s. 13(3), with one entry per
    executing authority and every expressed execution date verified. -/
def northernIrelandMakingDate (executionDates : List (Option PlainDate)) : Assessment PlainDate :=
  match executionDates, executionDates.mapM id with
  | _ :: _, some (first :: rest) =>
    .established (rest.foldl (fun lastDay value =>
      if compare value lastDay == .gt then value else lastDay) first)
  | _, _ => .needsEvidence .enactmentDate

end UKLaw.Interpretation.Scope
