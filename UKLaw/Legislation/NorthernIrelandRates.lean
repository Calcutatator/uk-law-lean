import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Interpretation.NorthernIreland
import UKLaw.Interpretation.TransitoryPeriod
import UKLaw.Legislation.NorthernIrelandRatesSources

namespace UKLaw.NorthernIrelandRates

open Std.Time Interpretation.AppointedCommencement NorthernIrelandRatesSources

inductive AppointmentStage where
  | making
  | april
  | firstDistrictElection
  | october
deriving DecidableEq, BEq, Repr

structure AppointmentRow where
  page : Nat
  stage : AppointmentStage
  scopes : List Provisions

private def article (number : Nat) : String := s!"article/{number}"
private def schedule (number : Nat) : String := s!"schedule/{number}"
private def paragraph (scheduleNumber : Nat) (path : String) : String :=
  schedule scheduleNumber ++ "/paragraph/" ++ path

private def withArticle63 (subdivision : Nat) (paths : List String) : List String :=
  paths ++ paths.map (fun path => s!"article/63/{subdivision}/" ++ path)

private def openingDefinitions : List String :=
  ["district", "district council", "district rate", "hereditaments", "levy", "Minister",
   "Ministry", "modify", "prescribed", "product", "rate", "regional rate", "regulations",
   "transferred provision", "year"].map ("article/2/2/definition/" ++ ·)

private def initialArticle2 : List String := ["article/2/1", "article/2/6"] ++ openingDefinitions
private def rebateApplication : String := "article/2/2/definition/rebate application"
private def reservedEntries : List String :=
  [1, 2, 3].map (fun number : Nat => s!"schedule/13/entry/{number}")
private def article37ForReservedEntries : List String :=
  reservedEntries.map ("article/37/2/" ++ ·)

private def policeAuthority : List String :=
  ["article/41/5/Police Authority for Northern Ireland", "schedule/15/Police Authority for Northern Ireland"]
private def earlyOffences : List String := ["article/60/relates to article/58", "article/60/relates to article/59"]
private def earlyAmendments : List String :=
  withArticle63 1 (["4", "5", "8/before and for", "9/a", "10/a", "13", "18", "19"].map (paragraph 17))
private def electionAmendments : List String :=
  withArticle63 1 (["10/b", "11"].map (paragraph 17))
private def initialTransitions : List String :=
  withArticle63 2 (["1/making orders", "17", "18"].map ("schedule/18/part/I/paragraph/" ++ ·))
private def aprilTransitions : List String := withArticle63 2
  (["4A", "13", "14/2", "14/3", "16", "16A"].map ("schedule/18/part/I/paragraph/" ++ ·) ++
   ["3A", "4", "7"].map ("schedule/18/part/III/paragraph/" ++ ·) ++ ["schedule/18/part/IV"])
private def electionTransitions : List String :=
  withArticle63 2 ["schedule/18/part/I/paragraph/15"]

private def whole (page : Nat) (stage : AppointmentStage) (paths : List String) : AppointmentRow :=
  ⟨page, stage, [⟨paths, []⟩]⟩

/-- The two columns of the 1973 order were read from the print. A scope path
    after the provision identifier can name a definition, statutory use or
    fragment of wording. Queries use a reviewed provision and scope. -/
def appointmentRows : List AppointmentRow := [
  whole 2 .making ["article/1"],
  whole 2 .making initialArticle2,
  whole 2 .making ["article/5"],
  whole 2 .making ["article/29/3", "article/29/4"],
  whole 2 .making ["article/35"],
  ⟨2, .making, [⟨["article/37", "schedule/12", "schedule/13"], ["article/37/2"] ++ reservedEntries⟩,
                ⟨["article/37/2/other than reserved entries"], []⟩]⟩,
  whole 2 .making ["article/41/6"],
  whole 2 .making ["article/61"],
  whole 2 .making ["article/62"],
  whole 2 .making initialTransitions,

  ⟨3, .april, [⟨["article/2"], initialArticle2 ++ [rebateApplication]⟩]⟩,
  whole 3 .april ((List.range 5).flatMap fun n =>
    let sch := schedule (n + 2)
    [sch, "article/3/definitions in " ++ sch]),
  whole 3 .april ["article/4", "schedule/7"],
  whole 3 .april ["article/13"],
  whole 3 .april ["article/17", "schedule/8"],
  ⟨3, .april, [⟨(List.range 24).map (fun n => article (n + 36)) ++ ["schedule/14", "schedule/16"],
                 ["article/37", "article/41/5", "article/41/6", "article/44/3", "article/46"]⟩,
                 ⟨policeAuthority, []⟩]⟩,
  whole 3 .april earlyOffences,
  whole 3 .april earlyAmendments,
  whole 3 .april aprilTransitions,
  whole 3 .april ["article/63/3/appendix to schedule/2", "schedule/19/appendix to schedule/2"],

  whole 7 .firstDistrictElection [rebateApplication],
  whole 7 .firstDistrictElection ["article/6"],
  whole 7 .firstDistrictElection ["article/7"],
  whole 7 .firstDistrictElection ["article/8"],
  whole 7 .firstDistrictElection ["article/11"],
  whole 7 .firstDistrictElection ["article/26"],
  whole 7 .firstDistrictElection ["article/27"],
  whole 7 .firstDistrictElection ["article/28", "schedule/10"],
  whole 7 .firstDistrictElection ["article/29/1", "article/29/2"],
  whole 7 .firstDistrictElection ["article/30", "schedule/11"],
  whole 7 .firstDistrictElection ["article/46"],
  whole 7 .firstDistrictElection electionAmendments,
  whole 7 .firstDistrictElection electionTransitions,

  whole 8 .october ["article/3/definitions in schedule/1", "schedule/1"],
  whole 8 .october ["article/9"],
  whole 8 .october ["article/10"],
  whole 8 .october ["article/12"],
  whole 8 .october ["article/14"],
  whole 8 .october ["article/15"],
  whole 8 .october ["article/16"],
  whole 8 .october ["article/18"],
  whole 8 .october ["article/19"],
  whole 8 .october ["article/20"],
  whole 8 .october ["article/21"],
  whole 8 .october ["article/22"],
  whole 8 .october ["article/23"],
  whole 8 .october ["article/24"],
  whole 8 .october ["article/25", "schedule/9"],
  whole 8 .october ["article/31"],
  whole 8 .october ["article/32"],
  whole 8 .october ["article/33"],
  whole 9 .october ["article/34"],
  whole 9 .october (article37ForReservedEntries ++ reservedEntries),
  whole 9 .october ["article/41/5/other bodies", "schedule/15/other bodies"],
  whole 9 .october ["article/44/3"],
  ⟨9, .october, [⟨["article/60"], earlyOffences⟩]⟩,
  ⟨9, .october, [⟨["article/63/1", "schedule/17"], earlyAmendments ++ electionAmendments⟩]⟩,
  ⟨9, .october, [⟨["article/63/2", "schedule/18"], initialTransitions ++ aprilTransitions ++ electionTransitions⟩]⟩,
  whole 9 .october ["article/63/3/appendix to schedule/4", "schedule/19/appendix to schedule/4"]
]

def appointmentDay (firstElection : Option PlainDate) : AppointmentStage → Assessment PlainDate
  | .making => .established appointingOrderMade
  | .april => .established aprilStart
  | .firstDistrictElection => match firstElection with
    | none => .needsEvidence .appointment
    | some day => .established day
  | .october => .established octoberStart

def commencementFor (path : String) (firstElection : Option PlainDate) : Assessment PlainDate :=
  let entire := appointmentRows.filterMap fun row =>
    if row.scopes.any (fun scope => scope.coverage path == .entire) then some row.stage else none
  let dividesAcrossStages := appointmentRows.any fun row =>
    !entire.contains row.stage && row.scopes.any (fun scope => scope.coverage path == .part)
  match entire.eraseDups, dividesAcrossStages with
  | [stage], false => appointmentDay firstElection stage
  | [], false => .needsEvidence .commencementText
  | _, _ => .needsEvidence .subjectMatter

inductive RepealAppendix where
  | april
  | october
deriving DecidableEq, Repr

/-- The commencement order appoints each repeal to the extent listed in the
    corresponding appendix. The finding concerns the cited enactment and extent. -/
def repealAppointedBy1973 (appendix : RepealAppendix) (itemWithinAppendix : Finding) : Assessment PlainDate :=
  match itemWithinAppendix with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .repeal
  | .established => .established (match appendix with
    | .april => aprilStart
    | .october => octoberStart)

def temporaryModifications (asOf : PlainDate) (appliesUnderArticle2 : Finding) : Finding :=
  let period : Interpretation.TransitoryPeriod.Period Unit := ⟨aprilStart, .endOfDay septemberEnd⟩
  (period.read (fun _ => .unresolved) asOf).isOperative.and appliesUnderArticle2

def rates1977Start : PlainDate :=
  (replacementMade.addMonthsClip 1).addDays 1

def ordinaryEffectOf1972OrderEnded (asOf : PlainDate) : Bool :=
  (compare rates1977Start asOf).isLE

inductive ContinuedOffice where
  | deemedCommissionerUnderArticle36
  | continuesBoundarySurveyorFunctions
deriving DecidableEq, Repr

/-- Schedule 16 Part I paragraph 8 checks the status immediately before the
    1977 commencement. The finding for the Boundary Surveyor concerns the
    assignment under the 1972 Order, Schedule 18 Part I paragraph 13. -/
def officeAt1977Transition (office : ContinuedOffice) (qualifiesImmediatelyBefore : Finding)
    (asOf : PlainDate) : Assessment ContinuedOffice :=
  if !ordinaryEffectOf1972OrderEnded asOf then .outsideRule
  else match qualifiesImmediatelyBefore with
  | .established => .established office
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .predecessorAuthority

/-- Schedule 16 Part II paragraph 1 carries over qualifying transferred
    rating provisions, subject to the 1977 Order and the intervening repeals. -/
def transferredRatesRuleApplies (asOf : PlainDate) (transferredAndRelatedToRates inForceBeforeOctober
    remainsUnrepealed consistentWith1977 : Finding) : Finding :=
  if ordinaryEffectOf1972OrderEnded asOf then
    (transferredAndRelatedToRates.and inForceBeforeOctober).and
      (remainsUnrepealed.and consistentWith1977)
  else .ruledOut

/-- Schedule 16 Part III paragraph 5 preserves a required payment or
    allowance under section 7 of the Valuation Acts Amendment Act
    (Northern Ireland) 1932. -/
def halfRentPaymentPreserved (asOf : PlainDate) (requiredBy1932Section7 : Finding) : Finding :=
  if ordinaryEffectOf1972OrderEnded asOf then requiredBy1932Section7 else .ruledOut

inductive EarlierRatesReference where
  | rateReplacedBy1977Rate
  | ratingAuthorityForLevying
  | ratingAuthorityForOtherPurpose
  | hereditamentForRatingOrValuation
  | officerExercisingTransferredCommissionerFunctions
  | officerExercisingBoundarySurveyorFunctions
deriving DecidableEq, Repr

inductive RatesReferenceMeaning where
  | rateUnder1977Order
  | department
  | departmentAndDistrictCouncils
  | hereditamentUnder1977Order
  | commissionerUnderArticle36
deriving DecidableEq, Repr

/-- The classes in Schedule 16 Part II paragraphs 2–4 and 8. The caller
    identifies a qualifying reference in a transferred provision or other
    document, including the particular functions referred to by paragraph 8. -/
def referenceUnderSchedule16 (asOf : PlainDate) (identified : Finding)
    (reference : EarlierRatesReference) : Assessment RatesReferenceMeaning :=
  if ordinaryEffectOf1972OrderEnded asOf then
    match identified with
    | .unverified => .needsEvidence .referenceContext
    | .ruledOut => .outsideRule
    | .established =>
      match reference with
      | .rateReplacedBy1977Rate => .established .rateUnder1977Order
      | .ratingAuthorityForLevying => .established .department
      | .ratingAuthorityForOtherPurpose => .established .departmentAndDistrictCouncils
      | .hereditamentForRatingOrValuation => .established .hereditamentUnder1977Order
      | .officerExercisingTransferredCommissionerFunctions => .established .commissionerUnderArticle36
      | .officerExercisingBoundarySurveyorFunctions => .outsideRule
  else .outsideRule

/-- Article 63(4) extends section 29(1) to the named text classes without a
    statutory qualifier. The repeal and re-enactment need separate evidence. -/
def referenceAfterRatesReenactment (former successor printed : Interpretation.Enactment)
    (repealedBy1977 reenacts textIsProvisionInstrumentOrDocument contrary : Finding)
    (asOf : CivilInstant) : Assessment Interpretation.Enactment :=
  let change : Interpretation.Reenactment := ⟨former, successor, .beginningOfDay rates1977Start,
    repealedBy1977, reenacts, contrary⟩
  Interpretation.NorthernIreland.referenceAfterReenactment change asOf printed textIsProvisionInstrumentOrDocument

theorem checkedTableCounts :
    [2, 3, 7, 8, 9].map (fun page => (appointmentRows.filter (·.page == page)).length) =
      [10, 10, 13, 18, 8] := by
  decide +kernel

private def reviewedTopicsByRow : List String := [
  "article/1", "article/2/1", "article/5", "article/29/3", "article/35", "schedule/12",
  "article/41/6", "article/61", "article/62", "schedule/18/part/I/paragraph/1/making orders",
  "article/2/2/definition/building", "schedule/2", "schedule/7", "article/13", "article/17",
  "article/36", "article/60/relates to article/58", "schedule/17/paragraph/8/before and for",
  "schedule/18/part/I/paragraph/4A", "article/63/3/appendix to schedule/2",
  rebateApplication, "article/6", "article/7", "article/8", "article/11", "article/26", "article/27",
  "article/28", "article/29/2", "article/30", "article/46", "schedule/17/paragraph/10/b",
  "schedule/18/part/I/paragraph/15",
  "schedule/1", "article/9", "article/10", "article/12", "article/14", "article/15", "article/16",
  "article/18", "article/19", "article/20", "article/21", "article/22", "article/23", "article/24",
  "article/25", "article/31", "article/32", "article/33", "article/34", "schedule/13/entry/2",
  "schedule/15/other bodies", "article/44/3", "article/60/other offences",
  "schedule/17/paragraph/8/from and for", "schedule/18/part/I/paragraph/1/other applications",
  "article/63/3/appendix to schedule/4"
]

set_option maxHeartbeats 0 in
theorem eachReviewedRowHasTheAppointedDay :
    reviewedTopicsByRow.length = appointmentRows.length ∧
    (appointmentRows.zip reviewedTopicsByRow).all (fun (row, path) =>
      commencementFor path (some districtElectionDay) == appointmentDay (some districtElectionDay) row.stage) = true := by
  decide +kernel

theorem fourStagesKeepTheirDifferentScopes :
    let generalElection := some districtElectionDay
    commencementFor "article/62" generalElection = .established appointingOrderMade ∧
    commencementFor "article/17" generalElection = .established aprilStart ∧
    commencementFor "article/7" generalElection = .established districtElectionDay ∧
    commencementFor "article/7" none = .needsEvidence .appointment ∧
    commencementFor "article/9" generalElection = .established octoberStart ∧
    commencementFor "article/2" generalElection = .needsEvidence .subjectMatter ∧
    commencementFor rebateApplication generalElection = .established districtElectionDay ∧
    commencementFor "article/2/2/definition/rate" generalElection = .established appointingOrderMade ∧
    commencementFor "article/2/2/definition/building" generalElection = .established aprilStart := by
  decide +kernel

theorem scopedRemaindersKeepTheirEarlierParts :
    let evidence := some districtElectionDay
    commencementFor "article/41/5/Police Authority for Northern Ireland" evidence = .established aprilStart ∧
    commencementFor "article/41/5/other bodies" evidence = .established octoberStart ∧
    commencementFor "article/41/6" evidence = .established appointingOrderMade ∧
    commencementFor "schedule/13/entry/1" evidence = .established octoberStart ∧
    commencementFor "article/37/2/other than reserved entries" evidence = .established appointingOrderMade ∧
    commencementFor "schedule/17/paragraph/8/before and for" evidence = .established aprilStart ∧
    commencementFor "schedule/17/paragraph/8/from and for" evidence = .established octoberStart ∧
    commencementFor "schedule/18/part/I/paragraph/1/making orders" evidence = .established appointingOrderMade ∧
    commencementFor "schedule/18/part/I/paragraph/4A" evidence = .established aprilStart ∧
    commencementFor "schedule/18/part/I/paragraph/16A" evidence = .established aprilStart ∧
    commencementFor "schedule/18/part/III/paragraph/3A" evidence = .established aprilStart := by
  decide +kernel

theorem repealScopeAndTemporaryModifications :
    repealAppointedBy1973 .april .established = .established aprilStart ∧
    repealAppointedBy1973 .october .established = .established octoberStart ∧
    repealAppointedBy1973 .october .unverified = .needsEvidence .repeal ∧
    temporaryModifications appointingOrderMade .established = .ruledOut ∧
    temporaryModifications aprilStart .established = .established ∧
    temporaryModifications septemberEnd .established = .established ∧
    temporaryModifications octoberStart .established = .ruledOut := by
  decide +kernel

theorem the1977OrderRepealsAndSeparatelySaves :
    rates1977Start = replacementDayOnCover ∧
    ordinaryEffectOf1972OrderEnded (rates1977Start.addDays (-1)) = false ∧
    ordinaryEffectOf1972OrderEnded rates1977Start = true ∧
    officeAt1977Transition .continuesBoundarySurveyorFunctions .established rates1977Start =
      .established .continuesBoundarySurveyorFunctions ∧
    officeAt1977Transition .deemedCommissionerUnderArticle36 .unverified rates1977Start =
      .needsEvidence .predecessorAuthority ∧
    transferredRatesRuleApplies rates1977Start .established .established .ruledOut .established = .ruledOut ∧
    transferredRatesRuleApplies rates1977Start .established .established .established .unverified = .unverified ∧
    halfRentPaymentPreserved rates1977Start .established = .established := by
  decide +kernel

theorem rateReferencesDependOnTheirSubject :
    referenceUnderSchedule16 rates1977Start .established .ratingAuthorityForLevying = .established .department ∧
    referenceUnderSchedule16 rates1977Start .established .ratingAuthorityForOtherPurpose =
      .established .departmentAndDistrictCouncils ∧
    referenceUnderSchedule16 rates1977Start .established .officerExercisingTransferredCommissionerFunctions =
      .established .commissionerUnderArticle36 ∧
    referenceUnderSchedule16 rates1977Start .established .officerExercisingBoundarySurveyorFunctions =
      .outsideRule ∧
    referenceUnderSchedule16 rates1977Start .unverified .rateReplacedBy1977Rate =
      .needsEvidence .referenceContext := by
  decide +kernel

end UKLaw.NorthernIrelandRates
