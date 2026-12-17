import UKLaw.Interpretation.EventCommencement

open UKLaw UKLaw.Interpretation.EventCommencement
open Std.Time

namespace ElectoralCommencementExamples

private def day (year : Int) (month : Month.Ordinal) (date : Day.Ordinal) : PlainDate :=
  PlainDate.ofYearMonthDayClip year month date

private def election (year : Nat) : Trigger := .ordinaryDay .england year
private def nextDay : Trigger := .instrumentDate (.daysAfterMaking 1)

-- S.I. 2025/445, article 1(2) and (3).
private def maidstone : List Appointment := [
  ⟨.only ["1", "2/1", "2/2"], nextDay, none, "article/1/2"⟩,
  ⟨.only ["2/3", "2/4"], election 2025, some nextDay, "article/1/3/b"⟩]

private def maidstoneFacts : Facts := ⟨some (day 2025 4 1), none, [(2025, .firstThursdayInMay)]⟩

example : readStart maidstone maidstoneFacts "2" .ruledOut = .needsSubdivision := by decide +kernel
example : readStart maidstone maidstoneFacts "2/2" .ruledOut = .day (day 2025 4 2) := by decide +kernel
example : readStart maidstone maidstoneFacts "2/3" .established = .day (day 2025 4 2) := by decide +kernel
example : readStart maidstone maidstoneFacts "2/3" .ruledOut = .day (day 2025 5 1) := by decide +kernel

-- S.I. 2024/597, article 1(3), with S.I. 2025/137, article 5(1)(d).
private def uttlesford : List Appointment := [
  ⟨.only ["2"], election 2025, some nextDay, "article/1/3/b"⟩]
private def uttlesfordFacts : Facts :=
  ⟨some (day 2024 5 2), none, [(2025, .firstThursdayInMay), (2026, .firstThursdayInMay)]⟩

example : (changeYear uttlesford "article/1/3/b" 2025 2026).map
    (fun schedule => readStart schedule uttlesfordFacts "2" .ruledOut) =
    some (.day (day 2026 5 7)) := by decide +kernel
example : (changeYear uttlesford "article/1/3/b" 2025 2026).map
    (fun schedule => readStart schedule uttlesfordFacts "2" .established) =
    some (.day (day 2024 5 3)) := by decide +kernel

-- S.I. 2026/142, articles 1 and 2, and the original start of S.I. 2026/96.
private def revocationFacts : Facts := ⟨some (day 2026 2 17), some (day 2026 2 17), []⟩

example : readTrigger revocationFacts (.daysAfterLaying 1) = .day (day 2026 2 18) := by decide +kernel
example : activation (day 2026 2 27) (some (day 2026 2 18)) (day 2026 12 11) =
    .revokedBeforeStart := by decide +kernel

-- S.I. 2004/120, article 1(2), S.I. 2004/222, article 2, and S.I. 2004/217.
private def sheffield : List Appointment := [
  ⟨.except ["5", "6", "7"], election 2004, some nextDay, "article/1/2/b"⟩,
  ⟨.only ["5", "6", "7"], election 2007, some (.instrumentDate (.namedDay (day 2006 10 15))), "article/1/3/b"⟩]
private def sheffieldFacts : Facts :=
  ⟨some (day 2004 1 22), none, [(2004, .substitutedDay (day 2004 6 10))]⟩

example : readStart sheffield sheffieldFacts "2" .ruledOut = .day (day 2004 6 10) := by decide +kernel
example : readStart sheffield sheffieldFacts "2" .established = .day (day 2004 1 23) := by decide +kernel
example : readStart sheffield sheffieldFacts "5" .ruledOut = .needsOrdinaryDay := by decide +kernel

end ElectoralCommencementExamples
