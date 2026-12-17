import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.PrimaryCommencement

/-! Initial whole starts in 2009 cc.20–27.
    The parser supplies subjects from the original editions. Zero encodes
    the enclosing provision when a numbered subdivision has its own date.
    The conclusions are conditional on the original provision being in scope. -/
namespace UKLaw.Legislation.LateTiming2009

open Std.Time UKLaw.Interpretation PrimaryCommencement ProvisionLifecycle

inductive Subject
  | body (n sub : Nat)
  | schedule (n paragraph sub : Nat)
deriving DecidableEq, Repr

inductive Clock
  | passage | defaultDay | twoMonths | january | byTwoMonths | byNovember | limited | pending
deriving DecidableEq, Repr

def onPassage : PlainDate := ⟨2009, 11, 12, by decide⟩
def newYear : PlainDate := ⟨2010, 1, 1, by decide⟩
def november : PlainDate := ⟨2011, 11, 1, by decide⟩

inductive ConstructionScope
  | welshOperations | otherEW | scotland
deriving DecidableEq, Repr

def october : PlainDate := ⟨2011, 10, 1, by decide⟩

/-- S.I. 2011/1569 and W.S.I. 2011/1514 appoint the day after making
    for the respective order-making power. S.S.I. 2011/269 names a day. -/
def powerStart : ConstructionScope → PlainDate
  | .welshOperations => (⟨2011, 6, 17, by decide⟩ : PlainDate).addDays 1
  | .otherEW => (⟨2011, 6, 23, by decide⟩ : PlainDate).addDays 1
  | .scotland => ⟨2011, 6, 24, by decide⟩

/-- General appointment under the six section orders. The Scottish
    date for s.138 differs from that for ss.139–145. -/
def sectionStart (scope : ConstructionScope) (n : Nat) : Option PlainDate :=
  if n < 138 || 145 < n then none else
    some (match scope with
      | .scotland => if n == 138 then powerStart scope else november
      | _ => october)

/-- s.149(3)–(4) excludes contracts entered into before the relevant date.
    True passes this time test only. The caller supplies the classification
    under s.149(5), including whether an operation in Wales is involved. -/
def contractTimeTest (scope : Option ConstructionScope) (n : Nat)
    (entered : Option PlainDate) : Option Bool := do
  let d ← sectionStart (← scope) n
  return compare (← entered) d != .lt

theorem sectionDatesBounded (s : ConstructionScope) (n : Nat) (d : PlainDate)
    (h : sectionStart s n = some d) : compare d november ≠ .gt := by
  unfold sectionStart at h
  split at h
  · contradiction
  · cases s <;> simp only [Option.some.injEq] at h <;> subst d
    · decide +kernel
    · decide +kernel
    · split <;> decide +kernel

theorem contractBoundary :
    contractTimeTest (some .welshOperations) 144 (some october) = some true ∧
    contractTimeTest (some .otherEW) 144 (some ⟨2011,9,30,by decide⟩) = some false ∧
    contractTimeTest (some .scotland) 144 (some october) = some false ∧
    contractTimeTest (some .scotland) 144 (some november) = some true ∧
    contractTimeTest (some .scotland) 138 (some october) = some true ∧
    contractTimeTest none 144 (some november) = none := by decide +kernel

/-- 2009 c.20 ss.146–149. Section 149 separates contracts by operations
    within the England and Wales extent. Scotland has its own appointments. -/
def localDemocracy : Subject → Clock
  | .body n _ =>
    if (25 ≤ n && n ≤ 26) || [62,64,68].contains n || (146 ≤ n && n ≤ 150) then .passage
    else if (27 ≤ n && n ≤ 30) || n == 32 || n == 33 || (121 ≤ n && n ≤ 137) then .twoMonths
    else if 138 ≤ n && n ≤ 145 then .byNovember else .pending
  | .schedule 3 _ _ => .passage
  | _ => .pending

/-- Section 40(6) gives a power to make regulations before other purposes.
    Subsection (8) gives parts of introducing sections the corresponding starts. -/
def health : Subject → Clock
  | .body n i =>
    if [37,39,40,41].contains n then .passage
    else if n == 34 then .twoMonths
    else if [8,10,20,21,22,23].contains n || (n == 9 && i == 5) then .limited
    else .pending
  | .schedule 4 p i =>
    if p == 9 && (i == 2 || i == 4) then .passage
    else if [1,5].contains p || (p == 4 && [3,4,6].contains i) ||
      (p == 6 && i == 3) || (p == 7 && i == 2) || (p == 9 && i == 3) then .twoMonths
    else if [11,12,13].contains p then .limited else .pending
  | _ => .pending

/-- Section 269(5) imposes an obligation to appoint. It supplies no automatic start here. -/
def apprenticeships : Subject → Clock
  | .body n _ =>
    if 262 ≤ n && n ≤ 270 && n != 266 then .passage
    else if n == 58 || (198 ≤ n && n ≤ 201) then .twoMonths else .pending
  | _ => .pending

/-- Section 324(1) brings powers into force early. The wider start of a
    provision in subsection (2) is an upper bound. The Welsh exceptions in
    Part 5 prevent a whole-provision conclusion without further evidence. -/
def marine : Subject → Clock
  | .body n _ =>
    if 316 ≤ n && n ≤ 325 && n != 321 then .passage
    else if (44 ≤ n && n ≤ 64) || (190 ≤ n && n ≤ 193) || (296 ≤ n && n ≤ 310)
      then .byTwoMonths else .pending
  | .schedule 5 p i =>
    if p == 5 || p == 6 || (p == 4 && 1 ≤ i && i ≤ 4) then .passage else .byTwoMonths
  | .schedule 6 _ _ | .schedule 19 _ _ | .schedule 20 _ _ => .byTwoMonths
  | _ => .pending

def welfare : Subject → Clock
  | .body n i =>
    if [1,2,8,11,23,27,28,37,57,59,60,61,62].contains n then .passage
    else if n == 15 || n == 34 || (38 ≤ n && n ≤ 50) || (n == 58 && [2,3].contains i)
      then .twoMonths else .pending
  | .schedule 3 _ _ => .passage
  | _ => .pending

def coroners : Subject → Clock
  | .body n i =>
    if [47,48,116,143,151,152,154,176,179,181,182,183].contains n ||
      (n == 177 && 3 ≤ i && i ≤ 10) then .passage
    else if n == 73 || n == 138 then .twoMonths
    else if 86 ≤ n && n ≤ 97 then .january else .pending
  | .schedule 18 _ _ => .passage
  | .schedule 21 p i =>
    if (p == 62 && i == 3) || (94 ≤ p && p ≤ 98) then .passage
    else if 65 ≤ p && p ≤ 68 then .twoMonths
    else if 69 ≤ p && p ≤ 71 then .january else .pending
  | .schedule 22 p _ =>
    if (1 ≤ p && p ≤ 6) || p == 26 || p == 47 then .passage
    else if p == 37 then .twoMonths
    else if 16 ≤ p && p ≤ 22 then .january else .pending
  | _ => .pending

def policing : Subject → Clock
  | .body n i =>
    if [81,100,111,113,114,115,116,117].contains n ||
      (n == 112 && 3 ≤ i && i ≤ 9) then .passage else .pending
  | .schedule 7 p _ => if 122 ≤ p && p ≤ 134 then .twoMonths else .pending
  | _ => .pending

def route (chapter : Nat) (s : Subject) : Clock :=
  match chapter with
  | 20 => localDemocracy s
  | 21 => health s
  | 22 => apprenticeships s
  | 23 => marine s
  | 24 => welfare s
  | 25 => coroners s
  | 26 => policing s
  | 27 => match s with
    | .body n _ => if 1 ≤ n && n ≤ 5 then .defaultDay else .pending
    | _ => .pending
  | _ => .pending

def read (cutoff passed : PlainDate) (c : Clock) : StartReading :=
  let exactDay (d : PlainDate) := readStart cutoff .insidePublishedExtent [d] []
  let bound (d : PlainDate) := readStart cutoff .insidePublishedExtent [] [d]
  match c with
  | .passage => exactDay passed
  | .defaultDay =>
    match readTiming .parliamentAct passed .commencement .statutoryDefault with
    | .dated .commencement d => exactDay d
    | _ => .noWholeAuthorityLocated
  | .twoMonths | .byTwoMonths =>
    match readTiming .parliamentAct passed .commencement (.monthsFromAssent 2) with
    | .dated .commencement d => if c == .byTwoMonths then bound d else exactDay d
    | _ => .noWholeAuthorityLocated
  | .january => exactDay newYear
  | .byNovember => bound november
  | .limited | .pending => .noWholeAuthorityLocated

theorem noDateFromLimitedPower (cutoff passed : PlainDate) :
    read cutoff passed (route 21 (.body 9 5)) = .noWholeAuthorityLocated := by rfl

theorem noDateFromDeadline (cutoff passed : PlainDate) :
    read cutoff passed (route 22 (.body 91 0)) = .noWholeAuthorityLocated := by rfl

theorem splitSchedule :
    coroners (.schedule 21 62 3) = .passage ∧
    coroners (.schedule 21 62 0) = .pending ∧
    coroners (.schedule 21 68 0) = .twoMonths ∧
    coroners (.schedule 21 69 0) = .january := by decide +kernel

theorem januaryBoundary :
    read newYear onPassage (route 25 (.body 86 0)) = .wholeStarted newYear ∧
    read newYear onPassage (route 25 (.body 138 0)) =
      .wholeStartScheduled ⟨2010,1,12,by decide⟩ := by decide +kernel

end UKLaw.Legislation.LateTiming2009
