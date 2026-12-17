import UKLaw.Interpretation.PurposeCommencement

namespace UKLaw.PensionsOrders2011
open Std.Time Interpretation.PurposeCommencement

private def assent : PlainDate := ⟨2011, 11, 3, by decide +kernel⟩
private def seven : PlainDate := ⟨2015, 4, 1, by decide +kernel⟩

/-- Section 38(1) only concerns amendments conferring or modifying an order
    or regulation power, and only its exercise. The later date is the
    appointment for the remainder of section 7. -/
def startSeven (modifiesPower exercise : Finding) : Assessment PlainDate :=
  firstApplicableDay [(assent, modifiesPower.and exercise), (seven, .established)]

example : startSeven .established .established = .established assent ∧
    startSeven .established .ruledOut = .established seven ∧
    startSeven .unverified .established = .needsEvidence .earlierCommencement := by decide +kernel

private def january : PlainDate := ⟨2012, 1, 3, by decide +kernel⟩
private def july : PlainDate := ⟨2012, 7, 23, by decide +kernel⟩
private def march : PlainDate := ⟨2013, 3, 13, by decide +kernel⟩

/-- Section 22 and Schedule 4 paragraph 1 by the paragraph they introduce. -/
def bridge (n : Nat) : Option PlainDate :=
  if (17 ≤ n && n ≤ 20) || n == 37 then some january
  else if 2 ≤ n && n ≤ 16 then some july
  else if 21 ≤ n && n ≤ 36 then some march
  else none

private def starts : List (Nat × PlainDate) := [
  (2, ⟨2012, 7, 23, by decide +kernel⟩),
  (3, ⟨2012, 7, 23, by decide +kernel⟩),
  (4, ⟨2012, 7, 23, by decide +kernel⟩),
  (5, ⟨2012, 7, 23, by decide +kernel⟩),
  (6, ⟨2012, 7, 23, by decide +kernel⟩),
  (7, ⟨2012, 7, 23, by decide +kernel⟩),
  (8, ⟨2012, 7, 23, by decide +kernel⟩),
  (9, ⟨2012, 7, 23, by decide +kernel⟩),
  (10, ⟨2012, 7, 23, by decide +kernel⟩),
  (11, ⟨2012, 7, 23, by decide +kernel⟩),
  (12, ⟨2012, 7, 23, by decide +kernel⟩),
  (13, ⟨2012, 7, 23, by decide +kernel⟩),
  (14, ⟨2012, 7, 23, by decide +kernel⟩),
  (15, ⟨2012, 7, 23, by decide +kernel⟩),
  (16, ⟨2012, 7, 23, by decide +kernel⟩),
  (17, ⟨2012, 1, 3, by decide +kernel⟩),
  (18, ⟨2012, 1, 3, by decide +kernel⟩),
  (19, ⟨2012, 1, 3, by decide +kernel⟩),
  (20, ⟨2012, 1, 3, by decide +kernel⟩),
  (21, ⟨2013, 3, 13, by decide +kernel⟩),
  (22, ⟨2013, 3, 13, by decide +kernel⟩),
  (23, ⟨2013, 3, 13, by decide +kernel⟩),
  (24, ⟨2013, 3, 13, by decide +kernel⟩),
  (25, ⟨2013, 3, 13, by decide +kernel⟩),
  (26, ⟨2013, 3, 13, by decide +kernel⟩),
  (27, ⟨2013, 3, 13, by decide +kernel⟩),
  (28, ⟨2013, 3, 13, by decide +kernel⟩),
  (29, ⟨2013, 3, 13, by decide +kernel⟩),
  (30, ⟨2013, 3, 13, by decide +kernel⟩),
  (31, ⟨2013, 3, 13, by decide +kernel⟩),
  (32, ⟨2013, 3, 13, by decide +kernel⟩),
  (33, ⟨2013, 3, 13, by decide +kernel⟩),
  (34, ⟨2013, 3, 13, by decide +kernel⟩),
  (35, ⟨2013, 3, 13, by decide +kernel⟩),
  (36, ⟨2013, 3, 13, by decide +kernel⟩),
  (37, ⟨2012, 1, 3, by decide +kernel⟩)]

example : starts.map Prod.fst = List.range' 2 36 ∧
    starts.all (fun r => bridge r.1 == some r.2) = true ∧
    bridge 1 = none ∧ bridge 38 = none := by decide +kernel

example : firstApplicableDay [(january, .unverified), (july, .ruledOut),
    (march, .established)] = .needsEvidence .earlierCommencement := by decide +kernel

end UKLaw.PensionsOrders2011
