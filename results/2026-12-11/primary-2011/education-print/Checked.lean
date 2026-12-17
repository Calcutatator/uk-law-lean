import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

-- Words from article 1(2) and the short title in 2009 c. 22 section 270(1).
private def printed := "Apprenticeships, Skills, Learning and Children Act 2009"
private def shortTitle := "Apprenticeships, Skills, Children and Learning Act 2009"
private def words : List String := ["Apprenticeships,", "Skills,", "Learning", "and", "Children", "Act", "2009"]
private def transpose (words : List String) : List String :=
  match words with
  | a :: b :: x :: "and" :: y :: rest => a :: b :: y :: "and" :: x :: rest
  | _ => words

example : printed ≠ shortTitle := by decide +kernel
example : String.intercalate " " words = printed := by decide +kernel
example : String.intercalate " " (transpose words) = shortTitle := by decide +kernel

-- Conditional on the captured commencement entries inside the stated E+W application
-- and on the only later recorded effect being the article 5 revocation.
private def asOf : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
private def startDay : PlainDate := ⟨2012, 4, 12, by decide +kernel⟩
private def article (number : Nat) : OrdinaryReading :=
  let started := readStart asOf .insidePublishedExtent [startDay] []
  let ending := if number == 5 then some (DayBoundary.beginsDay ⟨2018, 7, 9, by decide +kernel⟩) else none
  readOrdinary asOf started ending false

example : [1, 2, 3, 4, 6].all (fun n => article n == .startedWithNoApplicableEndingLocated) = true :=
  by decide +kernel
example : article 5 = .endedUnderReviewedRule := by decide +kernel
