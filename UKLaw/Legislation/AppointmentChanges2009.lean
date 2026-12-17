import UKLaw.Interpretation.EventCommencement

/-! An apparent date can be displaced by revocation of a whole
    order, revocation of an article or omission of an article with
    its schedule. A date may also end a temporary extension. -/
namespace UKLaw.Legislation.AppointmentChanges2009

open Std.Time UKLaw.Interpretation.EventCommencement

inductive Order
  | savingGateway | education | training
deriving DecidableEq, Repr

def july : PlainDate := ⟨2010, 7, 1, by decide⟩
def march : PlainDate := ⟨2011, 3, 1, by decide⟩
def ratesDay : PlainDate := ⟨2011, 11, 1, by decide⟩

/-- Article 2 in each of 2010/1640, 2010/1702 and 2011/882.
    None makes no claim about revocations by other instruments. -/
def withdrawn (order : Order) (article : Nat) : Option PlainDate :=
  match order with
  | .savingGateway => some ⟨2010, 6, 22, by decide⟩
  | .education => if article == 3 then some ⟨2010, 6, 28, by decide⟩ else none
  | .training => if article == 7 then some ⟨2011, 3, 21, by decide⟩ else none

/-- Scope of the three withdrawals, conditional on their effective dates. -/
def outcome (order : Order) (article : Nat) (appointed review : PlainDate) : Option Activation :=
  (withdrawn order article).map (fun d => activation appointed (some d) review)

theorem otherEducationArticles (article : Nat) (h : article ≠ 3) (start day : PlainDate) :
    outcome .education article start day = none := by
  simp [outcome, withdrawn, h]

theorem firstStageUnaffected (start review : PlainDate) :
    outcome .training 4 start review = none := by rfl

theorem wholeOrder (article : Nat) :
    outcome .savingGateway article july july = some .revokedBeforeStart ∧
    outcome .savingGateway article march march = some .revokedBeforeStart := by
  simp only [outcome, withdrawn, Option.map_some]
  decide +kernel

/-- Section 155(1)–(3) as enacted. The duty also needs an operative
    provision, which is not established by the revoked article 3. -/
structure QualificationSystem where
  secretaryOfStateUsesSystem : Finding
  coveredQualifications : Finding
  valuesByAttainment : Finding
  relativeSchoolPerformanceByPupils : Finding
deriving DecidableEq, Repr

def reviewDuty (operative : Finding) (s : QualificationSystem) : Finding :=
  operative.and (s.secretaryOfStateUsesSystem.and
    (s.coveredQualifications.and (s.valuesByAttainment.and s.relativeSchoolPerformanceByPupils)))

/-- The permission to request information under subsection (4) requires
    Ofqual's own assessment, independent of the status of an individual system. -/
def informationPower (operative necessaryOrExpedientForDuty : Finding) : Finding :=
  operative.and necessaryOrExpedientForDuty

theorem noAutomaticDuty (s : QualificationSystem) :
    reviewDuty .unverified s ≠ .established := by
  unfold reviewDuty
  generalize (s.secretaryOfStateUsesSystem.and _) = b
  cases b <;> decide

theorem noPerformancePurpose (s : QualificationSystem) (o : Finding) :
    reviewDuty o { s with relativeSchoolPerformanceByPupils := .ruledOut } = .ruledOut := by
  cases s with
  | mk a b c d => cases o <;> cases a <;> cases b <;> cases c <;> rfl

/-- N.I. 2009 c.8 s.6(5). This asks only whether the additional treatment of a
    hereditament as within Schedule 8A is available under this subsection.
    It does not answer whether the underlying Article 26(2A) power exists. -/
def capitalListExtension (day : PlainDate) (listed : Finding) : Finding :=
  let first : PlainDate := ⟨2009, 11, 3, by decide⟩
  if (compare day first).isLT || !(compare day ratesDay).isLT then .ruledOut else listed

theorem interimBoundary :
    capitalListExtension ⟨2009,11,2,by decide⟩ .established = .ruledOut ∧
    capitalListExtension ⟨2009,11,3,by decide⟩ .established = .established ∧
    capitalListExtension ⟨2011,10,31,by decide⟩ .unverified = .unverified ∧
    capitalListExtension ⟨2011,10,31,by decide⟩ .established = .established ∧
    capitalListExtension ratesDay .established = .ruledOut := by decide +kernel

end UKLaw.Legislation.AppointmentChanges2009
