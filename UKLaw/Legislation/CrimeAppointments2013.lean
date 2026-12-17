import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.EventCommencement

namespace UKLaw.Legislation.CrimeAppointments2013
open Std.Time UKLaw.Interpretation.ProvisionLifecycle UKLaw.Interpretation.EventCommencement

/-- Schedule 8 subjects of SI 2013/1042 art 2(n) and SI 2013/1682 art 3(v),
    with endpoints inclusive. The feed supplies a separate set of subjects. -/
def maySubjects : List Nat := [1, 2, 3, 4, 5, 13]
def octoberSubjects : List Nat :=
  List.range' 6 5 ++ List.range' 12 89 ++ List.range' 104 87

theorem soleRepeatedSubject : maySubjects.filter (octoberSubjects.contains ·) = [13] := by
  decide +kernel

theorem laterOrderNames181 : octoberSubjects.length = 181 := by decide +kernel

def may : PlainDate := ⟨2013, 5, 8, by decide +kernel⟩
def october : PlainDate := ⟨2013, 10, 7, by decide +kernel⟩
def cutoff : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

theorem competingLiteralDates :
    readStart cutoff .insidePublishedExtent [may, october] [] = .conflictingWholeDates ∧
    readOrdinary cutoff .conflictingWholeDates none false = .startNeedsReview := by
  decide +kernel

/-- The consequence if a later appointment has no fresh effect on an
    already commenced subject. This is a premise, not a rule of statutory construction. -/
theorem firstDateOnPriorStartReading :
    readStart cutoff .insidePublishedExtent [may] [] = .wholeStarted may := by decide +kernel

/-- Article 6 of SI 2013/2200 expressly omits article 3(b) of SI 2013/1725.
    The removal date comes from the effect record. The replacement is art 5. -/
theorem section22ReplacedBeforeStart :
    activation ⟨2013, 10, 1, by decide +kernel⟩ (some ⟨2013, 9, 4, by decide +kernel⟩) cutoff =
      .revokedBeforeStart ∧
    readStart cutoff .insidePublishedExtent [⟨2013, 11, 1, by decide +kernel⟩] [] =
      .wholeStarted ⟨2013, 11, 1, by decide +kernel⟩ := by decide +kernel

end UKLaw.Legislation.CrimeAppointments2013
