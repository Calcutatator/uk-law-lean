import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.PrimaryCommencement

/-! Initial whole-address dates on the supplied 2009 Westminster roster.
    A slot identifies an original section or schedule and the limb which controls
    its start. 0 as a chapter denotes the Broads Authority local Act. This reading
    precedes any check of territorial extent, saving, application or survival. -/
namespace UKLaw.Legislation.WestminsterTiming2009
open Std.Time UKLaw.Interpretation ProvisionLifecycle

inductive Subject
  | body (n : Nat) (limb : String)
  | schedule (n paragraph : Nat) (limb : String)
deriving DecidableEq, Repr

inductive Route
  | defaultDay | assent | twoMonths
  | appointed (year number article : Nat) (day : PlainDate)
  | bound (year number article : Nat) (day : PlainDate)
  | afterPoll | unresolved
deriving DecidableEq, Repr

open Route

/-- Only use this rule for a wholly revoked order before its appointed
    day. A later revocation does not undo a start in this model. -/
def preempted (revoked proposed : PlainDate) : Bool :=
  compare revoked proposed == .lt

def underSecondOrder (revoked proposed : PlainDate) : Route :=
  if preempted revoked proposed then unresolved else appointed 2010 921 2 proposed

theorem revocationBeforeAppointment (revoked proposed : PlainDate)
    (earlier : compare revoked proposed = .lt) :
    underSecondOrder revoked proposed = unresolved := by
  simp [underSecondOrder, preempted, earlier]

def revocation : PlainDate := ⟨2010, 6, 22, by decide⟩
def proposedJuly : PlainDate := ⟨2010, 7, 1, by decide⟩
def proposedMarch : PlainDate := ⟨2011, 3, 1, by decide⟩

theorem neitherFutureStart :
    underSecondOrder revocation proposedJuly = unresolved ∧
    underSecondOrder revocation proposedMarch = unresolved := by decide +kernel

/-- SI 2009/3332 art.2(d) excludes s.23(1)(b)–(e). Art.2(e)
    commences only a purpose of ss.24–25. SI 2010/921 was revoked. -/
def saving : Subject → Route
  | .body 29 _ | .body 31 _ | .body 32 _ | .body 33 _ => defaultDay
  | .body 4 "1" | .body 5 "1" | .body 18 _ | .body 23 "1/a" =>
    appointed 2009 3332 2 ⟨2010, 1, 1, by decide⟩
  | .body 2 "1" => underSecondOrder revocation proposedMarch
  | .body 4 "" | .body 5 "" | .body 23 "" | .body 23 "1"
  | .body 24 _ | .body 25 _ => unresolved
  | .body _ _ => underSecondOrder revocation proposedJuly
  | _ => unresolved

/-- The order on inter-bank payments splits both s.204(1) and s.204(4).
    Article 2 of SI 2009/3000 commences purposes only. -/
def payment (limb : String) : Route :=
  if ["1/a","2","3","4/a","4/b","5","6","8","9","10","11"].contains limb then
    appointed 2009 2038 2 ⟨2009, 8, 4, by decide⟩
  else bound 2009 3000 4 ⟨2009, 12, 31, by decide⟩

def bank (n : Nat) (limb : String) : Route :=
  if 263 ≤ n ∧ n ≤ 265 then defaultDay
  else if n = 254 then twoMonths
  else if (1 ≤ n ∧ n ≤ 169) ∨ n = 171 ∨ (173 ≤ n ∧ n ≤ 180) ∨
      (228 ≤ n ∧ n ≤ 237) ∨ (244 ≤ n ∧ n ≤ 253) ∨ (257 ≤ n ∧ n ≤ 262) then
    bound 2009 296 3 ⟨2009, 2, 21, by decide⟩
  else if 238 ≤ n ∧ n ≤ 243 then appointed 2009 1296 2 ⟨2009, 6, 1, by decide⟩
  else if (181 ≤ n ∧ n ≤ 187) ∨ n = 205 then appointed 2009 2038 2 ⟨2009, 8, 4, by decide⟩
  else if n = 204 then payment limb
  else if (188 ≤ n ∧ n ≤ 203) ∨ n = 206 then bound 2009 3000 4 ⟨2009, 12, 31, by decide⟩
  else if 207 ≤ n ∧ n ≤ 227 then bound 2009 3000 3 ⟨2009, 11, 23, by decide⟩
  else if n = 255 ∨ n = 256 then appointed 2016 598 2 ⟨2016, 5, 25, by decide⟩
  else unresolved

/-- The September 2009 step covered only certain Charity Tribunal functions. -/
def justice : Subject → Route
  | .body 1 _ | .body 3 "2" | .body 4 _ | .body 5 _ | .schedule 1 _ _ => assent
  | _ => bound 2010 812 2 ⟨2010, 4, 12, by decide⟩

def borders (n : Nat) (limb : String) : Route :=
  if (1 ≤ n ∧ n ≤ 38) ∨ n = 50 ∨ (57 ≤ n ∧ n ≤ 59) then assent
  else if n = 55 then appointed 2009 2731 2 ⟨2009, 11, 2, by decide⟩
  else if n = 51 ∨ n = 54 then appointed 2009 2731 3 ⟨2009, 11, 10, by decide⟩
  else if (42 ≤ n ∧ n ≤ 48) ∨ (n = 49 ∧ limb = "1") then
    appointed 2009 2731 4 ⟨2010, 1, 13, by decide⟩
  else if n = 52 then appointed 2014 2634 2 ⟨2014, 10, 27, by decide⟩
  else if n = 53 then appointed 2011 1741 2 ⟨2011, 8, 8, by decide⟩
  else unresolved

def september := appointed 2009 2395 2 ⟨2009, 9, 4, by decide⟩
def november := appointed 2009 3084 3 ⟨2009, 11, 25, by decide⟩
def january := appointed 2009 3084 4 ⟨2010, 1, 1, by decide⟩
def december := appointed 2010 2866 3 ⟨2010, 12, 1, by decide⟩
def newYear := appointed 2010 2866 4 ⟨2011, 1, 1, by decide⟩

def elections : Subject → Route
  | .body 1 "1" | .body 1 "3" | .body 32 "6" => assent
  | .body 1 "2" | .body 2 _ | .body 3 _ | .schedule 1 _ _ | .schedule 2 _ _ => december
  | .body 1 "" => bound 2010 2866 3 ⟨2010, 12, 1, by decide⟩
  | .body 6 _ => appointed 2010 2409 2 ⟨2010, 10, 1, by decide⟩
  | .body 8 _ | .body 31 "8" | .body 35 _ | .body 36 _ | .body 37 _ => newYear
  | .body 21 _ => november
  | .body 23 _ | .body 24 _ => september
  | .body 25 _ => appointed 2010 969 2 ⟨2010, 3, 26, by decide⟩
  | .body 27 "" => bound 2013 99 3 ⟨2014, 1, 1, by decide⟩
  | .body 27 "3" => appointed 2013 99 3 ⟨2014, 1, 1, by decide⟩
  | .body 27 _ => appointed 2013 99 2 ⟨2013, 1, 22, by decide⟩
  | .body n _ =>
    if [4,5,7,19,22,26,38,40,41,42,43,44].contains n then assent
    else if (12 ≤ n ∧ n ≤ 18) ∨ n = 20 then january
    else unresolved
  | .schedule 5 _ _ => assent
  | .schedule 6 p _ =>
    if [9,10,11,27].contains p then assent
    else if [1,2,3,4,5,8].contains p then september
    else if p = 6 ∨ p = 7 then november
    else if p = 24 then january
    else if [22,23,25,26].contains p then december
    else unresolved
  | _ => unresolved

def standards : Subject → Route
  | .body 12 _ | .body 13 _ | .body 14 _ | .body 15 _ => assent
  | .body 1 _ | .body 2 _ | .body 3 "1" | .body 3 "2" => octoberFirst
  | .body 3 "5" | .body 3 "6" | .schedule 3 _ _ => octoberSecond
  | .body 5 _ | .body 6 _ => appointed 2010 1033 2 ⟨2010, 3, 29, by decide⟩
  | .body 7 _ => appointed 2010 1278 2 ⟨2010, 5, 7, by decide⟩
  | .body 4 _ | .body 10 _ | .schedule 1 17 _ | .schedule 1 18 "2/a"
  | .schedule 1 18 "1/a" | .schedule 1 18 "1/b" | .schedule 1 18 "1/c" => afterPoll
  | .schedule 1 p _ =>
    if 1 ≤ p ∧ p ≤ 8 then octoberSecond
    else if (9 ≤ p ∧ p ≤ 16) ∨ (19 ≤ p ∧ p ≤ 29) then octoberFirst
    else unresolved
  | _ => unresolved
where
  octoberFirst := appointed 2009 2500 2 ⟨2009, 10, 12, by decide⟩
  octoberSecond := appointed 2009 2612 2 ⟨2009, 10, 26, by decide⟩

def broads : Subject → Route
  | .body n _ =>
    if [12,26,27,28,29,30,31,32,35,36,40,43].contains n then unresolved else defaultDay
  | .schedule n _ _ => if [1,2,3,5].contains n then defaultDay else unresolved

def driving : Subject → Route
  | .body 5 _ | .body 6 _ | .body 7 _ => assent
  | .body 4 "1" | .schedule 1 7 _ | .schedule 1 0 _ =>
    bound 2012 1356 4 ⟨2012, 7, 6, by decide⟩
  | .schedule 1 p _ =>
    if p ≤ 6 then appointed 2012 1356 4 ⟨2012, 7, 6, by decide⟩ else unresolved
  | _ => unresolved

/-- On the roster checked by the reader. A deferred order limited to England
    never gives a whole-scope commencement here for the 2009 c.7 remainder. -/
def route (chapter : Nat) (s : Subject) : Route :=
  match chapter, s with
  | 0, _ => broads s
  | 1, .body n limb => bank n limb
  | 2, _ | 9, _ => defaultDay
  | 3, _ => justice s
  | 5, _ => assent
  | 6, .body 3 _ => defaultDay
  | 6, .body 1 _ => appointed 2009 2892 2 ⟨2010, 4, 5, by decide⟩
  | 6, .body 2 _ => appointed 2010 1779 2 ⟨2010, 7, 28, by decide⟩
  | 7, .body n _ => if 28 ≤ n ∧ n ≤ 32 then assent else unresolved
  | 8, _ => saving s
  | 11, .body n limb => borders n limb
  | 12, _ => elections s
  | 13, _ => standards s
  | 14, _ | 15, _ | 19, _ => twoMonths
  | 16, .body 4 _ => defaultDay
  | 16, .body _ _ => appointed 2010 50 2 ⟨2010, 1, 13, by decide⟩
  | 17, _ => driving s
  | 18, .body 22 _ | 18, .body 23 _ | 18, .body 24 _ => assent
  | 18, _ => appointed 2010 37 2 ⟨2010, 4, 6, by decide⟩
  | _, _ => unresolved

/-- c.7 ss.30 and 32. The Secretary of State's three orders all specify
    England alone. Section 16(5) and Schedule 2 had a powers-only step on
    16 July 2014 and a remainder step on 2 December. The whole s.16
    also needs the earlier appointment for its other subsections. -/
def businessRates (forEngland : Bool) (s : Subject) : Route :=
  if !forEngland then route 7 s
  else match s with
    | .body 16 "" | .body 16 "5" | .schedule 2 _ _ =>
      bound 2014 3200 2 ⟨2014, 12, 2, by decide⟩
    | .body n _ =>
      if 28 ≤ n ∧ n ≤ 32 then assent else bound 2009 2202 2 ⟨2009, 8, 19, by decide⟩
    | .schedule _ _ _ => bound 2009 2202 2 ⟨2009, 8, 19, by decide⟩

theorem englandCannotFixWelshSchedule2 (p : Nat) (limb : String) :
    businessRates false (.schedule 2 p limb) = .unresolved := rfl

def read (cutoff passed : PlainDate) (firstPoll : Option PlainDate) (r : Route) : StartReading :=
  let exactDay (d : PlainDate) := readStart cutoff .insidePublishedExtent [d] []
  let fromAct (t : PrimaryCommencement.Timing) :=
    match PrimaryCommencement.readTiming .parliamentAct passed .commencement t with
    | .dated .commencement d => exactDay d
    | _ => .noWholeAuthorityLocated
  match r with
  | .assent => exactDay passed
  | .defaultDay => fromAct .statutoryDefault
  | .twoMonths => fromAct (.monthsAndDaysBeginningFromAssent 0 2 0)
  | .appointed _ _ _ d => exactDay d
  | .bound _ _ _ d => readStart cutoff .insidePublishedExtent [] [d]
  | .afterPoll =>
    match firstPoll with
    | some d => if d.year == 2010 then exactDay (d.addDays 1) else .noWholeAuthorityLocated
    | none => .noWholeAuthorityLocated
  | .unresolved => .noWholeAuthorityLocated

theorem noPollNoDate (cutoff passed : PlainDate) :
    read cutoff passed none .afterPoll = .noWholeAuthorityLocated := rfl

theorem onlyAnUpperBound (passed d : PlainDate) (poll : Option PlainDate) (y n a : Nat) :
    read d passed poll (.bound y n a d) = .fullyStartedBy d :=
  aRemainderSuppliesAnUpperBound d

theorem anAppealPurposeDoesNotStartSection24 (limb : String) :
    route 8 (.body 24 limb) = .unresolved := by rfl

theorem earlierOrdersUnaffected :
    route 8 (.body 23 "1/a") = .appointed 2009 3332 2 ⟨2010, 1, 1, by decide⟩ ∧
    route 8 (.body 23 "1/b") = .unresolved := by decide +kernel

theorem noBroadsDayFromAssent (limb : String) :
    route 0 (.body 26 limb) = .unresolved := by rfl

end UKLaw.Legislation.WestminsterTiming2009
