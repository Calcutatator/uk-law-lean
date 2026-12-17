import UKLaw.Legislation.OlympicTrading2012

/-! London Olympic Games and Paralympic Games (Amendment) Act 2011 s.10
and selected provisions of the amended 2006 Act as they stood in 2012.
Dates are civil days. Facts about orders, breaches, eligibility, valid exercise
of discretion and liability are independent inputs. -/
namespace UKLaw.Legislation.OlympicAmendment2011

open Std.Time
open UKLaw.Interpretation.Periods
open UKLaw.Legislation.OlympicTrading2012 (london begins ends inclusive)

def royalAssent : PlainDate := ⟨2011, 12, 14, by decide⟩
def precedingStart := (lastDayBeginningWith royalAssent 2).addDays 1
def finalDay := ends london
def firstRepealedDay := finalDay.addDays 1

/-- S.10(1)–(2) for the six specified sections only. -/
def ordinaryWindow (sectionNo : Nat) (d : PlainDate) : Option Bool :=
  if 4 ≤ sectionNo ∧ sectionNo ≤ 9 then some (inclusive precedingStart finalDay d) else none

/-- S.10(9) tests the subject of application of ss.4–8 separately from extent. -/
def englishConnection (placeInEngland thingDoneInOrInRespectOfEngland : Finding) :=
  placeInEngland.or thingDoneInOrInRespectOfEngland

inductive Restriction where
  | order14_1 | order14_4 | notice14_5B | eventOrder16 | other | unresolved
deriving DecidableEq, Repr

def listed : Restriction → Finding
  | .other => .ruledOut
  | .unresolved => .unverified
  | _ => .established

inductive Road where
  | greaterLondon | outsideLondonBusLane | outsideLondonOther | unresolved
deriving DecidableEq, Repr

inductive Route where
  | londonTraffic | busLane
deriving DecidableEq, Repr

def location : Route → Road → Finding
  | _, .unresolved => .unverified
  | .londonTraffic, .greaterLondon | .busLane, .outsideLondonBusLane => .established
  | _, _ => .ruledOut

/-- A particular aspect of a breach under 2006 ss.16A(3)–(4) or 16C(3)–(4).
The Part 6 question concerns only application through s.15 or s.16. -/
def contravention (route : Route) (road : Road) (basis : Restriction)
    (connected breached part6Via15Or16 : Finding) : Finding :=
  let noOverlap := match part6Via15Or16 with
    | .established => Finding.ruledOut
    | .ruledOut => .established
    | .unverified => .unverified
  ((((location route road).and (listed basis)).and connected).and breached).and noOverlap

theorem disjoint (road : Road) (r : Restriction) (x y z : Finding) :
    ¬ (contravention .londonTraffic road r x y z = .established ∧
       contravention .busLane road r x y z = .established) := by
  cases road <;> cases r <;> cases x <;> cases y <;> cases z <;> decide

theorem overlappingPart6 (route : Route) (road : Road) (r : Restriction) (x y : Finding) :
    contravention route road r x y .established = .ruledOut := by
  unfold contravention
  cases (((location route road).and (listed r)).and x).and y <;> rfl

/-- S.10(3) removes a specific repeal obstacle. Whether a charge is
applicable, whether it can be enforced in time and the s.16 general
savings inquiry remain separate. Section 9 is outside this counterfactual. -/
structure Saving where
  liabilityPreserved : Finding
  chargeAsIfUnrepealed : Finding
  independentGeneralSaving : Finding
deriving DecidableEq, Repr

def afterRepeal (under2006 applicable independent : Finding) (reliance : Nat) : Saving :=
  let qualifying := under2006.and applicable
  ⟨qualifying, if 4 ≤ reliance ∧ reliance ≤ 8 then qualifying else .ruledOut, independent⟩

theorem generalSavingUnchanged (a b c : Finding) (n : Nat) :
    (afterRepeal a b c n).independentGeneralSaving = c := rfl

theorem noLicensingExtension (a b c : Finding) :
    (afterRepeal a b c 9).chargeAsIfUnrepealed = .ruledOut := rfl

/-- 2006 s.16E(1). The latter three findings concern the commissioner's
satisfaction. A qualifying case leaves a discretion to give directions. -/
def qualifies (application17 connected insufficientTime couldNotApplyEarlier : Finding) :=
  ((application17.and connected).and insufficientTime).and couldNotApplyEarlier

structure Directions where
  publicationWaived : Finding
  inquiryRuleModified : Finding
  feeLiability : Finding
deriving DecidableEq, Repr

/-- Ss.16E(2)–(4), (7)–(9). Direction inputs concern valid, subsisting
directions, taking account of variation or revocation and senior guidance. -/
def consequences (eligible waive proposal alter incurredFee : Finding) : Directions :=
  ⟨eligible.and waive, (eligible.and proposal).and alter, incurredFee⟩

theorem feesUnaffected (a b c d fee : Finding) :
    (consequences a b c d fee).feeLiability = fee := rfl

/-- S.16E(6). The input includes the conditions attached to the variation
and any independent constraints on its operation. -/
def variation (d : PlainDate) (otherwiseEffective : Finding) :=
  if inclusive (begins london) finalDay d then otherwiseEffective else .ruledOut

end UKLaw.Legislation.OlympicAmendment2011
