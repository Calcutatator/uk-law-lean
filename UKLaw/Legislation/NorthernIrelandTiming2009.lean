import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.NorthernIrelandPeriods
import UKLaw.Interpretation.PrimaryCommencement

/-! Initial day-level routes for original Northern Ireland Acts of 2009.
    Feed stages are controls. The appointments come from the operative texts. -/
namespace UKLaw.Legislation.NorthernIrelandTiming2009
open Std.Time UKLaw.Interpretation NorthernIrelandPeriods ProvisionLifecycle

inductive Subject
  | body (n : Nat) (limb : String)
  | schedule (n paragraph : Nat)
deriving DecidableEq, Repr

inductive Route
  | defaultDay | assent | next | afterMonth
  | appointed (year number article : Nat) (day : PlainDate)
  | remainder (year number : Nat) (day : PlainDate)
  | linked (article : Nat)
  | allBy (day : PlainDate)
  | unresolved
deriving DecidableEq, Repr

def may : PlainDate := ⟨2012, 5, 15, by decide⟩
def october : PlainDate := ⟨2012, 10, 31, by decide⟩
def june : PlainDate := ⟨2009, 6, 1, by decide⟩
def secondPublic : PlainDate := ⟨2015, 5, 1, by decide⟩
def firstRates : PlainDate := ⟨2009, 11, 23, by decide⟩
def decRates : PlainDate := ⟨2009, 12, 14, by decide⟩
def febRates : PlainDate := ⟨2011, 2, 10, by decide⟩
def octRates : PlainDate := ⟨2011, 10, 1, by decide⟩
def lastRates : PlainDate := ⟨2015, 4, 1, by decide⟩

/-- 2009 c.1 s.34(1). Subsection (2) starts powers for limited purposes.
    S.R. 2009/114 art.2 supplies the outside date for all remaining purposes. -/
def health (s : Subject) : Route :=
  let direct := match s with
    | .body n limb =>
      [23, 28, 29, 30, 31, 34, 35].contains n ||
      (n == 24 && ["4","5","6","7"].contains limb) ||
      (n == 26 && ["3","4","5","6"].contains limb)
    | .schedule n _ => n == 5
  if direct then .assent else .remainder 2009 114 ⟨2009, 4, 1, by decide⟩

/-- 2009 c.3 s.7. The two appointments split the repeals by subject. -/
def publicAuthorities : Subject → Route
  | .body 7 _ | .body 8 _ => .defaultDay
  | .body 1 _ | .body 3 _ | .body 5 _ | .schedule 1 _ => .appointed 2009 172 2 june
  | .body 2 _ | .body 4 _ | .schedule 2 _ => .appointed 2015 230 2 secondPublic
  | .body 6 _ | .schedule 3 _ => .allBy secondPublic
  | _ => .unresolved

/-- S.R. 2012/187 arts.2 and 3 operate on the 1979 Order. -/
def principal : Nat → Option PlainDate
  | 8 | 12 => some may
  | 22 => some october
  | _ => none

/-- 2009 c.4 s.15(1) and (3) say “this Order”. Only return the
    corresponding repeal date on an express finding about that referent. -/
def repealIfActSchedule (article : Nat) (refersToAct : Finding) : Option PlainDate :=
  match refersToAct, article with
  | .established, 8 | .established, 22 => principal article
  | _, _ => none

def building : Subject → Route
  | .body 6 _ => .linked 8
  | .body 7 _ => .linked 12
  | .body 11 _ => .linked 22
  | .body 12 _ | .body 15 _ | .body 16 _ => .defaultDay
  | .body 1 _ | .body 2 _ | .body 3 _ | .body 4 "c" | .body 10 _ =>
    .appointed 2009 272 2 ⟨2009, 8, 31, by decide⟩
  | .body 4 "b" | .body 5 _ | .body 8 _ | .body 13 _ => .appointed 2012 186 2 may
  | .body 4 "a" | .body 14 _ => .appointed 2012 186 3 october
  | .body 4 "" => .allBy october
  | _ => .unresolved

/-- 2009 c.6 s.20. No month-end or holiday convention is needed to
    compute the corresponding date here. The operative day follows it. -/
def presumption : Subject → Route
  | .body 8 _ | .body 9 "1" | .body 11 "5" | .body 13 _
  | .body 16 _ | .body 17 _ | .body 18 _ | .body 20 _ | .body 21 _ => .afterMonth
  | _ => .remainder 2009 356 ⟨2009, 11, 9, by decide⟩

/-- 2009 c.8 s.19. Section 17 only in relation to two paragraphs is
    excepted. Do not infer the start of those paragraphs from that alone. -/
def rates : Subject → Route
  | .body 6 "5" | .body 6 "6" | .body 12 _ | .body 13 _ | .body 16 _
  | .body 19 _ | .body 20 _ => .defaultDay
  | .body 5 _ | .schedule 1 2 => .appointed 2009 375 2 firstRates
  | .body 1 _ | .body 2 _ | .body 3 _ | .body 4 _ | .body 8 "1" | .body 8 "2"
  | .body 9 _ | .body 10 _ | .body 11 _ | .body 15 _ => .appointed 2009 375 2 decRates
  | .body 6 "1" | .body 6 "2" | .body 6 "3" | .body 7 _ | .schedule 1 5
  | .schedule 1 7 => .appointed 2011 16 2 febRates
  | .body 6 "4" | .body 14 _ | .schedule 1 8 | .schedule 1 10 => .appointed 2011 16 2 octRates
  | .body 6 "" => .allBy octRates
  | .body 8 "3" | .schedule 1 1 | .schedule 1 4 | .schedule 1 6 => .appointed 2014 306 2 lastRates
  | .body 8 "" => .allBy lastRates
  | _ => .unresolved

/-- Domain is the enumerated original addresses in the pinned inventories. -/
def route (chapter : Nat) (s : Subject) : Route :=
  match chapter with
  | 1 => health s
  | 2 => .next
  | 3 => publicAuthorities s
  | 4 => building s
  | 5 | 7 | 9 => .defaultDay
  | 6 => presumption s
  | 8 => rates s
  | _ => .unresolved

def read (cutoff passed : PlainDate) (r : Route) : StartReading :=
  let exactDay (d : PlainDate) := readStart cutoff .insidePublishedExtent [d] []
  match r with
  | .assent => exactDay passed
  | .defaultDay =>
    match PrimaryCommencement.readTiming .northernIrelandAct passed .commencement .statutoryDefault with
    | .dated .commencement d => exactDay d
    | _ => .noWholeAuthorityLocated
  | .next => exactDay (passed.addDays 1)
  | .afterMonth =>
    match calendarMonths passed 1 .ruledOut with
    | some p => exactDay p.following
    | none => .noWholeAuthorityLocated
  | .appointed _ _ _ d => exactDay d
  | .remainder _ _ d | .allBy d => readStart cutoff .insidePublishedExtent [] [d]
  | .linked a => (principal a).elim .noWholeAuthorityLocated exactDay
  | .unresolved => .noWholeAuthorityLocated

theorem do_not_guess_schedule (a : Nat) :
    repealIfActSchedule a .unverified = none := by cases a <;> rfl

theorem distinct_repeal_days : repealIfActSchedule 8 .established = some may ∧
    repealIfActSchedule 22 .established = some october ∧ may ≠ october := by decide +kernel

theorem section_seven_does_not_name_repeals :
    building (.body 7 "") = .linked 12 ∧ repealIfActSchedule 12 .established = none := by decide

theorem no_premature_article_twenty_two (passed : PlainDate) :
    read may passed (building (.body 11 "")) = .wholeStartScheduled october := by
  change readStart may .insidePublishedExtent [october] [] = .wholeStartScheduled october
  decide +kernel

theorem unappointed_register (cutoff passed : PlainDate) :
    read cutoff passed (building (.body 9 "")) = .noWholeAuthorityLocated := rfl

theorem incomplete_powers :
    health (.body 9 "") ≠ .assent ∧ rates (.body 17 "") = .unresolved ∧
    rates (.schedule 1 3) = .unresolved ∧ rates (.schedule 1 9) = .unresolved := by decide

theorem one_month :
    read ⟨2009,11,9,by decide⟩ ⟨2009,7,2,by decide⟩ (presumption (.body 9 "1")) =
      .wholeStarted ⟨2009,8,3,by decide⟩ := by decide +kernel

theorem remainder_is_a_bound (d p : PlainDate) (year n : Nat) :
    read d p (.remainder year n d) = .fullyStartedBy d :=
  aRemainderSuppliesAnUpperBound d

end UKLaw.Legislation.NorthernIrelandTiming2009
