import UKLaw.Interpretation.ProvisionLifecycle

/-! Initial whole-provision timing of two 2009 UK tax Acts.
A date for an amendment is retained separately from an outside bound on its
source provision. A date for a transaction, tax year or supply is a third
question. No inference of continuing operation is made here. -/
namespace UKLaw.Legislation.TaxTiming2009
open Std.Time UKLaw.Interpretation.ProvisionLifecycle

def ctaDay : PlainDate := ⟨2009, 3, 26, by decide⟩
def mainDay : PlainDate := ⟨2009, 4, 1, by decide⟩
def faDay : PlainDate := ⟨2009, 7, 21, by decide⟩
def april2010 : PlainDate := ⟨2010, 4, 1, by decide⟩
def april2011 : PlainDate := ⟨2011, 4, 1, by decide⟩
def september : PlainDate := ⟨2009, 9, 1, by decide⟩
def december : PlainDate := ⟨2009, 12, 1, by decide⟩
def generalRates : PlainDate := ⟨2011, 10, 6, by decide⟩
def selfAssessment : PlainDate := ⟨2011, 10, 31, by decide⟩

def before (a b : PlainDate) : Bool := (compare a b).isLT
def later (a b : PlainDate) : PlainDate := if before a b then b else a

/-- Zero means no subdivision selected. Letter indices in the last slot
are one-based. Only relevant distinctions are carried into this projection. -/
inductive Subject where
  | body (n sub limb : Nat)
  | schedule (n paragraph sub limb : Nat)
deriving DecidableEq, Repr

inductive Route where
  | ctaMain | ctaImmediate | ctaMixed | neverStarted
  | defaultDay | listedAtAssent | jointUse | publication | interest | rates | penalties
  | alcohol | tobacco | fuel | fuelMay | fuelMixed | septemberFuel
  | machines | corporate | savings | gamingVAT | gamingDuty
  | fundDecember | fundMixed | fundOrder | arrangements | remittance | placeOfSupply
  | information | records | assessmentA | assessmentB | splitAssessment | landfill
deriving DecidableEq, Repr

def corporation : Subject → Route
  | .body 1325 sub _ => if sub == 2 || sub == 3 then .ctaImmediate else .ctaMixed
  | .body 1326 _ _ => .ctaMixed
  | .body n _ _ =>
    if [1310,1323,1324,1328,1329,1330].contains n then .ctaImmediate else .ctaMain
  | .schedule 2 0 _ _ | .schedule 3 _ _ _ => .ctaMixed
  | .schedule 2 71 _ _ | .schedule 2 99 _ _ => .neverStarted
  | .schedule _ _ _ _ => .ctaMain

def financeBody (n sub limb : Nat) : Route :=
  match n with
  | 11 => if sub == 7 then .defaultDay else .alcohol
  | 12 => if sub == 3 then .defaultDay else .tobacco
  | 15 =>
    if sub ≥ 9 then .defaultDay
    else if sub == 0 || sub == 1 || (sub == 2 && limb == 0) then .fuelMixed
    else if sub == 2 && (limb == 2 || limb == 3) then .fuelMay else .fuel
  | 16 => if sub == 9 then .defaultDay else .septemberFuel
  | 22 => if sub == 12 then .defaultDay else .machines
  | 42 => if sub == 12 then .defaultDay else .corporate
  | 94 => .publication
  | 96 => if sub ≤ 1 then .information else .defaultDay
  | 101 | 102 => .interest
  | 103 => .rates
  | 113 => if sub == 6 then .defaultDay else .gamingVAT
  | 114 => if sub ≥ 17 then .defaultDay else .gamingDuty
  | _ => .defaultDay

def financeSchedule (n p sub limb : Nat) : Route :=
  match n with
  | 22 =>
    if p == 0 || (p == 11 && sub == 0) then .fundMixed
    else if p == 11 && [2,4,5].contains sub then .fundOrder
    else if p == 11 && sub == 1 && limb != 2 then .fundDecember else .defaultDay
  | 24 =>
    if p == 0 || (p == 2 && (sub == 0 || sub == 3)) || (4 ≤ p && p ≤ 10)
      then .arrangements else .defaultDay
  | 26 => .savings
  | 27 =>
    if p == 0 || (6 ≤ p && p ≤ 9) || (p == 11 && sub != 2) || p == 12 || p == 13
      then .remittance else .defaultDay
  | 36 => if p == 0 || p == 7 then .placeOfSupply else .defaultDay
  | 48 => .information
  | 50 => .records
  | 51 =>
    if p == 0 then .splitAssessment
    else if 5 ≤ p && p ≤ 26 then .assessmentB else .assessmentA
  | 53 | 54 => .interest
  | 55 | 56 => .penalties
  | 60 => if p == 0 || p == 10 then .landfill else .defaultDay
  | 61 =>
    if p == 0 || p == 1 then .jointUse
    else if [2,3,4,24,25,27,28].contains p then .listedAtAssent else .defaultDay
  | _ => .defaultDay

def finance : Subject → Route
  | .body n sub limb => financeBody n sub limb
  | .schedule n p sub limb => financeSchedule n p sub limb

/-- The instructions covered, not a blanket substitution of dates for the
source section, its timing provision, revocations or non-amending material. -/
def amendmentDay : Route → Option PlainDate
  | .alcohol => some ⟨2009, 4, 23, by decide⟩
  | .tobacco | .corporate | .arrangements | .remittance => some ⟨2009, 4, 22, by decide⟩
  | .fuel => some mainDay
  | .fuelMay => some ⟨2009, 5, 1, by decide⟩
  | .machines => some ⟨2009, 6, 1, by decide⟩
  | .septemberFuel | .landfill => some september
  | .savings => some ⟨2009, 4, 29, by decide⟩
  | .gamingVAT | .gamingDuty => some ⟨2009, 4, 27, by decide⟩
  | .fundDecember => some december
  | .placeOfSupply => some ⟨2010, 1, 1, by decide⟩
  | .information | .records | .assessmentA => some april2010
  | .assessmentB => some april2011
  | _ => none

def reading (r : Route) : StartReading :=
  match r with
  | .ctaMain => .wholeStarted mainDay
  | .ctaImmediate => .wholeStarted ctaDay
  | .defaultDay | .listedAtAssent => .wholeStarted faDay
  | .publication => .wholeStarted april2010
  | .rates => .fullyStartedBy selfAssessment
  | .jointUse | .fuelMixed => .fullyStartedBy faDay
  | .splitAssessment => .fullyStartedBy april2011
  | _ => match amendmentDay r with
    | some d => .fullyStartedBy (later faDay d)
    | none => .noWholeAuthorityLocated

theorem no_import_of_general_start :
    reading (corporation (.schedule 2 71 1 1)) = .noWholeAuthorityLocated ∧
    reading (corporation (.schedule 2 99 0 0)) = .noWholeAuthorityLocated ∧
    reading (corporation (.body 1325 1 0)) = .noWholeAuthorityLocated := by decide

theorem no_interest_or_penalty_schedule_date (p s l : Nat) :
    reading (finance (.schedule 53 p s l)) = .noWholeAuthorityLocated ∧
    reading (finance (.schedule 54 p s l)) = .noWholeAuthorityLocated ∧
    reading (finance (.schedule 55 p s l)) = .noWholeAuthorityLocated ∧
    reading (finance (.schedule 56 p s l)) = .noWholeAuthorityLocated := by
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- Only the general s.1329(1) period condition. Special transitionals
in Schedule 2 and later enactments must also be satisfied. -/
inductive Period where
  | accounting (ending : PlainDate)
  | income (taxYearStarting : Nat)
  | capitalGains (taxYearStarting : Nat)
deriving DecidableEq

def generalPeriod (r : Route) (p : Period) : Finding :=
  if r != .ctaMain then .unverified
  else
    let ok := match p with
      | .accounting ending => !before ending mainDay
      | .income year | .capitalGains year => decide (year ≥ 2009)
    if ok then .established else .ruledOut

/-- FA 2009 s.12(3) is the amendment's stated instant, not midnight. -/
def tobaccoInstant : CivilInstant := ⟨⟨2009, 4, 22, by decide⟩, ⟨18 * 3600, by decide⟩⟩
def tobaccoFrom (instant : CivilInstant) : Bool := !(compare instant tobaccoInstant).isLT

def sdltWindow (effective : PlainDate) : Bool :=
  !before effective ⟨2009, 4, 22, by decide⟩ && before effective ⟨2010, 1, 1, by decide⟩

def gamingNoticePermittedByDate (day : PlainDate) : Bool :=
  !before day ⟨2009, 5, 25, by decide⟩

def vatSupply (part : Nat) (day : PlainDate) : Finding :=
  if 1 ≤ part && part ≤ 3 then
    if before day (match part with
      | 1 => ⟨2010, 1, 1, by decide⟩
      | 2 => ⟨2011, 1, 1, by decide⟩
      | _ => ⟨2013, 1, 1, by decide⟩) then .ruledOut else .established
  else .unverified

/-- Sch.36 para.19. Only the case of UK treatment newly introduced by
these amendments. The foreign finding concerns treatment in another
member State before the applicable date, including its own dating rule. -/
def newlyUK (part : Nat) (supply : PlainDate) (newUKTreatment priorOtherMember : Finding) :
    Finding :=
  let gate := (vatSupply part supply).and newUKTreatment
  match priorOtherMember with
  | .established => .ruledOut
  | .ruledOut => gate
  | .unverified => gate.and .unverified

theorem prior_foreign_treatment_bars_new_rule (part : Nat) (day : PlainDate) (uk : Finding) :
    newlyUK part day uk .established = .ruledOut := by rfl

/-- Sch.22 Part 2 general application, paras.12–15. The election finding
must already satisfy all statutory requirements. The special directions
under para.13 must be separated before using the general day. -/
inductive Election where
  | absent | qualifying (firstDay : PlainDate) | unknown
deriving DecidableEq

def offshoreStart (corporationTax : Bool) (special : Bool) (election : Election) : Option PlainDate :=
  if special then none
  else match election with
  | .absent => some (if corporationTax then april2010 else december)
  | .qualifying d => some d
  | .unknown => none

theorem special_reserved (corp : Bool) (e : Election) : offshoreStart corp true e = none := by rfl

/-- Construction industry return limitation in SI 2011/2391 art.3. -/
def constructionReturn (item : Nat) (filingDate : PlainDate) : Bool :=
  item == 6 && before ⟨2011, 10, 19, by decide⟩ filingDate

def firstTransactionInScope (effective : PlainDate) : Bool := !before effective faDay

inductive Notice where | s219 | s219A | other
deriving DecidableEq

/-- SI 2009/3054 art.4. The saving concerns the earlier notice under
IHTA s.219 or s.219A and only the two consequences specified there. -/
def earlierNotice (authority : Notice) (given : PlainDate) : Bool :=
  authority != .other && before given april2010

/-- SI 2010/867 art.3. The cut-off refers to when the amounts were paid
to the Commissioners. The claim itself can be later. -/
def disregardParagraphTwo (paid : PlainDate) (claimUnderFA1994Schedule7Para8 : Finding) : Finding :=
  if before paid ⟨2007, 4, 1, by decide⟩ then claimUnderFA1994Schedule7Para8 else .ruledOut

/-- S.94 publication timing and amount conditions alone. No disclosure of
personal data is inferred. Require all procedural, disclosure, penalty and
other conditions to be found separately. No transition inference for prior
cases. The latest finality day is supplied after applying subsection (11). -/
def newThresholdDay : PlainDate := ⟨2026, 10, 2, by decide⟩
def review : PlainDate := ⟨2026, 12, 11, by decide⟩

def threshold (day : PlainDate) : Option Nat :=
  if before day april2010 || before review day then none
  else some (if before day newThresholdDay then 2500000 else 5000000)

def yearWindow (start day : PlainDate) : Finding :=
  if before day start then .ruledOut
  else if start.month.val == 2 && start.day.val == 29 then .unverified
  else if before day (start.addMonthsClip 12) then .established else .ruledOut

def publicationWindow (latestFinal firstPublication day : PlainDate) : Finding :=
  (yearWindow latestFinal firstPublication).and (yearWindow firstPublication day)

def publicationConditions (latestFinal firstPublication day : PlainDate) (pence : Nat)
    (otherConditions : Finding) : Finding :=
  match threshold latestFinal, threshold day with
  | some a, some b =>
    if a != b then .unverified
    else (publicationWindow latestFinal firstPublication day).and
      ((if pence > b then Finding.established else .ruledOut).and otherConditions)
  | _, _ => .unverified

theorem no_permission_from_time_alone (f p d : PlainDate) (n : Nat) :
    publicationConditions f p d n .unverified ≠ .established := by
  unfold publicationConditions
  split
  · split
    · decide
    · cases publicationWindow f p d <;> split <;> decide
  · decide

end UKLaw.Legislation.TaxTiming2009
