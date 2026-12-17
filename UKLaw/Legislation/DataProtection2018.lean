import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.Periods

namespace UKLaw.Legislation.DataProtection2018
open Std.Time UKLaw.Interpretation AppointedCommencement ProvisionLifecycle

/-- Only subjects with external XML provenance are evaluated. Zero denotes the
containing provision. DUAA references identify the *inserting* instruction. -/
inductive Subject where
  | sectionOfAct (n sub : Nat)
  | schedule (n paragraph sub : Nat)
  | duaSection (n sub : Nat)
  | duaSchedule (n paragraph : Nat)
  | exitInsertion
  | safeguards
  | unlinked
deriving Repr, DecidableEq

inductive Direction where
  | exact (day : PlainDate)
  | byDay (day : PlainDate)
  | outside
  | hold
deriving Repr, DecidableEq

def assent : PlainDate := ⟨2018,5,23,by decide⟩
def first : PlainDate := ⟨2018,5,25,by decide⟩
def twoMonths (d : PlainDate) : PlainDate := (Periods.lastDayBeginningWith d 2).addDays 1
def july := twoMonths assent
def second : PlainDate := ⟨2019,9,16,by decide⟩

/-- The third direction specifies 00:01. The first complete calendar day
after that instant supplies a conservative bound for a day-only ledger. -/
def third : PlainDate := ⟨2019,12,2,by decide⟩

def afterAppointment (day : PlainDate) (minutesFromMidnight : Nat) : Bool :=
  match compare day third with
  | .lt => false
  | .eq => 1 ≤ minutesFromMidnight
  | .gt => true

theorem pendingAtMidnight : afterAppointment third 0 = false := by decide +kernel
theorem effectiveAtOneMinute : afterAppointment third 1 = true := by decide +kernel

/-- Section 212(2)(f) turns on purpose. The ordinary SI 2018/625 regulation
2 appointment is a bound for the whole, even when the power started earlier. -/
def mainSection (n sub : Nat) (t : Territory) : Direction :=
  if n == 0 || 215 < n then .hold
  else if n == 199 && (t == .scotland || t == .northernIreland) then .outside
  else if [188,189,190].contains n && t == .scotland then .outside
  else if [1,3,182,204,205,206,209,210,212,214,215].contains n ||
          (n == 213 && sub == 2) then .exact assent
  else if [93,102,103,104,105,108].contains n then .byDay second
  else if [124,125,126,127,177,178,179].contains n then .byDay july
  else if [123,188,189,190,191,192,193,194,195].contains n then .hold
  else if n == 211 && sub ≤ 1 then .hold
  else .byDay first

def mainSchedule (n p sub : Nat) (t : Territory) : Direction :=
  if n == 0 || 20 < n then .hold
  else if n == 6 && (p == 0 || p == 62) then .hold
  else if n == 12 && t == .scotland &&
      (p == 7 || p == 8 || (p == 1 && sub == 1)) then .outside
  else if n == 12 && t == .scotland &&
      (p == 0 || (p == 1 && sub == 0)) then .hold
  else if n == 17 then .byDay july
  else if n == 19 then
    if p == 227 then .byDay (third.addDays 1)
    else if p == 187 then
      if t == .england || t == .wales then .byDay first else .outside
    else if [199,200,202,203,215,216,217,218,219,220,221,222,223,224,433,434].contains p then .byDay first else .hold
  else .byDay first

/-- Section 212(3)(b) and SI 2018/625 regs 2(1)(e) and 3(b)–(d).
Distinguish the specific code purpose from a whole-address bound. -/
def codeDay (source : Nat) : Option PlainDate :=
  match source with
  | 121 | 122 => some first
  | 123 | 124 => some july
  | _ => none

inductive Code where
  | sharing | marketing | ageDesign | journalism

def Code.source : Code → Nat
  | .sharing => 121
  | .marketing => 122
  | .ageDesign => 123
  | .journalism => 124

theorem allCodePurposesBounded (c : Code) :
    ∃ d, codeDay c.source = some d ∧ compare d july ≠ .gt := by
  cases c
  · exact ⟨first,rfl,by decide +kernel⟩
  · exact ⟨first,rfl,by decide +kernel⟩
  · exact ⟨july,rfl,by decide +kernel⟩
  · exact ⟨july,rfl,by decide +kernel⟩

def august : PlainDate := ⟨2025,8,20,by decide⟩
def february : PlainDate := ⟨2026,2,5,by decide⟩
def june : PlainDate := ⟨2026,6,19,by decide⟩

/-- Selected 2025 directions only. Deemed dates and the paragraph 117(4)(a)
exception are reserved before a source can be used. -/
def inclusion (n sub : Nat) : Direction :=
  if n == 106 && (sub == 3 || sub == 5) then .hold
  else if n == 117 && sub == 4 then .hold
  else if [69,96].contains n then .byDay (twoMonths ⟨2025,6,19,by decide⟩)
  else if n == 72 && sub == 7 then .byDay february
  else if (n == 72 && sub == 8) ||
      [74,84,91,92,93,95,102,104,106,117].contains n then .byDay august
  else if n == 79 || n == 88 then
    let made : PlainDate := ⟨2025,9,4,by decide⟩
    .byDay (made.addDays 1)
  else if n == 89 || n == 90 then .byDay ⟨2025,11,17,by decide⟩
  else if [75,76,80,87,94,98,100,101].contains n then .byDay february
  else if n == 103 then .byDay june
  else .hold

def direction (s : Subject) (t : Territory) : Direction :=
  match s with
  | .exitInsertion => .byDay ((⟨2020,12,31,by decide⟩ : PlainDate).addDays 1)
  | .safeguards =>
    let made : PlainDate := ⟨2024,3,7,by decide⟩
    let specified : PlainDate := ⟨2024,3,8,by decide⟩
    .byDay (if compare specified (made.addDays 1) == .lt then made.addDays 1 else specified)
  | .sectionOfAct n sub => mainSection n sub t
  | .schedule n p sub => mainSchedule n p sub t
  | .duaSection n sub => inclusion n sub
  | .duaSchedule 14 1 => .byDay august
  | .duaSchedule 8 _ | .duaSchedule 9 _ | .duaSchedule 11 28
  | .duaSchedule 11 30 => .byDay february
  | .duaSchedule 10 _ => .byDay june
  | _ => .hold

def propose (prior : StartReading) (s : Subject) (t : Territory) : Direction :=
  match prior with
  | .extentUnresolved | .noWholeAuthorityLocated => direction s t
  | _ => .hold

theorem onlyOpenReadings (prior : StartReading) (s : Subject) (t : Territory)
    (h : propose prior s t ≠ .hold) :
    prior = .extentUnresolved ∨ prior = .noWholeAuthorityLocated := by
  cases prior <;> simp_all [propose]

def evaluate (cutoff : PlainDate) : Direction → Option StartReading
  | .exact d => some (readStart cutoff .insidePublishedExtent [d] [])
  | .byDay d => some (readStart cutoff .insidePublishedExtent [] [d])
  | .outside => some .outsidePublishedExtent
  | .hold => none

theorem sch6Reservation (sub : Nat) (t : Territory) :
    direction (.schedule 6 62 sub) t = .hold := rfl

theorem excludedCorporation (sub : Nat) :
    direction (.schedule 12 1 1) .scotland = .outside ∧
    direction (.schedule 12 7 sub) .scotland = .outside := by exact ⟨rfl,rfl⟩

theorem noInheritedDefault (p sub : Nat) (t : Territory)
    (a : p ≠ 227) (b : p ≠ 187)
    (c : [199,200,202,203,215,216,217,218,219,220,221,222,223,224,433,434].contains p = false) :
    direction (.schedule 19 p sub) t = .hold := by
  simp at c
  simpa [direction,mainSchedule,a,b] using c

/-- Section 208 answers a capacity question determined in Scotland. It does
not decide which jurisdiction hears a case or whether the underlying right
exists. The presumption concerns age and maturity for understanding. -/
inductive Question where
  | exercisingRight | givingConsent | other
deriving DecidableEq, Repr

structure CapacityFacts where
  inScotland : Finding
  age : Nat
  issue : Question
  generalUnderstanding : Finding
  contraryShown : Finding

structure CapacityResult where
  applies : Finding
  maturityPresumed : Finding
  capacityUnderSubsectionTwo : Finding
deriving DecidableEq, Repr

def capacity (f : CapacityFacts) : CapacityResult :=
  if f.age ≥ 16 || f.issue == .other || f.inScotland == .ruledOut then
    ⟨.ruledOut,.ruledOut,.unverified⟩
  else if f.inScotland != .established then ⟨.unverified,.unverified,.unverified⟩
  else
    ⟨.established, if f.age ≥ 12 then f.contraryShown.not else .ruledOut,
      if f.generalUnderstanding == .established then .established else .unverified⟩

theorem noInferenceOfIncapacity (f : CapacityFacts) :
    (capacity f).capacityUnderSubsectionTwo ≠ .ruledOut := by
  unfold capacity
  split
  · simp
  split
  · simp
  simp
  split <;> simp

theorem actualUnderstandingSuffices (age : Nat) (h : age < 16)
    (question : Question) (q : question ≠ .other) (contrary : Finding) :
    (capacity ⟨.established,age,question,.established,contrary⟩).capacityUnderSubsectionTwo
      = .established := by
  simp [capacity,q, Nat.not_le.mpr h]

theorem rebuttalEndsPresumption (age : Nat) (under : age < 16)
    (understanding : Finding) :
    (capacity ⟨.established,age,.exercisingRight,understanding,.established⟩).maturityPresumed
      = .ruledOut := by
  simp [capacity,Finding.not,Nat.not_le.mpr under]

/-- Section 164A(3)–(4) as inserted by 2025 c.18 s.103(2). Regulation
7 of SI 2026/82 requires receipt on or after 19 June 2026. A calendar
deadline is supplied for acknowledgement alone, assuming ordinary UK civil
dates and a receipt under that section. -/
structure Handling where
  duties : Finding
  acknowledgmentThrough : Option PlainDate
  respondWithoutUndueDelay : Finding
deriving Repr, DecidableEq

def handling (qualifies : Finding) (received : Option PlainDate) : Handling :=
  match qualifies, received with
  | .ruledOut, _ => ⟨.ruledOut, none, .ruledOut⟩
  | _, none => ⟨.unverified, none, .unverified⟩
  | status, some day =>
      if compare day june == .lt then ⟨.ruledOut, none, .ruledOut⟩
      else ⟨status, if status == .established then some (day.addDays 29) else none, status⟩

theorem earlierReceipt (status : Finding) (d : PlainDate) (h : compare d june = .lt) :
    handling status (some d) = ⟨.ruledOut, none, .ruledOut⟩ := by
  cases status <;> simp [handling,h]

theorem timelyReceipt (d : PlainDate) (h : compare d june ≠ .lt) :
    handling .established (some d) =
      ⟨.established, some (d.addDays 29), .established⟩ := by
  simp [handling,h]

theorem qualificationRequired (received : Option PlainDate) :
    (handling .unverified received).acknowledgmentThrough = none := by
  cases received
  · rfl
  · simp only [handling]
    split <;> simp

end UKLaw.Legislation.DataProtection2018
