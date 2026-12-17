import UKLaw.Core

/-! Property Factors (Scotland) Act 2011 s.12 and SSI 2012/149 art.3.
This model tests individual exceptions on the original wording. It does
not decide whether a particular person is a property factor. -/
namespace UKLaw.Legislation.PropertyFactors2011

/-- All dates here are Scottish civil dates. Section 3 began in stages.
Operating on the day s.3 comes into force is a separate legal input to
s.12(2), so art.3 does not settle that interpretation. -/
structure Facts where
  operatingOnSection3Day : Finding
  hasApplied : Finding
  applicationPendingUnderAct : Finding
  removedUnderSection8 : Finding
  removalAppealPeriodOrAppealOpen : Finding
  operatingJuly1 : Finding
  operatingOctober1 : Finding
  appliedByOctober1 : Finding
  applicationPendingUnderOrder : Finding
deriving Repr, DecidableEq

private def negated : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

/-- The statutory pending-application input includes the appeal qualification
in s.12(8)(a). No assumption is made that the same qualification extends to
article 3 of the order. -/
def application (f : Facts) : Finding :=
  (f.operatingOnSection3Day.and f.hasApplied).and f.applicationPendingUnderAct

def removal (f : Facts) : Finding :=
  f.removedUnderSection8.and f.removalAppealPeriodOrAppealOpen

def transition (f : Facts) : Finding :=
  (((negated f.operatingJuly1).and f.operatingOctober1).and f.appliedByOctober1).and
    f.applicationPendingUnderOrder

def exceptionApplies (f : Facts) : Finding :=
  ((application f).or (removal f)).or (transition f)

theorem alreadyOperating (f : Facts) (h : f.operatingJuly1 = .established) :
    transition f = .ruledOut := by
  unfold transition
  rw [h]
  rfl

theorem article3Sufficient (f : Facts) (h : transition f = .established) :
    exceptionApplies f = .established := by
  unfold exceptionApplies
  rw [h]
  cases (application f).or (removal f) <;> rfl

theorem unknownJuly (f : Facts) (j : f.operatingJuly1 = .unverified)
    (o : f.operatingOctober1 = .established) (a : f.appliedByOctober1 = .established)
    (p : f.applicationPendingUnderOrder = .established) : transition f = .unverified := by
  unfold transition
  rw [j, o, a, p]
  rfl

/-- A negative finding on these exceptions alone is insufficient to establish liability. -/
theorem removed (f : Facts) (r : f.removedUnderSection8 = .established)
    (a : f.removalAppealPeriodOrAppealOpen = .established) : exceptionApplies f = .established := by
  unfold exceptionApplies removal
  rw [r, a]
  cases application f <;> rfl

end UKLaw.Legislation.PropertyFactors2011
