import UKLaw.Interpretation.PrimaryCommencement

namespace WelshTiming2009
open Std.Time UKLaw.Interpretation.PrimaryCommencement

inductive Root where
  | sec (number : Nat)
  | sub (sectionNumber subsection : Nat)
  | schedule (number : Nat)
  | para (scheduleNumber paragraph : Nat)
deriving DecidableEq

inductive Clock where
  | approval | twoMonths | nextDay | order | afterNotice | mixed | unknown
deriving DecidableEq

/-- Zero identifies an unnumbered Schedule. Only the original section and
    paragraph boundaries and the expressly split s.51 are in this domain. -/
def scope (owner : Nat) (target : Root) : Clock :=
  match owner, target with
  | 1, .sec n =>
    if !(1 <= n && n <= 50) then .unknown
    else if [46,48,49,50].contains n then .twoMonths else .order
  | 1, .schedule 0 => .order
  | 1, .para 0 n => if 1 <= n && n <= 22 then .order else .unknown
  | 2, .sec n =>
    if !(1 <= n && n <= 54) then .unknown
    else if n == 51 then .mixed
    else if [48,49,50,53,54].contains n then .approval else .order
  | 2, .sub 51 n =>
    if 1 <= n && n <= 3 then .order
    else if 4 <= n && n <= 7 then .approval else .unknown
  | 2, .schedule n => if 1 <= n && n <= 4 then .order else .unknown
  | 2, .para s n =>
    if 1 <= n && ((s == 1 && n <= 36) || (s == 2 && n <= 6) || (s == 3 && n <= 9))
    then .order else .unknown
  | 3, .sec n =>
    if n == 12 then .approval else if 1 <= n && n < 12 then .order else .unknown
  | 4, .sec n =>
    if !(1 <= n && n <= 21) then .unknown
    else if [1,3,20,21].contains n then .nextDay else .afterNotice
  | 4, .schedule 0 => .nextDay
  | 4, .para 0 n => if 1 <= n && n <= 7 then .nextDay else .unknown
  | 5, .sec n =>
    if 1 <= n && n < 24 then .order
    else if 24 <= n && n <= 27 then .twoMonths else .unknown
  | 5, .schedule 0 => .mixed
  | 5, .para 0 n =>
    if 1 <= n && n <= 9 then .order
    else if 10 <= n && n <= 12 then .approval else .unknown
  | _, _ => .unknown

def timing : Clock → Timing
  | .approval => .daysFromAssent 0
  | .nextDay => .daysFromAssent 1
  | .twoMonths => .monthsAndDaysBeginningFromAssent 0 2 0
  | .order => .byAppointment
  | .afterNotice => .statutoryEvent none
  | .mixed | .unknown => .unresolved

def read (approved : PlainDate) (clock : Clock) : Reading :=
  readClause .welshPrimaryUnder1978 approved .commencement (timing clock) .unconditional

theorem noAppointmentFromApproval (approved : PlainDate) :
    read approved .order = .delegatedAppointment := rfl
theorem noNoticeFromApproval (approved : PlainDate) :
    read approved .afterNotice = .eventUnobserved := rfl
theorem mixedParentIsUnresolved (approved : PlainDate) :
    read approved .mixed = .unresolvedWording := rfl

/-- Section 21(3) requires the Clerk to cause publication, in a newspaper
    circulating in Wales, of both prescribed facts after the first appointment
    takes effect. Publication and appointment are distinct events. -/
structure Notice where
  published : PlainDate
  afterFirstAppointmentEffective : Bool
  causedByClerk : Bool
  newspaperCirculatingInWales : Bool
  statesAppointmentEffective : Bool
  statesFollowingDayStart : Bool

def followingNotice : Option Notice → Option PlainDate
  | none => none
  | some n =>
    if n.afterFirstAppointmentEffective && n.causedByClerk && n.newspaperCirculatingInWales &&
       n.statesAppointmentEffective && n.statesFollowingDayStart
    then some (n.published.addDays 1) else none

theorem noticeNecessary (n : Notice) (day : PlainDate) :
    followingNotice (some n) = some day ↔
      n.afterFirstAppointmentEffective = true ∧ n.causedByClerk = true ∧
      n.newspaperCirculatingInWales = true ∧ n.statesAppointmentEffective = true ∧
      n.statesFollowingDayStart = true ∧ n.published.addDays 1 = day := by
  simp [followingNotice, and_assoc]

example : followingNotice none = none := rfl
example : scope 2 (.sub 51 8) = .unknown := by decide +kernel
example : scope 2 (.sec 51) = .mixed := by decide +kernel
example : scope 5 (.schedule 0) = .mixed := by decide +kernel
example : scope 5 (.para 0 13) = .unknown := by decide +kernel
example : scope 4 (.sec 22) = .unknown := by decide +kernel


set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- mwa/2009/1
private def approved1 : PlainDate := ⟨2009, 5, 13, by decide +kernel⟩
example : compare (⟨2009, 3, 17, by decide +kernel⟩ : PlainDate) approved1 = .lt := by decide +kernel
example : approved1 ≠ ⟨2009, 6, 8, by decide +kernel⟩ := by decide +kernel
theorem reading1_1 : timing .twoMonths = (.monthsAndDaysBeginningFromAssent 0 2 0) ∧ read approved1 .twoMonths = .dated .commencement ⟨2009, 7, 13, by decide +kernel⟩ := by decide +kernel
theorem reading1_2 : timing .order = .byAppointment ∧ read approved1 .order = .delegatedAppointment := by decide +kernel
private def roots1 : List (Root × Clock) := [
  (.schedule 0, .order),
  (.para 0 1, .order),
  (.para 0 10, .order),
  (.para 0 11, .order),
  (.para 0 12, .order),
  (.para 0 13, .order),
  (.para 0 14, .order),
  (.para 0 15, .order),
  (.para 0 16, .order),
  (.para 0 17, .order),
  (.para 0 18, .order),
  (.para 0 19, .order),
  (.para 0 2, .order),
  (.para 0 20, .order),
  (.para 0 21, .order),
  (.para 0 22, .order),
  (.para 0 3, .order),
  (.para 0 4, .order),
  (.para 0 5, .order),
  (.para 0 6, .order),
  (.para 0 7, .order),
  (.para 0 8, .order),
  (.para 0 9, .order),
  (.sec 1, .order),
  (.sec 10, .order),
  (.sec 11, .order),
  (.sec 12, .order),
  (.sec 13, .order),
  (.sec 14, .order),
  (.sec 15, .order),
  (.sec 16, .order),
  (.sec 17, .order),
  (.sec 18, .order),
  (.sec 19, .order),
  (.sec 2, .order),
  (.sec 20, .order),
  (.sec 21, .order),
  (.sec 22, .order),
  (.sec 23, .order),
  (.sec 24, .order),
  (.sec 25, .order),
  (.sec 26, .order),
  (.sec 27, .order),
  (.sec 28, .order),
  (.sec 29, .order),
  (.sec 3, .order),
  (.sec 30, .order),
  (.sec 31, .order),
  (.sec 32, .order),
  (.sec 33, .order),
  (.sec 34, .order),
  (.sec 35, .order),
  (.sec 36, .order),
  (.sec 37, .order),
  (.sec 38, .order),
  (.sec 39, .order),
  (.sec 4, .order),
  (.sec 40, .order),
  (.sec 41, .order),
  (.sec 42, .order),
  (.sec 43, .order),
  (.sec 44, .order),
  (.sec 45, .order),
  (.sec 46, .twoMonths),
  (.sec 47, .order),
  (.sec 48, .twoMonths),
  (.sec 49, .twoMonths),
  (.sec 5, .order),
  (.sec 50, .twoMonths),
  (.sec 6, .order),
  (.sec 7, .order),
  (.sec 8, .order),
  (.sec 9, .order)
]
example : (roots1.map Prod.fst).Nodup := by decide +kernel
example : roots1.all (fun r => scope 1 r.1 == r.2) = true := by decide +kernel
example : ([.sec 46, .sec 48, .sec 49, .sec 50] : List Root).all (fun r => read approved1 (scope 1 r) == .dated .commencement ⟨2009, 7, 13, by decide +kernel⟩) = true := by decide +kernel

-- mwa/2009/2
private def approved2 : PlainDate := ⟨2009, 6, 10, by decide +kernel⟩
example : compare (⟨2009, 4, 28, by decide +kernel⟩ : PlainDate) approved2 = .lt := by decide +kernel
example : approved2 ≠ ⟨2009, 7, 23, by decide +kernel⟩ := by decide +kernel
theorem reading2_1 : timing .approval = (.daysFromAssent 0) ∧ read approved2 .approval = .dated .commencement ⟨2009, 6, 10, by decide +kernel⟩ := by decide +kernel
theorem reading2_2 : timing .order = .byAppointment ∧ read approved2 .order = .delegatedAppointment := by decide +kernel
private def roots2 : List (Root × Clock) := [
  (.schedule 1, .order),
  (.para 1 1, .order),
  (.para 1 10, .order),
  (.para 1 11, .order),
  (.para 1 12, .order),
  (.para 1 13, .order),
  (.para 1 14, .order),
  (.para 1 15, .order),
  (.para 1 16, .order),
  (.para 1 17, .order),
  (.para 1 18, .order),
  (.para 1 19, .order),
  (.para 1 2, .order),
  (.para 1 20, .order),
  (.para 1 21, .order),
  (.para 1 22, .order),
  (.para 1 23, .order),
  (.para 1 24, .order),
  (.para 1 25, .order),
  (.para 1 26, .order),
  (.para 1 27, .order),
  (.para 1 28, .order),
  (.para 1 29, .order),
  (.para 1 3, .order),
  (.para 1 30, .order),
  (.para 1 31, .order),
  (.para 1 32, .order),
  (.para 1 33, .order),
  (.para 1 34, .order),
  (.para 1 35, .order),
  (.para 1 36, .order),
  (.para 1 4, .order),
  (.para 1 5, .order),
  (.para 1 6, .order),
  (.para 1 7, .order),
  (.para 1 8, .order),
  (.para 1 9, .order),
  (.schedule 2, .order),
  (.para 2 1, .order),
  (.para 2 2, .order),
  (.para 2 3, .order),
  (.para 2 4, .order),
  (.para 2 5, .order),
  (.para 2 6, .order),
  (.schedule 3, .order),
  (.para 3 1, .order),
  (.para 3 2, .order),
  (.para 3 3, .order),
  (.para 3 4, .order),
  (.para 3 5, .order),
  (.para 3 6, .order),
  (.para 3 7, .order),
  (.para 3 8, .order),
  (.para 3 9, .order),
  (.schedule 4, .order),
  (.sec 1, .order),
  (.sec 10, .order),
  (.sec 11, .order),
  (.sec 12, .order),
  (.sec 13, .order),
  (.sec 14, .order),
  (.sec 15, .order),
  (.sec 16, .order),
  (.sec 17, .order),
  (.sec 18, .order),
  (.sec 19, .order),
  (.sec 2, .order),
  (.sec 20, .order),
  (.sec 21, .order),
  (.sec 22, .order),
  (.sec 23, .order),
  (.sec 24, .order),
  (.sec 25, .order),
  (.sec 26, .order),
  (.sec 27, .order),
  (.sec 28, .order),
  (.sec 29, .order),
  (.sec 3, .order),
  (.sec 30, .order),
  (.sec 31, .order),
  (.sec 32, .order),
  (.sec 33, .order),
  (.sec 34, .order),
  (.sec 35, .order),
  (.sec 36, .order),
  (.sec 37, .order),
  (.sec 38, .order),
  (.sec 39, .order),
  (.sec 4, .order),
  (.sec 40, .order),
  (.sec 41, .order),
  (.sec 42, .order),
  (.sec 43, .order),
  (.sec 44, .order),
  (.sec 45, .order),
  (.sec 46, .order),
  (.sec 47, .order),
  (.sec 48, .approval),
  (.sec 49, .approval),
  (.sec 5, .order),
  (.sec 50, .approval),
  (.sec 51, .mixed),
  (.sub 51 1, .order),
  (.sub 51 2, .order),
  (.sub 51 3, .order),
  (.sub 51 4, .approval),
  (.sub 51 5, .approval),
  (.sub 51 6, .approval),
  (.sub 51 7, .approval),
  (.sec 52, .order),
  (.sec 53, .approval),
  (.sec 54, .approval),
  (.sec 6, .order),
  (.sec 7, .order),
  (.sec 8, .order),
  (.sec 9, .order)
]
example : (roots2.map Prod.fst).Nodup := by decide +kernel
example : roots2.all (fun r => scope 2 r.1 == r.2) = true := by decide +kernel
example : ([.sec 48, .sec 49, .sec 50, .sub 51 4, .sub 51 5, .sub 51 6, .sub 51 7, .sec 53, .sec 54] : List Root).all (fun r => read approved2 (scope 2 r) == .dated .commencement ⟨2009, 6, 10, by decide +kernel⟩) = true := by decide +kernel

-- mwa/2009/3
private def approved3 : PlainDate := ⟨2009, 10, 15, by decide +kernel⟩
example : compare (⟨2009, 7, 8, by decide +kernel⟩ : PlainDate) approved3 = .lt := by decide +kernel
example : approved3 ≠ ⟨2009, 10, 28, by decide +kernel⟩ := by decide +kernel
theorem reading3_1 : timing .approval = (.daysFromAssent 0) ∧ read approved3 .approval = .dated .commencement ⟨2009, 10, 15, by decide +kernel⟩ := by decide +kernel
theorem reading3_2 : timing .order = .byAppointment ∧ read approved3 .order = .delegatedAppointment := by decide +kernel
private def roots3 : List (Root × Clock) := [
  (.sec 1, .order),
  (.sec 10, .order),
  (.sec 11, .order),
  (.sec 12, .approval),
  (.sec 2, .order),
  (.sec 3, .order),
  (.sec 4, .order),
  (.sec 5, .order),
  (.sec 6, .order),
  (.sec 7, .order),
  (.sec 8, .order),
  (.sec 9, .order)
]
example : (roots3.map Prod.fst).Nodup := by decide +kernel
example : roots3.all (fun r => scope 3 r.1 == r.2) = true := by decide +kernel
example : ([.sec 12] : List Root).all (fun r => read approved3 (scope 3 r) == .dated .commencement ⟨2009, 10, 15, by decide +kernel⟩) = true := by decide +kernel

-- mwa/2009/4
private def approved4 : PlainDate := ⟨2009, 12, 9, by decide +kernel⟩
example : compare (⟨2009, 10, 14, by decide +kernel⟩ : PlainDate) approved4 = .lt := by decide +kernel
example : approved4 ≠ ⟨2009, 12, 15, by decide +kernel⟩ := by decide +kernel
theorem reading4_1 : timing .nextDay = (.daysFromAssent 1) ∧ read approved4 .nextDay = .dated .commencement ⟨2009, 12, 10, by decide +kernel⟩ := by decide +kernel
theorem reading4_2 : timing .afterNotice = (.statutoryEvent none) ∧ read approved4 .afterNotice = .eventUnobserved := by decide +kernel
private def roots4 : List (Root × Clock) := [
  (.schedule 0, .nextDay),
  (.para 0 1, .nextDay),
  (.para 0 2, .nextDay),
  (.para 0 3, .nextDay),
  (.para 0 4, .nextDay),
  (.para 0 5, .nextDay),
  (.para 0 6, .nextDay),
  (.para 0 7, .nextDay),
  (.sec 1, .nextDay),
  (.sec 10, .afterNotice),
  (.sec 11, .afterNotice),
  (.sec 12, .afterNotice),
  (.sec 13, .afterNotice),
  (.sec 14, .afterNotice),
  (.sec 15, .afterNotice),
  (.sec 16, .afterNotice),
  (.sec 17, .afterNotice),
  (.sec 18, .afterNotice),
  (.sec 19, .afterNotice),
  (.sec 2, .afterNotice),
  (.sec 20, .nextDay),
  (.sec 21, .nextDay),
  (.sec 3, .nextDay),
  (.sec 4, .afterNotice),
  (.sec 5, .afterNotice),
  (.sec 6, .afterNotice),
  (.sec 7, .afterNotice),
  (.sec 8, .afterNotice),
  (.sec 9, .afterNotice)
]
example : (roots4.map Prod.fst).Nodup := by decide +kernel
example : roots4.all (fun r => scope 4 r.1 == r.2) = true := by decide +kernel
example : ([.sec 1, .sec 3, .sec 20, .sec 21, .schedule 0] : List Root).all (fun r => read approved4 (scope 4 r) == .dated .commencement ⟨2009, 12, 10, by decide +kernel⟩) = true := by decide +kernel

-- mwa/2009/5
private def approved5 : PlainDate := ⟨2009, 12, 9, by decide +kernel⟩
example : compare (⟨2009, 11, 3, by decide +kernel⟩ : PlainDate) approved5 = .lt := by decide +kernel
example : approved5 ≠ ⟨2010, 3, 8, by decide +kernel⟩ := by decide +kernel
theorem reading5_1 : timing .twoMonths = (.monthsAndDaysBeginningFromAssent 0 2 0) ∧ read approved5 .twoMonths = .dated .commencement ⟨2010, 2, 9, by decide +kernel⟩ := by decide +kernel
theorem reading5_2 : timing .approval = (.daysFromAssent 0) ∧ read approved5 .approval = .dated .commencement ⟨2009, 12, 9, by decide +kernel⟩ := by decide +kernel
theorem reading5_3 : timing .order = .byAppointment ∧ read approved5 .order = .delegatedAppointment := by decide +kernel
private def roots5 : List (Root × Clock) := [
  (.schedule 0, .mixed),
  (.para 0 1, .order),
  (.para 0 10, .approval),
  (.para 0 11, .approval),
  (.para 0 12, .approval),
  (.para 0 2, .order),
  (.para 0 3, .order),
  (.para 0 4, .order),
  (.para 0 5, .order),
  (.para 0 6, .order),
  (.para 0 7, .order),
  (.para 0 8, .order),
  (.para 0 9, .order),
  (.sec 1, .order),
  (.sec 10, .order),
  (.sec 11, .order),
  (.sec 12, .order),
  (.sec 13, .order),
  (.sec 14, .order),
  (.sec 15, .order),
  (.sec 16, .order),
  (.sec 17, .order),
  (.sec 18, .order),
  (.sec 19, .order),
  (.sec 2, .order),
  (.sec 20, .order),
  (.sec 21, .order),
  (.sec 22, .order),
  (.sec 23, .order),
  (.sec 24, .twoMonths),
  (.sec 25, .twoMonths),
  (.sec 26, .twoMonths),
  (.sec 27, .twoMonths),
  (.sec 3, .order),
  (.sec 4, .order),
  (.sec 5, .order),
  (.sec 6, .order),
  (.sec 7, .order),
  (.sec 8, .order),
  (.sec 9, .order)
]
example : (roots5.map Prod.fst).Nodup := by decide +kernel
example : roots5.all (fun r => scope 5 r.1 == r.2) = true := by decide +kernel
example : ([.sec 24, .sec 25, .sec 26, .sec 27] : List Root).all (fun r => read approved5 (scope 5 r) == .dated .commencement ⟨2010, 2, 9, by decide +kernel⟩) = true := by decide +kernel
example : ([.para 0 10, .para 0 11, .para 0 12] : List Root).all (fun r => read approved5 (scope 5 r) == .dated .commencement ⟨2009, 12, 9, by decide +kernel⟩) = true := by decide +kernel

example : compare (approved4.addDays 1) ⟨2010, 11, 17, by decide +kernel⟩ = .lt := by decide +kernel

end WelshTiming2009
