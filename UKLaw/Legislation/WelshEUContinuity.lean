import UKLaw.Evidence

namespace UKLaw.WelshEUContinuity

open Std.Time

def assentDay : PlainDate := ⟨2018, 6, 6, by decide +kernel⟩
def startDay : PlainDate := assentDay.addDays 1
def repealDay : PlainDate := ⟨2018, 11, 22, by decide +kernel⟩

/-- Section 21 commences the whole Act. S.I. 2018/1211 repeals
    the whole Act when that instrument comes into force. -/
def inOrdinaryForce (day : PlainDate) : Bool :=
  compare day startDay != .lt && compare day repealDay == .lt

/-- Schedule 2 paragraph 1(5)(a) requires the enhanced procedure for
    regulations under section 22. Paragraph 4(1) excludes them from urgency. -/
def urgentProcedureAvailableForRepeal : Bool := false

/-- Schedule 2 paragraph 1(6) to (10) permits making the instrument in
    the terms of the draft after the required consideration, statement
    and resolution, provided any committee recommendation was rejected. -/
def mayMakeInTermsOfDraft (countedDays : Nat) (consideredRepresentations
    statementLaid approved committeeRecommendedNoProceedings recommendationRejected : Finding) :
    Finding :=
  if countedDays < 60 then .ruledOut else
    consideredRepresentations.and (statementLaid.and (approved.and
      (committeeRecommendedNoProceedings.not.or recommendationRejected)))

/-- Section 6(1) is directed at challenges from exit day. Its ordinary
    operation depends on the Act still being in force at that date. -/
def section6OrdinarilyApplicable (day exitDay : PlainDate) : Bool :=
  inOrdinaryForce day && compare day exitDay != .lt

end UKLaw.WelshEUContinuity
