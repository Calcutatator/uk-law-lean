import UKLaw.Legislation.NorthernIrelandTiming2010
import UKLaw.Interpretation.AuthorityEvidence

/-! Eighteen commencement instruments cited in the changes feeds of the 2010
Northern Ireland Acts. The model concerns commencement of enacted text in NI.
It does not assume that any provision survived later changes. -/
namespace UKLaw.Legislation.NorthernIrelandOrders2010

open Std.Time UKLaw.Interpretation UKLaw.Legislation.NorthernIrelandTiming2010
open ProvisionAssessment ProvisionLifecycle AuthorityEvidence

/-- Order numbers are distinct within this set. A qualification keeps the
specific purpose open rather than supplying a whole-provision date. -/
structure Stage where
  number : Nat
  day : PlainDate
  quality : ScopeQuality
  deriving DecidableEq, Repr

private def forestry (s : Subject) : List Stage :=
  let first : Stage := ⟨309, ⟨2010,9,13,by decide⟩, .whole⟩
  let second : Stage := ⟨31, ⟨2013,3,17,by decide⟩, .whole⟩
  let third : Stage := ⟨138, ⟨2013,6,17,by decide⟩, .whole⟩
  match s with
  | .body 6 sub => if [1,2,4,5,6,7].contains sub then [first] else []
  | .body 38 1 | .body 38 2 | .schedule 1 .. => [first]
  | .body 38 3 | .schedule 2 .. =>
    [first, second, third].map fun t => {t with quality := .qualified}
  | .body 31 _ => [second]
  | .body n _ =>
    if [1,2,3,4,5,7,8,9,11,12,13,14,32,33,34].contains n then [first]
    else if 15 ≤ n && n ≤ 30 && n != 21 then [third] else []
  | _ => []

/-- In s.12(5), 1 and 2 mean limbs (a) and (b). Zero represents
the parent. Other numbers receive no appointment under this instrument. -/
private def welfare (s : Subject) (limb : Nat) : List Stage :=
  let sep : Stage := ⟨327, ⟨2010,9,23,by decide⟩, .whole⟩
  let oct : Stage := ⟨341, ⟨2010,10,1,by decide⟩, .whole⟩
  let nov : Stage := ⟨341, ⟨2010,11,1,by decide⟩, .whole⟩
  let dec : Stage := ⟨430, ⟨2011,12,16,by decide⟩, .whole⟩
  let june : Stage := ⟨213, ⟨2011,6,20,by decide⟩, .qualified⟩
  match s with
  | .body 10 _ | .body 21 _ => [sep]
  | .body 13 _ =>
    [{sep with quality := .qualified}, ⟨327, ⟨2010,10,15,by decide⟩, .qualified⟩,
      ⟨327, ⟨2011,4,11,by decide⟩, .remainder⟩]
  | .body 34 1 => [{sep with quality := .qualified}]
  | .body 11 1 | .body 11 3 | .body 12 1 => [oct]
  | .body 11 2 | .body 11 4 | .body 11 6 | .body 12 2 | .body 12 3 => [nov]
  | .body 12 4 => [{oct with quality := .qualified}, {nov with quality := .remainder}]
  | .body 11 5 => [{dec with quality := .qualified}]
  | .body 12 5 => if [1,2].contains limb then [dec] else []
  | .body 26 1 => [june]
  | .body 26 2 => [june, june]
  | .body 31 _ => [⟨424, ⟨2012,12,3,by decide⟩, .whole⟩]
  | .body 32 1 | .body 32 2 => [⟨424, ⟨2012,12,3,by decide⟩, .remainder⟩]
  | _ => []

private def goodsRegulations : Subject → Bool
  | .body n _ => [1,4,7,8,9,10,11,12,13,16,17,18,20,27,28,30,31,32,34,44,47,48,49,52,53].contains n
  | .schedule n .. => [1,2].contains n

/-- Evaluated on the enumerated original addresses only. The previous
timing analysis excludes all direct commencement provisions. Whole
parent addresses are not inferred by joining different subsections. -/
def appointments (chapter : Nat) (s : Subject) (limb : Nat) : List Stage :=
  let r := route chapter s
  if r != .byOrder && r != .mixed then [] else
  match chapter, s with
  | 1, _ => [⟨70, ⟨2010,3,12,by decide⟩, .remainder⟩]
  | 2, _ =>
    let earlier := if goodsRegulations s then [⟨247, ⟨2012,6,22,by decide⟩, .qualified⟩] else []
    earlier ++ [⟨262, ⟨2012,7,1,by decide⟩, .remainder⟩]
  | 3, .body 1 0 => []
  | 3, .body 1 5 | 3, .schedule .. => [⟨147, ⟨2010,4,12,by decide⟩, .whole⟩]
  | 3, _ => [⟨147, ⟨2010,4,10,by decide⟩, .whole⟩]
  | 4, _ => [⟨101, ⟨2010,4,6,by decide⟩, .remainder⟩]
  | 7, .body 3 0 => []
  | 7, _ => [⟨227, ⟨2011,8,1,by decide⟩, .remainder⟩]
  | 9, .body 5 _ => [⟨251, ⟨2010,12,1,by decide⟩, .whole⟩]
  | 9, _ => [⟨251, ⟨2010,7,31,by decide⟩, .whole⟩]
  | 10, _ => forestry s
  | 12, _ => [⟨222, ⟨2011,6,19,by decide⟩, .whole⟩]
  | 13, _ => welfare s limb
  | 14, .body 8 1 | 14, .body 8 2 | 14, .schedule 3 .. =>
    [⟨34, ⟨2017,9,4,by decide⟩, .qualified⟩]
  | 14, _ => if r == .byOrder then [⟨34, ⟨2017,9,4,by decide⟩, .whole⟩] else []
  | 16, _ => [⟨13, ⟨2011,6,30,by decide⟩, .remainder⟩]
  | _, _ => []

structure Review where
  subject : Subject
  limb : Nat
  direct : Bool
  supplied : List Stage
  observed : StartReading
  count : Nat
  deriving DecidableEq

def orderReading (cutoff : PlainDate) (stages : List Stage) : StartReading :=
  start cutoff true .insidePublishedExtent (stages.map fun s => ⟨s.day, s.quality, true⟩)

def verify (chapter : Nat) (cutoff : PlainDate) (entries : List Review) (count : Nat) : Bool :=
  let units := entries.map fun e => (e.subject, e.limb)
  units.eraseDups.length == entries.length && (entries.map Review.count).sum == count &&
    entries.all fun e =>
      let r := route chapter e.subject
      e.count > 0 && e.direct == (r != .byOrder && r != .mixed) &&
      e.supplied == appointments chapter e.subject e.limb &&
      orderReading cutoff e.supplied == e.observed

/-- Direct dates belong to the separate statutory timing review. -/
def byOutcome (entries : List Review) : List Nat :=
  let count := fun p : Review → Bool => ((entries.filter p).map Review.count).sum
  [count (·.direct),
   count (fun e => match e.observed with | .wholeStarted _ => true | _ => false),
   count (fun e => match e.observed with | .fullyStartedBy _ => true | _ => false),
   count (fun e => !e.direct && e.observed == .noWholeAuthorityLocated)]

/-- Ch.10 Sch.2. The whole-Act wording of the second row receives no
single order. Only selected sections of the 1953 Act were appointed. -/
def forestryEntry (row : Nat) : Option Nat :=
  if [1,3,4,5,7,8].contains row then some 309
  else if row == 6 then some 31 else none

/-- The two clauses concerning s.14 divide the subsections. A request
for s.14 as a whole supplies no day. -/
def forestry1953 (sectionNo : Nat) (sub : String := "") : Option Nat :=
  if sectionNo == 14 then
    if ["1B","1C"].contains sub then some 309
    else if ["1","1A","2","3","4"].contains sub then some 31 else none
  else if [1,2,3,9,10,11,12,15,16,17,18,19,20].contains sectionNo then some 309
  else if [13,22].contains sectionNo then some 138 else none

/-- Ch.13 Sch.4 Part 3. S.R. 2010/327 art.2(2)(c)(vi) only picks
paragraphs 13 and 14(3) in the final row. Paragraph 6(3) has no
appointment here. The other five limbs pick complete entries. -/
def welfareEntry327 (row : Nat) (member : String := "") : Bool :=
  if row == 29 then ["13","14(3)"].contains member
  else [5,13,21,22,23,24,25,27].contains row

/-- Ch.14 Sch.3 and the matching part of s.8(2) follow the same split. -/
def roadsEntry (row : Nat) : Option PlainDate :=
  match roadsLink 2 row 0 with
  | .byOrder => some ⟨2017,9,4,by decide⟩
  | .nextDay => some ⟨2010,8,14,by decide⟩
  | _ => none

/-- S.R. 2010/70 article 3. Comparison with the commencement instant is
an input. A day alone does not determine the instant of an offence. -/
def appliesSectionSix (beganAfter beganBefore continuedAfter : Finding) : Finding :=
  beganAfter.or (beganBefore.and continuedAfter)

/-- S.R. 2011/222 article 3 concerns the substitution of Article 91A(1)–(7)
for Industrial Court appointments. This tests that date gate only. -/
def industrialCourt (appointment : PlainDate) : Bool :=
  (compare appointment (⟨2011,6,19,by decide⟩ : PlainDate)).isGE

/-- S.R. 2012/262 articles 3 and 4(3). These rules assume that the
relevant application and licence satisfy the definitions in article 1. -/
def oldApplication (madeUnder1967 undecidedByAppointedDay : Finding) : Finding :=
  madeUnder1967.and undecidedByAppointedDay

def publicationExemption (underSection7 existingLicenceImmediatelyPrior
    restrictedApplicationUnderArticleSix : Finding) : Finding :=
  (underSection7.and existingLicenceImmediatelyPrior).or restrictedApplicationUnderArticleSix

/-- Article 6(1) gives discretion after all four conditions. -/
def mayIssue (received demonstrableBusiness undertakings fee : Finding) : Finding :=
  ((received.and demonstrableBusiness).and undertakings).and fee

/-- Article 6(2)–(3). Excludes suspension or revocation and presumes
the correct refusal date or appeal disposal/withdrawal date is supplied.
The first day is included in the 28-day period. -/
inductive PermitOutcome where
  | granted (day : PlainDate)
  | refusalNoAppeal (day : PlainDate)
  | appealDisposalOrWithdrawal (day : PlainDate)
  | unresolved

def ceases : PermitOutcome → Option PlainDate
  | .granted d => some d
  | .refusalNoAppeal d | .appealDisposalOrWithdrawal d => some (d.addDays 28)
  | .unresolved => none

theorem noAutomaticGrant (other1 other2 other3 : Finding) :
    mayIssue .ruledOut other1 other2 other3 = .ruledOut := by
  cases other1 <;> cases other2 <;> cases other3 <;> rfl

theorem noForestrySectionTen (sub limb : Nat) :
    appointments 10 (.body 10 sub) limb = [] := by rfl

theorem qualifiedDoesNotStart (cutoff day : PlainDate) (number : Nat) (other : List Stage) :
    orderReading cutoff (⟨number, day, .qualified⟩ :: other) = orderReading cutoff other :=
  AuthorityEvidence.noPromotion _ _ _ _ _ _

end UKLaw.Legislation.NorthernIrelandOrders2010
