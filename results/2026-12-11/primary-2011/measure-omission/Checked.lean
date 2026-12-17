import UKLaw.Interpretation.Periods
import UKLaw.Interpretation.ProvisionLifecycle

/-! Education (Wales) Measure 2011. The input is the list of original
addresses relative to mwa/2011/7/section. The rule concerns omission of
the source provision. It does not undo amendments to other enactments. -/
namespace UKLaw.EducationOmission2011
open Std.Time UKLaw.Interpretation.Periods UKLaw.Interpretation.ProvisionLifecycle
set_option maxHeartbeats 0
set_option maxRecDepth 8192

def approval : PlainDate := ⟨2011, 5, 10, by decide +kernel⟩
def firstDay := (lastDayBeginningWith approval 2).addDays 1
def omitted : PlainDate := ⟨2013, 10, 1, by decide +kernel⟩
def addresses : List (List String) := [
  ["26"],
  ["26", "1"],
  ["26", "2"],
  ["26", "2", "a"],
  ["26", "2", "b"],
  ["26", "2", "c"],
  ["26", "3"],
  ["26", "4"],
  ["27"],
  ["27", "1"],
  ["27", "2"],
  ["27", "2", "a"],
  ["27", "2", "b"],
  ["27", "2", "c"],
  ["27", "3"],
  ["27", "3", "a"],
  ["27", "3", "b"],
  ["28"],
  ["28", "1"],
  ["28", "1", "a"],
  ["28", "1", "b"],
  ["28", "2"],
  ["28", "3"],
  ["29"],
  ["29", "1"],
  ["29", "1", "a"],
  ["29", "1", "b"],
  ["29", "2"],
  ["29", "3"],
  ["29", "3", "a"],
  ["29", "3", "b"],
  ["29", "3", "c"],
  ["30"],
  ["30", "1"],
  ["30", "1", "a"],
  ["30", "1", "b"],
  ["30", "2"],
  ["30", "3"]]
def covered (path : List String) : Bool :=
  coversAddress [["26"], ["27"], ["28"], ["29"], ["30"]] [] path

inductive Area where
  | england | wales | scotland | northernIreland
  deriving DecidableEq, BEq

def inExtent (area : Area) := area == .england || area == .wales
def applicationMarker (area : Area) := area == .wales
def beforeOmission (path : List String) (area : Area) (day : PlainDate) : Bool :=
  covered path && inExtent area && decide (firstDay.toEpochDay.val ≤ day.toEpochDay.val ∧ day.toEpochDay.val < omitted.toEpochDay.val)

theorem noOrdinaryContinuation (p : List String) (a : Area) (d : PlainDate)
    (h : omitted.toEpochDay.val ≤ d.toEpochDay.val) : beforeOmission p a d = false := by
  simp [beforeOmission, Int.not_lt.mpr h]

example : addresses.length = 38 ∧ addresses.Nodup ∧ addresses.all covered = true ∧
    (addresses.filter (·.length == 1)).length = 5 ∧
    covered ["25"] = false ∧ covered ["260"] = false ∧ covered ["31"] = false ∧
    inExtent .england = true ∧ applicationMarker .england = false ∧
    inExtent .wales = true ∧ applicationMarker .wales = true ∧
    inExtent .scotland = false ∧ inExtent .northernIreland = false := by decide +kernel

example : firstDay = ⟨2011, 7, 10, by decide +kernel⟩ ∧
    omitted.addDays (-1) = ⟨2013, 9, 30, by decide +kernel⟩ ∧
    beforeOmission ["26","2","c"] .england (firstDay.addDays (-1)) = false ∧
    beforeOmission ["26","2","c"] .england firstDay = true ∧
    beforeOmission ["30"] .wales (omitted.addDays (-1)) = true ∧
    beforeOmission ["30"] .wales omitted = false := by decide +kernel

/-- Only the 1998 Act savings identified by WSI 2013/1800 art 4.
The date is publication, service or direction as appropriate.
Inputs presuppose the event and the relation to that matter are proved. -/
inductive Event where
  | publication (underSection : Nat)
  | noticeUnder30 | directionUnder32 | other
inductive Rule where
  | sectionOf1998 (n : Nat) | scheduleOf1998 (n : Nat) | measureSection (n : Nat)

def saved1998 (e : Event) (r : Rule) (day : PlainDate) : Bool :=
  decide (day.toEpochDay.val < omitted.toEpochDay.val) && match e, r with
    | .publication n, .sectionOf1998 m => [28, 29, 31, 35].contains n && [28, 29, 31, 35, 33].contains m
    | .publication n, .scheduleOf1998 m => [28, 29, 31, 35].contains n && [6, 8].contains m
    | .noticeUnder30, .sectionOf1998 30 | .directionUnder32, .sectionOf1998 32 => true
    | _, _ => false

theorem noBlanketMeasureSaving (e : Event) (n : Nat) (d : PlainDate) :
    saved1998 e (.measureSection n) d = false := by cases e <;> simp [saved1998]

theorem strictCutoff (e : Event) (r : Rule) (d : PlainDate) (h : omitted.toEpochDay.val ≤ d.toEpochDay.val) :
    saved1998 e r d = false := by simp [saved1998, Int.not_lt.mpr h]

example : saved1998 (.publication 28) (.scheduleOf1998 8) (omitted.addDays (-1)) = true ∧
    saved1998 (.publication 35) (.sectionOf1998 33) (omitted.addDays (-1)) = true ∧
    saved1998 (.publication 30) (.sectionOf1998 33) (omitted.addDays (-1)) = false ∧
    saved1998 .noticeUnder30 (.sectionOf1998 30) (omitted.addDays (-1)) = true ∧
    saved1998 .directionUnder32 (.sectionOf1998 32) (omitted.addDays (-1)) = true ∧
    saved1998 .noticeUnder30 (.sectionOf1998 30) omitted = false := by decide +kernel
end UKLaw.EducationOmission2011
