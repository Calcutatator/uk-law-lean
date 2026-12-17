import UKLaw.Legislation.WelshEducationScopeSources
import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Interpretation.PurposeCommencement

namespace UKLaw.WelshEducationScope

open Std.Time WelshEducationScopeSources
open Interpretation.AppointedCommencement Interpretation.PurposeCommencement

/-- S.I. 2023/919 art. 3(bb) covers making regulations under s. 57.
    W.S.I. 2026/62 art. 7(1) appoints the date for the remainder. -/
def section57FirstDay (makingRegulations : Finding) : Assessment PlainDate :=
  firstApplicableDay [(inspectionMakingRegulations, makingRegulations), (inspectionHandover, .established)]

/-- Article 13 transfers a pending inspection to the successor route in
    the Schedule. The education or training can determine the route. -/
def continuedInspectionAt (day : PlainDate) (previous : String) (pendingImmediatelyBefore : Finding)
    (facts : Context) : List (String × Finding) :=
  if compare day inspectionHandover == .lt then [] else
  (inspectionRoutes.filter (·.former == previous)).map fun route =>
    let subject := if route.scopeCase.isEmpty then .established else facts.fact route.scopeCase
    (route.successor, pendingImmediatelyBefore.and subject)

/-- Article 7(2), the expanded reading of the s. 57(1)(d) reference for
    pending inspections under the provisions in the first column. -/
def commissionReferenceIncludesWelshMinisters (day : PlainDate) (previous : String)
    (pendingImmediatelyBefore : Finding) : Finding :=
  if (compare inspectionHandover day).isLE && inspectionRoutes.any (·.former == previous) then
    pendingImmediatelyBefore
  else .ruledOut

/-- Article 3(b)(ii) limits the scope of the omission of the 2009 Measure's
    Schedule. Paragraph 3 is addressed by the relevant 2000 Act provision. -/
def measureOmissionUnderArticle3 (day : PlainDate) (measureProvision : String)
    (corresponding2000ActProvision : Option String) : Finding :=
  if compare day omissionDay == .lt then .ruledOut else
  if measureProvision == "schedule/paragraph/3" then
    match corresponding2000ActProvision with
    | none => .unverified
    | some provision =>
      let subjects : Provisions := ⟨affectedPartsOfParagraph3, []⟩
      match subjects.coverage provision with
      | .entire => .established
      | .part => .unverified
      | .outside => .ruledOut
  else
    let omissions : Provisions := ⟨wholeOmissions, []⟩
    match omissions.coverage measureProvision with
    | .entire => .established
    | .part => .unverified
    | .outside => .ruledOut

private def atOrAfterHandover (day : PlainDate) (caseApplies : Finding) : Finding :=
  if (compare inspectionHandover day).isLE then caseApplies else .ruledOut

private def dateMeets (day : Option PlainDate) (criterion : PlainDate → Bool) : Finding :=
  match day with
  | none => .unverified
  | some value => if criterion value then .established else .ruledOut

/-- Article 8(2) carries forward a local curriculum formed under s. 33A by
    the Welsh Ministers with the Commission as its originating authority. -/
def curriculumTreatedAsFormedByCommission (day : PlainDate)
    (formedUnderSection33A effectiveImmediatelyBefore : Finding) : Finding :=
  atOrAfterHandover day (formedUnderSection33A.and effectiveImmediatelyBefore)

/-- Article 9(2) preserves the previous effect of a designation under
    s. 33C(2) made before the handover. -/
def designationKeepsPreviousEffect (day : PlainDate) (designationDay : Option PlainDate)
    (madeUnderSection33CTwo : Finding) : Finding :=
  atOrAfterHandover day
    (madeUnderSection33CTwo.and (dateMeets designationDay (fun made => compare made inspectionHandover == .lt)))

/-- Article 10(2) treats qualifying earlier guidance as published by the
    Commission under s. 135(1). Article 10(3) separately reads a reference
    to the Welsh Ministers in guidance in effect immediately beforehand. -/
def localGuidanceTreatedAsCommissionGuidance (day : PlainDate) (publication : Option PlainDate)
    (publishedUnderSection33JThreeByMinisters : Finding) : Finding :=
  atOrAfterHandover day
    (publishedUnderSection33JThreeByMinisters.and (dateMeets publication (fun made => compare made inspectionHandover == .lt)))

def guidanceReferenceReadsCommission (day : PlainDate)
    (publishedUnderSection33JThreeByMinisters effectiveImmediatelyBefore : Finding) : Finding :=
  atOrAfterHandover day (publishedUnderSection33JThreeByMinisters.and effectiveImmediatelyBefore)

private def withinGuidanceWindow (day : PlainDate) : Bool :=
  (compare guidanceWindowStart day).isLE && (compare day lastDayBeforeHandover).isLE

/-- Article 11, guidance issued under s. 10(1) or published under s. 10(6)
    of the 2015 Act. The case supplies the applicable route and whether
    the deemed act is necessary to continue the guidance's effect. -/
def violencePreventionGuidanceContinues (day : PlainDate) (priorDay : Option PlainDate)
    (ministersGuidanceUnderListedRoute necessaryToContinue : Finding) : Finding :=
  atOrAfterHandover day
    ((dateMeets priorDay withinGuidanceWindow).and (ministersGuidanceUnderListedRoute.and necessaryToContinue))

/-- Article 12, substitution of the Commission for the Welsh Ministers
    in a qualifying s. 10(5) consultation about guidance still unissued
    under s. 10(1) at the handover. -/
def consultationTreatedAsCommissionConsultation (day : PlainDate) (priorDay : Option PlainDate)
    (ministersConsultationUnderSection10Five unissuedAtHandover necessaryToContinue : Finding) : Finding :=
  atOrAfterHandover day ((dateMeets priorDay withinGuidanceWindow).and
    (ministersConsultationUnderSection10Five.and (unissuedAtHandover.and necessaryToContinue)))

/-- Article 14 adds an account of the former Part 4 functions to the
    annual report under s. 21(1)(a) for the stated reporting period. -/
def reportRequiresFormerFunctions (start finish : PlainDate) (reportUnderSection21OneA : Finding) : Finding :=
  if start == inspectionReportStart && finish == lastDayBeforeHandover then reportUnderSection21OneA else .ruledOut

/-- Article 15 permits publication of the approved annual plan under
    s. 67(4) with the words from "after" to the end omitted. -/
def approvedPlanUsesArticle15 (yearEnd : PlainDate) (planUnderSection87 approvedUnderSection104FourA : Finding) : Finding :=
  if yearEnd == inspectionPlanYearEnd then planUnderSection87.and approvedUnderSection104FourA else .ruledOut

theorem section57HasAnEarlierRegulationMakingDate :
    compare inspectionMakingRegulations inspectionHandover = .lt ∧
    section57FirstDay .established = .established inspectionMakingRegulations ∧
    section57FirstDay .ruledOut = .established inspectionHandover ∧
    section57FirstDay .unverified = .needsEvidence .earlierCommencement := by
  decide +kernel

theorem inspectionCaseEvidenceControlsBothPossibleRoutes :
    continuedInspectionAt inspectionHandover "section/76/2/b" .established
      ⟨none, [("section/59/1", .ruledOut), ("section/60/1", .established)]⟩ =
      [("section/59/3/b", .ruledOut), ("section/60/3/b", .established)] ∧
    continuedInspectionAt inspectionHandover "section/77/1" .established ⟨none, []⟩ =
      [("section/57/1", .established)] ∧
    continuedInspectionAt inspectionHandover "section/76/2/b" .established ⟨none, []⟩ =
      [("section/59/3/b", .unverified), ("section/60/3/b", .unverified)] ∧
    commissionReferenceIncludesWelshMinisters inspectionHandover "section/77/1" .established = .established ∧
    commissionReferenceIncludesWelshMinisters (inspectionHandover.addDays (-1)) "section/77/1" .established = .ruledOut := by
  decide +kernel

theorem theNestedOmissionHonoursItsSubjectAndParagraphLimits :
    measureOmissionUnderArticle3 omissionDay "schedule/paragraph/3" (some "section/35/2") = .established ∧
    measureOmissionUnderArticle3 omissionDay "schedule/paragraph/3" (some "section/35") = .unverified ∧
    measureOmissionUnderArticle3 omissionDay "schedule/paragraph/3" (some "section/40") = .ruledOut ∧
    measureOmissionUnderArticle3 omissionDay "schedule/paragraph/3" none = .unverified ∧
    measureOmissionUnderArticle3 omissionDay "schedule/paragraph/8" none = .established ∧
    measureOmissionUnderArticle3 omissionDay "schedule/paragraph/9" none = .ruledOut := by
  decide +kernel

theorem theEarlierGuidanceAndConsultationCutoffsAreDistinct :
    localGuidanceTreatedAsCommissionGuidance inspectionHandover (some lastDayBeforeHandover) .established = .established ∧
    localGuidanceTreatedAsCommissionGuidance inspectionHandover (some inspectionHandover) .established = .ruledOut ∧
    violencePreventionGuidanceContinues inspectionHandover (some guidanceWindowStart) .established .established = .established ∧
    violencePreventionGuidanceContinues inspectionHandover (some (guidanceWindowStart.addDays (-1))) .established .established = .ruledOut ∧
    consultationTreatedAsCommissionConsultation inspectionHandover (some lastDayBeforeHandover)
      .established .ruledOut .established = .ruledOut ∧
    consultationTreatedAsCommissionConsultation inspectionHandover (some lastDayBeforeHandover)
      .established .unverified .established = .unverified := by
  decide +kernel

theorem theReportingAndPlanRulesUseTheirSpecifiedPeriods :
    reportRequiresFormerFunctions inspectionReportStart lastDayBeforeHandover .established = .established ∧
    reportRequiresFormerFunctions inspectionReportStart inspectionHandover .established = .ruledOut ∧
    approvedPlanUsesArticle15 inspectionPlanYearEnd .established .established = .established ∧
    approvedPlanUsesArticle15 inspectionPlanYearEnd .established .unverified = .unverified := by
  decide +kernel

end UKLaw.WelshEducationScope
