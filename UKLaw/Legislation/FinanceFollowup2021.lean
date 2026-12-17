import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.Legislation.FinanceFollowup2021
open Std.Time UKLaw.Interpretation.ProvisionLifecycle

def assent : PlainDate := ⟨2021,6,10,by decide⟩
def deemed : PlainDate := ⟨2021,3,9,by decide⟩
def packaging : PlainDate := ⟨2022,4,1,by decide⟩
def review : PlainDate := ⟨2026,12,11,by decide⟩

/-- Only host provisions in the pinned original and confirmed later numbered
insertions enter this model. Zero can designate a parent of a split clause. -/
inductive Subject where
  | sectionOfAct (n sub : Nat) (invoiceReference : Bool)
  | schedule (n paragraph sub : Nat)
  | insertedPackaging
  | possibleFuture
  | unidentified
deriving DecidableEq, Repr

inductive Rule where
  | defaultDay | direct | earlierInstruction | march | july | distance | collective
  | plastics | diesel | vatInterest | assessmentPower | figurePower | unresolved
deriving DecidableEq, Repr

/-- SI 2021/1409 regs 3 and 4 split regulation powers from the remainder.
Hold both parents of s.80(7)(e), and s.68 including its two exceptions. -/
def sectionRule (n sub : Nat) (invoice : Bool) : Rule :=
  if n == 0 || 136 < n then .unresolved
  else if n == 68 || (n == 80 && (sub == 0 || invoice)) then .unresolved
  else if 42 ≤ n && n ≤ 85 then .plastics
  else if n == 95 then (if sub ≤ 1 then .distance else .direct)
  else if n == 96 then .direct
  else if n == 99 && sub == 1 then .march
  else if n == 131 then .july
  else if [27,38,98].contains n || (n == 99 && sub == 0) then .earlierInstruction
  else .defaultDay

/-- Withhold consequential amendments with an omission on or before the
appointed day, and only accept pure regulation powers in Schedule 26. -/
def scheduleRule (n p sub : Nat) : Rule :=
  if n == 0 || 34 < n then .unresolved
  else if n == 5 then (if p == 25 then .defaultDay else .collective)
  else if 9 ≤ n && n ≤ 15 then .plastics
  else if n == 18 then .distance
  else if n == 19 then .march
  else if n == 21 then
    if [0,5,6,14,15,18].contains p then .unresolved else .diesel
  else if n == 26 && p == 16 && sub == 2 then .assessmentPower
  else if n == 26 && (p == 11 || (p == 22 && sub == 4)) then .figurePower
  else if 24 ≤ n && n ≤ 27 then .unresolved
  else if n == 29 then
    if p == 0 || (p == 3 && (sub == 0 || sub == 3)) then .unresolved else .vatInterest
  else if n == 31 then .direct
  else if [7,8,16,20].contains n then .earlierInstruction
  else .defaultDay

def select : Subject → Rule
  | .sectionOfAct n sub flag => sectionRule n sub flag
  | .schedule n p sub => scheduleRule n p sub
  | .insertedPackaging => .plastics
  | _ => .unresolved

def readRule (cutoff : PlainDate) : Rule → Option StartReading
  | .defaultDay | .direct => some (readStart cutoff .insidePublishedExtent [assent] [])
  | .march => some (readStart cutoff .insidePublishedExtent [deemed] [])
  | .earlierInstruction => some (readStart cutoff .insidePublishedExtent [] [assent])
  | .diesel => some (readStart cutoff .insidePublishedExtent [packaging] [])
  | .plastics => some (readStart cutoff .insidePublishedExtent [] [packaging])
  | .july =>
    let made : PlainDate := ⟨2021,7,5,by decide⟩
    some (readStart cutoff .insidePublishedExtent [] [made.addDays 1])
  | .distance => some (readStart cutoff .insidePublishedExtent [] [⟨2026,3,31,by decide⟩])
  | .collective => some (readStart cutoff .insidePublishedExtent [] [⟨2022,8,1,by decide⟩])
  | .vatInterest => some (readStart cutoff .insidePublishedExtent [] [⟨2023,1,1,by decide⟩])
  | .assessmentPower => some (readStart cutoff .insidePublishedExtent [] [⟨2024,11,12,by decide⟩])
  | .figurePower => some (readStart cutoff .insidePublishedExtent [] [⟨2025,3,28,by decide⟩])
  | .unresolved => none

def evaluate (prior : StartReading) (s : Subject) : Option StartReading :=
  match prior with
  | .noWholeAuthorityLocated | .extentUnresolved => readRule review (select s)
  | _ => none

theorem noOverride (prior : StartReading) (s : Subject) (h : evaluate prior s ≠ none) :
    prior = .noWholeAuthorityLocated ∨ prior = .extentUnresolved := by
  cases prior <;> simp_all [evaluate]

theorem incomeTaxAppointmentsPartial (p sub : Nat) :
    scheduleRule 24 p sub = .unresolved ∧ scheduleRule 25 p sub = .unresolved ∧
    scheduleRule 27 p sub = .unresolved := by exact ⟨rfl,rfl,rfl⟩

/-- SI 2026/370 reg.3(1). Customer status in the gateway year matters even
for a later return. This only tests the specified appointment route. -/
def returnsRoute (digitallyObligatedIn2026 excludedUnderPara14or15
    trusteeOrPartnership itemOne : Finding) (yearStarting : Nat) : Finding :=
  if yearStarting < 2026 then .ruledOut
  else ((digitallyObligatedIn2026.and excludedUnderPara14or15.not).and
    trusteeOrPartnership.not).and itemOne

theorem unknownGateway (year : Nat) :
    returnsRoute .unverified .ruledOut .ruledOut .established year ≠ .established := by
  unfold returnsRoute
  split <;> decide

/-- Section 126(8) supplies the initial end. The missing schedule referent
does not determine the start. Subsections (6) and (7) set a January deadline. -/
def initialReportingEnd : PlainDate := ⟨2022,3,31,by decide⟩
def initialReportingStart : Option PlainDate := none
def initialDeadline : PlainDate := ⟨initialReportingEnd.year + 1,1,31,by decide⟩

/-- Finance Act 2026 s.107. A power can start at assent while the change
to the general proportion test still lies beyond this review. -/
def chemicalChange (powerPurpose : Bool) : PlainDate :=
  if powerPurpose then ⟨2026,3,18,by decide⟩ else ⟨2027,4,1,by decide⟩

namespace Packaging

/-- Historical effective rates, expressed in pence per metric tonne. -/
def rate (day : PlainDate) : Option Nat :=
  if compare day packaging == .lt || compare day review == .gt then none
  else if compare day ⟨2023,4,1,by decide⟩ == .lt then some 20000
  else if compare day ⟨2024,4,1,by decide⟩ == .lt then some 21082
  else if compare day ⟨2025,4,1,by decide⟩ == .lt then some 21785
  else if compare day ⟨2026,4,1,by decide⟩ == .lt then some 22369
  else some 22882

inductive Evidence where
  | measured (grams : Nat)
  | contraryNotShown
  | unverified
deriving DecidableEq, Repr

/-- s.47(1)–(2). Absence of a contrary showing is a specific evidence
finding. An investigator who does not know the evidence cannot presume it. -/
def below (plasticGrams : Nat) (evidence : Evidence) : Finding :=
  if plasticGrams == 0 then .unverified
  else match evidence with
  | .measured g =>
    if g > plasticGrams then .unverified
    else if 10 * g < 3 * plasticGrams then .established else .ruledOut
  | .contraryNotShown => .established
  | .unverified => .unverified

theorem boundary (k : Nat) (pos : 0 < k) :
    below (10*k) (.measured (3*k)) = .ruledOut := by
  simp only [below,beq_iff_eq]
  split
  · omega
  split
  · omega
  split
  · omega
  · rfl

theorem presumption (k : Nat) (pos : 0 < k) :
    below k .contraryNotShown = .established := by simp [below, Nat.ne_of_gt pos]

def inBusiness (commercial registered liableToRegister : Finding) : Finding :=
  commercial.and (registered.or liableToRegister)

theorem belowThresholdExclusion (commercial : Finding) :
    inBusiness commercial .ruledOut .ruledOut = .ruledOut := by cases commercial <;> rfl

inductive Event where
  | producedInUK | importedIntoUK
deriving DecidableEq, Repr

inductive Payer where
  | producer | personRepresented
deriving DecidableEq, Repr

structure Facts where
  day : PlainDate
  event : Event
  component : Finding
  commercial : Finding
  registered : Finding
  liableToRegister : Finding
  exempt : Finding
  finished : Finding
  componentGrams : Nat
  plasticGrams : Nat
  evidence : Evidence

inductive Gross where
  | notDetermined | noCharge
  | charged (payer : Payer) (millionthsOfPenny : Nat)
deriving DecidableEq, Repr

/-- Assumes a verified event date and single specification. s.45 scales
the entire component mass. s.47 instead uses only plastic for its ratio. -/
def charge (f : Facts) : Gross :=
  match rate f.day with
  | none => .notDetermined
  | some amount =>
    if f.plasticGrams == 0 || f.plasticGrams > f.componentGrams then .notDetermined
    else
      let business := inBusiness f.commercial f.registered f.liableToRegister
      let applies := (((business.and f.component).and f.finished).and f.exempt.not).and
        (below f.plasticGrams f.evidence)
      match applies with
      | .unverified => .notDetermined
      | .ruledOut => .noCharge
      | .established =>
        let who := if f.event == .producedInUK then Payer.producer else .personRepresented
        .charged who (f.componentGrams * amount)

theorem noRate (f : Facts) (h : rate f.day = none) : charge f = .notDetermined := by
  simp [charge,h]

end Packaging
end UKLaw.Legislation.FinanceFollowup2021
