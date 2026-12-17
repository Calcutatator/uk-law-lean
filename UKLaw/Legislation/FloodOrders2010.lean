import UKLaw.Core

namespace UKLaw.Legislation.FloodOrders2010
open Std.Time

/-- Each stage is an operative clause or a set of clauses with the same clock. -/
inductive Stage where
  | firstPowers | october | controls | committees | investigations | welshSanctions
  | englishCoast | reservoirPowers | welshCoast | strategies | incidental
  | drainage | features | agreements | englishReservoirs | charges | welshReservoirs
  | sustainablePowers | sustainableRest | administration | administrationLast
deriving Repr, DecidableEq

def instrument : Stage → Nat × Nat
  | .firstPowers | .october => (2010, 2169)
  | .controls => (2011, 95)
  | .committees | .investigations | .welshSanctions => (2011, 694)
  | .englishCoast => (2011, 1770)
  | .reservoirPowers | .welshCoast | .strategies => (2011, 2204)
  | .incidental => (2011, 2856)
  | .drainage => (2012, 879)
  | .features => (2012, 2000)
  | .agreements => (2012, 2048)
  | .englishReservoirs => (2013, 1590)
  | .charges => (2014, 3155)
  | .welshReservoirs => (2016, 79)
  | .sustainablePowers | .sustainableRest => (2018, 557)
  | .administration => (2024, 35)
  | .administrationLast => (2024, 363)

def day (made : PlainDate) : Stage → PlainDate
  | .firstPowers => ⟨2010, 9, 1, by decide +kernel⟩
  | .october => ⟨2010, 10, 1, by decide +kernel⟩
  | .controls => ⟨2011, 1, 18, by decide +kernel⟩
  | .committees => ⟨2011, 4, 1, by decide +kernel⟩
  | .investigations | .welshSanctions => ⟨2011, 4, 6, by decide +kernel⟩
  | .englishCoast => ⟨2011, 7, 19, by decide +kernel⟩
  | .reservoirPowers | .welshCoast => ⟨2011, 10, 1, by decide +kernel⟩
  | .strategies => ⟨2011, 11, 1, by decide +kernel⟩
  | .incidental => ⟨2011, 12, 1, by decide +kernel⟩
  | .drainage => ⟨2012, 4, 6, by decide +kernel⟩
  | .features => ⟨2012, 8, 1, by decide +kernel⟩
  | .agreements => ⟨2012, 10, 1, by decide +kernel⟩
  | .englishReservoirs => ⟨2013, 7, 30, by decide +kernel⟩
  | .charges => ⟨2015, 1, 1, by decide +kernel⟩
  | .welshReservoirs => ⟨2016, 4, 1, by decide +kernel⟩
  | .sustainablePowers | .administration => made.addDays 1
  | .sustainableRest => ⟨2019, 1, 7, by decide +kernel⟩
  | .administrationLast => ⟨2024, 3, 15, by decide +kernel⟩

inductive Root where
  | sec (num : Nat)
  | sub (num subnum : Nat)
  | committee (letter : Char)
  | para (schedule paragraph : Nat)
  | consent (subparagraph : Nat)
deriving Repr, DecidableEq

inductive Area where
  | E | W | S | EW | EWS
deriving Repr, DecidableEq

inductive Scope where
  | whole | remainder | qualified | absent
deriving Repr, DecidableEq

def area : Stage → Root → Area
  | .october, .sec 7 | .october, .sec 9 | .october, .sub 16 1 => .E
  | .october, .sec 8 | .october, .sec 10 | .october, .sub 16 2 => .W
  | .october, .sub 46 1 => .S
  | .october, .sub 46 _ | .reservoirPowers, .para 4 43 => .EWS
  | .strategies, .sec 11 | .strategies, .sec 18 => .W
  | .welshSanctions, _ | .welshCoast, _ | .welshReservoirs, _
  | .sustainablePowers, _ | .sustainableRest, _ => .W
  | .englishCoast, _ | .englishReservoirs, _ => .E
  | _, _ => .EW

def applicable (n : Nat) : Bool := n == 12 || (15 ≤ n && n ≤ 19)

private def includes (b : Bool) (atScope : Scope := .whole) : Scope :=
  if b then atScope else .absent

private def reservoirs (welsh : Bool) (n : Nat) : Scope :=
  if (2 ≤ n && n ≤ 29) || (33 ≤ n && n ≤ 36) || n == 41 then
    if (if welsh then applicable n else [2,10,25].contains n) then .qualified
    else if [2,4,7,10,12,22,25,27,33].contains n then .remainder
    else .whole
  else .absent

/-- Scope on the original provision tree. Qualifications include powers, purposes,
conditions tied to an undertaker and questions of extent not answered by s.49 alone. -/
def scope : Stage → Root → Scope
  | .firstPowers, .sec n => includes ([1,2,3,4,6,36].contains n) .qualified
  | .october, .sec n =>
    if [1,2,3,4,6,36].contains n then .remainder
    else if [31,34,35,42,43,45].contains n then .qualified
    else includes ([5,7,8,9,10,13,20,24,26,28,29,40,41,47].contains n)
  | .october, .sub 16 n => includes ([1,2,3].contains n)
  | .october, .sub 17 n => includes (n == 2 || n == 3) .qualified
  | .october, .committee c => includes (c == 'b' || c == 'c') .qualified
  | .october, .sub 22 2 | .october, .sub 46 1 => .whole
  | .october, .sub 46 n => includes (2 ≤ n && n ≤ 5) .qualified
  | .october, .para 2 54 => .qualified
  | .october, .para 2 n => includes (n == 25 || n == 28)
  | .october, .para 5 n => includes ([3,5,6].contains n) .qualified
  | .controls, .sec n => includes ([15,38,39].contains n) .qualified
  | .committees, .sub 17 n =>
    if n == 1 || n == 4 then .whole else includes (n == 2 || n == 3) .remainder
  | .committees, .committee 'a' => .whole
  | .committees, .committee c => includes (c == 'b' || c == 'c') .remainder
  | .committees, .sec n =>
    if n == 23 || n == 25 then .whole else includes (n == 31 || n == 34) .qualified
  | .committees, .para 2 n => includes ([40,41,43,44,48,50,51,52,53].contains n)
  | .committees, .para 5 n => includes ([1,2,4,7].contains n)
  | .investigations, .sec n =>
    if n == 30 || n == 31 then .qualified else includes ([14,19,21,37].contains n)
  | .investigations, .para 1 17 | .investigations, .para 2 37 => .whole
  | .investigations, .para 1 n => includes (n == 15 || n == 16) .qualified
  | .investigations, .para 2 54 | .welshSanctions, .sec 15 => .remainder
  | .englishCoast, .sec 11 | .englishCoast, .sec 18 => .whole
  | .englishCoast, .sec 31 | .welshCoast, .sec 31 => .qualified
  | .englishCoast, .para 2 n | .welshCoast, .para 2 n =>
    includes ((1 ≤ n && n ≤ 24) || [29,30,35,36,38,39,45,46,47,49].contains n)
  | .reservoirPowers, .sec 33 => .qualified
  | .reservoirPowers, .sec n => includes (n == 27 || n == 44)
  | .reservoirPowers, .para 4 n =>
    if [1,38,39,40,42,43].contains n then .whole
    else includes ([2,4,7,10,12,22,25,27,30,31,32,33,37].contains n) .qualified
  | .strategies, .sec n => includes ([11,12,18].contains n)
  | .incidental, .sec n => includes (n == 38 || n == 39) .remainder
  | .drainage, .sec 31 => .qualified
  | .drainage, .para 2 n => includes ([26,27,31,33,34].contains n)
  | .drainage, .consent n => includes ([1,2,3,5,6,7].contains n)
  | .features, .sec 30 => .remainder
  | .features, .para 1 n =>
    if n == 15 || n == 16 then .remainder else includes (1 ≤ n && n ≤ 14)
  | .agreements, .sec 42 | .charges, .sec 45 => .qualified
  | .englishReservoirs, .sec 33 | .welshReservoirs, .sec 33 => .qualified
  | .englishReservoirs, .para 4 n => reservoirs false n
  | .welshReservoirs, .para 4 n => reservoirs true n
  | .sustainablePowers, .sec 32 => .qualified
  | .sustainablePowers, .para 3 n => includes (1 ≤ n && n ≤ 28) .qualified
  | .sustainableRest, .sec 32 => .remainder
  | .sustainableRest, .para 3 n => includes (1 ≤ n && n ≤ 28) .remainder
  | .administration, .sec 34 | .administrationLast, .sec 34 => .qualified
  | .administration, .para 5 n => includes (n == 3 || n == 5) .remainder
  | .administrationLast, .para 5 6 => .remainder
  | _, _ => .absent

def originalStart (made : PlainDate) (s : Stage) (r : Root) (verified : Finding) :
    Option (PlainDate × Area) :=
  if verified == .established && scope s r == .whole then some (day made s, area s r)
  else none

theorem withheld (made : PlainDate) (s : Stage) (r : Root) :
    originalStart made s r .unverified = none := by
  rfl

/-- W.S.I. 2016/79 arts. 2(c), 3. Inputs concern a specified reservoir in Wales,
the designated paragraphs, and the purposes remaining uncommenced. Dates are
civil days. An appeal means a qualifying appeal by the undertaker. -/
def cutoff : PlainDate := ⟨2017, 4, 1, by decide +kernel⟩
def ordinary : PlainDate := ⟨2016, 4, 1, by decide +kernel⟩

def earlier (candidate : PlainDate) : PlainDate :=
  if compare candidate cutoff == .lt then candidate else cutoff

/-- Unknown or inconsistent evidence about designation or appeal dates leaves
the exact date open. No result here determines an individual reservoir's status. -/
def applicableDay (registered : Finding) (designation : Option PlainDate)
    (appeal : Finding) (decision : Option PlainDate) : Option PlainDate :=
  match registered with
  | .unverified => none
  | .ruledOut => some ordinary
  | .established => do
    let notice ← designation
    if compare notice ordinary == .lt then none
    else match appeal with
      | .unverified => none
      | .ruledOut => if decision.isSome then none else some (earlier (notice.addDays 28))
      | .established => do
        let decided ← decision
        if compare decided notice == .lt then none else some (earlier decided)

theorem missingAppealStatus (notice : Option PlainDate) (decision : Option PlainDate) :
    applicableDay .established notice .unverified decision = none := by
  cases notice <;> simp [applicableDay]

theorem appealDecision (notice decided : PlainDate)
    (afterStart : compare notice ordinary ≠ .lt) (ordered : compare decided notice ≠ .lt) :
    applicableDay .established (some notice) .established (some decided) = some (earlier decided) := by
  simp [applicableDay, afterStart, ordered]

/-- S.I. 2011/2856 art. 4 limits application of the local-strategy requirement
in ss.38(5)(c), 39(7)(c) after the rest has commenced. -/
def localStrategyRequirement (remainderCommenced inEngland publishedSummary approvedDraft : Finding) : Finding :=
  remainderCommenced.and (match inEngland with
    | .established => publishedSummary
    | .ruledOut => approvedDraft
    | .unverified => .unverified)

/-- W.S.I. 2012/2048 art. 3(2). For an otherwise in-scope sewer or lateral
drain connected with building work, the listed notices, certificate or full
plans must have been supplied to the local authority before the first date,
and work must have started before the second date. -/
def before (evidence : Option PlainDate) (limit : PlainDate) : Finding :=
  match evidence with
  | none => .unverified
  | some d => if compare d limit == .lt then .established else .ruledOut

def noticeDay : PlainDate := ⟨2012, 10, 1, by decide +kernel⟩
def worksDay : PlainDate := ⟨2013, 10, 1, by decide +kernel⟩

def substituteStandards (inScope : Finding) (qualifyingSubmission workStarted : Option PlainDate) : Finding :=
  inScope.and ((before qualifyingSubmission noticeDay).and (before workStarted worksDay))

/-- Article 3(3)–(4) addresses buildings or extensions for which no listed
notification or deposit was required. The date at (4) follows "after".
Assume the order applies at the date of the question. -/
def disapplyStandards (exclusivelyExemptWork : Finding) (asOf : PlainDate)
    (workStarted : Option PlainDate) : Finding :=
  if compare asOf worksDay == .gt then exclusivelyExemptWork.and (before workStarted worksDay)
  else exclusivelyExemptWork

theorem missingBoth (inScope : Finding) (h : inScope ≠ .ruledOut) :
    substituteStandards inScope none none = .unverified := by
  cases inScope <;> simp_all [substituteStandards, before, Finding.and]

theorem submissionAtLimit (inScope : Finding) (started : Option PlainDate) :
    substituteStandards inScope (some noticeDay) started = .ruledOut := by
  have limit : before (some noticeDay) noticeDay = .ruledOut := by decide +kernel
  unfold substituteStandards
  rw [limit]
  cases inScope <;> cases before started worksDay <;> rfl

end UKLaw.Legislation.FloodOrders2010
